# Sofwan.GG 2.1 — Universal Script Intelligence Platform

Serverless, self-registering, modular Roblox script hub & Universal Script Intelligence Platform powered by real Luau AST program analysis, an authoritative offline Roblox API knowledge base, GitHub Repository/Actions automation, SHA-256 integrity verification, local executor caching, and live auto-discovery — **zero paid servers and zero mandatory AI APIs**.

**Workflow:**
`UPLOAD FILE` → `AUTO DETECT` → `AST + SEMANTIC + ROBLOX KB ANALYSIS` → `AUTO REGISTER` → `AUTO VALIDATE` → `PREVIEW / EDIT IN UI STUDIO` → `LIVE DISCOVERY`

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

1. **Drop Raw Lua Script (Universal Script Intelligence):** Upload a plain `.lua` script into `features/universal/` or `features/games/<PlaceId>/` — no module table or metadata required! The 2.1 Intelligence Engine parses the Luau AST, traces lexical scopes, multi-hop data flow, control flow, call graphs, side effects, and official Roblox API metadata without executing source code, maps behaviors across 9 control types with 0–100 confidence & evidence, keeps execution gated behind explicit confirmation, and lets you inspect graphs, preview safely, override mappings, or export a clean SUPF plugin inside the **UI Studio** tab.
2. **1-Line Quick List:** Add `Name = https://...` (or `Name = https://... | PlaceId`) inside [`features/external/quick_list.list`](features/external/quick_list.list).
3. **Full SUPF UI Module:** Add a leading `--[[ @name: ... @version: 1.0.0 @category: ... ]]` block and return `{ Name = ..., Elements = { ... } }`.

Never edit `main.lua` or `core/` to register plugins.

---

## Platform Architecture (v2.1.0)

- **Universal Script Intelligence (`core/intelligence/`):**
  - `parser/{lexer,ast_parser}.lua` — Full Luau lexer & recursive-descent AST parser (`luau-ast` parity verified)
  - `roblox/{api_data,knowledge}.lua` + `knowledge/roblox_api.json` — Authoritative versioned Roblox API KB (`0.751.0.7511608`: 94 classes, 26 services, 838 properties, 535 methods, 200 events, offline fallback)
  - `analysis/{scope,dataflow,controlflow,callgraph,sideeffects,behavior,confidence,mapper,multimodule}.lua` + `init.lua` — Full static analysis pipeline with SHA-256 bounded LRU caching
- **Smart UI Generator & Studio (`core/ui_generator/`):**
  - `{binding_engine,callback_factory,layout_engine,control_factory,preview,exporter,editor}.lua` — Conflict detection, approval-gated sandbox bindings, non-executing live preview, SUPF 2.1 exporter, and interactive **UI Studio** tab
- **Core Runtime (`core/`):** `maid`, `logger`, `state`, `config`, `security`, `cache`, `analyzer`, `smart_analyzer` (2.1 adapter), `discovery`, `dependency`, `updater`, `ui_adapter`, `auto_ui`, `loader`
- **Python Automation (`tools/`):** `build_roblox_kb.py`, `intelligence/luau_ast_bridge.py`, `script_analyzer.py`, `analyzer.py`, `scanner.py`, `validator.py`, `builder.py`, `build_dist.py`
- **CI/CD (`.github/workflows/`):** `validate.yml`, `auto-register.yml`, `release.yml`

---

## Local Commands & Tests

```powershell
# Verify offline Roblox API Knowledge Base consistency
python tools/build_roblox_kb.py --offline --check

# Validate schemas, Luau syntax, dependencies, security, and Zero-Leak
python tools/builder.py --check --require-luau --fail-on-quarantine

# Build registry/* + manifest.json + dist/Sofwan.gg.lua (v2.1.0)
python tools/builder.py --require-luau --fail-on-quarantine --version 2.1.0

# Run all automated test & quantitative benchmark suites
python -m unittest discover -s tests -p "test_*.py" -v
python tests/run_luau_tests.py
python tests/run_intelligence_tests.py
```

---

## Documentation

- [Universal Script Intelligence Architecture (2.1)](docs/INTELLIGENCE_ARCHITECTURE.md)
- [Quick Start Guide](docs/QUICK_START.md)
- [Plugin Development Guide](docs/PLUGIN_DEVELOPMENT.md)
- [Plugin & Registry Schema Reference](docs/PLUGIN_SCHEMA.md)
- [Troubleshooting Guide](docs/TROUBLESHOOTING.md)
- [Architecture Audit](docs/ARCHITECTURE_AUDIT.md) | [Migration Plan](docs/MIGRATION_PLAN.md) | [Implementation Status](docs/IMPLEMENTATION_STATUS.md)
