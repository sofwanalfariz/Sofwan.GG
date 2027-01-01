# Sofwan.GG 2.0 — Intelligent Modular Script Ecosystem

Serverless, self-registering, modular Roblox script hub powered by GitHub Repository, GitHub Actions, JSON registries, SHA-256 integrity verification, local executor caching, and live auto-discovery — **zero paid servers and zero mandatory AI APIs**.

**Workflow:**
`UPLOAD FILE` → `AUTO DETECT` → `AUTO ANALYZE` → `AUTO REGISTER` → `AUTO VALIDATE` → `AUTO PUBLISH` → `LIVE DISCOVERY`

---

## Run in Executor

**Live Auto-Discovery Loader (recommended):**
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/sofwanalfariz/Sofwan.GG/main/main.lua"))()
```

**Single-File White-Label Bundle:**
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/sofwanalfariz/Sofwan.GG/main/dist/Sofwan.gg.lua"))()
```

---

## Add a Plugin (Zero Core Edits)

1. **Drop Raw Lua Script (Smart Auto UI):** Upload a plain `.lua` script into `features/universal/` (e.g., `jump_power.lua`, `fly.lua`) or `features/games/<PlaceId>/` — no module table or metadata required! The 3-stage **Smart Script Analyzer** statically inspects logic (without executing code), generates **Slider / Toggle / Button / Dropdown / Input** controls automatically, keeps execution gated behind explicit confirmation, and lets you fine-tune or override any control in the **UI Editor** tab.
2. **1-Line Quick List:** Add `Name = https://...` (or `Name = https://... | PlaceId`) inside [`features/external/quick_list.list`](features/external/quick_list.list).
3. **Full SUPF UI Module:** Add a leading `--[[ @name: ... @version: 1.0.0 @category: ... ]]` block and return `{ Name = ..., Elements = { ... } }`.

Never edit `main.lua` or `core/` to register plugins.

---

## Ecosystem Architecture

- **Schemas:** [`schemas/plugin.schema.json`](schemas/plugin.schema.json), [`schemas/registry.schema.json`](schemas/registry.schema.json)
- **Auto-Generated Registries (`registry/`):** `manifest.json`, `catalog.json`, `categories.json`, `games.json`, `dependencies.json`, `changelog.json` (plus backward-compatible root `manifest.json`)
- **Python Automation (`tools/`):** `script_analyzer.py` (3-stage static UI detector), `analyzer.py`, `scanner.py`, `validator.py`, `builder.py`, `build_dist.py`
- **Modular Luau Runtime (`core/`):** `maid`, `logger`, `state`, `config`, `security` (pure-Luau SHA-256 & quarantine), `cache` (atomic & corruption-checked), `analyzer` (SUPF parser), `smart_analyzer` (3-stage static logic-to-UI engine), `discovery` (live ETag + manifest fallback), `dependency` (semver & cycle guard), `updater` (`stable`/`beta`/`dev`, preview & rollback), `ui_adapter` (10 standardized controls + duplicate mount guard), `auto_ui` (Auto UI Generator + Safe Bridge + Manual UI Editor), `loader` (Catalog + UI Editor + Settings + Diagnostics)
- **CI/CD (`.github/workflows/`):** `validate.yml`, `auto-register.yml`, `release.yml`

---

## Local Commands & Tests

```powershell
# Validate schemas, Luau syntax, dependencies, security, and Zero-Leak
python tools/builder.py --check --require-luau --fail-on-quarantine

# Build registry/* + manifest.json + dist/Sofwan.gg.lua
python tools/builder.py --require-luau

# Run automated test suites
python -m unittest discover -s tests -p "test_*.py" -v
python tests/run_luau_tests.py
```

---

## Documentation

- [Quick Start Guide](docs/QUICK_START.md)
- [Plugin Development Guide](docs/PLUGIN_DEVELOPMENT.md)
- [Plugin & Registry Schema Reference](docs/PLUGIN_SCHEMA.md)
- [Troubleshooting Guide](docs/TROUBLESHOOTING.md)
- [Architecture Audit](docs/ARCHITECTURE_AUDIT.md) | [Migration Plan](docs/MIGRATION_PLAN.md) | [Implementation Status](docs/IMPLEMENTATION_STATUS.md)
