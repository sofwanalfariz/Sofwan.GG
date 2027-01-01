# Sofwan.GG 2.0 — Migration Plan

This plan defines the incremental, zero-breakage upgrade from **Sofwan.GG 1.x** to **Sofwan.GG 2.0**.

---

## 1. Guiding Principles

1. **Backward Compatibility First:** Existing `features/universal/*.lua`, `features/external/*.txt`, `features/external/quick_list.list`, root `manifest.json`, and `tools/build_dist.py` CLI remain 100% operational.
2. **Zero Paid Infrastructure:** Entire automation, registry, validation, caching, and update stack runs on GitHub Repository + GitHub Actions + GitHub API/Raw + local executor filesystem + Python stdlib + Luau.
3. **Zero-Leak Compliance Preserved:** `core/*.lua` and `dist/Sofwan.gg.lua` never emit plaintext repository URLs, tokens, private info, or forbidden terms in UI or production bundles.
4. **Modular Separation of Concerns:** Split monolithic build & bootstrap logic into focused, testable modules in `tools/` and `core/`.

---

## 2. Incremental Migration Phases

| Phase | Deliverables | Compatibility Strategy |
| --- | --- | --- |
| **Phase 0** | `docs/ARCHITECTURE_AUDIT.md`, `docs/MIGRATION_PLAN.md`, `docs/IMPLEMENTATION_STATUS.md` | Read-only audit before code changes. |
| **Phase 1** | `schemas/plugin.schema.json`, `schemas/registry.schema.json`, SUPF metadata spec | SUPF block headers (`--[[ @name: ... ]]`) parsed alongside legacy `-- @title:` / `-- @group:` tags. |
| **Phase 3–5 (Toolchain)** | `tools/analyzer.py`, `tools/scanner.py`, `tools/validator.py`, `tools/builder.py`, `registry/*.json` | `tools/build_dist.py` delegates to `tools/builder.py` and keeps root `manifest.json` synced with `registry/manifest.json`. |
| **Phase 10 (Security)** | `core/security.lua` | Pure-Luau SHA-256, URL scheme validation, metadata validation, quarantine isolation, explicit execution consent. |
| **Phase 9 (Cache)** | `core/cache.lua` | Capability-detected filesystem cache (`SofwanGG/cache/`) with SHA-256 corruption checks, atomic replacement, pruning, and in-memory fallback. |
| **Phase 3 (Runtime Analyzer)** | `core/analyzer.lua` | Deterministic SUPF + legacy header parsing, header stripping, type/category classification with confidence/evidence, `.list` parsing. |
| **Phase 2 (Discovery)** | `core/discovery.lua` | Live tree + ETag conditional discovery + registry fallback + diffing (`added`/`modified`/`deleted`/`renamed`) + unvalidated vs validated status tracking. |
| **Phase 6 (Dependencies)** | `core/dependency.lua` | Semver range matching, existence checks, circular dependency detection, topological resolution ordering. |
| **Phase 8 (Updater)** | `core/updater.lua` | Channel support (`stable`/`beta`/`dev`), update preview separated by scope (`core`/`plugin`/`registry`/`ui`), SHA-256 check, atomic cache update, rollback snapshots. |
| **Phase 7 (Smart UI)** | Upgraded `core/ui_adapter.lua` | Adds `Textbox` alias, `ColorPicker`, schema safety, duplicate mount guard while preserving `SofwanGlass` & all existing controls. |
| **Phase 12 (Catalog & Loader)** | Upgraded `core/loader.lua` & `main.lua` | Adds searchable/filterable **Catalog** tab, favorites & enable/disable toggles, Updater preview/rollback controls, dependency-ordered mounting, quarantine reporting. |
| **Phase 11 (GitHub Actions)** | `.github/workflows/validate.yml`, `auto-register.yml`, `release.yml` | Minimal permissions, pinned actions, `luau-compile` required in CI, runs Python + Luau automated test suites, loop-safe `[skip ci]`. |
| **Phase 13 (Tests & Docs)** | `tests/test_toolchain.py`, `tests/test_runtime.luau`, `tests/run_luau_tests.py`, `docs/*.md`, `README.md` | Full offline automated tests with mocked HTTP & filesystem adapters. |

---

## 3. Rollback Strategy

- **Runtime Rollback:** `core/updater.lua` stores a verified pre-update snapshot allowing immediate in-game rollback from `Settings -> Rollback`.
- **Repository Rollback:** All changes are committed on a dedicated working branch (`feat/sofwangg-2.0`) without force-pushing or mutating `main` directly until reviewed/merged.
- **Registry Rollback:** Root `manifest.json` and `registry/manifest.json` retain `commit` SHA pinning so rolling back `commit` reverts remote loaders immediately.
