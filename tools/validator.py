#!/usr/bin/env python3
"""
Validator for Sofwan.GG 2.0:
- Pure-stdlib JSON Schema validator (schemas/plugin.schema.json & schemas/registry.schema.json)
- Luau syntax validator via `luau-compile --binary` (never pretends compile succeeded when unavailable)
- Metadata, URL scheme, duplicate ID/hash, and dependency graph validator (missing & circular cycles)
- Security static audit and plugin quarantine classification
"""

from __future__ import annotations

import json
import re
import shutil
import subprocess
from pathlib import Path
from typing import Any
from urllib.parse import urlparse

from analyzer import CATEGORIES, PLUGIN_TYPES, SEMVER_RE

BUILTIN_CORE_VERSIONS: dict[str, str] = {
    "Core.Maid": "2.1.0",
    "Core.Logger": "2.1.0",
    "Core.State": "2.1.0",
    "Core.Config": "2.1.0",
    "Core.Security": "2.1.0",
    "Core.Cache": "2.1.0",
    "Core.Analyzer": "2.1.0",
    "Core.Intelligence.Lexer": "2.1.0",
    "Core.Intelligence.AstParser": "2.1.0",
    "Core.Intelligence.RobloxApiData": "2.1.0",
    "Core.Intelligence.RobloxKB": "2.1.0",
    "Core.Intelligence.Scope": "2.1.0",
    "Core.Intelligence.DataFlow": "2.1.0",
    "Core.Intelligence.ControlFlow": "2.1.0",
    "Core.Intelligence.CallGraph": "2.1.0",
    "Core.Intelligence.SideEffects": "2.1.0",
    "Core.Intelligence.Behavior": "2.1.0",
    "Core.Intelligence.Confidence": "2.1.0",
    "Core.Intelligence.Mapper": "2.1.0",
    "Core.Intelligence": "2.1.0",
    "Core.Intelligence.MultiModule": "2.1.0",
    "Core.SmartAnalyzer": "2.1.0",
    "Core.Discovery": "2.1.0",
    "Core.Dependency": "2.1.0",
    "Core.Updater": "2.1.0",
    "Core.UI": "2.1.0",
    "Core.UIGenerator.Binding": "2.1.0",
    "Core.UIGenerator.Callback": "2.1.0",
    "Core.UIGenerator.Layout": "2.1.0",
    "Core.UIGenerator.ControlFactory": "2.1.0",
    "Core.UIGenerator.Preview": "2.1.0",
    "Core.UIGenerator.Exporter": "2.1.0",
    "Core.UIGenerator.Studio": "2.1.0",
    "Core.AutoUI": "2.1.0",
    "Core.Loader": "2.1.0",
}

DEP_SPEC_RE = re.compile(r"^([A-Za-z0-9_.-]+)(?:\s*(>=|<=|>|<|=|\^|~)\s*(\d+\.\d+\.\d+))?$")


def parse_semver(ver: str) -> tuple[int, int, int] | None:
    m = re.match(r"^(\d+)\.(\d+)\.(\d+)", str(ver or "").strip())
    if not m:
        return None
    return int(m.group(1)), int(m.group(2)), int(m.group(3))


def satisfies_semver(actual: str, op: str | None, required: str | None) -> bool:
    if not op or not required:
        return True
    a = parse_semver(actual)
    r = parse_semver(required)
    if a is None or r is None:
        return False
    if op == ">=":
        return a >= r
    if op == "<=":
        return a <= r
    if op == ">":
        return a > r
    if op == "<":
        return a < r
    if op == "=":
        return a == r
    if op == "^":
        return a >= r and a[0] == r[0]
    if op == "~":
        return a >= r and a[0] == r[0] and a[1] == r[1]
    return False


def validate_against_schema(data: Any, schema: dict[str, Any], path: str = "$") -> list[str]:
    """Minimal deterministic JSON Schema validator (pure stdlib)."""
    errors: list[str] = []
    expected_type = schema.get("type")

    if expected_type == "object":
        if not isinstance(data, dict):
            return [f"{path}: expected object, got {type(data).__name__}"]
        for req in schema.get("required", []):
            if req not in data:
                errors.append(f"{path}: missing required field '{req}'")
        props = schema.get("properties", {})
        for key, subschema in props.items():
            if key in data and data[key] is not None:
                errors.extend(validate_against_schema(data[key], subschema, f"{path}.{key}"))
    elif expected_type == "array":
        if not isinstance(data, list):
            return [f"{path}: expected array, got {type(data).__name__}"]
        item_schema = schema.get("items")
        if isinstance(item_schema, dict):
            for idx, item in enumerate(data):
                errors.extend(validate_against_schema(item, item_schema, f"{path}[{idx}]"))
    elif expected_type == "string":
        if not isinstance(data, str):
            return [f"{path}: expected string, got {type(data).__name__}"]
        if "minLength" in schema and len(data) < schema["minLength"]:
            errors.append(f"{path}: length {len(data)} < minLength {schema['minLength']}")
        if "enum" in schema and data not in schema["enum"]:
            errors.append(f"{path}: value {data!r} not in {schema['enum']}")
        if "pattern" in schema and not re.match(schema["pattern"], data):
            errors.append(f"{path}: value {data!r} does not match pattern {schema['pattern']}")
    elif expected_type == "integer":
        if not isinstance(data, int) or isinstance(data, bool):
            return [f"{path}: expected integer, got {type(data).__name__}"]
    elif expected_type == "number":
        if not isinstance(data, (int, float)) or isinstance(data, bool):
            return [f"{path}: expected number, got {type(data).__name__}"]
    elif expected_type == "boolean":
        if not isinstance(data, bool):
            return [f"{path}: expected boolean, got {type(data).__name__}"]

    return errors


def validate_url(url: str) -> tuple[bool, str | None]:
    if not isinstance(url, str) or not url.strip():
        return False, "Empty URL"
    if any(ch.isspace() for ch in url):
        return False, "URL contains whitespace"
    parsed = urlparse(url)
    if parsed.scheme not in ("https", "http"):
        return False, f"Disallowed URL scheme: {parsed.scheme!r}"
    if not parsed.netloc:
        return False, "URL missing host"
    return True, None


def match_long_bracket(src: str, pos: int) -> int | None:
    if pos >= len(src) or src[pos] != "[":
        return None
    j = pos + 1
    while j < len(src) and src[j] == "=":
        j += 1
    if j < len(src) and src[j] == "[":
        return j - (pos + 1)
    return None


def lexical_check_luau(rel_path: str, src: str) -> list[str]:
    errors: list[str] = []
    i = 0
    n = len(src)
    tokens: list[tuple[str, int, str, str]] = []
    paren = brace = bracket = 0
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
            m_prev = re.search(r"\b([A-Za-z_][A-Za-z0-9_]*)$", src[max(0, prev_idx - 15) : prev_idx + 1])
            prev_exact = m_prev.group(1) if m_prev else ""
            tokens.append((word, line_no, prev_ch, prev_exact))
            continue
        i += 1

    if paren != 0:
        errors.append(f"{rel_path}: unbalanced parentheses ({paren})")
    if brace != 0:
        errors.append(f"{rel_path}: unbalanced braces ({brace})")
    if bracket != 0:
        errors.append(f"{rel_path}: unbalanced brackets ({bracket})")

    stack: list[tuple[str, int]] = []
    pending_loop_do = 0
    expr_prev_words = {"return", "and", "or", "not"}
    expr_prev_chars = {"=", "(", ",", "{", "+", "-", "*", "/", "%", "^"}
    for word, ln, prev_ch, prev_exact in tokens:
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
            if not ((prev_ch in expr_prev_chars) or (prev_exact in expr_prev_words)):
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


def check_luau_syntax_file(path: Path, root: Path, luau_bin: str | None) -> tuple[bool, str | None]:
    rel = path.relative_to(root).as_posix()
    if luau_bin:
        proc = subprocess.run(
            [luau_bin, "--binary", str(path)],
            stdout=subprocess.DEVNULL,
            stderr=subprocess.PIPE,
            text=True,
            check=False,
        )
        if proc.returncode != 0:
            return False, proc.stderr.strip() or "luau-compile error"
        return True, None
    errs = lexical_check_luau(rel, path.read_text(encoding="utf-8", errors="ignore"))
    if errs:
        return False, "; ".join(errs[:5])
    return True, None


def validate_dependencies(plugins: list[dict[str, Any]]) -> dict[str, Any]:
    """
    Validate existence, semver compatibility, circular cycles, and topological order
    across all plugins and built-in Core providers.
    """
    providers: dict[str, str] = dict(BUILTIN_CORE_VERSIONS)
    for p in plugins:
        providers[p["id"]] = p.get("version", "1.0.0")

    per_plugin_errors: dict[str, list[str]] = {p["id"]: [] for p in plugins}
    graph: dict[str, list[str]] = {}

    for p in plugins:
        pid = p["id"]
        edges: list[str] = []
        for raw_dep in p.get("dependencies", []):
            m = DEP_SPEC_RE.match(str(raw_dep).strip())
            if not m:
                per_plugin_errors[pid].append(f"Invalid dependency spec: {raw_dep!r}")
                continue
            dep_id, op, req_ver = m.group(1), m.group(2), m.group(3)
            if dep_id == pid:
                per_plugin_errors[pid].append(f"Self-dependency cycle: {pid}")
                continue
            if dep_id not in providers:
                per_plugin_errors[pid].append(f"Missing dependency: {dep_id}")
                continue
            if op and req_ver and not satisfies_semver(providers[dep_id], op, req_ver):
                per_plugin_errors[pid].append(
                    f"Incompatible dependency version: {dep_id} requires {op}{req_ver}, found {providers[dep_id]}"
                )
                continue
            if dep_id not in BUILTIN_CORE_VERSIONS:
                edges.append(dep_id)
        graph[pid] = edges

    # Cycle detection + topological ordering (DFS)
    state: dict[str, int] = {}  # 0=unvisited, 1=visiting, 2=done
    order: list[str] = []
    cycles: list[list[str]] = []

    def dfs(node: str, stack_path: list[str]) -> None:
        state[node] = 1
        for nxt in graph.get(node, []):
            if state.get(nxt, 0) == 1:
                idx = stack_path.index(nxt) if nxt in stack_path else 0
                cycle = stack_path[idx:] + [nxt]
                cycles.append(cycle)
                cycle_str = " -> ".join(cycle)
                for member in cycle:
                    if member in per_plugin_errors:
                        msg = f"Circular dependency: {cycle_str}"
                        if msg not in per_plugin_errors[member]:
                            per_plugin_errors[member].append(msg)
            elif state.get(nxt, 0) == 0:
                dfs(nxt, stack_path + [nxt])
        state[node] = 2
        order.append(node)

    for pid in sorted(graph):
        if state.get(pid, 0) == 0:
            dfs(pid, [pid])

    return {
        "providers": providers,
        "graph": graph,
        "order": order,
        "cycles": cycles,
        "errors": {k: v for k, v in per_plugin_errors.items() if v},
    }


def validate_scan(
    root: Path,
    scan_result: dict[str, Any],
    require_luau: bool = False,
    strict_external: bool = False,
) -> dict[str, Any]:
    """
    Validate core files, all scanned plugins, dependencies, duplicates, and schemas.
    Separates valid plugins from quarantined plugins.
    """
    luau_bin = shutil.which("luau-compile")
    if require_luau and not luau_bin:
        raise RuntimeError(
            "luau-compile is required (--require-luau) but was not found on PATH; refusing to fake syntax verification."
        )

    plugin_schema_path = root / "schemas" / "plugin.schema.json"
    plugin_schema = (
        json.loads(plugin_schema_path.read_text(encoding="utf-8"))
        if plugin_schema_path.exists()
        else None
    )

    core_errors: list[str] = []
    # Check main.lua and all core/*.lua files strictly
    core_luau_paths = [root / "main.lua"] + [root / c["path"] for c in scan_result["core"]]
    for p in core_luau_paths:
        if not p.exists():
            core_errors.append(f"Missing core file: {p.relative_to(root).as_posix()}")
            continue
        ok, err = check_luau_syntax_file(p, root, luau_bin)
        if not ok:
            core_errors.append(f"{p.relative_to(root).as_posix()}: {err}")

    plugins = scan_result["plugins"]
    dep_report = validate_dependencies(plugins)
    dup_ids = scan_result.get("duplicateIds", {})
    dup_hashes = scan_result.get("duplicateHashes", {})

    validated: list[dict[str, Any]] = []
    quarantined: list[dict[str, Any]] = []
    warnings: list[str] = []

    for h, paths in dup_hashes.items():
        warnings.append(f"Duplicate content hash ({h[:12]}): {', '.join(paths)}")
    for nm, paths in scan_result.get("nameCollisions", {}).items():
        warnings.append(f"Name collision ({nm!r}): {', '.join(paths)}")

    for rec in plugins:
        errs: list[str] = []
        rel_path = rec["path"]
        file_path = root / rel_path
        ext = file_path.suffix.lower()

        # Metadata checks
        if rec.get("_metaWarnings"):
            errs.extend(rec["_metaWarnings"])
        if rec.get("_rawType") and rec["_rawType"] not in PLUGIN_TYPES:
            errs.append(f"Invalid @type: {rec['_rawType']!r}")
        if not SEMVER_RE.match(str(rec.get("version", ""))):
            errs.append(f"Invalid semver version: {rec.get('version')!r}")
        if rec.get("category") not in CATEGORIES:
            errs.append(f"Invalid category: {rec.get('category')!r}")
        if rec.get("_cleanBodyEmpty"):
            errs.append("Empty plugin body")

        # Duplicate ID check
        if rec["id"] in dup_ids:
            errs.append(f"Duplicate plugin ID {rec['id']!r}: {', '.join(dup_ids[rec['id']])}")

        # URL scheme check for URL plugins & quick_list entries
        single_url = rec.get("_singleUrl")
        if single_url:
            ok_url, url_err = validate_url(single_url)
            if not ok_url:
                errs.append(f"Invalid URL: {url_err}")
            elif not rec.get("pinned"):
                msg = f"{rel_path}: external URL is not commit-pinned (dynamic source)"
                warnings.append(msg)
                if strict_external:
                    errs.append(msg)
        elif ext == ".txt":
            raw_txt = file_path.read_text(encoding="utf-8", errors="ignore").strip()
            if re.match(r"^(?:javascript|file|data|vbscript):", raw_txt, re.IGNORECASE):
                errs.append(f"Disallowed URL scheme in text addon: {raw_txt.split(':', 1)[0]!r}")
        elif ext == ".list":
            for item in scan_result.get("quickListEntries", []):
                if item["listPath"] != rel_path:
                    continue
                if item["isUrl"]:
                    ok_url, url_err = validate_url(item["payload"])
                    if not ok_url:
                        errs.append(f"{rel_path} ({item['title']}): {url_err}")
                    elif not item["pinned"]:
                        msg = f"{rel_path} ({item['title']}): external URL is not commit-pinned (dynamic source)"
                        warnings.append(msg)
                        if strict_external:
                            errs.append(msg)
        elif rec.get("sourceBucket") == "external" and not rec.get("pinned"):
            msg = f"{rel_path}: embedded URL is not commit-pinned (dynamic source)"
            warnings.append(msg)
            if strict_external:
                errs.append(msg)

        # Luau syntax check for .lua/.luau files
        if ext in (".lua", ".luau"):
            ok_syn, syn_err = check_luau_syntax_file(file_path, root, luau_bin)
            if not ok_syn:
                errs.append(f"Luau syntax error: {syn_err}")

        # Dependency errors
        if rec["id"] in dep_report["errors"]:
            errs.extend(dep_report["errors"][rec["id"]])

        # Build clean public plugin record (strip internal _* fields)
        clean_rec = {k: v for k, v in rec.items() if not k.startswith("_")}
        if errs:
            clean_rec["validationStatus"] = "quarantined"
            clean_rec["validationErrors"] = errs
            clean_rec["enabled"] = False
            quarantined.append(clean_rec)
        else:
            clean_rec["validationStatus"] = "published"
            clean_rec["validationErrors"] = []
            if plugin_schema:
                schema_errs = validate_against_schema(clean_rec, plugin_schema, path=clean_rec["id"])
                if schema_errs:
                    clean_rec["validationStatus"] = "quarantined"
                    clean_rec["validationErrors"] = schema_errs
                    clean_rec["enabled"] = False
                    quarantined.append(clean_rec)
                    continue
            validated.append(clean_rec)

    syntax_mode = (
        f"luau-compile verified ({len(core_luau_paths)} core + lua plugins)"
        if luau_bin
        else "UNVERIFIED (luau-compile unavailable; lexical-only check)"
    )

    return {
        "luauVerified": bool(luau_bin),
        "syntaxStatus": syntax_mode,
        "coreErrors": core_errors,
        "validated": validated,
        "quarantined": quarantined,
        "warnings": warnings,
        "dependencies": dep_report,
    }
