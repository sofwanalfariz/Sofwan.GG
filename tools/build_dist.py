#!/usr/bin/env python3
"""
Production build, release-gate validator, and internal index generator for Sofwan.gg.
- Updates manifest.json with build_id, commit SHA, and git blob hashes for instant sync detection
- Supports drop-in .lua, .luau, .txt, and multi-entry .list quick-list files across features/
- Produces a white-label, zero-leak bundle in dist/Sofwan.gg.lua with resilient HTTP + live Reload
- Strips all planning/internal comments and excludes AGENTS.md, inbox/, README.md
- Validates Luau syntax (via luau-compile if installed + lexical balance fallback)
"""

import argparse
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FEATURES_DIR = ROOT / "features"
DIST_DIR = ROOT / "dist"

VALID_EXTS = {".lua", ".luau", ".txt", ".list"}
TAG_RE = re.compile(r"(?:--|#)\s*@(?:placeid|gameid|ids)\s*:\s*(.+)", re.IGNORECASE)
META_TITLE_RE = re.compile(r"(?:--|#)\s*@title\s*:\s*(.+)", re.IGNORECASE)
META_GROUP_RE = re.compile(r"(?:--|#)\s*@(?:group|section)\s*:\s*(.+)", re.IGNORECASE)
META_TAB_RE = re.compile(r"(?:--|#)\s*@tab\s*:\s*(.+)", re.IGNORECASE)
HEADER_LINE_RE = re.compile(
    r"^\s*(?:--|#|//)\s*@(?:placeid|gameid|ids|title|group|section|tab|icon|order|desc)\s*:.*$",
    re.IGNORECASE,
)
PINNED_GH_RAW_RE = re.compile(
    r"^https://raw\.githubusercontent\.com/[^/]+/[^/]+/[0-9a-fA-F]{40}/.+$"
)
QUOTED_URL_RE = re.compile(r"""(['"])(https?://[^'"\s\\]+)\1""")

DEFAULT_DIST_UPDATE_URL = "https://raw.githubusercontent.com/sofwanalfariz/Sofwan.GG/main/dist/Sofwan.gg.lua"

CORE_FILES = [
    "core/maid.lua",
    "core/logger.lua",
    "core/state.lua",
    "core/config.lua",
    "core/ui_adapter.lua",
    "core/loader.lua",
]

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


def is_ignored(rel_parts):
    return any(part.startswith("_") for part in rel_parts)


def git_blob_sha(file_path: Path) -> str:
    raw = file_path.read_bytes().replace(b"\r\n", b"\n")
    header = f"blob {len(raw)}\0".encode("utf-8")
    return hashlib.sha1(header + raw).hexdigest()


def iter_feature_files(subdir: Path):
    if not subdir.exists():
        return []
    files = []
    for path in subdir.rglob("*"):
        if not path.is_file():
            continue
        if path.suffix.lower() not in VALID_EXTS:
            continue
        rel = path.relative_to(subdir)
        if is_ignored(rel.parts):
            continue
        files.append(path)
    return sorted(files, key=lambda p: p.as_posix())


def iter_root_feature_files():
    if not FEATURES_DIR.exists():
        return []
    files = []
    for path in FEATURES_DIR.iterdir():
        if not path.is_file():
            continue
        if path.suffix.lower() not in VALID_EXTS:
            continue
        if path.name.startswith("_"):
            continue
        files.append(path)
    return sorted(files, key=lambda p: p.as_posix())


def extract_metadata(file_path: Path):
    meta = {"ids": [], "title": None, "group": None, "tab": None}
    try:
        with file_path.open("r", encoding="utf-8", errors="ignore") as f:
            for _ in range(25):
                line = f.readline()
                if not line:
                    break
                m_id = TAG_RE.search(line)
                if m_id:
                    for match in re.findall(r"\d+", m_id.group(1)):
                        meta["ids"].append(int(match))
                m_title = META_TITLE_RE.search(line)
                if m_title and not meta["title"]:
                    meta["title"] = m_title.group(1).strip()
                m_group = META_GROUP_RE.search(line)
                if m_group and not meta["group"]:
                    meta["group"] = m_group.group(1).strip()
                m_tab = META_TAB_RE.search(line)
                if m_tab and not meta["tab"]:
                    meta["tab"] = m_tab.group(1).strip()
    except OSError:
        pass
    meta["ids"] = sorted(set(meta["ids"]))
    return meta


def strip_meta_headers(raw: str) -> str:
    lines = raw.replace("\r\n", "\n").replace("\r", "\n").splitlines()
    idx = 0
    while idx < len(lines):
        stripped = lines[idx].strip()
        if stripped == "" or HEADER_LINE_RE.match(lines[idx]) or stripped.startswith("#"):
            idx += 1
        else:
            break
    return "\n".join(lines[idx:]).strip()


def extract_single_url(raw: str):
    body = strip_meta_headers(raw)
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


def derive_title_from_url(url: str) -> str:
    clean = re.sub(r"\?.*$", "", url).rstrip("/")
    parts = [p for p in clean.split("/") if p]
    seg = parts[-1] if parts else "Script"
    seg = seg.replace("%20", " ")
    if seg.lower() in {"source", "main.lua", "raw"} and len(parts) >= 2:
        seg = parts[-2]
    seg = re.sub(r"\.(?:lua|luau|txt|list)$", "", seg, flags=re.IGNORECASE)
    seg = re.sub(r"[_-]+", " ", seg).strip()
    return seg.title() or "Script"


def parse_quick_list(raw: str, default_group: str = "Quick Addons"):
    current_group = default_group
    section_ids = []
    items = []

    for raw_line in raw.replace("\r\n", "\n").replace("\r", "\n").splitlines():
        line = raw_line.strip()
        if not line or line.startswith("#") or line.startswith("--") or line.startswith("//"):
            continue

        m_sec = re.match(r"^\[(.+)\]$", line)
        if m_sec:
            header = m_sec.group(1).strip()
            if "|" in header:
                sec_name, id_part = header.split("|", 1)
                current_group = sec_name.strip() or default_group
                section_ids = sorted(set(int(x) for x in re.findall(r"\d+", id_part)))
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
            entry_ids = sorted(set(entry_ids + [int(x) for x in re.findall(r"\d+", m_id_suffix.group(2))]))

        if not rhs:
            continue

        is_url = bool(re.match(r"^https?://\S+$", rhs))
        if not title:
            if is_url:
                title = derive_title_from_url(rhs)
            else:
                m_q = QUOTED_URL_RE.search(rhs)
                title = derive_title_from_url(m_q.group(2)) if m_q else f"Script {len(items) + 1}"

        pinned = PINNED_GH_RAW_RE.match(rhs) is not None if is_url else is_external_url_pinned(rhs)
        items.append(
            {
                "title": title,
                "group": current_group,
                "ids": entry_ids,
                "is_url": is_url,
                "payload": rhs,
                "pinned": bool(pinned),
            }
        )

    return items


def extract_game_ids(file_path: Path, games_root: Path):
    ids = []
    rel = file_path.relative_to(games_root)
    for dir_part in rel.parts[:-1]:
        for match in re.findall(r"\d+", dir_part):
            ids.append(int(match))
    ids.extend(extract_metadata(file_path)["ids"])
    return sorted(set(ids))


def is_external_url_pinned(raw_body: str) -> bool:
    single = extract_single_url(raw_body)
    if single:
        return bool(PINNED_GH_RAW_RE.match(single))
    urls = [m.group(2) for m in QUOTED_URL_RE.finditer(raw_body)]
    if not urls:
        return True
    return all(PINNED_GH_RAW_RE.match(u) for u in urls)


def match_long_bracket(src: str, pos: int):
    if pos >= len(src) or src[pos] != "[":
        return None
    j = pos + 1
    while j < len(src) and src[j] == "=":
        j += 1
    if j < len(src) and src[j] == "[":
        return j - (pos + 1)
    return None


def strip_luau_comments(src: str) -> str:
    """Remove all Luau line and block comments while keeping string literals intact."""
    out = []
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

    cleaned_lines = []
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


def encode_bytes_expr(url: str) -> str:
    return f"_d({encode_bytes_array(url)})"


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

    def repl(match: re.Match) -> str:
        nonlocal replaced
        replaced = True
        return encode_bytes_expr(match.group(2))

    encoded = QUOTED_URL_RE.sub(repl, src)
    if replaced:
        return f"{URL_DECODER_SNIPPET}\n{encoded}"
    return encoded


def luau_quote(s: str) -> str:
    escaped = s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n")
    return f'"{escaped}"'


def compile_quick_list_to_luau(raw: str, default_group: str) -> str:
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


def build_index(run_number: str, full_sha: str):
    short_sha = full_sha[:7]
    blobs = {}

    for core_rel in CORE_FILES:
        core_path = ROOT / core_rel
        if core_path.exists():
            blobs[core_rel] = git_blob_sha(core_path)

    universal_root = FEATURES_DIR / "universal"
    universal_entries = []
    for p in iter_feature_files(universal_root):
        rel = p.relative_to(universal_root)
        rel_posix = p.relative_to(ROOT).as_posix()
        blobs[rel_posix] = git_blob_sha(p)
        meta = extract_metadata(p)
        entry = {
            "path": rel_posix,
            "name": p.stem,
        }
        if meta["title"]:
            entry["title"] = meta["title"]
        group = meta["group"] or (" / ".join(rel.parts[:-1]) if len(rel.parts) > 1 else None)
        if group:
            entry["group"] = group
        if meta["ids"]:
            entry["ids"] = meta["ids"]
        universal_entries.append(entry)

    games_root = FEATURES_DIR / "games"
    games_entries = []
    for p in iter_feature_files(games_root):
        rel = p.relative_to(games_root)
        rel_posix = p.relative_to(ROOT).as_posix()
        blobs[rel_posix] = git_blob_sha(p)
        meta = extract_metadata(p)
        entry = {
            "path": rel_posix,
            "name": p.stem,
            "ids": extract_game_ids(p, games_root),
        }
        if meta["title"]:
            entry["title"] = meta["title"]
        group = meta["group"] or (" / ".join(rel.parts[1:-1]) if len(rel.parts) > 2 else None)
        if group:
            entry["group"] = group
        games_entries.append(entry)

    external_root = FEATURES_DIR / "external"
    external_entries = []
    for p in iter_feature_files(external_root):
        rel = p.relative_to(external_root)
        rel_posix = p.relative_to(ROOT).as_posix()
        blobs[rel_posix] = git_blob_sha(p)
        meta = extract_metadata(p)
        raw_text = p.read_text(encoding="utf-8", errors="ignore")
        group = meta["group"] or (" / ".join(rel.parts[:-1]) if len(rel.parts) > 1 else "Utility")
        if p.suffix.lower() == ".list":
            list_items = parse_quick_list(raw_text, default_group=group)
            pinned = all(item["pinned"] for item in list_items) if list_items else True
        else:
            pinned = is_external_url_pinned(raw_text)
        entry = {
            "path": rel_posix,
            "name": p.stem,
            "group": group,
            "pinned": pinned,
        }
        if meta["title"]:
            entry["title"] = meta["title"]
        if meta["ids"]:
            entry["ids"] = meta["ids"]
        external_entries.append(entry)

    # Also auto-discover files dropped directly in features/ root
    for p in iter_root_feature_files():
        rel_posix = p.relative_to(ROOT).as_posix()
        blobs[rel_posix] = git_blob_sha(p)
        meta = extract_metadata(p)
        entry = {
            "path": rel_posix,
            "name": p.stem,
        }
        if meta["title"]:
            entry["title"] = meta["title"]
        if meta["group"]:
            entry["group"] = meta["group"]
        if meta["ids"]:
            entry["ids"] = meta["ids"]
        if p.suffix.lower() in {".txt", ".list"}:
            raw_text = p.read_text(encoding="utf-8", errors="ignore")
            entry["group"] = entry.get("group") or "Utility"
            entry["pinned"] = is_external_url_pinned(raw_text) if p.suffix.lower() == ".txt" else True
            external_entries.append(entry)
        else:
            universal_entries.append(entry)

    return {
        "build_id": f"{run_number}-{short_sha}",
        "commit": full_sha,
        "updated_at": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "universal": universal_entries,
        "games": games_entries,
        "external": external_entries,
        "blobs": blobs,
    }


def check_external_pinning(index_data: dict, strict: bool = False):
    warnings = []
    for entry in index_data.get("external", []):
        file_path = ROOT / entry["path"]
        raw = file_path.read_text(encoding="utf-8", errors="ignore")
        if file_path.suffix.lower() == ".list":
            for item in parse_quick_list(raw):
                if not item["pinned"]:
                    warnings.append(
                        f"{entry['path']} ({item['title']}): external URL is not commit-pinned (dynamic source)"
                    )
            continue

        body = strip_meta_headers(raw)
        if not body:
            warnings.append(f"{entry['path']}: empty external file")
            continue
        single = extract_single_url(raw)
        if single:
            if not PINNED_GH_RAW_RE.match(single):
                warnings.append(f"{entry['path']}: external URL is not commit-pinned (dynamic source)")
        else:
            for match in QUOTED_URL_RE.finditer(body):
                if not PINNED_GH_RAW_RE.match(match.group(2)):
                    warnings.append(f"{entry['path']}: embedded URL is not commit-pinned (dynamic source)")
    for w in warnings:
        print(f"[WARN] {w}", file=sys.stderr)
    if strict and warnings:
        raise RuntimeError(f"External pinning audit failed with {len(warnings)} issue(s).")


def lexical_check_luau(rel_path: str, src: str):
    """Lightweight Luau lexical sanity check when luau-compile is unavailable locally."""
    errors = []
    i = 0
    n = len(src)
    tokens = []
    paren = 0
    brace = 0
    bracket = 0
    line_no = 1

    while i < n:
        ch = src[i]
        if ch == "\n":
            line_no += 1
            i += 1
            continue

        if ch == "-" and i + 1 < n and src[i + 1] == "-":
            eq_count = match_long_bracket(src, i + 2)
            if eq_count is not None:
                close_seq = "]" + ("=" * eq_count) + "]"
                end = src.find(close_seq, i + 4 + eq_count)
                if end == -1:
                    errors.append(f"{rel_path}:{line_no}: unclosed block comment")
                    break
                line_no += src[i : end + len(close_seq)].count("\n")
                i = end + len(close_seq)
            else:
                end = src.find("\n", i + 2)
                if end == -1:
                    break
                i = end
            continue

        if ch == "`":
            start_line = line_no
            i += 1
            closed = False
            while i < n:
                if src[i] == "\\":
                    i += 2
                    continue
                if src[i] == "\n":
                    errors.append(f"{rel_path}:{start_line}: newline in interpolated string")
                    break
                if src[i] == "`":
                    i += 1
                    closed = True
                    break
                i += 1
            if not closed:
                errors.append(f"{rel_path}:{start_line}: unclosed interpolated string")
            continue

        if ch in ('"', "'"):
            q = ch
            start_line = line_no
            i += 1
            closed = False
            while i < n:
                if src[i] == "\\":
                    if i + 1 < n and src[i + 1] == "\n":
                        line_no += 1
                    i += 2
                    continue
                if src[i] == "\n":
                    break
                if src[i] == q:
                    i += 1
                    closed = True
                    break
                i += 1
            if not closed:
                errors.append(f"{rel_path}:{start_line}: unclosed string literal")
            continue

        eq_count = match_long_bracket(src, i)
        if eq_count is not None:
            start_line = line_no
            close_seq = "]" + ("=" * eq_count) + "]"
            end = src.find(close_seq, i + 2 + eq_count)
            if end == -1:
                errors.append(f"{rel_path}:{start_line}: unclosed long string")
                break
            line_no += src[i : end + len(close_seq)].count("\n")
            i = end + len(close_seq)
            continue

        if ch == "(":
            paren += 1
        elif ch == ")":
            paren -= 1
        elif ch == "{":
            brace += 1
        elif ch == "}":
            brace -= 1
        elif ch == "[":
            bracket += 1
        elif ch == "]":
            bracket -= 1
        elif ch.isalpha() or ch == "_":
            start = i
            while i < n and (src[i].isalnum() or src[i] == "_"):
                i += 1
            word = src[start:i]
            prev_idx = start - 1
            while prev_idx >= 0 and src[prev_idx] in (" ", "\t", "\r"):
                prev_idx -= 1
            prev_ch = src[prev_idx] if prev_idx >= 0 else ""
            if prev_ch in (".", ":"):
                continue
            prev_word_match = re.search(
                r"\b([A-Za-z_][A-Za-z0-9_]*)$", src[max(0, prev_idx - 15) : prev_idx + 1]
            )
            prev_exact_word = prev_word_match.group(1) if prev_word_match else ""
            tokens.append((word, line_no, prev_ch, prev_exact_word))
            continue

        i += 1

    if paren != 0:
        errors.append(f"{rel_path}: unbalanced parentheses ({paren})")
    if brace != 0:
        errors.append(f"{rel_path}: unbalanced braces ({brace})")
    if bracket != 0:
        errors.append(f"{rel_path}: unbalanced brackets ({bracket})")

    stack = []
    pending_loop_do = 0
    expr_prev_words = {"return", "and", "or", "not"}
    expr_prev_chars = {"=", "(", ",", "{", "+", "-", "*", "/", "%", "^"}
    for word, ln, prev_ch, prev_exact_word in tokens:
        if word in ("while", "for"):
            pending_loop_do += 1
            stack.append((word, ln))
        elif word == "do":
            if pending_loop_do > 0:
                pending_loop_do -= 1
            else:
                stack.append(("do", ln))
        elif word in ("function", "repeat"):
            stack.append((word, ln))
        elif word == "if":
            is_expr_if = (prev_ch in expr_prev_chars) or (prev_exact_word in expr_prev_words)
            if not is_expr_if:
                stack.append(("if", ln))
        elif word == "end":
            if stack and stack[-1][0] != "repeat":
                stack.pop()
            else:
                errors.append(f"{rel_path}:{ln}: unexpected 'end'")
        elif word == "until":
            if stack and stack[-1][0] == "repeat":
                stack.pop()
            else:
                errors.append(f"{rel_path}:{ln}: unexpected 'until'")

    if stack:
        errors.append(f"{rel_path}: unclosed block(s): {stack[:5]}")

    return errors


def validate_syntax(paths: list[Path]):
    luau_compile = shutil.which("luau-compile")
    if luau_compile:
        failed = []
        for path in paths:
            proc = subprocess.run(
                [luau_compile, "--binary", str(path)],
                stdout=subprocess.DEVNULL,
                stderr=subprocess.PIPE,
                text=True,
                check=False,
            )
            if proc.returncode != 0:
                failed.append(f"{path.relative_to(ROOT).as_posix()}: {proc.stderr.strip()}")
        if failed:
            raise RuntimeError("luau-compile syntax check failed:\n" + "\n".join(failed))
        return f"luau-compile passed ({len(paths)} files)"

    errors = []
    for path in paths:
        rel = path.relative_to(ROOT).as_posix()
        src = path.read_text(encoding="utf-8", errors="ignore")
        errors.extend(lexical_check_luau(rel, src))
    if errors:
        raise RuntimeError("Lexical syntax check failed:\n" + "\n".join(errors[:20]))
    return f"lexical check passed ({len(paths)} files; install luau-compile for full verification)"


def format_luau_entry(item: dict, extra_fields: list[str] = None) -> str:
    parts = [
        f'path = {luau_quote(item["path"])}',
        f'name = {luau_quote(item["name"])}',
    ]
    if item.get("title"):
        parts.append(f'title = {luau_quote(item["title"])}')
    if item.get("group"):
        parts.append(f'group = {luau_quote(item["group"])}')
    if item.get("ids"):
        ids_str = ", ".join(str(x) for x in item["ids"])
        parts.append(f"ids = {{ {ids_str} }}")
    if "pinned" in item:
        parts.append(f'pinned = {"true" if item["pinned"] else "false"}')
    if extra_fields:
        parts.extend(extra_fields)
    return "        { " + ", ".join(parts) + " },"


def render_luau_index(index_data: dict) -> str:
    lines = [
        "{",
        f'    build_id = {luau_quote(index_data["build_id"])},',
        '    source_mode = "Bundle",',
        "    universal = {",
    ]
    for item in index_data["universal"]:
        lines.append(format_luau_entry(item))
    lines.append("    },")
    lines.append("    games = {")
    for item in index_data["games"]:
        lines.append(format_luau_entry(item))
    lines.append("    },")
    lines.append("    external = {")
    for item in index_data["external"]:
        lines.append(format_luau_entry(item))
    lines.append("    },")
    lines.append("}")
    return "\n".join(lines)


def prepare_module_source(rel_path: str, entry_group: str = "Utility") -> str:
    file_path = ROOT / rel_path
    raw = file_path.read_text(encoding="utf-8")

    if file_path.suffix.lower() == ".list":
        return compile_quick_list_to_luau(raw, default_group=entry_group or "Quick Addons")

    single_url = extract_single_url(raw)
    if single_url:
        return encode_url_loader(single_url)

    if rel_path.startswith("features/external/") or file_path.suffix.lower() == ".txt":
        body = strip_meta_headers(raw)
        return encode_external_urls(strip_luau_comments(body))

    return encode_external_urls(strip_luau_comments(raw))


def verify_zero_leak(bundle_text: str):
    violations = []
    for pattern, label in FORBIDDEN_DIST_PATTERNS:
        for match in pattern.finditer(bundle_text):
            line_no = bundle_text[: match.start()].count("\n") + 1
            violations.append(f"Line {line_no}: forbidden {label} ({match.group(0)!r})")
    if violations:
        raise RuntimeError(
            "Zero-Leak audit failed on production bundle:\n" + "\n".join(violations[:15])
        )


def render_dist_bundle(index_data: dict) -> str:
    module_specs = [(p, None) for p in CORE_FILES]
    for bucket in ("universal", "games", "external"):
        for entry in index_data[bucket]:
            module_specs.append((entry["path"], entry.get("group")))

    bundle_lines = [
        "do",
        "    local BUNDLE_INDEX = " + render_luau_index(index_data).replace("\n", "\n    "),
        "    local BUNDLE_MODULES = {}",
    ]

    for rel_path, entry_group in module_specs:
        prepared = prepare_module_source(rel_path, entry_group=entry_group or "Utility")
        bundle_lines.append(
            f"    BUNDLE_MODULES[{luau_quote(rel_path)}] = {encode_luau_long_string(prepared)}"
        )

    core_list_luau = ", ".join(luau_quote(p) for p in CORE_FILES)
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
            "    local function httpGetOnce(url)",
            "        local ok1, res1 = pcall(function() return game:HttpGet(url, true) end)",
            "        if ok1 and type(res1) == 'string' and #res1 > 0 and res1 ~= '404: Not Found' then return true, res1 end",
            "        local ok2, res2 = pcall(function() return game:HttpGet(url) end)",
            "        if ok2 and type(res2) == 'string' and #res2 > 0 and res2 ~= '404: Not Found' then return true, res2 end",
            "        local ok3, res3 = pcall(function() return game:HttpGetAsync(url) end)",
            "        if ok3 and type(res3) == 'string' and #res3 > 0 and res3 ~= '404: Not Found' then return true, res3 end",
            "        local reqFn = (type(request) == 'function' and request)",
            "            or (type(http_request) == 'function' and http_request)",
            "            or (type(env.request) == 'function' and env.request)",
            "            or (type(env.http_request) == 'function' and env.http_request)",
            "            or (type(syn) == 'table' and type(syn.request) == 'function' and syn.request)",
            "            or (type(http) == 'table' and type(http.request) == 'function' and http.request)",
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
            "            local UIAdapter = execCore('core/ui_adapter.lua')",
            "            local Loader = execCore('core/loader.lua')",
            "            local rootMaid = Maid.new()",
            "            local logger = Logger.new()",
            "            local state = State.new()",
            "            local config = Config.new(logger)",
            "            local ui = UIAdapter.new({ Logger = logger, Config = config, HttpGet = httpGetWithRetry })",
            "            local instance = {}",
            "            local isReloading = false",
            "            local function cleanupInstance()",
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
            "            instance.UI = ui",
            "            env.__MODULAR_UI_INSTANCE = instance",
            "            _G.__MODULAR_UI_INSTANCE = instance",
            "            ui:CreateWindow({ Title = 'Sofwan.gg', Folder = 'SofwanGG', Transparent = true, Acrylic = true, HideSearchBar = false, Size = UDim2.fromOffset(580, 420) })",
            "            local loader = Loader.new({",
            "                FetchRaw = fetchRaw,",
            "                FetchIndex = fetchIndex,",
            "                HttpGet = httpGetWithRetry,",
            "                SourceMode = 'Bundle',",
            "                Maid = rootMaid,",
            "                Logger = logger,",
            "                State = state,",
            "                Config = config,",
            "                UI = ui,",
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
            "            loader:LoadAll()",
            "            local stats = state:GetStats()",
            "            local totalLoaded = stats.universal + stats.games + stats.external",
            "            local summary = string.format('Ready (Bundle) | %d loaded', totalLoaded)",
            "            if stats.failed > 0 then summary = summary .. string.format(' | %d failed', stats.failed) end",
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


def write_dist_bundle(bundle_text: str) -> Path:
    DIST_DIR.mkdir(parents=True, exist_ok=True)
    out_path = DIST_DIR / "Sofwan.gg.lua"
    for item in list(DIST_DIR.iterdir()):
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


def collect_luau_sources(index_data: dict) -> list[Path]:
    paths = [ROOT / "main.lua"]
    paths.extend(ROOT / p for p in CORE_FILES)
    for bucket in ("universal", "games", "external"):
        for entry in index_data[bucket]:
            p = ROOT / entry["path"]
            if p.suffix.lower() in {".lua", ".luau"}:
                paths.append(p)
    return paths


def scaffold_feature(args_list: list[str]):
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
        slug = re.sub(r"[^a-z0-9_]+", "_", args_list[1].lower()).strip("_")
        title = slug.replace("_", " ").title()
        dest = FEATURES_DIR / "universal" / f"{slug}.lua"
        if dest.exists():
            raise FileExistsError(f"Already exists: {dest.relative_to(ROOT).as_posix()}")
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(
            f'''return {{
    Name = "{title}",
    Order = 50,
    Enabled = true,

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
        slug = re.sub(r"[^a-z0-9_]+", "_", args_list[2].lower()).strip("_")
        title = slug.replace("_", " ").title()
        dest = FEATURES_DIR / "games" / place_id / f"{slug}.lua"
        if dest.exists():
            raise FileExistsError(f"Already exists: {dest.relative_to(ROOT).as_posix()}")
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(
            f'''-- @placeid: {place_id}
return {{
    Name = "{title}",
    PlaceIds = {{ {place_id} }},
    Order = 50,
    Enabled = true,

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
        slug = re.sub(r"[^a-z0-9_]+", "_", args_list[2].lower()).strip("_")
        url = args_list[3].strip()
        title = slug.replace("_", " ").title()
        dest = FEATURES_DIR / "external" / f"{slug}.txt"
        if dest.exists():
            raise FileExistsError(f"Already exists: {dest.relative_to(ROOT).as_posix()}")
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(
            f"-- @title: {title}\n-- @group: {group}\n{url}\n",
            encoding="utf-8",
        )
        return dest
    if kind == "list" and len(args_list) >= 4:
        group = args_list[1].strip()
        title = args_list[2].strip()
        url = args_list[3].strip()
        place_id = re.sub(r"\D+", "", args_list[4]) if len(args_list) >= 5 else ""
        dest = FEATURES_DIR / "external" / "quick_list.list"
        dest.parent.mkdir(parents=True, exist_ok=True)
        line = f"{title} = {url}" + (f" | {place_id}" if place_id else "")
        existing = dest.read_text(encoding="utf-8") if dest.exists() else ""
        block = f"\n[{group}]\n{line}\n"
        dest.write_text(existing.rstrip() + "\n" + block, encoding="utf-8")
        return dest
    raise ValueError("Invalid --new arguments. Use universal|game|external|list.")


def main():
    parser = argparse.ArgumentParser(description="Build manifest.json and dist/Sofwan.gg.lua")
    parser.add_argument("--run-number", default=os.environ.get("GITHUB_RUN_NUMBER") or "1")
    parser.add_argument("--sha", default=os.environ.get("GITHUB_SHA") or "local")
    parser.add_argument("--check", action="store_true", help="Validate only without writing outputs")
    parser.add_argument(
        "--strict-external",
        action="store_true",
        help="Fail if any external URL is not pinned to a 40-char commit SHA",
    )
    parser.add_argument(
        "--new",
        nargs="+",
        metavar="ARG",
        help="Scaffold a feature: universal <name> | game <placeid> <name> | external <group> <name> <url> | list <group> <title> <url> [placeid]",
    )
    args = parser.parse_args()

    if args.new:
        created = scaffold_feature(args.new)
        print(f"Updated {created.relative_to(ROOT).as_posix()}")
        return

    full_sha = str(args.sha).strip() or "local"
    index_data = build_index(str(args.run_number), full_sha)
    syntax_status = validate_syntax(collect_luau_sources(index_data))
    check_external_pinning(index_data, strict=args.strict_external)
    bundle_text = render_dist_bundle(index_data)

    if args.check:
        print(f"Check OK (build {index_data['build_id']}, {syntax_status}, zero-leak verified).")
        return

    with (ROOT / "manifest.json").open("w", encoding="utf-8") as f:
        json.dump(index_data, f, indent=2)
        f.write("\n")

    dist_file = write_dist_bundle(bundle_text)
    print(
        f"Built {dist_file.relative_to(ROOT).as_posix()} cleanly "
        f"(build {index_data['build_id']}, {syntax_status})."
    )


if __name__ == "__main__":
    main()
