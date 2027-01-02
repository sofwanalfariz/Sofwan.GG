# Sofwan.GG 2.1 — Universal Script Intelligence Platform Architecture

**Version:** `2.1.0`  
**Roblox API Knowledge Version:** `0.751.0.7511608` (compiled offline from authoritative `API-Dump.json`)  
**Philosophy:** Analyze First, Understand Logic, Generate UI, Validate Everything.

---

## 1. Three-Pillar Architecture

Sofwan.GG 2.1 replaces keyword-only script guessing with three independent, cooperating knowledge pillars:

1. **Real Luau AST & Program Analysis (`core/intelligence/parser/` & `core/intelligence/analysis/`):**
   - Full Luau lexer & recursive-descent AST parser (parity-verified 15/15 against Roblox's official `luau-ast` v0.751).
   - Lexical scope analyzer (locals, globals, params, shadowing, upvalue closure captures, read/write refs).
   - Multi-hop data-flow analyzer (origins, assignments, table fields, return values, inter-procedural argument→parameter propagation, `math.clamp` bounds, property sinks).
   - Control-flow analyzer (`if/elseif/else`, boolean & early-return guards, loop conditions, finite string option sets, `Enum.KeyCode` comparisons, branch-dependent mutations).
   - Call-graph analyzer (direct & statically resolvable indirect alias calls, nesting, DFS recursion cycle detection, shared-state start/stop pairs, toggle functions, configuration setters).
   - Side-effect analyzer (`state_mutation`, `property_write`, `instance_create`, `instance_destroy`, `event_connect`, `event_disconnect`, `network_call`, `ui_mutation`, `dynamic_exec`, `unresolved_dynamic`, transitive call-graph propagation).
2. **Authoritative Versioned Roblox Semantic Knowledge Base (`core/intelligence/roblox/` + `knowledge/roblox_api.json`):**
   - Compiled deterministically from official Roblox `API-Dump.json` via `tools/build_roblox_kb.py` (supports `--offline --check`).
   - Covers 94 classes (including all superclass chains up to `Instance`), 26 services, 838 properties, 535 methods, and 200 events with read-only, deprecation, type, and side-effect metadata — usable 100% offline with a minimal fallback dataset.
3. **Domain-Independent Behavior Detection, Confidence/Evidence Engine & Smart UI Studio (`core/intelligence/` + `core/ui_generator/`):**
   - Detects 11 universal behavior categories across both Roblox API scripts and custom developer-defined systems (including obfuscated identifiers like `a1`, `b2`, `f1`, `p1`).
   - Maps behaviors to 9 standardized UI controls (`Toggle`, `Slider`, `Dropdown`, `Button`, `Input`, `Paragraph`, `Keybind`, `ColorPicker`, `Custom`) with evidence-backed 0–100 confidence scores across 4 decision tiers.
   - Provides a non-executing **Smart UI Studio** tab (relationship graphs, evidence viewer, manual overrides, conflict checking, live simulated preview, and SUPF 2.1 `.lua` export).

---

## 2. Module Dependency Graph

```text
Lexer ──▶ AstParser ──▶ ScopeAnalyzer
                              │
RobloxApiData ──▶ RobloxKB ───┼──▶ DataFlow ──▶ ControlFlow / CallGraph ──▶ SideEffects
                              │                                                   │
                              └───────────────────▶ BehaviorDetector ◀────────────┘
                                                           │
                                           ConfidenceEngine ──▶ ControlMapper
                                                                      │
                                                            IntelligenceEngine (SHA-256 LRU Cache)
                                                              ├──▶ MultiModuleAnalyzer
                                                              ├──▶ SmartAnalyzer (2.0 Compat Adapter)
                                                              └──▶ UI Generator & Smart UI Studio
                                                                    ├── BindingEngine (validation & conflicts)
                                                                    ├── CallbackFactory (xpcall + approval gate)
                                                                    ├── LayoutEngine (semantic groups & dedup)
                                                                    ├── ControlFactory (WindUI SofwanGlass)
                                                                    ├── PreviewEngine (non-executing sim)
                                                                    ├── PluginExporter (SUPF 2.1 .lua)
                                                                    └── SmartUIStudio (interactive tab)
```

---

## 3. Public Module Interfaces

| Module | Path | Primary Public API |
| --- | --- | --- |
| Lexer | `core/intelligence/parser/lexer.lua` | `Lexer.Tokenize(source, opts)` -> `{ ok, tokens, comments, errors, partial }` |
| AstParser | `core/intelligence/parser/ast_parser.lua` | `AstParser.new(deps):Parse(source)` -> `{ ok, partial, ast, comments, errors, stats }` |
| ScopeAnalyzer | `core/intelligence/analysis/scope.lua` | `ScopeAnalyzer.new():Analyze(ast)` -> `{ rootScope, scopes, symbols, globals, nodeToSymbol, capturedSymbols, shadowedSymbols }` |
| DataFlow | `core/intelligence/analysis/dataflow.lua` | `DataFlow.new(deps):Analyze(ast, scope, opts)` -> `{ symbolInfo, tableFields, propertyWrites, propagationChains, resolvedChains, functionReturnValues, clampConstraints }` |
| ControlFlow | `core/intelligence/analysis/controlflow.lua` | `ControlFlow.new():Analyze(ast, scope, df)` -> `{ booleanGuards, stringOptionSets, keyCodeChecks, loopGuards, branchMutations, earlyReturns }` |
| CallGraph | `core/intelligence/analysis/callgraph.lua` | `CallGraph.new():Analyze(ast, scope, df)` -> `{ nodes, edges, dynamicCalls, recursiveFunctions, startStopPairs, toggleFunctions, sharedStateLinks, configSetters }` |
| SideEffects | `core/intelligence/analysis/sideeffects.lua` | `SideEffects.new(deps):Analyze(ast, sc, df, cg, opts)` -> `{ byFunction, allEffects, dynamicMarkers, summaryFlags, hasDynamicExecution, hasNetworkCalls, hasUnresolvedDynamic }` |
| RobloxKB | `core/intelligence/roblox/knowledge.lua` | `GetVersion()`, `HasClass()`, `IsService()`, `GetClass()`, `GetInheritanceChain()`, `IsA()`, `GetProperty()`, `GetMethod()`, `GetEvent()`, `ResolveChildClass()`, `ResolvePath()`, `VerifyConsistency()` |
| BehaviorDetector | `core/intelligence/analysis/behavior.lua` | `BehaviorDetector.new(deps):Detect(bundle, opts)` -> `{ behaviors, categoryCounts, deprecatedApis, totalDetected }` |
| ConfidenceEngine | `core/intelligence/analysis/confidence.lua` | `ClassifyTier(score)`, `Evaluate(behavior, controlType, opts)` |
| ControlMapper | `core/intelligence/analysis/mapper.lua` | `SelectControl(behavior)`, `BuildBinding(behavior, ctl, cg)`, `MapAll(beh, cg, opts)` |
| IntelligenceEngine | `core/intelligence/init.lua` | `Analyze(source, opts)`, `HashSource(source)`, `ClearCache()`, `GetStats()` |
| MultiModuleAnalyzer | `core/intelligence/analysis/multimodule.lua` | `AnalyzeProject(modulesMap, opts)` -> `{ ok, partial, modules, edges, cycles, missingModules, crossModuleCalls, sharedState, duplicateBehaviors, semanticGroups }` |
| BindingEngine | `core/ui_generator/binding_engine.lua` | `IsSupportedControl()`, `ValidateBinding()`, `DetectConflicts()`, `CreateRuntimeBridge()` |
| CallbackFactory | `core/ui_generator/callback_factory.lua` | `Build(mapping, bridge, opts)` |
| LayoutEngine | `core/ui_generator/layout_engine.lua` | `BuildLayout(mappings, opts)` |
| ControlFactory | `core/ui_generator/control_factory.lua` | `ToElementDef(item, bridge, opts)`, `Render(tabObj, mappings, bridge, ctx, opts)` |
| PreviewEngine | `core/ui_generator/preview.lua` | `BuildModel(report, mappings, opts)`, `RenderToUI(ui, tabObj, model, ctx, onSimulate)` |
| PluginExporter | `core/ui_generator/exporter.lua` | `Export(report, mappings, opts)` -> `{ ok, source, exportedControls, suggestedFilename }` |
| SmartUIStudio | `core/ui_generator/editor.lua` | `CreateSession(opts)`, `MountTab(ui, ctx, opts)` |

---

## 4. Confidence Policy & Security Model

| Score Range | Policy Tier | Behavior |
| --- | --- | --- |
| `90–100` | `auto_generate` | Eligible for automatic UI generation |
| `70–89` | `generate_with_review` | Generated with developer review indicator |
| `40–69` | `preview_required` | Preview required; disabled until approved |
| `0–39` | `no_auto_binding` | Blocked from automatic binding (dynamic / unknown patterns) |

**Non-Negotiable Security Invariants:**
- Parsing, static analysis, multi-module graph extraction, and live Studio preview **never execute untrusted source code**.
- Confidence scores reflect structural analysis quality only and **never replace security validation or explicit user execution approval**.
- Dynamic execution (`loadstring`, `getfenv`, `setfenv`, `hookmetamethod`, `hookfunction`) and computed calls (`tbl[k]()`) are explicitly flagged and capped `<= 35` (`no_auto_binding`).
- Runtime execution requires explicit user confirmation (`UIAdapter:Confirm`), verifies expected SHA-256 digests via `core/security.lua`, isolates chunks in a sandboxed environment, wraps callbacks in `xpcall`, and attaches lifecycle cleanup to child `Maid`s.
- All 35 core modules and `dist/Sofwan.gg.lua` pass the Zero-Leak white-label audit (`verify_zero_leak`).

---

## 5. Automated Benchmark Results (`tests/run_intelligence_tests.py`)

Measured on `tests/fixtures/intelligence_benchmark.json` (15 valid + 3 malformed labeled fixtures):

- **Parser Coverage:** `15/15` (`100.0%`), Malformed Syntax Caught: `3/3` (`100.0%`)
- **Official `luau-ast` Parity:** `15/15` (`100.0%`)
- **Detection Precision:** `100.0%` (`TP=18, FP=0`)
- **Detection Recall:** `100.0%` (`TP=18, FN=0`)
- **False-Positive Rate:** `0.0%` (`FP=0, TN=18`)
- **False-Negative Rate:** `0.0%`
- **Binding Correctness:** `100.0%`
- **Analysis Performance:** mean `0.28 ms`, max `0.44 ms` (cold `4.24 ms` -> SHA-256 LRU cached `0.72 ms`)

---

## 6. Documented Implementation Boundaries & Known Limitations

1. **Dynamic Metatable & Runtime Reflection:** Scripts that resolve properties or functions dynamically via runtime string concatenation, computed table dispatch (`handlers[key]()`), or metatable `__index`/`__newindex` indirection cannot be resolved statically; the analyzer marks them explicitly as `unresolved_dynamic` (`unknown_behavior`, confidence `<= 35`) rather than guessing.
2. **Local Upvalue Rebinding on Raw Unmodified Scripts:** In Roblox Lua, local variables inside an already-running raw script without an exported setter/table cannot be externally reassigned without `debug.setupvalue` (which varies across executors). When a script has no setter or table hook, `CallbackFactory` uses verified Roblox property fallbacks where safe, and `PluginExporter` generates a clean standalone SUPF module with proper state bindings.
3. **Roblox API Subset Size:** To keep executor bundle footprint lightweight (`~77 KB` for `api_data.lua`), `tools/build_roblox_kb.py` compiles 94 core scripting classes & 26 services (plus full superclass chains) from Roblox's `API-Dump.json`. Additional classes can be added to `TARGET_CLASSES` in `tools/build_roblox_kb.py` and recompiled deterministically at any time.
4. **Cross-Module Data Flow:** `MultiModuleAnalyzer` resolves static `require(...)` graphs, exported functions/fields, cross-module call targets, shared table state, cycles, and missing modules without executing code; deep inter-procedural value propagation across >2 module boundaries remains bounded to local module dataflow + cross-module export matching.
