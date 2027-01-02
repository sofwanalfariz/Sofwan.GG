#!/usr/bin/env python3
"""
Registry generator and Zero-Leak production bundle builder for Sofwan.GG 2.0.
Orchestrates scanner -> analyzer -> validator -> registry/*.json -> manifest.json -> dist/Sofwan.gg.lua.
"""

from __future__ import annotations

import argparse
import json
import os
import re
import shutil
import sys
from pathlib import Path
from typing import Any

TOOLS_DIR = Path(__file__).resolve().parent
if str(TOOLS_DIR) not in sys.path:
    sys.path.insert(0, str(TOOLS_DIR))

from analyzer import (  # noqa: E402
    CATEGORIES,
    QUOTED_URL_RE,
    extract_single_url,
    parse_metadata,
    parse_quick_list,
    slugify,
)
from scanner import CORE_FILES, scan_repository  # noqa: E402
from validator import (  # noqa: E402
    BUILTIN_CORE_VERSIONS,
    match_long_bracket,
    validate_against_schema,
    validate_scan,
)

ROOT = TOOLS_DIR.parent
FEATURES_DIR = ROOT / "features"
REGISTRY_DIR = ROOT / "registry"
DIST_DIR = ROOT / "dist"

SCHEMA_VERSION = "2.1.0"
DEFAULT_ECOSYSTEM_VERSION = "2.1.0"
DEFAULT_DIST_UPDATE_URL = "https://raw.githubusercontent.com/sofwanalfariz/Sofwan.GG/main/dist/Sofwan.gg.lua"

FORBIDDEN_DIST_PATTERNS = [
    (re.compile(r"https?://", re.IGNORECASE), "plaintext URL"),
    (re.compile(r"sofwanalfariz", re.IGNORECASE), "repository owner username"),
    (re.compile(r"raw\.githubusercontent\.com", re.IGNORECASE), "raw hosting endpoint"),
    (re.compile(r"github\.com", re.IGNORECASE), "hosting domain"),
    (re.compile(r"\bgithub\b", re.IGNORECASE), "hosting platform name"),
    (re.compile(r"\bwindui\b", re.IGNORECASE), "third-party UI library name"),
    (re.compile(r"\bfootagesus\b", re.IGNORECASE), "third-party UI author"),
    (re.compile(r"\bmanifest\b", re.IGNORECASE), "internal term 'manifest'"),
    (re.compile(r"\binbox\b", re.IGNORECASE), "internal term 'inbox'"),
    (re.compile(r"\bagents?\b", re.IGNORECASE), "internal term 'AGENTS'"),
    (re.compile(r"\bAGENTS\.md\b", re.IGNORECASE), "internal doc AGENTS.md"),
    (re.compile(r"\bREADME\.md\b", re.IGNORECASE), "internal doc README.md"),
    (re.compile(r"\bAI\b"), "planning term 'AI'"),
    (re.compile(r"lura\.ph", re.IGNORECASE), "obfuscator reference"),
]

SECRET_PATTERNS = [
    (re.compile(r"\bgh[pousr]_[A-Za-z0-9_]{20,}\b"), "GitHub token"),
    (re.compile(r"\bgithub_pat_[A-Za-z0-9_]{20,}\b"), "GitHub fine-grained token"),
    (re.compile(r"\bAKIA[0-9A-Z]{16}\b"), "AWS key"),
]

URL_DECODER_SNIPPET = (
    "local function _d(t) local c={} for i=1,#t do c[i]=string.char(t[i]) end "
    "return table.concat(c) end"
)

RESILIENT_FETCH_SNIPPET = (
    "local function _fetch(u) "
    "local ok,r=pcall(function() return game:HttpGet(u,true) end) "
    "if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end "
    "ok,r=pcall(function() return game:HttpGet(u) end) "
    "if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end "
    "ok,r=pcall(function() return game:HttpGetAsync(u) end) "
    "if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end "
    "error('fetch failed') end"
)


def strip_luau_comments(src: str) -> str:
    """Remove all Luau line and block comments while preserving string literals."""
    out: list[str] = []
    i = 0
    n = len(src)
    while i < n:
        ch = src[i]
        if ch == "-" and i + 1 < n and src[i + 1] == "-":
            eq_count = match_long_bracket(src, i + 2)
            if eq_count is not None:
                close_seq = "]" + ("=" * eq_count) + "]"
                end = src.find(close_seq, i + 4 + eq_count)
                if end == -1:
                    break
                segment = src[i : end + len(close_seq)]
                if "\n" in segment:
                    out.append("\n")
                i = end + len(close_seq)
            else:
                end = src.find("\n", i + 2)
                if end == -1:
                    break
                i = end
            continue
        if ch in ('"', "'"):
            q = ch
            start = i
            i += 1
            while i < n:
                if src[i] == "\\":
                    i += 2
                    continue
                if src[i] == q:
                    i += 1
                    break
                i += 1
            out.append(src[start:i])
            continue
        eq_count = match_long_bracket(src, i)
        if eq_count is not None:
            close_seq = "]" + ("=" * eq_count) + "]"
            end = src.find(close_seq, i + 2 + eq_count)
            if end == -1:
                out.append(src[i:])
                break
            out.append(src[i : end + len(close_seq)])
            i = end + len(close_seq)
            continue
        out.append(ch)
        i += 1

    cleaned_lines: list[str] = []
    prev_blank = False
    for line in "".join(out).splitlines():
        stripped = line.rstrip()
        if stripped == "":
            if not prev_blank and cleaned_lines:
                cleaned_lines.append("")
            prev_blank = True
        else:
            cleaned_lines.append(stripped)
            prev_blank = False
    return "\n".join(cleaned_lines).strip()


def encode_luau_long_string(text: str) -> str:
    eq = 1
    while True:
        close_seq = "]" + ("=" * eq) + "]"
        open_seq = "[" + ("=" * eq) + "["
        if close_seq not in text and open_seq not in text:
            return f"{open_seq}\n{text}\n{close_seq}"
        eq += 1


def encode_bytes_array(text: str) -> str:
    return "{ " + ", ".join(str(ord(c)) for c in text) + " }"


def encode_bytes_expr(text: str) -> str:
    return f"_d({encode_bytes_array(text)})"


def encode_url_loader(url: str) -> str:
    return (
        f"{URL_DECODER_SNIPPET}\n"
        f"{RESILIENT_FETCH_SNIPPET}\n"
        f"local _fn, _err = loadstring(_fetch({encode_bytes_expr(url)}))\n"
        f"if not _fn then error(_err) end\n"
        f"return _fn()"
    )


def encode_external_urls(src: str) -> str:
    replaced = False

    def repl(match: re.Match[str]) -> str:
        nonlocal replaced
        replaced = True
        return encode_bytes_expr(match.group(2))

    encoded = QUOTED_URL_RE.sub(repl, src)
    if replaced:
        return f"{URL_DECODER_SNIPPET}\n{encoded}"
    return encoded


def luau_quote(s: str) -> str:
    escaped = str(s).replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n")
    return f'"{escaped}"'


def compile_quick_list_to_luau(raw: str, default_group: str = "Utility") -> str:
    items = parse_quick_list(raw, default_group=default_group)
    if not items:
        return "return { __sofwan_quick_list = true, items = {} }"

    lines = [
        URL_DECODER_SNIPPET,
        RESILIENT_FETCH_SNIPPET,
        "return {",
        "    __sofwan_quick_list = true,",
        "    items = {",
    ]
    for item in items:
        parts = [
            f'title = {luau_quote(item["title"])}',
            f'group = {luau_quote(item["group"])}',
            f'pinned = {"true" if item["pinned"] else "false"}',
        ]
        if item["ids"]:
            ids_str = ", ".join(str(x) for x in item["ids"])
            parts.append(f"ids = {{ {ids_str} }}")

        if item["is_url"]:
            run_body = (
                f"function() local fn, err = loadstring(_fetch({encode_bytes_expr(item['payload'])})) "
                f"if not fn then error(err) end return fn() end"
            )
        else:
            encoded_payload = encode_external_urls(strip_luau_comments(item["payload"]))
            if encoded_payload.startswith(URL_DECODER_SNIPPET + "\n"):
                encoded_payload = encoded_payload[len(URL_DECODER_SNIPPET) + 1 :]
            run_body = f"function()\n{encoded_payload}\nend"

        parts.append(f"run = {run_body}")
        lines.append("        { " + ", ".join(parts) + " },")

    lines.append("    },")
    lines.append("}")
    return "\n".join(lines)


def verify_no_secrets(text: str, label: str) -> None:
    for pattern, desc in SECRET_PATTERNS:
        if pattern.search(text):
            raise RuntimeError(f"Secret leak detected in {label}: {desc}")


def verify_zero_leak(bundle_text: str) -> None:
    verify_no_secrets(bundle_text, "dist/Sofwan.gg.lua")
    violations: list[str] = []
    for pattern, label in FORBIDDEN_DIST_PATTERNS:
        for match in pattern.finditer(bundle_text):
            line_no = bundle_text[: match.start()].count("\n") + 1
            violations.append(f"Line {line_no}: forbidden {label} ({match.group(0)!r})")
    if violations:
        raise RuntimeError(
            "Zero-Leak audit failed on production bundle:\n" + "\n".join(violations[:15])
        )


def make_legacy_bucket_entry(plugin: dict[str, Any]) -> dict[str, Any]:
    path_obj = Path(plugin["path"])
    entry: dict[str, Any] = {
        "id": plugin["id"],
        "path": plugin["path"],
        "name": path_obj.stem,
        "title": plugin["name"],
        "version": plugin["version"],
        "category": plugin["category"],
        "type": plugin["type"],
        "sha256": plugin["sha256"],
        "validationStatus": plugin["validationStatus"],
    }
    if plugin.get("section"):
        entry["group"] = plugin["section"]
    combined_ids = sorted(set(plugin.get("placeIds", []) + plugin.get("gameIds", [])))
    if combined_ids:
        entry["ids"] = combined_ids
    if plugin.get("dependencies"):
        entry["dependencies"] = plugin["dependencies"]
    if plugin.get("permissions"):
        entry["permissions"] = plugin["permissions"]
    if plugin.get("sourceBucket") == "external":
        entry["pinned"] = bool(plugin.get("pinned", True))
    return entry


def build_registries(
    root: Path,
    scan_result: dict[str, Any],
    val_result: dict[str, Any],
    run_number: str,
    full_sha: str,
    channel: str = "stable",
    ecosystem_version: str = DEFAULT_ECOSYSTEM_VERSION,
) -> dict[str, dict[str, Any]]:
    short_sha = full_sha[:7]
    updated_at = scan_result["updatedAt"]
    validated = val_result["validated"]
    quarantined = val_result["quarantined"]
    dep_report = val_result["dependencies"]

    # Sort validated plugins in deterministic topological dependency order where possible
    order_index = {pid: idx for idx, pid in enumerate(dep_report.get("order", []))}
    validated_sorted = sorted(
        validated,
        key=lambda p: (order_index.get(p["id"], 99999), p["sourceBucket"], p["path"]),
    )

    universal_entries = [make_legacy_bucket_entry(p) for p in validated_sorted if p["sourceBucket"] == "universal"]
    games_entries = [make_legacy_bucket_entry(p) for p in validated_sorted if p["sourceBucket"] == "games"]
    external_entries = [make_legacy_bucket_entry(p) for p in validated_sorted if p["sourceBucket"] == "external"]

    manifest_doc: dict[str, Any] = {
        "schemaVersion": SCHEMA_VERSION,
        "version": ecosystem_version,
        "build_id": f"{run_number}-{short_sha}",
        "commit": full_sha,
        "channel": channel,
        "updatedAt": updated_at,
        "updated_at": updated_at,
        "core": scan_result["core"],
        "plugins": validated_sorted,
        "quarantined": quarantined,
        "universal": universal_entries,
        "games": games_entries,
        "external": external_entries,
        "blobs": dict(sorted(scan_result["blobs"].items())),
    }

    # Validate manifest against schemas/registry.schema.json
    reg_schema_path = root / "schemas" / "registry.schema.json"
    if reg_schema_path.exists():
        reg_schema = json.loads(reg_schema_path.read_text(encoding="utf-8"))
        schema_errs = validate_against_schema(manifest_doc, reg_schema, path="registry/manifest.json")
        if schema_errs:
            raise RuntimeError("Registry manifest schema validation failed:\n" + "\n".join(schema_errs[:15]))

    # 2) registry/catalog.json — marketplace-ready catalog
    catalog_items = []
    for p in validated_sorted:
        catalog_items.append(
            {
                "id": p["id"],
                "name": p["name"],
                "description": p["description"],
                "category": p["category"],
                "version": p["version"],
                "author": p.get("author", "Sofwan.GG"),
                "type": p["type"],
                "source": p["source"],
                "sourceBucket": p["sourceBucket"],
                "game": p["game"],
                "placeIds": p["placeIds"],
                "gameIds": p["gameIds"],
                "compatibility": "Universal" if not (p["placeIds"] or p["gameIds"]) else p["game"],
                "dependencies": p["dependencies"],
                "permissions": p.get("permissions", []),
                "tags": p.get("tags", []),
                "enabled": p["enabled"],
                "pinned": p.get("pinned", True),
                "validationStatus": p["validationStatus"],
                "confidence": p.get("confidence", 1.0),
                "evidence": p.get("evidence", []),
                "suspiciousPatterns": p.get("suspiciousPatterns", []),
                "uiSchema": p.get("uiSchema", []),
                "autoUi": p.get("autoUi"),
                "sha256": p["sha256"],
                "updatedAt": p["updatedAt"],
            }
        )

    catalog_doc = {
        "schemaVersion": SCHEMA_VERSION,
        "version": ecosystem_version,
        "build_id": manifest_doc["build_id"],
        "updatedAt": updated_at,
        "totalPlugins": len(catalog_items),
        "quarantinedCount": len(quarantined),
        "items": catalog_items,
    }

    # 3) registry/categories.json
    cat_buckets: dict[str, list[str]] = {c: [] for c in CATEGORIES}
    for p in validated_sorted:
        cat_buckets.setdefault(p["category"], []).append(p["id"])
    categories_doc = {
        "schemaVersion": SCHEMA_VERSION,
        "updatedAt": updated_at,
        "categories": [
            {"name": cat, "count": len(ids), "plugins": sorted(ids)}
            for cat, ids in cat_buckets.items()
        ],
    }

    # 4) registry/games.json
    place_map: dict[str, dict[str, Any]] = {}
    game_map: dict[str, dict[str, Any]] = {}
    universal_ids: list[str] = []
    for p in validated_sorted:
        if not p["placeIds"] and not p["gameIds"]:
            universal_ids.append(p["id"])
        for pid in p["placeIds"]:
            key = str(pid)
            rec = place_map.setdefault(key, {"placeId": pid, "game": p["game"], "plugins": []})
            if p["id"] not in rec["plugins"]:
                rec["plugins"].append(p["id"])
        for gid in p["gameIds"]:
            key = str(gid)
            rec = game_map.setdefault(key, {"gameId": gid, "game": p["game"], "plugins": []})
            if p["id"] not in rec["plugins"]:
                rec["plugins"].append(p["id"])

    games_doc = {
        "schemaVersion": SCHEMA_VERSION,
        "updatedAt": updated_at,
        "universalPlugins": sorted(universal_ids),
        "placeIds": dict(sorted(place_map.items(), key=lambda kv: int(kv[0]))),
        "gameIds": dict(sorted(game_map.items(), key=lambda kv: int(kv[0]))),
    }

    # 5) registry/dependencies.json
    dependencies_doc = {
        "schemaVersion": SCHEMA_VERSION,
        "updatedAt": updated_at,
        "coreProviders": dict(sorted(BUILTIN_CORE_VERSIONS.items())),
        "pluginDependencies": {
            p["id"]: p.get("dependencies", []) for p in validated_sorted
        },
        "resolvedOrder": [pid for pid in dep_report.get("order", []) if pid in {p["id"] for p in validated_sorted}],
        "cycles": dep_report.get("cycles", []),
        "errors": dep_report.get("errors", {}),
    }

    # 6) registry/changelog.json (incremental append-only history, capped at 100)
    changelog_path = root / "registry" / "changelog.json"
    existing_entries: list[dict[str, Any]] = []
    if changelog_path.exists():
        try:
            prev_cl = json.loads(changelog_path.read_text(encoding="utf-8"))
            if isinstance(prev_cl, dict) and isinstance(prev_cl.get("entries"), list):
                existing_entries = prev_cl["entries"]
        except (OSError, json.JSONDecodeError):
            existing_entries = []

    delta = scan_result["delta"]
    has_changes = any(delta.get(k) for k in ("added", "modified", "deleted", "renamed"))
    new_entries = list(existing_entries)
    if has_changes or not new_entries:
        entry_rec = {
            "build_id": manifest_doc["build_id"],
            "version": ecosystem_version,
            "commit": full_sha,
            "updatedAt": updated_at,
            "added": delta.get("added", []),
            "modified": delta.get("modified", []),
            "deleted": delta.get("deleted", []),
            "renamed": delta.get("renamed", []),
            "quarantined": [{"id": q["id"], "errors": q.get("validationErrors", [])} for q in quarantined],
        }
        # Avoid duplicate consecutive entry for same build_id
        if new_entries and new_entries[0].get("build_id") == entry_rec["build_id"]:
            new_entries[0] = entry_rec
        else:
            new_entries.insert(0, entry_rec)
        new_entries = new_entries[:100]

    changelog_doc = {
        "schemaVersion": SCHEMA_VERSION,
        "updatedAt": updated_at,
        "latestBuild": manifest_doc["build_id"],
        "entries": new_entries,
    }

    return {
        "registry/manifest.json": manifest_doc,
        "registry/catalog.json": catalog_doc,
        "registry/categories.json": categories_doc,
        "registry/games.json": games_doc,
        "registry/dependencies.json": dependencies_doc,
        "registry/changelog.json": changelog_doc,
    }


def prepare_module_source(root: Path, rel_path: str, entry_group: str = "Utility") -> str:
    file_path = root / rel_path
    raw = file_path.read_text(encoding="utf-8")

    if file_path.suffix.lower() == ".list":
        return compile_quick_list_to_luau(raw, default_group=entry_group or "Utility")

    single_url = extract_single_url(raw)
    if single_url:
        return encode_url_loader(single_url)

    if rel_path.startswith("features/external/") or file_path.suffix.lower() == ".txt":
        _, body, _ = parse_metadata(raw)
        return encode_external_urls(strip_luau_comments(body))

    return encode_external_urls(strip_luau_comments(raw))


def format_luau_string_list(items: list[str]) -> str:
    return "{ " + ", ".join(luau_quote(x) for x in items) + " }"


def format_luau_int_list(items: list[int]) -> str:
    return "{ " + ", ".join(str(int(x)) for x in items) + " }"


def format_luau_plugin_entry(item: dict[str, Any]) -> str:
    parts = [
        f'id = {luau_quote(item["id"])}',
        f'path = {luau_quote(item["path"])}',
        f'name = {luau_quote(item["name"])}',
        f'title = {luau_quote(item.get("title", item["name"]))}',
        f'version = {luau_quote(item.get("version", "1.0.0"))}',
        f'category = {luau_quote(item.get("category", "Utility"))}',
        f'type = {luau_quote(item.get("type", "module"))}',
        f'sha256 = {luau_quote(item.get("sha256", ""))}',
        f'validationStatus = {luau_quote(item.get("validationStatus", "published"))}',
    ]
    if item.get("group"):
        parts.append(f'group = {luau_quote(item["group"])}')
    if item.get("ids"):
        parts.append(f'ids = {format_luau_int_list(item["ids"])}')
    if item.get("dependencies"):
        parts.append(f'dependencies = {format_luau_string_list(item["dependencies"])}')
    if item.get("permissions"):
        parts.append(f'permissions = {format_luau_string_list(item["permissions"])}')
    if "pinned" in item:
        parts.append(f'pinned = {"true" if item["pinned"] else "false"}')
    return "        { " + ", ".join(parts) + " },"


def format_luau_catalog_entry(p: dict[str, Any]) -> str:
    parts = [
        f'id = {luau_quote(p["id"])}',
        f'name = {luau_quote(p["name"])}',
        f'description = {luau_quote(p.get("description", ""))}',
        f'category = {luau_quote(p.get("category", "Utility"))}',
        f'version = {luau_quote(p.get("version", "1.0.0"))}',
        f'author = {luau_quote(p.get("author", "Sofwan.GG"))}',
        f'type = {luau_quote(p.get("type", "module"))}',
        f'sourceBucket = {luau_quote(p.get("sourceBucket", "universal"))}',
        f'path = {luau_quote(p["path"])}',
        f'game = {luau_quote(p.get("game", "Universal"))}',
        f'placeIds = {format_luau_int_list(p.get("placeIds", []))}',
        f'gameIds = {format_luau_int_list(p.get("gameIds", []))}',
        f'dependencies = {format_luau_string_list(p.get("dependencies", []))}',
        f'permissions = {format_luau_string_list(p.get("permissions", []))}',
        f'tags = {format_luau_string_list(p.get("tags", []))}',
        f'enabled = {"true" if p.get("enabled", True) else "false"}',
        f'pinned = {"true" if p.get("pinned", True) else "false"}',
        f'validationStatus = {luau_quote(p.get("validationStatus", "published"))}',
        f'sha256 = {luau_quote(p.get("sha256", ""))}',
    ]
    return "        { " + ", ".join(parts) + " },"


def render_luau_index(manifest_doc: dict[str, Any]) -> str:
    lines = [
        "{",
        f'    schemaVersion = {luau_quote(manifest_doc["schemaVersion"])},',
        f'    version = {luau_quote(manifest_doc["version"])},',
        f'    build_id = {luau_quote(manifest_doc["build_id"])},',
        f'    channel = {luau_quote(manifest_doc["channel"])},',
        '    source_mode = "Bundle",',
        "    core = {",
    ]
    for c in manifest_doc["core"]:
        lines.append(
            "        { "
            + ", ".join(
                [
                    f'id = {luau_quote(c["id"])}',
                    f'path = {luau_quote(c["path"])}',
                    f'version = {luau_quote(c["version"])}',
                    f'sha256 = {luau_quote(c["sha256"])}',
                    f'scope = {luau_quote(c["scope"])}',
                ]
            )
            + " },"
        )
    lines.append("    },")
    lines.append("    plugins = {")
    for p in manifest_doc["plugins"]:
        lines.append(format_luau_catalog_entry(p))
    lines.append("    },")
    lines.append("    quarantined = {")
    for q in manifest_doc["quarantined"]:
        lines.append(
            f'        {{ id = {luau_quote(q["id"])}, name = {luau_quote(q["name"])}, '
            f'validationErrors = {format_luau_string_list(q.get("validationErrors", []))} }},'
        )
    lines.append("    },")
    lines.append("    universal = {")
    for item in manifest_doc["universal"]:
        lines.append(format_luau_plugin_entry(item))
    lines.append("    },")
    lines.append("    games = {")
    for item in manifest_doc["games"]:
        lines.append(format_luau_plugin_entry(item))
    lines.append("    },")
    lines.append("    external = {")
    for item in manifest_doc["external"]:
        lines.append(format_luau_plugin_entry(item))
    lines.append("    },")
    lines.append("}")
    return "\n".join(lines)


def render_dist_bundle(root: Path, manifest_doc: dict[str, Any]) -> str:
    present_core_paths = [c["path"] for c in manifest_doc["core"]]
    module_specs: list[tuple[str, str | None]] = [(p, None) for p in present_core_paths]
    for bucket in ("universal", "games", "external"):
        for entry in manifest_doc[bucket]:
            module_specs.append((entry["path"], entry.get("group")))

    bundle_lines = [
        "do",
        "    local BUNDLE_INDEX = " + render_luau_index(manifest_doc).replace("\n", "\n    "),
        "    local BUNDLE_MODULES = {}",
    ]

    for rel_path, entry_group in module_specs:
        prepared = prepare_module_source(root, rel_path, entry_group=entry_group or "Utility")
        bundle_lines.append(
            f"    BUNDLE_MODULES[{luau_quote(rel_path)}] = {encode_luau_long_string(prepared)}"
        )

    core_list_luau = ", ".join(luau_quote(p) for p in present_core_paths)
    update_url_bytes = encode_bytes_array(DEFAULT_DIST_UPDATE_URL)
    bundle_lines.extend(
        [
            "    local env = (type(getgenv) == 'function' and getgenv()) or _G",
            f"    local CORE_PATHS = {{ {core_list_luau} }}",
            f"    local UPDATE_URL_BYTES = {update_url_bytes}",
            "    local function decodeBytes(bytes)",
            "        local chars = table.create(#bytes)",
            "        for i, code in ipairs(bytes) do chars[i] = string.char(code) end",
            "        return table.concat(chars)",
            "    end",
            "    local function getReqFn()",
            "        if type(request) == 'function' then return request end",
            "        if type(http_request) == 'function' then return http_request end",
            "        if type(env.request) == 'function' then return env.request end",
            "        if type(env.http_request) == 'function' then return env.http_request end",
            "        if type(syn) == 'table' and type(syn.request) == 'function' then return syn.request end",
            "        if type(fluxus) == 'table' and type(fluxus.request) == 'function' then return fluxus.request end",
            "        if type(http) == 'table' and type(http.request) == 'function' then return http.request end",
            "        return nil",
            "    end",
            "    local function httpGetOnce(url)",
            "        local ok1, res1 = pcall(function() return game:HttpGet(url, true) end)",
            "        if ok1 and type(res1) == 'string' and #res1 > 0 and res1 ~= '404: Not Found' then return true, res1 end",
            "        local ok2, res2 = pcall(function() return game:HttpGet(url) end)",
            "        if ok2 and type(res2) == 'string' and #res2 > 0 and res2 ~= '404: Not Found' then return true, res2 end",
            "        local ok3, res3 = pcall(function() return game:HttpGetAsync(url) end)",
            "        if ok3 and type(res3) == 'string' and #res3 > 0 and res3 ~= '404: Not Found' then return true, res3 end",
            "        local reqFn = getReqFn()",
            "        if reqFn then",
            "            local ok4, resp = pcall(reqFn, { Url = url, Method = 'GET' })",
            "            if ok4 and type(resp) == 'table' then",
            "                local st = tonumber(resp.StatusCode or resp.Status) or 0",
            "                local body = resp.Body or resp.body",
            "                if (st == 0 or (st >= 200 and st < 300)) and type(body) == 'string' and #body > 0 then",
            "                    return true, body",
            "                end",
            "            end",
            "        end",
            "        return false, 'network error'",
            "    end",
            "    local function httpGetWithRetry(url, maxRetries)",
            "        local tries = maxRetries or 3",
            "        local lastErr = 'network error'",
            "        for attempt = 1, tries do",
            "            local ok, res = httpGetOnce(url)",
            "            if ok then return res end",
            "            lastErr = tostring(res)",
            "            if attempt < tries then task.wait(0.35 * attempt) end",
            "        end",
            "        error('fetch failed: ' .. lastErr)",
            "    end",
            "    local function notifyFatal(msg)",
            "        local text = tostring(msg or 'Startup failed'):sub(1, 180)",
            "        warn('[Sofwan.gg] ' .. text)",
            "        pcall(function()",
            "            game:GetService('StarterGui'):SetCore('SendNotification', {",
            "                Title = 'Sofwan.gg Error',",
            "                Text = text,",
            "                Duration = 6,",
            "            })",
            "        end)",
            "    end",
            "    local function waitGameLoaded()",
            "        if not game:IsLoaded() then",
            "            pcall(function() game.Loaded:Wait() end)",
            "        end",
            "    end",
            "    local function compileCoreCache(cache)",
            "        local compiled = {}",
            "        for _, path in ipairs(CORE_PATHS) do",
            "            local src = cache[path]",
            "            if type(src) ~= 'string' then",
            "                return nil, 'Missing core module'",
            "            end",
            "            local fn, compileErr = loadstring(src, '@' .. tostring(path))",
            "            if not fn then",
            "                return nil, 'Core compile error: ' .. tostring(compileErr)",
            "            end",
            "            compiled[path] = fn",
            "        end",
            "        return compiled, nil",
            "    end",
            "    local runEntry",
            "    runEntry = function(precompiledCore)",
            "        waitGameLoaded()",
            "        local function fetchRaw(path)",
            "            local cleanPath = tostring(path):gsub('^/+', '')",
            "            local src = BUNDLE_MODULES[cleanPath]",
            "            if type(src) ~= 'string' then",
            "                error('Missing embedded module')",
            "            end",
            "            return src",
            "        end",
            "        local function fetchIndex()",
            "            return BUNDLE_INDEX",
            "        end",
            "        local compiled = precompiledCore",
            "        if not compiled then",
            "            local err",
            "            compiled, err = compileCoreCache(BUNDLE_MODULES)",
            "            if not compiled then",
            "                notifyFatal(err)",
            "                return false",
            "            end",
            "        end",
            "        if env.__MODULAR_UI_INSTANCE and type(env.__MODULAR_UI_INSTANCE.Cleanup) == 'function' then",
            "            pcall(env.__MODULAR_UI_INSTANCE.Cleanup)",
            "            task.wait(0.15)",
            "        elseif _G.__MODULAR_UI_INSTANCE and type(_G.__MODULAR_UI_INSTANCE.Cleanup) == 'function' then",
            "            pcall(_G.__MODULAR_UI_INSTANCE.Cleanup)",
            "            task.wait(0.15)",
            "        end",
            "        local function execCore(path)",
            "            if not compiled[path] then return nil end",
            "            local ok, mod = xpcall(compiled[path], debug.traceback)",
            "            if not ok then",
            "                error('Core execution error: ' .. tostring(mod))",
            "            end",
            "            return mod",
            "        end",
            "        local okBoot, bootErr = xpcall(function()",
            "            local Maid = execCore('core/maid.lua')",
            "            local Logger = execCore('core/logger.lua')",
            "            local State = execCore('core/state.lua')",
            "            local Config = execCore('core/config.lua')",
            "            local Security = execCore('core/security.lua')",
            "            local Cache = execCore('core/cache.lua')",
            "            local Analyzer = execCore('core/analyzer.lua')",
            "            local Lexer = execCore('core/intelligence/parser/lexer.lua')",
            "            local AstParser = execCore('core/intelligence/parser/ast_parser.lua')",
            "            local RobloxApiData = execCore('core/intelligence/roblox/api_data.lua')",
            "            local RobloxKnowledge = execCore('core/intelligence/roblox/knowledge.lua')",
            "            local ScopeAnalyzer = execCore('core/intelligence/analysis/scope.lua')",
            "            local DataFlow = execCore('core/intelligence/analysis/dataflow.lua')",
            "            local ControlFlow = execCore('core/intelligence/analysis/controlflow.lua')",
            "            local CallGraph = execCore('core/intelligence/analysis/callgraph.lua')",
            "            local SideEffects = execCore('core/intelligence/analysis/sideeffects.lua')",
            "            local BehaviorDetector = execCore('core/intelligence/analysis/behavior.lua')",
            "            local ConfidenceEngine = execCore('core/intelligence/analysis/confidence.lua')",
            "            local ControlMapper = execCore('core/intelligence/analysis/mapper.lua')",
            "            local IntelligenceEngine = execCore('core/intelligence/init.lua')",
            "            local MultiModuleAnalyzer = execCore('core/intelligence/analysis/multimodule.lua')",
            "            local SmartAnalyzer = execCore('core/smart_analyzer.lua')",
            "            local Discovery = execCore('core/discovery.lua')",
            "            local Dependency = execCore('core/dependency.lua')",
            "            local Updater = execCore('core/updater.lua')",
            "            local UIAdapter = execCore('core/ui_adapter.lua')",
            "            local BindingEngine = execCore('core/ui_generator/binding_engine.lua')",
            "            local CallbackFactory = execCore('core/ui_generator/callback_factory.lua')",
            "            local LayoutEngine = execCore('core/ui_generator/layout_engine.lua')",
            "            local ControlFactory = execCore('core/ui_generator/control_factory.lua')",
            "            local PreviewEngine = execCore('core/ui_generator/preview.lua')",
            "            local PluginExporter = execCore('core/ui_generator/exporter.lua')",
            "            local SmartUIStudio = execCore('core/ui_generator/editor.lua')",
            "            local AutoUI = execCore('core/auto_ui.lua')",
            "            local Loader = execCore('core/loader.lua')",
            "            local rootMaid = Maid.new()",
            "            local logger = Logger.new()",
            "            local state = State.new()",
            "            local config = Config.new(logger)",
            "            local security = Security and Security.new({ Logger = logger }) or nil",
            "            local cache = Cache and Cache.new({ Logger = logger, Security = security }) or nil",
            "            local analyzer = Analyzer and Analyzer.new({ Logger = logger }) or nil",
            "            local robloxKB = RobloxKnowledge and RobloxKnowledge.new({ ApiData = RobloxApiData }) or nil",
            "            local intelligence = IntelligenceEngine and IntelligenceEngine.new({ Lexer = Lexer, AstParser = AstParser, ScopeAnalyzer = ScopeAnalyzer, DataFlow = DataFlow, ControlFlow = ControlFlow, CallGraph = CallGraph, SideEffects = SideEffects, BehaviorDetector = BehaviorDetector, ConfidenceEngine = ConfidenceEngine, ControlMapper = ControlMapper, RobloxKB = robloxKB, Security = security }) or nil",
            "            local multiModule = (MultiModuleAnalyzer and intelligence) and MultiModuleAnalyzer.new({ IntelligenceEngine = intelligence }) or nil",
            "            local smartAnalyzer = SmartAnalyzer and SmartAnalyzer.new({ Logger = logger, IntelligenceEngine = intelligence }) or nil",
            "            local discovery = Discovery and Discovery.new({ Logger = logger, Cache = cache, Analyzer = analyzer }) or nil",
            "            local dependency = Dependency and Dependency.new({ Logger = logger }) or nil",
            "            local updater = Updater and Updater.new({ Logger = logger, Config = config, Security = security, Cache = cache, CurrentIndex = BUNDLE_INDEX }) or nil",
            "            local ui = UIAdapter.new({ Logger = logger, Config = config, HttpGet = httpGetWithRetry })",
            "            local bindingEngine = BindingEngine and BindingEngine.new({ Security = security, RobloxKB = robloxKB }) or nil",
            "            local callbackFactory = CallbackFactory and CallbackFactory.new({ Logger = logger, UI = ui }) or nil",
            "            local layoutEngine = LayoutEngine and LayoutEngine.new() or nil",
            "            local controlFactory = ControlFactory and ControlFactory.new({ UI = ui, BindingEngine = bindingEngine, CallbackFactory = callbackFactory, LayoutEngine = layoutEngine, Logger = logger }) or nil",
            "            local previewEngine = PreviewEngine and PreviewEngine.new({ LayoutEngine = layoutEngine, BindingEngine = bindingEngine }) or nil",
            "            local pluginExporter = PluginExporter and PluginExporter.new({ LayoutEngine = layoutEngine }) or nil",
            "            local uiStudio = (SmartUIStudio and intelligence) and SmartUIStudio.new({ IntelligenceEngine = intelligence, BindingEngine = bindingEngine, LayoutEngine = layoutEngine, Preview = previewEngine, Exporter = pluginExporter, UI = ui, Logger = logger }) or nil",
            "            local autoUI = AutoUI and AutoUI.new({ Logger = logger, Config = config, Security = security, UI = ui, SmartAnalyzer = smartAnalyzer }) or nil",
            "            local instance = {}",
            "            local isReloading = false",
            "            local activeLoader = nil",
            "            local function cleanupInstance()",
            "                if activeLoader and type(activeLoader.Abort) == 'function' then pcall(function() activeLoader:Abort() end) end",
            "                pcall(function() config:Save() end)",
            "                pcall(function() rootMaid:Destroy() end)",
            "                pcall(function() ui:Destroy() end)",
            "                if env.__MODULAR_UI_INSTANCE == instance then env.__MODULAR_UI_INSTANCE = nil end",
            "                if _G.__MODULAR_UI_INSTANCE == instance then _G.__MODULAR_UI_INSTANCE = nil end",
            "            end",
            "            instance.Cleanup = cleanupInstance",
            "            instance.Maid = rootMaid",
            "            instance.Logger = logger",
            "            instance.State = state",
            "            instance.Config = config",
            "            instance.Security = security",
            "            instance.Cache = cache",
            "            instance.Analyzer = analyzer",
            "            instance.RobloxKB = robloxKB",
            "            instance.Intelligence = intelligence",
            "            instance.MultiModule = multiModule",
            "            instance.SmartAnalyzer = smartAnalyzer",
            "            instance.Discovery = discovery",
            "            instance.Dependency = dependency",
            "            instance.Updater = updater",
            "            instance.UI = ui",
            "            instance.ControlFactory = controlFactory",
            "            instance.UIStudio = uiStudio",
            "            instance.AutoUI = autoUI",
            "            env.__MODULAR_UI_INSTANCE = instance",
            "            _G.__MODULAR_UI_INSTANCE = instance",
            "            ui:CreateWindow({ Title = 'Sofwan.gg', Folder = 'SofwanGG', Transparent = true, Acrylic = true, HideSearchBar = false, Size = UDim2.fromOffset(600, 440) })",
            "            local loader = Loader.new({",
            "                FetchRaw = fetchRaw,",
            "                FetchIndex = fetchIndex,",
            "                HttpGet = httpGetWithRetry,",
            "                SourceMode = 'Bundle',",
            "                Maid = rootMaid,",
            "                Logger = logger,",
            "                State = state,",
            "                Config = config,",
            "                Security = security,",
            "                Cache = cache,",
            "                Analyzer = analyzer,",
            "                SmartAnalyzer = smartAnalyzer,",
            "                Discovery = discovery,",
            "                Dependency = dependency,",
            "                Updater = updater,",
            "                UI = ui,",
            "                AutoUI = autoUI,",
            "                Intelligence = intelligence,",
            "                MultiModule = multiModule,",
            "                ControlFactory = controlFactory,",
            "                UIStudio = uiStudio,",
            "                UnloadCallback = cleanupInstance,",
            "                ReloadCallback = function()",
            "                    if isReloading then return end",
            "                    isReloading = true",
            "                    local updateUrl = decodeBytes(UPDATE_URL_BYTES) .. '?v=' .. tostring(os.time()) .. '-' .. tostring(math.random(1000, 9999))",
            "                    local okNet, remoteBundle = httpGetOnce(updateUrl)",
            "                    if okNet and type(remoteBundle) == 'string' and #remoteBundle > 500 then",
            "                        local remoteFn = loadstring(remoteBundle, '@Sofwan.gg')",
            "                        if remoteFn then",
            "                            cleanupInstance()",
            "                            task.wait(0.1)",
            "                            local okRun, runErr = xpcall(remoteFn, debug.traceback)",
            "                            if not okRun then notifyFatal(runErr) end",
            "                            return",
            "                        end",
            "                    end",
            "                    local nextCore, err = compileCoreCache(BUNDLE_MODULES)",
            "                    if not nextCore then",
            "                        isReloading = false",
            "                        ui:Notify('Reload Failed', tostring(err), 4)",
            "                        logger:Error('reload', tostring(err))",
            "                        return",
            "                    end",
            "                    cleanupInstance()",
            "                    task.wait(0.1)",
            "                    runEntry(nextCore)",
            "                end,",
            "            })",
            "            activeLoader = loader",
            "            instance.Loader = loader",
            "            local okLoaded = loader:LoadAll()",
            "            if not okLoaded or (type(ui.IsReady) == 'function' and not ui:IsReady()) then return true end",
            "            local stats = state:GetStats()",
            "            local totalLoaded = stats.universal + stats.games + stats.external",
            "            local summary = string.format('Ready (Bundle) | %d loaded', totalLoaded)",
            "            if stats.failed > 0 then summary = summary .. string.format(' | %d failed', stats.failed) end",
            "            if stats.quarantined > 0 then summary = summary .. string.format(' | %d quarantined', stats.quarantined) end",
            "            ui:Notify('Sofwan.gg', summary, 3)",
            "        end, debug.traceback)",
            "        if not okBoot then",
            "            notifyFatal(bootErr)",
            "            return false",
            "        end",
            "        return true",
            "    end",
            "    runEntry()",
            "end",
        ]
    )

    bundle_text = "\n".join(bundle_lines) + "\n"
    verify_zero_leak(bundle_text)
    return bundle_text


def write_outputs(root: Path, registries: dict[str, dict[str, Any]], bundle_text: str) -> Path:
    reg_dir = root / "registry"
    reg_dir.mkdir(parents=True, exist_ok=True)
    for rel_path, doc in registries.items():
        rendered = json.dumps(doc, indent=2) + "\n"
        verify_no_secrets(rendered, rel_path)
        (root / rel_path).write_text(rendered, encoding="utf-8")

    # Sync root manifest.json for 1.x backward compatibility
    root_manifest_rendered = json.dumps(registries["registry/manifest.json"], indent=2) + "\n"
    (root / "manifest.json").write_text(root_manifest_rendered, encoding="utf-8")

    dist_dir = root / "dist"
    dist_dir.mkdir(parents=True, exist_ok=True)
    out_path = dist_dir / "Sofwan.gg.lua"
    for item in list(dist_dir.iterdir()):
        if item == out_path:
            continue
        try:
            if item.is_dir():
                shutil.rmtree(item)
            else:
                item.unlink()
        except OSError:
            pass
    out_path.write_text(bundle_text, encoding="utf-8")
    return out_path


def scaffold_feature(root: Path, args_list: list[str]) -> Path:
    features_dir = root / "features"
    if len(args_list) < 2:
        raise ValueError(
            "Usage:\n"
            "  --new universal <name>\n"
            "  --new game <placeid> <name>\n"
            "  --new external <group> <name> <url>\n"
            "  --new list <group> <title> <url> [placeid]"
        )
    kind = args_list[0].lower()
    if kind == "universal":
        slug = slugify(args_list[1])
        title = slug.replace("_", " ").title()
        dest = features_dir / "universal" / f"{slug}.lua"
        if dest.exists():
            raise FileExistsError(f"Already exists: {dest.relative_to(root).as_posix()}")
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(
            f'''--[[
@name: {title}
@version: 1.0.0
@category: Universal
@author: Developer
@description: {title} module
@type: universal
@entry: true
@dependencies: Core.UI, Core.Config
]]

return {{
    Name = "{title}",
    Category = "Universal",
    Version = "1.0.0",
    Order = 50,
    Enabled = true,
    Dependencies = {{ "Core.UI", "Core.Config" }},

    Elements = {{
        {{
            Id = "{slug}_enabled",
            Title = "{title}",
            Default = false,
            Callback = function(enabled, ctx)
                if not enabled then
                    return
                end
                ctx.Notify("{title}", "Active", 2)
            end,
        }},
    }},
}}
''',
            encoding="utf-8",
        )
        return dest

    if kind == "game" and len(args_list) >= 3:
        place_id = re.sub(r"\D+", "", args_list[1])
        if not place_id:
            raise ValueError("Invalid PlaceId")
        slug = slugify(args_list[2])
        title = slug.replace("_", " ").title()
        dest = features_dir / "games" / place_id / f"{slug}.lua"
        if dest.exists():
            raise FileExistsError(f"Already exists: {dest.relative_to(root).as_posix()}")
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(
            f'''--[[
@name: {title}
@version: 1.0.0
@category: Utility
@placeid: {place_id}
@author: Developer
@description: Game-specific {title} module
@type: game
@entry: true
@dependencies: Core.UI
]]

return {{
    Name = "{title}",
    Category = "Utility",
    Version = "1.0.0",
    PlaceIds = {{ {place_id} }},
    Order = 50,
    Enabled = true,
    Dependencies = {{ "Core.UI" }},

    Elements = {{
        {{
            Id = "{slug}_action",
            Title = "{title}",
            Save = false,
            Callback = function(ctx)
                ctx.Notify("{title}", "Done", 2)
            end,
        }},
    }},
}}
''',
            encoding="utf-8",
        )
        return dest

    if kind == "external" and len(args_list) >= 4:
        group = args_list[1].strip()
        slug = slugify(args_list[2])
        url = args_list[3].strip()
        title = slug.replace("_", " ").title()
        dest = features_dir / "external" / f"{slug}.txt"
        if dest.exists():
            raise FileExistsError(f"Already exists: {dest.relative_to(root).as_posix()}")
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(
            f"-- @name: {title}\n-- @group: {group}\n-- @type: external_url\n{url}\n",
            encoding="utf-8",
        )
        return dest

    if kind == "list" and len(args_list) >= 4:
        group = args_list[1].strip()
        title = args_list[2].strip()
        url = args_list[3].strip()
        place_id = re.sub(r"\D+", "", args_list[4]) if len(args_list) >= 5 else ""
        dest = features_dir / "external" / "quick_list.list"
        dest.parent.mkdir(parents=True, exist_ok=True)
        line = f"{title} = {url}" + (f" | {place_id}" if place_id else "")
        existing = dest.read_text(encoding="utf-8") if dest.exists() else ""
        dest.write_text(existing.rstrip() + f"\n\n[{group}]\n{line}\n", encoding="utf-8")
        return dest

    raise ValueError("Invalid --new arguments. Use universal|game|external|list.")


def run_build(
    root: Path = ROOT,
    run_number: str = "1",
    full_sha: str = "local",
    channel: str = "stable",
    version: str = DEFAULT_ECOSYSTEM_VERSION,
    check_only: bool = False,
    strict_external: bool = False,
    require_luau: bool = False,
    fail_on_quarantine: bool = False,
) -> dict[str, Any]:
    scan_result = scan_repository(root)
    val_result = validate_scan(
        root,
        scan_result,
        require_luau=require_luau,
        strict_external=strict_external,
    )

    for w in val_result["warnings"]:
        print(f"[WARN] {w}", file=sys.stderr)

    if val_result["coreErrors"]:
        raise RuntimeError("Core validation failed:\n" + "\n".join(val_result["coreErrors"]))

    if val_result["quarantined"]:
        for q in val_result["quarantined"]:
            print(
                f"[QUARANTINE] {q['path']}: {'; '.join(q.get('validationErrors', []))}",
                file=sys.stderr,
            )
        if fail_on_quarantine:
            raise RuntimeError(
                f"{len(val_result['quarantined'])} plugin(s) quarantined; failing due to --fail-on-quarantine."
            )

    registries = build_registries(
        root=root,
        scan_result=scan_result,
        val_result=val_result,
        run_number=run_number,
        full_sha=full_sha,
        channel=channel,
        ecosystem_version=version,
    )
    bundle_text = render_dist_bundle(root, registries["registry/manifest.json"])

    if not check_only:
        write_outputs(root, registries, bundle_text)

    return {
        "scan": scan_result,
        "validation": val_result,
        "registries": registries,
        "bundleSize": len(bundle_text),
    }


def main(argv: list[str] | None = None) -> None:
    parser = argparse.ArgumentParser(description="Sofwan.GG 2.0 Registry & Bundle Builder")
    parser.add_argument("--run-number", default=os.environ.get("GITHUB_RUN_NUMBER") or "1")
    parser.add_argument("--sha", default=os.environ.get("GITHUB_SHA") or "local")
    parser.add_argument("--channel", choices=("stable", "beta", "dev"), default="stable")
    parser.add_argument("--version", default=DEFAULT_ECOSYSTEM_VERSION)
    parser.add_argument("--check", action="store_true", help="Validate only without writing outputs")
    parser.add_argument("--strict-external", action="store_true", help="Require 40-char pinned external URLs")
    parser.add_argument("--require-luau", action="store_true", help="Fail if luau-compile is unavailable")
    parser.add_argument("--fail-on-quarantine", action="store_true", help="Fail build if any plugin is quarantined")
    parser.add_argument(
        "--new",
        nargs="+",
        metavar="ARG",
        help="Scaffold feature: universal <name> | game <placeid> <name> | external <group> <name> <url> | list <group> <title> <url> [placeid]",
    )
    args = parser.parse_args(argv)

    if args.new:
        created = scaffold_feature(ROOT, args.new)
        print(f"Updated {created.relative_to(ROOT).as_posix()}")
        return

    res = run_build(
        root=ROOT,
        run_number=str(args.run_number),
        full_sha=str(args.sha).strip() or "local",
        channel=args.channel,
        version=args.version,
        check_only=args.check,
        strict_external=args.strict_external,
        require_luau=args.require_luau,
        fail_on_quarantine=args.fail_on_quarantine,
    )
    mf = res["registries"]["registry/manifest.json"]
    val = res["validation"]
    action = "Check OK" if args.check else "Built registry/* + manifest.json + dist/Sofwan.gg.lua"
    print(
        f"{action} (v{mf['version']} | build {mf['build_id']} | "
        f"{len(mf['plugins'])} valid, {len(mf['quarantined'])} quarantined | "
        f"{val['syntaxStatus']}, zero-leak verified)."
    )


if __name__ == "__main__":
    main()
