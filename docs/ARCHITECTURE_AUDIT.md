# Sofwan.GG 2.0 — Architecture Audit (Phase 0)

**Audit Date:** 2027-01-02  
**Audited Commit:** `a80dcad` (`main`)  
**Repository:** `sofwanalfariz/Sofwan.GG`

---

## 1. Existing Functionality Inventory

| Component | Path | Current Responsibility |
| --- | --- | --- |
| Remote Entrypoint | `main.lua` (25.5 KB) | Waits for `game.Loaded`, resolves base URL, fetches `manifest.json`, optionally queries GitHub Git Trees API for live file discovery, loads 6 `core/` modules, boots UI + Loader, provides atomic Hot-Reload and local bundle offline fallback. |
| Lifecycle Manager | `core/maid.lua` (2.8 KB) | Cleans `RBXScriptConnection`, `Instance`, `function`, `thread`, and child `Maid` objects. |
| Sanitized Logger | `core/logger.lua` (10.9 KB) | In-memory circular log (400 entries), white-label sanitization, executor detection, clipboard/fallback report copy. |
| Runtime State | `core/state.lua` (1.9 KB) | Tracks `Loaded`, `Failed`, `Skipped` module counts, `buildId`, and cross-module runtime key-value store. |
| Config Persistence | `core/config.lua` (5.3 KB) | Per-game JSON config persistence in `SofwanGG/configs/` with graceful in-memory fallback. |
| UI Adapter | `core/ui_adapter.lua` (33.3 KB) | Loads WindUI 1.6.66 (byte-encoded pinned commit/release), applies `SofwanGlass` theme, wraps `Toggle`, `Slider`, `Button`, `Dropdown`, `Input`, `Keybind`, `Paragraph`, `Dialog`, `Notify`. |
| Feature Loader | `core/loader.lua` (49.2 KB) | Parses inline `-- @tag:` headers, classifies `.list` / bare URL / module contract / raw script, loads universal/games/external features, builds `Settings` & `Diagnostics` tabs. |
| Build Tool | `tools/build_dist.py` (48.2 KB) | Single monolithic Python script handling scanning, lexical/luau syntax check, external URL pinning check, `manifest.json` generation, and Zero-Leak `dist/Sofwan.gg.lua` bundling. |
| CI Workflow | `.github/workflows/auto-register.yml` | Single workflow running `luau-compile`, `build_dist.py`, and committing `manifest.json` + `dist/Sofwan.gg.lua`. |
| Universal Modules | `features/universal/` | `day_lock.lua`, `movement_hub.lua`, `noclip.lua` (all working, Maid-backed). |
| External Addons | `features/external/` | `ak_admin.txt`, `infinite_yield.txt`, `speed_hub_x.txt`, `talentless.txt`, `quick_list.list`. |

---

## 2. Duplicate Implementations

1. **Metadata & Quick-List Parsing Duplicated Across Runtime & Build Tool:** Both `core/loader.lua` and `tools/build_dist.py` maintain separate regex/pattern logic for headers and `.list` parsing without a shared formal schema (`schemas/`).
2. **HTTP Capability Fallback Duplicated 3 Times:** Nearly identical multi-executor HTTP chains (`HttpGet`, `HttpGetAsync`, `request`, `http_request`, `syn.request`) exist independently in `main.lua`, `core/ui_adapter.lua`, and the generated bootstrapper in `tools/build_dist.py`.
3. **Tree/Feature Discovery Logic Embedded Directly in `main.lua`:** Repository scanning, path classification, and diffing are tightly coupled inside `main.lua` instead of a reusable `core/discovery.lua` module.

---

## 3. Broken or Fragile Modules & Missing Capabilities

1. **No Formal Plugin Standard or JSON Schema:** `manifest.json` lacks a `schemaVersion`, plugin `id`, `version`, `category`, `sha256`, `validationStatus`, `dependencies`, or `permissions`.
2. **No SHA-256 Integrity Verification:** Neither `main.lua` nor `core/loader.lua` computes or verifies SHA-256 digests for downloaded core modules, plugins, or registry payloads.
3. **No Dependency Resolution:** Modules can only check executor globals via `Requires`, not inter-module dependencies (`Dependencies = { "Core.UI", "Core.Config" }`), version ranges, missing dependency gating, or circular dependency detection.
4. **No Persistent Local Cache Manager:** `main.lua` re-downloads every core and feature file from GitHub on every execution/reload instead of caching validated payloads by SHA-256 with ETag conditional requests.
5. **No Smart Update Engine / Channels / Rollback:** Reloading unconditionally pulls `main` with no update preview, no `stable`/`beta`/`dev` channel switching, no scope separation (`core`/`plugin`/`registry`/`ui`), and no rollback snapshot if an update fails.
6. **No Quarantine or Unvalidated Execution Distinction:** Live-discovered files are treated identically to CI-validated files in `core/loader.lua` — there is no explicit `unvalidated` vs `validated` vs `published` vs `quarantined` state tracking.
7. **No Catalog / Marketplace Layer:** No searchable/filterable plugin catalog, category registry, game compatibility index, changelog, or favorites/enable-disable management.
8. **Missing Automated Test Suite in Repo:** Tests only existed as ad-hoc scratch scripts outside the repository; CI does not execute unit or Luau runtime regression tests.

---

## 4. Inconsistent Interfaces

- Legacy modules use `Tab` / `Section` / `Name` while new plugins need standardized SUPF metadata (`@name`, `@version`, `@category`, `@game`, `@placeid`, `@author`, `@description`, `@type`, `@entry`) alongside full backward compatibility.
- UI adapter supports `Input` but not `Textbox` alias or `ColorPicker`, and lacks duplicate mount guards if the same plugin/control ID is registered twice.
- `tools/build_dist.py` mixes scanning, analysis, validation, registry emission, and dist bundling into one 960-line file.

---

## 5. Security Weaknesses

- **Missing Hash Verification:** Downloaded scripts and cached files are not checked against SHA-256 digests.
- **No Dedicated URL Scheme/Policy Validator:** `extractSingleUrl` only checks `^https?://%S+$` without centralized scheme/host/suspicious-pattern screening or quarantine tracking.
- **Unvalidated Live Discovery Risk:** If a user drops a malformed or unvalidated `.lua` module returning a table (`return { Init = function() ... end }`), `Loader:_fetchModule` executes `Init` immediately without checking whether the file is CI-validated (`validationStatus == "validated"`/`"published"`).
- **No Permission Declarations:** Plugins cannot declare required permissions (`http`, `filesystem`, `metahook`, `clipboard`, `external_exec`).

---

## 6. Performance Problems

- **Repeated Uncached HTTP Downloads:** Every launch fetches `manifest.json` + GitHub Tree API + 6 core files + every feature file without ETag (`If-None-Match`) or local SHA-256 cache hits.
- **No Incremental Discovery / Changelog:** `tools/build_dist.py` rescans from scratch without tracking added/modified/deleted/renamed deltas across builds.
- **Unbounded Cache Risk (when added):** Any local cache must prune obsolete entries and reject corrupted files cleanly.

---

## 7. Runtime Compatibility Issues

- Must maintain graceful fallback across all 6 executor HTTP interfaces (`game:HttpGet`, `game:HttpGetAsync`, `request`, `http_request`, `syn.request`, `fluxus.request`) and executors without filesystem or clipboard APIs.
- Zero-Leak UI and `dist/Sofwan.gg.lua` constraints (`AGENTS.md`) forbid plaintext URLs, repo owner, platform names, UI library names, and internal terms (`manifest`, `inbox`, `agent`, `AI`) inside `core/*.lua` and `dist/Sofwan.gg.lua`.

---

## 8. Architecture to Preserve

1. **Zero-Leak White-Label UI & Dist Policy** (`AGENTS.md` Section 0).
2. **All Working Universal Features:** `features/universal/day_lock.lua`, `movement_hub.lua`, `noclip.lua`.
3. **All Existing External Addons & `quick_list.list` Syntax:** `ak_admin.txt`, `infinite_yield.txt`, `speed_hub_x.txt`, `talentless.txt`, `quick_list.list`.
4. **Maid Lifecycle Cleanup & Error Sandboxing:** Child maids per module and per toggle, `xpcall` isolation, Diagnostics report exporter.
5. **WindUI `SofwanGlass` Theme & Motion Hooks** in `core/ui_adapter.lua`.
6. **Backward Compatibility for Root `manifest.json` and `tools/build_dist.py` CLI.**
