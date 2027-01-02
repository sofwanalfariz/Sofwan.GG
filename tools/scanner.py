#!/usr/bin/env python3
"""
Repository plugin scanner for Sofwan.GG 2.0.
Discovers plugins across features/universal/, features/games/, features/external/,
root features/, and quick_list.list (including nested directories), tracks incremental
changes (added, modified, deleted, renamed), and detects collisions & duplicate hashes.
"""

from __future__ import annotations

import json
import re
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

from analyzer import (
    analyze_plugin_file,
    compute_git_blob_sha,
    compute_sha256_text,
    parse_int_list,
    parse_quick_list,
    slugify,
)

VALID_EXTS = {".lua", ".luau", ".txt", ".list"}

CORE_FILES: list[tuple[str, str, str]] = [
    ("Core.Maid", "core/maid.lua", "core"),
    ("Core.Logger", "core/logger.lua", "core"),
    ("Core.State", "core/state.lua", "core"),
    ("Core.Config", "core/config.lua", "core"),
    ("Core.Security", "core/security.lua", "core"),
    ("Core.Cache", "core/cache.lua", "core"),
    ("Core.Analyzer", "core/analyzer.lua", "core"),
    ("Core.Intelligence.Lexer", "core/intelligence/parser/lexer.lua", "core"),
    ("Core.Intelligence.AstParser", "core/intelligence/parser/ast_parser.lua", "core"),
    ("Core.Intelligence.RobloxApiData", "core/intelligence/roblox/api_data.lua", "core"),
    ("Core.Intelligence.RobloxKB", "core/intelligence/roblox/knowledge.lua", "core"),
    ("Core.Intelligence.Scope", "core/intelligence/analysis/scope.lua", "core"),
    ("Core.Intelligence.DataFlow", "core/intelligence/analysis/dataflow.lua", "core"),
    ("Core.Intelligence.ControlFlow", "core/intelligence/analysis/controlflow.lua", "core"),
    ("Core.Intelligence.CallGraph", "core/intelligence/analysis/callgraph.lua", "core"),
    ("Core.Intelligence.SideEffects", "core/intelligence/analysis/sideeffects.lua", "core"),
    ("Core.Intelligence.Behavior", "core/intelligence/analysis/behavior.lua", "core"),
    ("Core.Intelligence.Confidence", "core/intelligence/analysis/confidence.lua", "core"),
    ("Core.Intelligence.Mapper", "core/intelligence/analysis/mapper.lua", "core"),
    ("Core.Intelligence", "core/intelligence/init.lua", "core"),
    ("Core.Intelligence.MultiModule", "core/intelligence/analysis/multimodule.lua", "core"),
    ("Core.SmartAnalyzer", "core/smart_analyzer.lua", "core"),
    ("Core.Discovery", "core/discovery.lua", "core"),
    ("Core.Dependency", "core/dependency.lua", "core"),
    ("Core.Updater", "core/updater.lua", "core"),
    ("Core.UI", "core/ui_adapter.lua", "ui"),
    ("Core.UIGenerator.Binding", "core/ui_generator/binding_engine.lua", "ui"),
    ("Core.UIGenerator.Callback", "core/ui_generator/callback_factory.lua", "ui"),
    ("Core.UIGenerator.Layout", "core/ui_generator/layout_engine.lua", "ui"),
    ("Core.UIGenerator.ControlFactory", "core/ui_generator/control_factory.lua", "ui"),
    ("Core.UIGenerator.Preview", "core/ui_generator/preview.lua", "ui"),
    ("Core.UIGenerator.Exporter", "core/ui_generator/exporter.lua", "ui"),
    ("Core.UIGenerator.Studio", "core/ui_generator/editor.lua", "ui"),
    ("Core.AutoUI", "core/auto_ui.lua", "ui"),
    ("Core.Loader", "core/loader.lua", "core"),
]


def is_ignored_path(rel_parts: tuple[str, ...]) -> bool:
    return any(part.startswith("_") or part.startswith(".") for part in rel_parts)


def iter_bucket_files(subdir: Path) -> list[Path]:
    if not subdir.exists():
        return []
    found: list[Path] = []
    for path in subdir.rglob("*"):
        if not path.is_file():
            continue
        if path.suffix.lower() not in VALID_EXTS:
            continue
        rel = path.relative_to(subdir)
        if is_ignored_path(rel.parts):
            continue
        found.append(path)
    return sorted(found, key=lambda p: p.as_posix())


def iter_root_feature_files(features_dir: Path) -> list[Path]:
    if not features_dir.exists():
        return []
    found: list[Path] = []
    for path in features_dir.iterdir():
        if not path.is_file():
            continue
        if path.suffix.lower() not in VALID_EXTS:
            continue
        if path.name.startswith("_") or path.name.startswith("."):
            continue
        found.append(path)
    return sorted(found, key=lambda p: p.as_posix())


def extract_game_folder_ids(file_path: Path, games_root: Path) -> list[int]:
    ids: list[int] = []
    rel = file_path.relative_to(games_root)
    for part in rel.parts[:-1]:
        ids.extend(parse_int_list(part))
    return sorted(set(ids))


def scan_core_files(root: Path, core_version: str = "2.0.0") -> tuple[list[dict[str, Any]], dict[str, str]]:
    core_records: list[dict[str, Any]] = []
    blobs: dict[str, str] = {}
    for core_id, rel_path, scope in CORE_FILES:
        p = root / rel_path
        if not p.exists():
            continue
        raw = p.read_text(encoding="utf-8", errors="ignore")
        sha256_hex = compute_sha256_text(raw)
        blob_sha = compute_git_blob_sha(raw)
        blobs[rel_path] = blob_sha
        core_records.append(
            {
                "id": core_id,
                "path": rel_path,
                "version": core_version,
                "sha256": sha256_hex,
                "blobSha": blob_sha,
                "scope": scope,
            }
        )
    return core_records, blobs


def load_previous_manifest(root: Path) -> dict[str, Any] | None:
    for candidate in (root / "registry" / "manifest.json", root / "manifest.json"):
        if candidate.exists():
            try:
                data = json.loads(candidate.read_text(encoding="utf-8"))
                if isinstance(data, dict):
                    return data
            except (OSError, json.JSONDecodeError):
                pass
    return None


def compute_incremental_delta(
    prev_plugins: list[dict[str, Any]],
    curr_plugins: list[dict[str, Any]],
) -> dict[str, list[dict[str, Any]]]:
    prev_by_id = {p["id"]: p for p in prev_plugins if isinstance(p, dict) and "id" in p}
    curr_by_id = {p["id"]: p for p in curr_plugins if isinstance(p, dict) and "id" in p}

    removed_ids = sorted(set(prev_by_id) - set(curr_by_id))
    added_ids = sorted(set(curr_by_id) - set(prev_by_id))
    common_ids = sorted(set(prev_by_id) & set(curr_by_id))

    # Detect renames by matching SHA-256 between removed and added plugins
    removed_by_sha: dict[str, list[str]] = {}
    for rid in removed_ids:
        sha = prev_by_id[rid].get("sha256", "")
        if sha:
            removed_by_sha.setdefault(sha, []).append(rid)

    renamed: list[dict[str, Any]] = []
    matched_added: set[str] = set()
    matched_removed: set[str] = set()

    for aid in added_ids:
        sha = curr_by_id[aid].get("sha256", "")
        if sha and removed_by_sha.get(sha):
            old_id = removed_by_sha[sha].pop(0)
            renamed.append(
                {
                    "fromId": old_id,
                    "toId": aid,
                    "fromPath": prev_by_id[old_id].get("path"),
                    "toPath": curr_by_id[aid].get("path"),
                    "sha256": sha,
                }
            )
            matched_added.add(aid)
            matched_removed.add(old_id)

    added = [
        {"id": aid, "name": curr_by_id[aid]["name"], "path": curr_by_id[aid]["path"]}
        for aid in added_ids
        if aid not in matched_added
    ]
    deleted = [
        {"id": rid, "name": prev_by_id[rid].get("name", rid), "path": prev_by_id[rid].get("path", "")}
        for rid in removed_ids
        if rid not in matched_removed
    ]
    modified = [
        {
            "id": cid,
            "name": curr_by_id[cid]["name"],
            "path": curr_by_id[cid]["path"],
            "fromSha": prev_by_id[cid].get("sha256", "")[:12],
            "toSha": curr_by_id[cid].get("sha256", "")[:12],
        }
        for cid in common_ids
        if prev_by_id[cid].get("sha256") != curr_by_id[cid].get("sha256")
    ]

    return {
        "added": added,
        "modified": modified,
        "deleted": deleted,
        "renamed": renamed,
    }


def scan_repository(root: Path, updated_at: str | None = None) -> dict[str, Any]:
    """
    Scan the entire repository for core modules and plugins.
    Returns structured scan report with plugins, core, blobs, collisions, duplicate hashes, and delta.
    """
    features_dir = root / "features"
    now_iso = updated_at or datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")

    core_records, blobs = scan_core_files(root)
    plugins: list[dict[str, Any]] = []
    quick_list_entries: list[dict[str, Any]] = []

    def process_file(path: Path, bucket: str, folder_group: str | None = None, folder_ids: list[int] | None = None):
        rel_posix = path.relative_to(root).as_posix()
        raw = path.read_text(encoding="utf-8", errors="ignore")
        rec = analyze_plugin_file(
            rel_path=rel_posix,
            bucket=bucket,
            raw_text=raw,
            folder_group=folder_group,
            folder_ids=folder_ids,
            updated_at=now_iso,
        )
        blobs[rel_posix] = rec["blobSha"]
        plugins.append(rec)

        if path.suffix.lower() == ".list":
            parsed_items = parse_quick_list(raw, default_group=rec.get("section") or "Utility")
            for idx, item in enumerate(parsed_items, 1):
                quick_list_entries.append(
                    {
                        "listPath": rel_posix,
                        "index": idx,
                        "id": f"list.{slugify(path.stem)}.{slugify(item['title'])}",
                        "title": item["title"],
                        "group": item["group"],
                        "ids": item["ids"],
                        "isUrl": item["is_url"],
                        "payload": item["payload"],
                        "pinned": item["pinned"],
                    }
                )

    universal_root = features_dir / "universal"
    for p in iter_bucket_files(universal_root):
        rel = p.relative_to(universal_root)
        group = " / ".join(rel.parts[:-1]) if len(rel.parts) > 1 else None
        process_file(p, "universal", folder_group=group)

    games_root = features_dir / "games"
    for p in iter_bucket_files(games_root):
        rel = p.relative_to(games_root)
        folder_ids = extract_game_folder_ids(p, games_root)
        group = " / ".join(rel.parts[1:-1]) if len(rel.parts) > 2 else None
        process_file(p, "games", folder_group=group, folder_ids=folder_ids)

    external_root = features_dir / "external"
    for p in iter_bucket_files(external_root):
        rel = p.relative_to(external_root)
        group = " / ".join(rel.parts[:-1]) if len(rel.parts) > 1 else None
        process_file(p, "external", folder_group=group)

    for p in iter_root_feature_files(features_dir):
        bucket = "external" if p.suffix.lower() in {".txt", ".list"} else "universal"
        process_file(p, bucket)

    plugins.sort(key=lambda r: (r["sourceBucket"], r["path"]))

    # Detect ID collisions, name collisions, and duplicate content hashes
    id_map: dict[str, list[str]] = {}
    name_map: dict[str, list[str]] = {}
    hash_map: dict[str, list[str]] = {}
    for rec in plugins:
        id_map.setdefault(rec["id"], []).append(rec["path"])
        name_map.setdefault(rec["name"].lower(), []).append(rec["path"])
        if not rec.get("_cleanBodyEmpty"):
            hash_map.setdefault(rec["sha256"], []).append(rec["path"])

    duplicate_ids = {k: v for k, v in id_map.items() if len(v) > 1}
    name_collisions = {k: v for k, v in name_map.items() if len(v) > 1}
    duplicate_hashes = {k: v for k, v in hash_map.items() if len(v) > 1}

    # Incremental delta against previous registry/manifest.json
    prev_manifest = load_previous_manifest(root)
    prev_plugins = prev_manifest.get("plugins", []) if isinstance(prev_manifest, dict) else []
    delta = compute_incremental_delta(prev_plugins, plugins)

    return {
        "updatedAt": now_iso,
        "core": core_records,
        "plugins": plugins,
        "quickListEntries": quick_list_entries,
        "blobs": blobs,
        "duplicateIds": duplicate_ids,
        "nameCollisions": name_collisions,
        "duplicateHashes": duplicate_hashes,
        "delta": delta,
    }
