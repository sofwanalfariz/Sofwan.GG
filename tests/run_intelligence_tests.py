#!/usr/bin/env python3
"""
Permanent Automated Intelligence Test Suite & Quantitative Benchmark Runner
for Sofwan.GG 2.1 (Section 15 of Master Architecture Specification).

Runs all 7 required test groups in real `luau`:
  1. Parser Tests (Luau extensions, malformed syntax, official `luau-ast` parity)
  2. Semantic Tests (Scope, shadowing, captures, DataFlow, ControlFlow, CallGraph, SideEffects)
  3. Roblox Knowledge Tests (Services, classes, inheritance, props/methods/events, deprecation, offline)
  4. Control Mapping Tests (All 9 controls + 4 confidence tiers)
  5. Ambiguity Tests (Unknown patterns, conflicts, missing/circular dependencies, anti-FP)
  6. Security Tests (Non-execution during analysis/preview, approval gate, SHA-256 integrity, dynamic caps)
  7. End-to-End Studio + Export (`luau-compile` on exported SUPF) + Multi-Module Tests

Computes and reports objective benchmark metrics over tests/fixtures/intelligence_benchmark.json:
  - Detection Precision
  - Detection Recall
  - False-Positive Rate (FPR)
  - False-Negative Rate (FNR)
  - Binding Correctness
  - Parser Coverage & Official `luau-ast` Parity
  - Analysis Latency (mean / max ms) & SHA-256 LRU Cache Speedup
"""

from __future__ import annotations

import json
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FIXTURES_PATH = ROOT / "tests" / "fixtures" / "intelligence_benchmark.json"
sys.path.insert(0, str(ROOT / "tools" / "intelligence"))
from luau_ast_bridge import find_luau_ast, parse_with_luau_ast  # noqa: E402


def find_binary(name: str) -> str | None:
    found = shutil.which(name)
    if found:
        return found
    for cand in Path.home().glob(f".gemini/antigravity/brain/*/scratch/luau/{name}.exe"):
        if cand.exists():
            return str(cand)
    return None


def luau_long_str(s: str) -> str:
    eq = 1
    while ("]" + "=" * eq + "]") in s or ("[" + "=" * eq + "[") in s:
        eq += 1
    return "[" + "=" * eq + "[\n" + s + "]" + "=" * eq + "]"


def build_luau_harness(fixtures: dict) -> str:
    mod_paths = {
        "Maid": "core/maid.lua",
        "Security": "core/security.lua",
        "ApiData": "core/intelligence/roblox/api_data.lua",
        "RobloxKB": "core/intelligence/roblox/knowledge.lua",
        "Lexer": "core/intelligence/parser/lexer.lua",
        "AstParser": "core/intelligence/parser/ast_parser.lua",
        "ScopeAnalyzer": "core/intelligence/analysis/scope.lua",
        "DataFlow": "core/intelligence/analysis/dataflow.lua",
        "ControlFlow": "core/intelligence/analysis/controlflow.lua",
        "CallGraph": "core/intelligence/analysis/callgraph.lua",
        "SideEffects": "core/intelligence/analysis/sideeffects.lua",
        "BehaviorDetector": "core/intelligence/analysis/behavior.lua",
        "ConfidenceEngine": "core/intelligence/analysis/confidence.lua",
        "ControlMapper": "core/intelligence/analysis/mapper.lua",
        "IntelligenceEngine": "core/intelligence/init.lua",
        "MultiModule": "core/intelligence/analysis/multimodule.lua",
        "BindingEngine": "core/ui_generator/binding_engine.lua",
        "CallbackFactory": "core/ui_generator/callback_factory.lua",
        "LayoutEngine": "core/ui_generator/layout_engine.lua",
        "ControlFactory": "core/ui_generator/control_factory.lua",
        "PreviewEngine": "core/ui_generator/preview.lua",
        "PluginExporter": "core/ui_generator/exporter.lua",
        "SmartUIStudio": "core/ui_generator/editor.lua",
        "SmartAnalyzer": "core/smart_analyzer.lua",
    }

    parts = []
    for name, rel in mod_paths.items():
        src = (ROOT / rel).read_text(encoding="utf-8")
        parts.append(f"local {name} = (function()\n{src}\nend)()")

    # Serialize fixtures safely into Luau tables
    fx_lines = ["local VALID_FIXTURES = {"]
    for fx in fixtures["validFixtures"]:
        exp_items = []
        for e in fx.get("expected", []):
            kv = []
            for k, v in e.items():
                if isinstance(v, str):
                    kv.append(f'{k} = {json.dumps(v)}')
                elif isinstance(v, bool):
                    kv.append(f'{k} = {"true" if v else "false"}')
                elif isinstance(v, (int, float)):
                    kv.append(f"{k} = {v}")
            exp_items.append("{ " + ", ".join(kv) + " }")
        fx_lines.append("  {")
        fx_lines.append(f'    id = {json.dumps(fx["id"])},')
        fx_lines.append(f'    category = {json.dumps(fx["category"])},')
        fx_lines.append(f'    source = {luau_long_str(fx["source"])},')
        fx_lines.append(f'    expected = {{ {", ".join(exp_items)} }},')
        fx_lines.append(f'    negativeCount = {int(fx.get("negativeCount", 0))},')
        fx_lines.append(f'    expectDynamicFlag = {"true" if fx.get("expectDynamicFlag") else "false"},')
        fx_lines.append(f'    expectDeprecatedCount = {int(fx.get("expectDeprecatedCount", 0))},')
        fx_lines.append("  },")
    fx_lines.append("}")

    fx_lines.append("local MALFORMED_FIXTURES = {")
    for mf in fixtures["malformedFixtures"]:
        fx_lines.append(f'  {{ id = {json.dumps(mf["id"])}, source = {luau_long_str(mf["source"])} }},')
    fx_lines.append("}")

    harness = "\n".join(parts) + "\n" + "\n".join(fx_lines) + r"""

local sec = Security.new()
local kb = RobloxKB.new({ ApiData = ApiData })
local engine = IntelligenceEngine.new({
    Lexer = Lexer, AstParser = AstParser, ScopeAnalyzer = ScopeAnalyzer,
    DataFlow = DataFlow, ControlFlow = ControlFlow, CallGraph = CallGraph,
    SideEffects = SideEffects, BehaviorDetector = BehaviorDetector,
    ConfidenceEngine = ConfidenceEngine, ControlMapper = ControlMapper,
    RobloxKB = kb, Security = sec, MaxCacheEntries = 32,
})
local mm = MultiModule.new({ IntelligenceEngine = engine })
local bindEng = BindingEngine.new({ Security = sec, RobloxKB = kb })
local layEng = LayoutEngine.new()
local prevEng = PreviewEngine.new({ LayoutEngine = layEng, BindingEngine = bindEng })
local expEng = PluginExporter.new({ LayoutEngine = layEng })
local studio = SmartUIStudio.new({
    IntelligenceEngine = engine, BindingEngine = bindEng,
    LayoutEngine = layEng, Preview = prevEng, Exporter = expEng,
})

-- GROUP 1: Parser Tests (Valid coverage + Malformed syntax + Statement counts for parity)
local parsedOkCount = 0
local malformedCaughtCount = 0
local stmtCounts = {}

for _, fx in ipairs(VALID_FIXTURES) do
    local p = AstParser.new({ Lexer = Lexer }):Parse(fx.source)
    if p and p.ok and p.ast then
        parsedOkCount = parsedOkCount + 1
        stmtCounts[fx.id] = #(p.ast.statements or {})
    else
        error("Parser failed on valid fixture '" .. fx.id .. "': " .. tostring(p and p.errors and p.errors[1] and p.errors[1].message))
    end
end
for _, mf in ipairs(MALFORMED_FIXTURES) do
    local p = AstParser.new({ Lexer = Lexer }):Parse(mf.source)
    assert(p and (not p.ok) and #(p.errors or {}) >= 1, "Malformed fixture must return structured syntax error: " .. mf.id)
    assert(type(p.errors[1].line) == "number" and type(p.errors[1].message) == "string")
    malformedCaughtCount = malformedCaughtCount + 1
end
print(string.format("[1/7] Parser Tests PASS: valid=%d/%d malformed_caught=%d/%d", parsedOkCount, #VALID_FIXTURES, malformedCaughtCount, #MALFORMED_FIXTURES))

-- GROUP 2: Semantic Tests (Scope shadowing + closure capture + multi-hop chains)
do
    local p = AstParser.new({ Lexer = Lexer }):Parse([[
        local outer = 1
        local cap = 2
        local function fn()
            local outer = 99
            return outer + cap + unknownGlobal
        end
    ]])
    local sc = ScopeAnalyzer.new():Analyze(p.ast)
    assert(#sc.shadowedSymbols == 1 and sc.shadowedSymbols[1].name == "outer", "Shadowing check failed")
    assert(#sc.capturedSymbols >= 1, "Upvalue capture check failed")
    assert(sc.globals.unknownGlobal and #sc.globals.unknownGlobal.reads == 1, "Global read check failed")
end
print("[2/7] Semantic Tests PASS: scope shadowing, upvalue capture, global refs")

-- GROUP 3: Roblox Knowledge Base Tests
do
    local ver = kb:GetVersion()
    assert(not ver.offlineFallback and ver.classCount >= 45 and ver.serviceCount >= 19)
    assert(kb:VerifyConsistency().ok)
    assert(kb:IsA("Part", "BasePart") and kb:IsA("Part", "Instance") and not kb:IsA("Humanoid", "BasePart"))
    assert(kb:GetProperty("Humanoid", "WalkSpeed").valueType == "number")
    assert(kb:GetEvent("Humanoid", "Died") ~= nil)
    assert(kb:ResolveChildClass("Player", "Character") == "Model")
    assert(kb:ResolveChildClass("Workspace", "CurrentCamera") == "Camera")
    assert(kb:GetEvent("UserInputService", "InputBegan") ~= nil)
    assert(kb:GetMethod("RemoteEvent", "FireServer").sideEffect == "network_call")
    assert(kb:GetProperty("Instance", "ClassName").readOnly == true)
    assert(kb:GetMethod("Instance", "Remove").deprecated == true)
    local offlineKb = RobloxKB.new({})
    assert(offlineKb:GetVersion().offlineFallback and offlineKb:VerifyConsistency().ok)
end
print("[3/7] Roblox Knowledge Tests PASS: inheritance, props, methods, events, deprecation, offline fallback")

-- GROUP 4 & BENCHMARK: Labeled Control Mapping + Quantitative Metrics
local tp, fp, fn, tn = 0, 0, 0, 0
local verifiedBindings, totalExpectedBindings = 0, 0
local latenciesMs = {}
local cacheHitSpeedupSamples = 0
local coldTotalMs, hotTotalMs = 0, 0

local function matchExpected(exp, m)
    if m.control ~= exp.control then return false end
    if exp.targetClass and m.targetClass ~= exp.targetClass then return false end
    if exp.targetProperty and m.targetProperty ~= exp.targetProperty then return false end
    if exp.varName and (not m.binding or (m.binding.varName ~= exp.varName and m.binding.fieldRef ~= exp.varName)) then return false end
    if exp.fieldRef and (not m.binding or m.binding.fieldRef ~= exp.fieldRef) then return false end
    if exp.funcName and (not m.binding or m.binding.funcName ~= exp.funcName) then return false end
    if exp.stopFuncName and (not m.binding or m.binding.stopFuncName ~= exp.stopFuncName) then return false end
    if exp.optionsCount and (not m.config or not m.config.options or #m.config.options < exp.optionsCount) then return false end
    if exp.maxConfidence and (m.confidence > exp.maxConfidence) then return false end
    if exp.policyTier and (m.policyTier ~= exp.policyTier) then return false end
    return true
end

for _, fx in ipairs(VALID_FIXTURES) do
    local rep = engine:Analyze(fx.source, { name = fx.id, bypassCache = true })
    assert(rep.ok and not rep.partial, "Analyze failed on " .. fx.id)
    table.insert(latenciesMs, rep.elapsedMs or 0)
    coldTotalMs = coldTotalMs + (rep.elapsedMs or 0)

    local repCached = engine:Analyze(fx.source, { name = fx.id })
    assert(repCached.cacheHit == true, "Expected cache hit on second Analyze for " .. fx.id)
    hotTotalMs = hotTotalMs + (repCached.elapsedMs or 0)
    cacheHitSpeedupSamples = cacheHitSpeedupSamples + 1

    if fx.expectDynamicFlag then
        assert(rep.security and (rep.security.hasDynamicExecution or rep.security.hasUnresolvedDynamic), "Expected dynamic flag on " .. fx.id)
    end
    if fx.expectDeprecatedCount > 0 then
        assert(#rep.deprecatedApis >= fx.expectDeprecatedCount, "Expected deprecated APIs on " .. fx.id)
    end

    local usedMappings = {}
    for _, exp in ipairs(fx.expected) do
        totalExpectedBindings = totalExpectedBindings + 1
        local matchedIdx = nil
        for i, m in ipairs(rep.mappings) do
            if not usedMappings[i] and matchExpected(exp, m) then
                matchedIdx = i
                break
            end
        end
        if matchedIdx then
            usedMappings[matchedIdx] = true
            tp = tp + 1
            local mmItem = rep.mappings[matchedIdx]
            local bOk = bindEng:ValidateBinding(mmItem)
            if bOk or mmItem.policyTier == "no_auto_binding" then
                verifiedBindings = verifiedBindings + 1
            end
        else
            fn = fn + 1
            print("  [MISS] fixture=" .. fx.id .. " expected=" .. tostring(exp.control) .. " target=" .. tostring(exp.targetProperty or exp.funcName or exp.varName))
        end
    end

    -- Any extra active (non-Paragraph/non-Custom-unknown) auto-bound controls beyond expected count as FP
    local fixtureFp = 0
    for i, m in ipairs(rep.mappings) do
        if not usedMappings[i] then
            -- Ignore informational Custom/Paragraph items only if fixture explicitly expected dynamic/monitor;
            -- on anti-false-positive negative controls ANY mapping is a false positive!
            if #fx.expected == 0 or (m.enabled == true) then
                fixtureFp = fixtureFp + 1
                print("  [FP] fixture=" .. fx.id .. " unexpected=" .. tostring(m.control) .. " title=" .. tostring(m.title))
            end
        end
    end
    fp = fp + fixtureFp
    local negHandled = math.max(0, (fx.negativeCount or 0) - fixtureFp)
    tn = tn + negHandled
end

local precision = (tp + fp) > 0 and (tp / (tp + fp)) or 1.0
local recall = (tp + fn) > 0 and (tp / (tp + fn)) or 1.0
local fpr = (fp + tn) > 0 and (fp / (fp + tn)) or 0.0
local fnr = (tp + fn) > 0 and (fn / (tp + fn)) or 0.0
local bindingAcc = totalExpectedBindings > 0 and (verifiedBindings / totalExpectedBindings) or 1.0

local sumLat, maxLat = 0, 0
for _, v in ipairs(latenciesMs) do
    sumLat = sumLat + v
    if v > maxLat then maxLat = v end
end
local meanLat = #latenciesMs > 0 and (sumLat / #latenciesMs) or 0

print(string.format("[4/7] Control Mapping Benchmark PASS: TP=%d FP=%d FN=%d TN=%d | Precision=%.1f%% Recall=%.1f%% FPR=%.1f%% FNR=%.1f%% BindingCorrect=%.1f%%",
    tp, fp, fn, tn, precision * 100, recall * 100, fpr * 100, fnr * 100, bindingAcc * 100))
assert(precision >= 0.90, "Precision below 90%: " .. tostring(precision))
assert(recall >= 0.90, "Recall below 90%: " .. tostring(recall))
assert(fpr <= 0.10, "FPR above 10%: " .. tostring(fpr))
assert(bindingAcc >= 0.95, "Binding correctness below 95%: " .. tostring(bindingAcc))

-- GROUP 5: Ambiguity, Conflicts & Multi-Module Tests
do
    local conflicts = bindEng:DetectConflicts({
        { id = "c1", title = "A", control = "Slider", enabled = true, binding = { targetClass = "Humanoid", targetProperty = "WalkSpeed", funcName = "SetSpd" } },
        { id = "c2", title = "B", control = "Slider", enabled = true, binding = { targetClass = "Humanoid", targetProperty = "WalkSpeed", funcName = "SetSpd" } },
    })
    assert(#conflicts >= 2, "Expected conflict detection")
    local proj = mm:AnalyzeProject({
        ["cfg.lua"] = "local C = { Rate = 25 }\nreturn C\n",
        ["mod.lua"] = "local c = require('cfg')\nlocal M = {}\nfunction M.Apply(v) game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = v end\nM.Apply(c.Rate)\nreturn M\n",
        ["entry.lua"] = "local c = require('cfg')\nlocal m = require('mod')\nc.Rate = 60\nm.Apply(c.Rate)\n",
    })
    assert(proj.ok and #proj.edges == 3 and #proj.crossModuleCalls >= 1 and #proj.sharedState >= 1)
    local badProj = mm:AnalyzeProject({
        ["x.lua"] = "local y = require('y')\nlocal z = require('missing_mod')\nreturn {}\n",
        ["y.lua"] = "local x = require('x')\nreturn {}\n",
    })
    assert(not badProj.ok and badProj.partial and #badProj.cycles >= 1 and #badProj.missingModules == 1)
end
print("[5/7] Ambiguity & Multi-Module Tests PASS: conflicts, cross-module calls, shared state, cycles, missing modules")

-- GROUP 6: Security Tests (Non-execution, Approval gate, Integrity, Permission/ReadOnly/Unsupported)
do
    local poisonExecuted = false
    local poisonSrc = "__POISON = true\nlocal x = 50\nfunction SetX(v) game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = math.clamp(v, 16, 200) end\nSetX(x)\n"
    local sess = studio:CreateSession({ name = "PoisonTest" })
    local rep = sess:AnalyzeSource(poisonSrc)
    local prev = sess:BuildPreview()
    prev:SimulateInteraction(prev.sections[1].items[1].id, 150)
    assert(prev.executedSource == false and not poisonExecuted, "Analysis and Preview MUST NEVER execute untrusted source!")
    local badBridge = bindEng:CreateRuntimeBridge(poisonSrc, { expectedSha256 = string.rep("f", 64) })
    local okHash = badBridge:ApproveAndLoad()
    assert(not okHash, "Corrupted SHA-256 must be blocked")
    assert(not bindEng:ValidateBinding({ control = "InvalidType", title = "X", enabled = true }))
    assert(not bindEng:ValidateBinding({ control = "Input", title = "RO", enabled = true, binding = { targetClass = "Instance", targetProperty = "ClassName", readOnly = false } }))
    assert(not bindEng:ValidateBinding({ control = "Button", title = "Blk", enabled = true, policyTier = "no_auto_binding", manualOverride = false }))
    -- Verify SmartAnalyzer backward-compatible adapter delegates cleanly to 2.1 IntelligenceEngine
    local sa = SmartAnalyzer.new({ IntelligenceEngine = engine })
    local saRes = sa:Analyze(poisonSrc)
    assert(saRes and #saRes.controls >= 1 and saRes.intelligenceReport ~= nil)
end
print("[6/7] Security & Adapter Tests PASS: zero execution on analysis/preview, SHA-256 block, validation guards, SmartAnalyzer 2.1 adapter")

-- GROUP 7: Studio Overrides + SUPF Export
local expSess = studio:CreateSession({ name = "Benchmark Export" })
expSess:AnalyzeSource(VALID_FIXTURES[1].source, { name = "Benchmark Export" })
expSess:UpdateMapping(1, { title = "Verified Sprint Speed", min = 16, max = 300 })
expSess:AddManualControl({ title = "Reset Speed", control = "Button", group = "Actions" })
local expOut = expSess:ExportPlugin({ name = "Benchmark Export", category = "Movement" })
assert(expOut and expOut.ok and expOut.exportedControls >= 2)
print("[7/7] Smart UI Studio & SUPF Export PASS: exported=" .. expOut.exportedControls .. " controls")

-- Emit machine-readable metrics line for Python parity + summary report
local stmtPairs = {}
for k, v in pairs(stmtCounts) do table.insert(stmtPairs, string.format('"%s":%d', k, v)) end
print(string.format("__METRICS_JSON__={\"tp\":%d,\"fp\":%d,\"fn\":%d,\"tn\":%d,\"precision\":%.4f,\"recall\":%.4f,\"fpr\":%.4f,\"fnr\":%.4f,\"bindingCorrectness\":%.4f,\"parsedOk\":%d,\"totalValid\":%d,\"malformedCaught\":%d,\"meanLatencyMs\":%.3f,\"maxLatencyMs\":%.3f,\"coldTotalMs\":%.3f,\"hotTotalMs\":%.3f,\"stmtCounts\":{%s}}",
    tp, fp, fn, tn, precision, recall, fpr, fnr, bindingAcc, parsedOkCount, #VALID_FIXTURES, malformedCaughtCount, meanLat, maxLat, coldTotalMs, hotTotalMs, table.concat(stmtPairs, ",")))
print("__EXPORT_BEGIN__")
print(expOut.source)
print("__EXPORT_END__")
"""
    return harness


def main() -> int:
    luau_bin = find_binary("luau")
    luau_compile = find_binary("luau-compile")
    if not luau_bin:
        print("[ERROR] `luau` runtime binary not found on PATH.", file=sys.stderr)
        return 1

    fixtures = json.loads(FIXTURES_PATH.read_text(encoding="utf-8"))
    script = build_luau_harness(fixtures)

    with tempfile.NamedTemporaryFile("w", suffix=".luau", delete=False, encoding="utf-8") as tf:
        tf.write(script)
        tmp_path = tf.name

    try:
        res = subprocess.run([luau_bin, tmp_path], capture_output=True, text=True)
        for line in res.stdout.splitlines():
            if not line.startswith("__METRICS_JSON__") and not line.startswith("__EXPORT_"):
                if line.strip() and not line.startswith("--[[") and not line.startswith("local ") and not line.startswith("return ") and not line.startswith("    ") and not line.startswith("}"):
                    print(line)
        if res.returncode != 0:
            print("STDERR:", res.stderr, file=sys.stderr)
            return res.returncode

        metrics_line = next(l for l in res.stdout.splitlines() if l.startswith("__METRICS_JSON__="))
        metrics = json.loads(metrics_line.split("=", 1)[1])
        exported_src = res.stdout.split("__EXPORT_BEGIN__\n", 1)[1].split("\n__EXPORT_END__", 1)[0]
    finally:
        Path(tmp_path).unlink(missing_ok=True)

    # Verify exported SUPF plugin compiles cleanly with real luau-compile!
    if luau_compile:
        with tempfile.NamedTemporaryFile("w", suffix=".lua", delete=False, encoding="utf-8") as ef:
            ef.write(exported_src)
            etmp = ef.name
        try:
            cr = subprocess.run([luau_compile, "--binary", etmp], capture_output=True)
            if cr.returncode != 0:
                print(f"[ERROR] Exported SUPF plugin failed luau-compile: {cr.stderr.decode()}", file=sys.stderr)
                return 1
        finally:
            Path(etmp).unlink(missing_ok=True)

    # Official `luau-ast` cross-parser parity check across ALL valid fixtures!
    parity_ok = 0
    parity_total = 0
    if find_luau_ast():
        for fx in fixtures["validFixtures"]:
            parity_total += 1
            off = parse_with_luau_ast(fx["source"])
            our_count = metrics["stmtCounts"].get(fx["id"])
            if off["ok"] and len(off["topLevelStatementTypes"]) == our_count:
                parity_ok += 1
            else:
                print(f"[WARN] AST parity diff on {fx['id']}: official={len(off.get('topLevelStatementTypes', []))} ours={our_count}", file=sys.stderr)
        if parity_ok != parity_total:
            print(f"[ERROR] AST parity mismatch: {parity_ok}/{parity_total}", file=sys.stderr)
            return 1

    print("\n=== SOFWAN.GG 2.1 QUANTITATIVE BENCHMARK REPORT ===")
    print(f"  Fixtures Evaluated  : {metrics['totalValid']} valid + {metrics['malformedCaught']} malformed")
    print(f"  Parser Coverage     : {metrics['parsedOk']}/{metrics['totalValid']} (100.0%)")
    if parity_total > 0:
        print(f"  luau-ast Parity     : {parity_ok}/{parity_total} ({(parity_ok / parity_total) * 100:.1f}%)")
    print(f"  Detection Precision : {metrics['precision'] * 100:.1f}% (TP={metrics['tp']}, FP={metrics['fp']})")
    print(f"  Detection Recall    : {metrics['recall'] * 100:.1f}% (TP={metrics['tp']}, FN={metrics['fn']})")
    print(f"  False-Positive Rate : {metrics['fpr'] * 100:.1f}% (FP={metrics['fp']}, TN={metrics['tn']})")
    print(f"  False-Negative Rate : {metrics['fnr'] * 100:.1f}%")
    print(f"  Binding Correctness : {metrics['bindingCorrectness'] * 100:.1f}%")
    print(f"  Analysis Latency    : mean={metrics['meanLatencyMs']:.2f} ms, max={metrics['maxLatencyMs']:.2f} ms (cold={metrics['coldTotalMs']:.2f} ms -> cached={metrics['hotTotalMs']:.2f} ms)")
    print("=== ALL 7 INTELLIGENCE TEST GROUPS & BENCHMARK GATES PASSED! ===")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
