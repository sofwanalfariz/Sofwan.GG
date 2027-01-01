#!/usr/bin/env python3
"""
Deterministic static analyzer and SUPF (Sofwan Universal Plugin Format) metadata parser.
Zero external AI API dependencies — uses metadata parsing, static Lua inspection,
filename/folder heuristics, known PlaceId/GameId lookup, and rule-based scoring.

NOTE: Passing static analysis does NOT prove a third-party script is safe.
"""

from __future__ import annotations

import hashlib
import re
from pathlib import Path
from typing import Any

from script_analyzer import analyze_script_logic

CATEGORIES = (
    "Admin",
    "Farming",
    "Combat",
    "Utility",
    "Movement",
    "Teleport",
    "Interface",
    "Performance",
    "Universal",
    "Other",
)

PLUGIN_TYPES = (
    "module",
    "universal",
    "game",
    "raw_lua",
    "external_url",
    "loadstring",
    "external_text",
    "quick_list",
)

PINNED_GH_RAW_RE = re.compile(
    r"^https://raw\.githubusercontent\.com/[^/]+/[^/]+/[0-9a-fA-F]{40}/.+$"
)
QUOTED_URL_RE = re.compile(r"""(['"])(https?://[^'"\s\\]+)\1""")
SEMVER_RE = re.compile(r"^\d+\.\d+\.\d+(?:-[0-9A-Za-z.-]+)?$")

SUPF_BLOCK_RE = re.compile(r"^\s*--\[(=*)\[(.*?)\]\1\]", re.DOTALL)
HEADER_TAG_RE = re.compile(
    r"^\s*(?:--|#|//)?\s*@([a-zA-Z0-9_-]+)\s*:\s*(.*)$"
)
LINE_HEADER_RE = re.compile(
    r"^\s*(?:--|#|//)\s*@(?:name|title|version|category|group|section|tab|icon|order|"
    r"game|placeid|placeids|gameid|gameids|ids|author|description|desc|type|entry|"
    r"dependencies|deps|permissions|perms|enabled|tags)\s*:.*$",
    re.IGNORECASE,
)

# Verified well-known Roblox games — ONLY used when a plugin explicitly declares a matching ID.
KNOWN_GAMES: dict[int, str] = {
    2753915549: "Blox Fruits",
    4442272183: "Blox Fruits",
    7449423635: "Blox Fruits",
    994732206: "Blox Fruits",
    4924922222: "Brookhaven RP",
    6516141723: "DOORS",
    6839171747: "DOORS",
    8737899170: "Pet Simulator 99",
    155615604: "Prison Life",
    142823291: "Murder Mystery 2",
    286090429: "Arsenal",
    189707: "Natural Disaster Survival",
    920587237: "Adopt Me!",
    13772394625: "Blade Ball",
    16732694052: "Fisch",
    17625359962: "RIVALS",
}

CATEGORY_RULES: list[tuple[str, tuple[str, ...]]] = [
    ("Admin", ("admin", "infinite_yield", "nameless", "cmd", "command", "moderation", "kick", "ban")),
    ("Farming", ("farm", "autofarm", "grind", "quest", "harvest", "chest", "collect", "coin", "fish", "auto_fish")),
    ("Combat", ("combat", "aimbot", "silentaim", "kill", "parry", "pvp", "hitbox", "weapon", "gun", "esp")),
    ("Movement", ("speed", "walkspeed", "walk", "jump", "noclip", "fly", "sprint", "dash", "movement", "infinite_jump")),
    ("Teleport", ("teleport", "tp", "waypoint", "bring", "warp", "goto")),
    ("Interface", ("ui", "gui", "theme", "hud", "window", "overlay", "visual", "day_lock", "lighting", "fullbright", "fog")),
    ("Performance", ("fps", "boost", "perf", "antilag", "lowgfx", "optimizer", "potato")),
    ("Utility", ("utility", "afk", "antiafk", "hub", "tool", "helper", "rejoin", "serverhop", "talentless")),
]

CATEGORY_NORMALIZE_MAP = {c.lower(): c for c in CATEGORIES}
CATEGORY_NORMALIZE_MAP.update(
    {
        "visuals": "Interface",
        "visual": "Interface",
        "farm": "Farming",
        "hubs": "Utility",
        "hub": "Utility",
        "misc": "Utility",
        "scripts": "Utility",
        "move": "Movement",
        "speed": "Movement",
        "tp": "Teleport",
        "fps": "Performance",
    }
)

SUSPICIOUS_PATTERNS: list[tuple[str, re.Pattern[str]]] = [
    ("webhook_reference", re.compile(r"discord(?:app)?\.com/api/webhooks", re.IGNORECASE)),
    ("dynamic_loadstring_http", re.compile(r"loadstring\s*\(\s*game\s*:\s*HttpGet", re.IGNORECASE)),
    ("environment_mutation", re.compile(r"\b(?:setfenv|getfenv)\s*\(", re.IGNORECASE)),
    ("http_post_call", re.compile(r"(?:HttpPost|Method\s*=\s*['\"]POST['\"])", re.IGNORECASE)),
    ("obfuscated_escape_blob", re.compile(r"(?:\\\d{2,3}){12,}")),
    ("clipboard_and_network", re.compile(r"(?=.*(?:setclipboard|toclipboard))(?=.*(?:HttpGet|request\s*\())", re.DOTALL | re.IGNORECASE)),
]


def normalize_lf(raw: str) -> str:
    return raw.replace("\r\n", "\n").replace("\r", "\n")


def compute_sha256_text(text: str) -> str:
    return hashlib.sha256(normalize_lf(text).encode("utf-8")).hexdigest()


def compute_git_blob_sha(text: str) -> str:
    data = normalize_lf(text).encode("utf-8")
    header = f"blob {len(data)}\0".encode("utf-8")
    return hashlib.sha1(header + data).hexdigest()


def slugify(text: str) -> str:
    cleaned = re.sub(r"[^a-z0-9]+", "_", text.lower()).strip("_")
    return cleaned or "plugin"


def prettify_name(raw_name: str) -> str:
    clean = re.sub(r"\.(?:lua|luau|txt|list)$", "", str(raw_name or "Plugin"), flags=re.IGNORECASE)
    clean = re.sub(r"[_-]+", " ", clean).strip()
    if not clean:
        return "Plugin"
    return " ".join(w[0].upper() + w[1:] if w else "" for w in clean.split())


def derive_title_from_url(url: str) -> str:
    clean = re.sub(r"\?.*$", "", url).rstrip("/")
    parts = [p for p in clean.split("/") if p]
    seg = parts[-1] if parts else "Script"
    seg = seg.replace("%20", " ")
    if seg.lower() in {"source", "main.lua", "raw", "index.lua"} and len(parts) >= 2:
        seg = parts[-2]
    return prettify_name(seg)


def normalize_category(raw_cat: str | None) -> str | None:
    if not raw_cat:
        return None
    key = raw_cat.strip().lower()
    return CATEGORY_NORMALIZE_MAP.get(key)


def parse_csv_list(val: str) -> list[str]:
    return [item.strip() for item in re.split(r"[,;]+", val) if item.strip()]


def parse_int_list(val: str) -> list[int]:
    return sorted(set(int(m) for m in re.findall(r"\d+", val)))


def parse_metadata(raw: str) -> tuple[dict[str, Any], str, list[str]]:
    """
    Parse SUPF block headers (`--[[ @name: ... ]]`) and legacy line headers (`-- @title: ...`).
    Returns (meta_dict, stripped_body, parse_warnings).
    """
    text = normalize_lf(raw)
    meta: dict[str, Any] = {
        "name": None,
        "title": None,
        "version": None,
        "category": None,
        "group": None,
        "tab": None,
        "icon": None,
        "order": None,
        "game": None,
        "placeIds": [],
        "gameIds": [],
        "author": None,
        "description": None,
        "type": None,
        "entry": None,
        "dependencies": [],
        "permissions": [],
        "enabled": None,
        "tags": [],
        "hasSupfBlock": False,
        "rawCategory": None,
        "rawType": None,
    }
    warnings: list[str] = []

    def apply_tag(tag_raw: str, val_raw: str) -> None:
        tag = tag_raw.strip().lower()
        val = val_raw.strip()
        if not val:
            return
        if tag == "name" and not meta["name"]:
            meta["name"] = val
        elif tag == "title" and not meta["title"]:
            meta["title"] = val
        elif tag == "version" and not meta["version"]:
            meta["version"] = val
        elif tag == "category" and not meta["rawCategory"]:
            meta["rawCategory"] = val
            meta["category"] = normalize_category(val)
        elif tag in ("group", "section") and not meta["group"]:
            meta["group"] = val
        elif tag == "tab" and not meta["tab"]:
            meta["tab"] = val
        elif tag == "icon" and not meta["icon"]:
            meta["icon"] = val
        elif tag == "order" and meta["order"] is None:
            if re.match(r"^-?\d+$", val):
                meta["order"] = int(val)
            else:
                warnings.append(f"Invalid @order value: {val!r}")
        elif tag == "game" and not meta["game"]:
            meta["game"] = val
        elif tag in ("placeid", "placeids", "ids"):
            meta["placeIds"] = sorted(set(meta["placeIds"] + parse_int_list(val)))
        elif tag in ("gameid", "gameids"):
            meta["gameIds"] = sorted(set(meta["gameIds"] + parse_int_list(val)))
        elif tag == "author" and not meta["author"]:
            meta["author"] = val
        elif tag in ("description", "desc") and not meta["description"]:
            meta["description"] = val
        elif tag == "type" and not meta["rawType"]:
            meta["rawType"] = val.lower()
            meta["type"] = val.lower()
        elif tag == "entry" and meta["entry"] is None:
            low = val.lower()
            if low in ("true", "1", "yes"):
                meta["entry"] = True
            elif low in ("false", "0", "no"):
                meta["entry"] = False
            else:
                warnings.append(f"Invalid @entry boolean: {val!r}")
        elif tag in ("dependencies", "deps"):
            meta["dependencies"].extend(parse_csv_list(val))
        elif tag in ("permissions", "perms"):
            meta["permissions"].extend(parse_csv_list(val))
        elif tag == "enabled" and meta["enabled"] is None:
            low = val.lower()
            if low in ("true", "1", "yes"):
                meta["enabled"] = True
            elif low in ("false", "0", "no"):
                meta["enabled"] = False
            else:
                warnings.append(f"Invalid @enabled boolean: {val!r}")
        elif tag == "tags":
            meta["tags"].extend(parse_csv_list(val))

    body = text
    m_block = SUPF_BLOCK_RE.match(text)
    if m_block:
        block_content = m_block.group(2)
        tag_lines = [HEADER_TAG_RE.match(ln) for ln in block_content.splitlines()]
        matched_tags = [m for m in tag_lines if m is not None]
        if matched_tags:
            meta["hasSupfBlock"] = True
            for m in matched_tags:
                apply_tag(m.group(1), m.group(2))
            body = text[m_block.end():].lstrip("\n")

    # Scan leading lines for legacy/SUPF single-line headers
    lines = body.splitlines()
    for ln in lines[:25]:
        if LINE_HEADER_RE.match(ln):
            m_tag = HEADER_TAG_RE.match(ln)
            if m_tag:
                apply_tag(m_tag.group(1), m_tag.group(2))

    # Strip leading blank lines, @tag header lines, and `#` comment lines
    idx = 0
    while idx < len(lines):
        stripped = lines[idx].strip()
        if stripped == "" or LINE_HEADER_RE.match(lines[idx]) or stripped.startswith("#"):
            idx += 1
        else:
            break
    stripped_body = "\n".join(lines[idx:]).strip()

    meta["dependencies"] = list(dict.fromkeys(meta["dependencies"]))
    meta["permissions"] = list(dict.fromkeys(meta["permissions"]))
    meta["tags"] = list(dict.fromkeys(meta["tags"]))
    return meta, stripped_body, warnings


def extract_single_url(raw_or_body: str) -> str | None:
    _, body, _ = parse_metadata(raw_or_body)
    if not body:
        return None
    if "\n" not in body and re.match(r"^https?://\S+$", body):
        return body
    non_comment = []
    for line in body.splitlines():
        t = line.strip()
        if not t or t.startswith("--") or t.startswith("#") or t.startswith("//"):
            continue
        non_comment.append(t)
    if len(non_comment) == 1 and re.match(r"^https?://\S+$", non_comment[0]):
        return non_comment[0]
    return None


def looks_like_module_contract(body: str) -> bool:
    stripped = re.sub(r"--\[\[.*?\]\]", "", body, flags=re.DOTALL)
    stripped = re.sub(r"--[^\n]*", "", stripped)
    if re.search(r"\breturn\s+function\s*\(", stripped):
        return True
    if re.search(r"\breturn\s*\{", stripped):
        return any(
            re.search(pat, stripped)
            for pat in (r"\bElements\s*=", r"\bName\s*=", r"\bTab\s*=", r"\bInit\s*=")
        )
    if re.search(r"\breturn\s+[A-Za-z_][A-Za-z0-9_]*\s*$", stripped):
        return re.search(r"\bElements\s*=", stripped) is not None
    return False


def extract_lua_table_fields(body: str) -> dict[str, Any]:
    """Static inspection of standard Lua module return table fields."""
    stripped = re.sub(r"--\[\[.*?\]\]", "", body, flags=re.DOTALL)
    stripped = re.sub(r"--[^\n]*", "", stripped)
    out: dict[str, Any] = {
        "name": None,
        "version": None,
        "category": None,
        "tab": None,
        "section": None,
        "icon": None,
        "order": None,
        "enabled": None,
        "placeIds": [],
        "gameIds": [],
        "dependencies": [],
        "permissions": [],
        "uiSchema": [],
    }

    def first_str(key: str) -> str | None:
        m = re.search(rf"""\b{key}\s*=\s*(['"])([^'"]+)\1""", stripped)
        return m.group(2).strip() if m else None

    out["name"] = first_str("Name")
    out["version"] = first_str("Version")
    out["category"] = first_str("Category")
    out["tab"] = first_str("Tab")
    out["section"] = first_str("Section")
    out["icon"] = first_str("TabIcon")

    m_order = re.search(r"\bOrder\s*=\s*(-?\d+)", stripped)
    if m_order:
        out["order"] = int(m_order.group(1))

    m_enabled = re.search(r"\bEnabled\s*=\s*(true|false)\b", stripped)
    if m_enabled:
        out["enabled"] = m_enabled.group(1) == "true"

    for field_name, target_key in (("PlaceIds", "placeIds"), ("GameIds", "gameIds")):
        m_ids = re.search(rf"\b{field_name}\s*=\s*\{{([^}}]*)\}}", stripped)
        if m_ids:
            out[target_key] = parse_int_list(m_ids.group(1))

    m_deps = re.search(r"\bDependencies\s*=\s*\{([^}]*)\}", stripped, flags=re.DOTALL)
    if m_deps:
        out["dependencies"] = [m.group(2) for m in re.finditer(r"""(['"])([^'"]+)\1""", m_deps.group(1))]

    m_perms = re.search(r"\bPermissions\s*=\s*\{([^}]*)\}", stripped, flags=re.DOTALL)
    if m_perms:
        out["permissions"] = [m.group(2) for m in re.finditer(r"""(['"])([^'"]+)\1""", m_perms.group(1))]

    for m_req in re.finditer(r"""\bRequires\s*=\s*(['"])([^'"]+)\1""", stripped):
        req = m_req.group(2).strip()
        if req and req not in out["permissions"]:
            out["permissions"].append(req)

    # Extract lightweight UI schema from Elements = { ... }
    m_el = re.search(r"\bElements\s*=\s*\{", stripped)
    if m_el:
        el_slice = stripped[m_el.end():]
        for m_ctrl in re.finditer(
            r"""\{[^{}]*?\bTitle\s*=\s*(['"])([^'"]+)\1[^{}]*?\}""",
            el_slice,
            flags=re.DOTALL,
        ):
            block = m_ctrl.group(0)
            m_type = re.search(r"""\bType\s*=\s*(['"])([^'"]+)\1""", block)
            m_id = re.search(r"""\bId\s*=\s*(['"])([^'"]+)\1""", block)
            out["uiSchema"].append(
                {
                    "title": m_ctrl.group(2),
                    "type": m_type.group(2) if m_type else "Auto",
                    "id": m_id.group(2) if m_id else slugify(m_ctrl.group(2)),
                }
            )

    return out


def parse_quick_list(raw: str, default_group: str = "Utility") -> list[dict[str, Any]]:
    current_group = default_group
    section_ids: list[int] = []
    items: list[dict[str, Any]] = []

    for line_no, raw_line in enumerate(normalize_lf(raw).splitlines(), 1):
        line = raw_line.strip()
        if not line or line.startswith("#") or line.startswith("--") or line.startswith("//"):
            continue

        m_sec = re.match(r"^\[(.+)\]$", line)
        if m_sec:
            header = m_sec.group(1).strip()
            if "|" in header:
                sec_name, id_part = header.split("|", 1)
                current_group = sec_name.strip() or default_group
                section_ids = parse_int_list(id_part)
            else:
                current_group = header or default_group
                section_ids = []
            continue

        title = None
        rhs = line
        if "=" in line:
            lhs, possible_rhs = line.split("=", 1)
            if not re.match(r"^(?:https?://|loadstring\s*\(|local\s+)", lhs.strip(), re.IGNORECASE):
                title = lhs.strip()
                rhs = possible_rhs.strip()

        entry_ids = list(section_ids)
        m_id_suffix = re.match(r"^(.*?)\s*\|\s*([\d,\s]+)$", rhs)
        if m_id_suffix:
            rhs = m_id_suffix.group(1).strip()
            entry_ids = sorted(set(entry_ids + parse_int_list(m_id_suffix.group(2))))

        if not rhs:
            continue

        is_url = bool(re.match(r"^https?://\S+$", rhs))
        if not title:
            if is_url:
                title = derive_title_from_url(rhs)
            else:
                m_q = QUOTED_URL_RE.search(rhs)
                title = derive_title_from_url(m_q.group(2)) if m_q else f"Script {len(items) + 1}"

        pinned = bool(PINNED_GH_RAW_RE.match(rhs)) if is_url else is_urls_pinned(rhs)
        items.append(
            {
                "line": line_no,
                "title": title,
                "group": current_group,
                "ids": entry_ids,
                "is_url": is_url,
                "payload": rhs,
                "pinned": pinned,
            }
        )

    return items


def is_urls_pinned(raw_body: str) -> bool:
    single = extract_single_url(raw_body)
    if single:
        return bool(PINNED_GH_RAW_RE.match(single))
    urls = [m.group(2) for m in QUOTED_URL_RE.finditer(raw_body)]
    if not urls:
        return True
    return all(PINNED_GH_RAW_RE.match(u) for u in urls)


def detect_suspicious_patterns(raw_body: str, plugin_type: str, pinned: bool) -> list[str]:
    flags: list[str] = []
    if plugin_type in ("external_url", "loadstring", "external_text") and not pinned:
        flags.append("unpinned_external_url")
    for label, pattern in SUSPICIOUS_PATTERNS:
        if pattern.search(raw_body):
            flags.append(label)
    return sorted(set(flags))


def infer_category(
    meta: dict[str, Any],
    lua_fields: dict[str, Any],
    bucket: str,
    rel_path: str,
    name: str,
    body: str,
) -> tuple[str, float, list[str]]:
    evidence: list[str] = []

    if meta.get("category"):
        evidence.append(f"metadata:@category={meta['category']}")
        return meta["category"], 1.0, evidence

    if lua_fields.get("category"):
        norm = normalize_category(lua_fields["category"])
        if norm:
            evidence.append(f"lua:Category={norm}")
            return norm, 0.95, evidence

    for field_src, val in (("metadata:@group", meta.get("group")), ("lua:Tab", lua_fields.get("tab"))):
        norm = normalize_category(val)
        if norm:
            evidence.append(f"{field_src}={val}")
            return norm, 0.9, evidence

    haystack = f"{rel_path} {name} {meta.get('group') or ''} {lua_fields.get('tab') or ''}".lower()
    best_cat = None
    best_hits: list[str] = []
    for cat, keywords in CATEGORY_RULES:
        hits = [kw for kw in keywords if kw in haystack]
        if len(hits) > len(best_hits):
            best_cat = cat
            best_hits = hits

    if best_cat and best_hits:
        for h in best_hits[:3]:
            evidence.append(f"keyword:{h}")
        return best_cat, min(0.85, 0.65 + 0.1 * len(best_hits)), evidence

    # Lightweight body check for movement/lighting/farm APIs
    body_low = body.lower()
    if "walkspeed" in body_low or "cancollide" in body_low:
        evidence.append("code:humanoid_or_collision")
        return "Movement", 0.75, evidence
    if "lighting" in body_low and ("clocktime" in body_low or "fogend" in body_low):
        evidence.append("code:lighting_api")
        return "Interface", 0.75, evidence

    if bucket == "universal":
        evidence.append("folder:features/universal")
        return "Universal", 0.6, evidence
    if bucket == "external":
        evidence.append("folder:features/external")
        return "Utility", 0.55, evidence

    evidence.append("fallback:Other")
    return "Other", 0.4, evidence


def classify_plugin_type(
    rel_path: str,
    bucket: str,
    ext: str,
    meta: dict[str, Any],
    body: str,
    single_url: str | None,
) -> tuple[str, str]:
    explicit = meta.get("type")
    if explicit in PLUGIN_TYPES:
        return explicit, f"metadata:@type={explicit}"
    if ext == ".list":
        return "quick_list", "ext:.list"
    if single_url:
        return "external_url", "body:single_url"
    if looks_like_module_contract(body):
        if bucket == "games":
            return "game", "contract+folder:games"
        if bucket == "universal":
            return "universal", "contract+folder:universal"
        return "module", "contract:return_table_or_fn"
    if re.search(r"loadstring\s*\(", body, re.IGNORECASE):
        return "loadstring", "body:loadstring"
    if ext == ".txt":
        return "external_text", "ext:.txt"
    return "raw_lua", "body:raw_lua"


def resolve_game_label(meta_game: str | None, place_ids: list[int], game_ids: list[int]) -> str:
    if meta_game:
        return meta_game
    for pid in place_ids + game_ids:
        if pid in KNOWN_GAMES:
            return KNOWN_GAMES[pid]
    if place_ids or game_ids:
        first_id = (place_ids or game_ids)[0]
        return f"Experience {first_id}"
    return "Universal"


def analyze_plugin_file(
    rel_path: str,
    bucket: str,
    raw_text: str,
    folder_group: str | None = None,
    folder_ids: list[int] | None = None,
    updated_at: str = "",
) -> dict[str, Any]:
    """Perform full deterministic static analysis on a plugin file."""
    path_obj = Path(rel_path)
    ext = path_obj.suffix.lower()
    meta, clean_body, meta_warnings = parse_metadata(raw_text)
    single_url = extract_single_url(raw_text) if ext != ".list" else None
    lua_fields = extract_lua_table_fields(clean_body) if ext in (".lua", ".luau") else {}

    plugin_type, type_evidence = classify_plugin_type(rel_path, bucket, ext, meta, clean_body, single_url)

    name = meta.get("name") or meta.get("title") or lua_fields.get("name") or prettify_name(path_obj.stem)
    version = meta.get("version") or lua_fields.get("version") or "1.0.0"
    author = meta.get("author") or "Sofwan.GG"
    description = meta.get("description") or ""
    group = meta.get("group") or lua_fields.get("section") or folder_group or ("Utility" if bucket == "external" else name)
    tab = meta.get("tab") or lua_fields.get("tab") or ("Addons" if bucket == "external" else "")
    icon = meta.get("icon") or lua_fields.get("icon") or ""
    order = meta.get("order") if meta.get("order") is not None else (lua_fields.get("order") if lua_fields.get("order") is not None else 50)

    enabled = True
    if meta.get("enabled") is not None:
        enabled = bool(meta["enabled"])
    elif lua_fields.get("enabled") is not None:
        enabled = bool(lua_fields["enabled"])

    place_ids = sorted(set((folder_ids or []) + meta.get("placeIds", []) + lua_fields.get("placeIds", [])))
    game_ids = sorted(set(meta.get("gameIds", []) + lua_fields.get("gameIds", [])))
    game_label = resolve_game_label(meta.get("game"), place_ids, game_ids)

    category, confidence, cat_evidence = infer_category(meta, lua_fields, bucket, rel_path, name, clean_body)
    evidence = [type_evidence] + cat_evidence

    # Dependencies
    deps: list[str] = []
    deps.extend(meta.get("dependencies", []))
    deps.extend(lua_fields.get("dependencies", []))
    if plugin_type in ("module", "universal", "game") and "Core.UI" not in deps:
        deps.insert(0, "Core.UI")
    deps = list(dict.fromkeys(deps))

    # Permissions
    perms: list[str] = []
    perms.extend(meta.get("permissions", []))
    perms.extend(lua_fields.get("permissions", []))
    if plugin_type in ("external_url", "loadstring", "external_text", "quick_list"):
        if "external_exec" not in perms:
            perms.append("external_exec")
        if (single_url or "httpget" in clean_body.lower()) and "http" not in perms:
            perms.append("http")
    perms = list(dict.fromkeys(perms))

    # Pinning check
    if ext == ".list":
        list_items = parse_quick_list(raw_text, default_group=group or "Utility")
        pinned = all(item["pinned"] for item in list_items) if list_items else True
    else:
        pinned = is_urls_pinned(raw_text)

    suspicious = detect_suspicious_patterns(clean_body, plugin_type, pinned)
    sha256_hex = compute_sha256_text(raw_text)
    blob_sha = compute_git_blob_sha(raw_text)

    # Deterministic stable plugin ID derived from path
    rel_no_ext = re.sub(r"\.(?:lua|luau|txt|list)$", "", rel_path, flags=re.IGNORECASE)
    if rel_no_ext.startswith("features/"):
        rel_no_ext = rel_no_ext[len("features/"):]
    id_parts = [slugify(seg) for seg in rel_no_ext.split("/") if seg]
    plugin_id = ".".join(id_parts)

    tags = sorted(
        set(
            meta.get("tags", [])
            + [category.lower(), plugin_type, bucket]
            + ([slugify(game_label)] if game_label != "Universal" else [])
        )
    )

    entry_flag = meta.get("entry") if meta.get("entry") is not None else True

    auto_ui = None
    if plugin_type == "raw_lua" and clean_body:
        auto_ui = analyze_script_logic(clean_body)

    record: dict[str, Any] = {
        "id": plugin_id,
        "name": name,
        "description": description,
        "category": category,
        "version": version,
        "author": author,
        "source": rel_path,
        "path": rel_path,
        "sourceBucket": bucket,
        "type": plugin_type,
        "game": game_label,
        "placeIds": place_ids,
        "gameIds": game_ids,
        "dependencies": deps,
        "permissions": perms,
        "entry": entry_flag,
        "sha256": sha256_hex,
        "blobSha": blob_sha,
        "enabled": enabled,
        "pinned": pinned,
        "validationStatus": "validated",
        "validationErrors": [],
        "confidence": round(confidence, 2),
        "evidence": evidence,
        "suspiciousPatterns": suspicious,
        "tags": tags,
        "tab": tab,
        "section": group,
        "icon": icon,
        "order": int(order),
        "uiSchema": lua_fields.get("uiSchema", []),
        "autoUi": auto_ui,
        "updatedAt": updated_at,
        "_metaWarnings": meta_warnings,
        "_rawCategory": meta.get("rawCategory"),
        "_rawType": meta.get("rawType"),
        "_cleanBodyEmpty": len(clean_body) == 0 and ext != ".list",
        "_singleUrl": single_url,
    }
    return record
