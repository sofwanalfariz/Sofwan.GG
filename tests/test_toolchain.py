#!/usr/bin/env python3
"""
Comprehensive Python automated test suite for Sofwan.GG 2.0 toolchain:
- SUPF & legacy metadata parsing + header removal
- Raw Lua, URL, loadstring, quick_list, and standard UI module analysis
- Nested folder discovery & PlaceId/GameId mapping
- Duplicate IDs & duplicate content SHA-256 hash detection
- Missing & circular dependency validation + semver comparison
- Invalid JSON / invalid manifest schema validation
- Quarantine enforcement & Zero-Leak bundle verification
- Incremental delta (added/modified/deleted/renamed) & changelog generation
"""

from __future__ import annotations

import json
import shutil
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TOOLS_DIR = ROOT / "tools"
if str(TOOLS_DIR) not in sys.path:
    sys.path.insert(0, str(TOOLS_DIR))

from analyzer import (  # noqa: E402
    analyze_plugin_file,
    compute_sha256_text,
    parse_metadata,
    parse_quick_list,
)
from builder import compile_quick_list_to_luau, run_build, verify_zero_leak  # noqa: E402
from scanner import compute_incremental_delta, scan_repository  # noqa: E402
from script_analyzer import analyze_script_logic  # noqa: E402
from validator import (  # noqa: E402
    satisfies_semver,
    validate_against_schema,
    validate_dependencies,
    validate_scan,
    validate_url,
)


class TestMetadataAndAnalyzer(unittest.TestCase):
    def test_supf_block_metadata_and_header_removal(self):
        src = """--[[
@name: My Auto Farm
@version: 1.2.3
@category: Farming
@game: Blox Fruits
@placeid: 2753915549,4442272183
@author: DevUser
@description: Automatic farming module
@type: module
@entry: true
@dependencies: Core.UI, Core.Config>=2.0.0
@permissions: http
]]

return {
    Name = "My Auto Farm",
    Elements = {
        { Type = "Toggle", Id = "farm_on", Title = "Auto Farm", Default = false },
    },
}
"""
        meta, stripped, warnings = parse_metadata(src)
        self.assertEqual(warnings, [])
        self.assertTrue(meta["hasSupfBlock"])
        self.assertEqual(meta["name"], "My Auto Farm")
        self.assertEqual(meta["version"], "1.2.3")
        self.assertEqual(meta["category"], "Farming")
        self.assertEqual(meta["game"], "Blox Fruits")
        self.assertEqual(meta["placeIds"], [2753915549, 4442272183])
        self.assertEqual(meta["author"], "DevUser")
        self.assertEqual(meta["dependencies"], ["Core.UI", "Core.Config>=2.0.0"])
        self.assertEqual(meta["permissions"], ["http"])
        self.assertNotIn("@name:", stripped)
        self.assertTrue(stripped.startswith("return {"))

        rec = analyze_plugin_file(
            "features/games/2753915549/auto_farm.lua",
            "games",
            src,
            folder_ids=[2753915549],
            updated_at="2027-01-01T00:00:00Z",
        )
        self.assertEqual(rec["category"], "Farming")
        self.assertEqual(rec["confidence"], 1.0)
        self.assertEqual(rec["type"], "module")
        self.assertEqual(len(rec["uiSchema"]), 1)
        self.assertEqual(rec["uiSchema"][0]["id"], "farm_on")

    def test_legacy_headers_and_single_url(self):
        src = "-- @title: AK Admin\n-- @group: Admin\nhttps://akadmin.net\n"
        meta, body, warnings = parse_metadata(src)
        self.assertEqual(warnings, [])
        self.assertEqual(meta["title"], "AK Admin")
        self.assertEqual(meta["group"], "Admin")
        self.assertEqual(body, "https://akadmin.net")

        rec = analyze_plugin_file("features/external/ak_admin.txt", "external", src)
        self.assertEqual(rec["type"], "external_url")
        self.assertEqual(rec["category"], "Admin")
        self.assertIn("external_exec", rec["permissions"])
        self.assertIn("unpinned_external_url", rec["suspiciousPatterns"])

    def test_raw_lua_classification(self):
        src = "print('hello world')\nlocal x = 42\n"
        rec = analyze_plugin_file("features/universal/hello.lua", "universal", src)
        self.assertEqual(rec["type"], "raw_lua")
        self.assertEqual(rec["game"], "Universal")

    def test_quick_list_parsing_and_zero_leak_compilation(self):
        sample = """
# Comment with https://ignored.example/nope
[Admin]
Nameless Admin = https://raw.githubusercontent.com/org/repo/main/source.lua
https://example.com/raw_query.lua?id=123&mode=fast

[Blox Fruits | 2753915549, 4442272183]
Loadstring One = loadstring(game:HttpGet("https://example.com/bf.lua"))()
"""
        items = parse_quick_list(sample)
        self.assertEqual(len(items), 3)
        self.assertEqual(items[0]["title"], "Nameless Admin")
        self.assertEqual(items[1]["title"], "Raw Query")
        self.assertEqual(items[2]["title"], "Loadstring One")
        self.assertEqual(items[2]["ids"], [2753915549, 4442272183])

        luau_code = compile_quick_list_to_luau(sample)
        verify_zero_leak(luau_code)

    def test_never_invents_game_compatibility(self):
        src = "-- just a generic script\nprint('ok')\n"
        rec = analyze_plugin_file("features/universal/blox_sound.lua", "universal", src)
        self.assertEqual(rec["placeIds"], [])
        self.assertEqual(rec["gameIds"], [])
        self.assertEqual(rec["game"], "Universal")


class TestValidatorAndDependencies(unittest.TestCase):
    def test_semver_comparison_ranges(self):
        self.assertTrue(satisfies_semver("2.0.0", ">=", "1.9.9"))
        self.assertTrue(satisfies_semver("2.1.0", "^", "2.0.0"))
        self.assertFalse(satisfies_semver("3.0.0", "^", "2.0.0"))
        self.assertTrue(satisfies_semver("2.0.5", "~", "2.0.1"))
        self.assertFalse(satisfies_semver("2.1.0", "~", "2.0.1"))

    def test_missing_and_circular_dependencies(self):
        plugins = [
            {"id": "p.a", "version": "1.0.0", "dependencies": ["p.b"]},
            {"id": "p.b", "version": "1.0.0", "dependencies": ["p.a"]},
            {"id": "p.c", "version": "1.0.0", "dependencies": ["nonexistent.mod"]},
            {"id": "p.ok", "version": "1.0.0", "dependencies": ["Core.UI>=2.0.0"]},
        ]
        rep = validate_dependencies(plugins)
        self.assertTrue(len(rep["cycles"]) >= 1)
        self.assertIn("p.a", rep["errors"])
        self.assertIn("p.b", rep["errors"])
        self.assertIn("p.c", rep["errors"])
        self.assertNotIn("p.ok", rep["errors"])

    def test_url_scheme_validation(self):
        self.assertTrue(validate_url("https://example.com/script.lua")[0])
        self.assertTrue(validate_url("http://example.com/script.lua")[0])
        self.assertFalse(validate_url("javascript:alert(1)")[0])
        self.assertFalse(validate_url("file:///etc/passwd")[0])
        self.assertFalse(validate_url("https://example.com/bad url.lua")[0])

    def test_schema_validation_rejects_invalid_manifest(self):
        schema = json.loads((ROOT / "schemas" / "registry.schema.json").read_text(encoding="utf-8"))
        bad_manifest = {"schemaVersion": "bad", "channel": "invalid_channel"}
        errs = validate_against_schema(bad_manifest, schema, path="manifest")
        self.assertTrue(len(errs) >= 5)

    def test_incremental_delta_detects_added_modified_deleted_renamed(self):
        sha_same = compute_sha256_text("print('moved')")
        prev = [
            {"id": "u.old_name", "name": "Old", "path": "features/universal/old_name.lua", "sha256": sha_same},
            {"id": "u.deleted", "name": "Del", "path": "features/universal/deleted.lua", "sha256": "1" * 64},
            {"id": "u.mod", "name": "Mod", "path": "features/universal/mod.lua", "sha256": "2" * 64},
        ]
        curr = [
            {"id": "u.new_name", "name": "New", "path": "features/universal/new_name.lua", "sha256": sha_same},
            {"id": "u.mod", "name": "Mod", "path": "features/universal/mod.lua", "sha256": "3" * 64},
            {"id": "u.added", "name": "Add", "path": "features/universal/added.lua", "sha256": "4" * 64},
        ]
        delta = compute_incremental_delta(prev, curr)
        self.assertEqual(len(delta["renamed"]), 1)
        self.assertEqual(delta["renamed"][0]["fromId"], "u.old_name")
        self.assertEqual(delta["renamed"][0]["toId"], "u.new_name")
        self.assertEqual(len(delta["added"]), 1)
        self.assertEqual(len(delta["deleted"]), 1)
        self.assertEqual(len(delta["modified"]), 1)


class TestEndToEndSandboxRepo(unittest.TestCase):
    def setUp(self):
        self.tmp = Path(tempfile.mkdtemp(prefix="sofwan_test_"))
        for sub in ("core", "schemas"):
            shutil.copytree(ROOT / sub, self.tmp / sub)
        shutil.copy2(ROOT / "main.lua", self.tmp / "main.lua")
        (self.tmp / "features" / "universal").mkdir(parents=True)
        (self.tmp / "features" / "games" / "2753915549_BloxFruits" / "SubFolder").mkdir(parents=True)
        (self.tmp / "features" / "external" / "Admin" / "Nested").mkdir(parents=True)

    def tearDown(self):
        shutil.rmtree(self.tmp, ignore_errors=True)

    def test_nested_folders_duplicates_and_quarantine(self):
        # Valid nested game plugin
        (self.tmp / "features" / "games" / "2753915549_BloxFruits" / "SubFolder" / "bf_tool.lua").write_text(
            '--[[\n@name: BF Helper\n@version: 1.0.0\n@category: Farming\n]]\nreturn { Name = "BF Helper", Elements = {} }\n',
            encoding="utf-8",
        )
        # Valid nested external plugin
        (self.tmp / "features" / "external" / "Admin" / "Nested" / "cmd.txt").write_text(
            "https://example.com/cmd.lua\n",
            encoding="utf-8",
        )
        # Duplicate hash plugin
        (self.tmp / "features" / "external" / "Admin" / "cmd_copy.txt").write_text(
            "https://example.com/cmd.lua\n",
            encoding="utf-8",
        )
        # Duplicate ID collision (.lua and .txt with same stem in same folder)
        (self.tmp / "features" / "universal" / "clash.lua").write_text("return { Name = 'Clash', Elements = {} }\n", encoding="utf-8")
        (self.tmp / "features" / "universal" / "clash.txt").write_text("https://example.com/clash.lua\n", encoding="utf-8")
        # Invalid syntax lua plugin -> must be quarantined, NOT crash build
        (self.tmp / "features" / "universal" / "broken_syn.lua").write_text("local function bad(\n", encoding="utf-8")
        # Invalid URL scheme -> must be quarantined
        (self.tmp / "features" / "external" / "bad_url.txt").write_text("javascript:alert(1)\n", encoding="utf-8")

        scan = scan_repository(self.tmp)
        self.assertIn("universal.clash", scan["duplicateIds"])
        self.assertTrue(len(scan["duplicateHashes"]) >= 1)

        val = validate_scan(self.tmp, scan, require_luau=False)
        q_ids = {q["id"] for q in val["quarantined"]}
        self.assertIn("universal.broken_syn", q_ids)
        self.assertIn("universal.clash", q_ids)
        self.assertIn("external.bad_url", q_ids)

        # Ensure builder writes all 6 registries cleanly and excludes quarantined from dist
        res = run_build(self.tmp, check_only=False)
        for reg_name in ("manifest.json", "catalog.json", "categories.json", "games.json", "dependencies.json", "changelog.json"):
            self.assertTrue((self.tmp / "registry" / reg_name).exists(), f"Missing registry/{reg_name}")
        games_json = json.loads((self.tmp / "registry" / "games.json").read_text(encoding="utf-8"))
        self.assertIn("2753915549", games_json["placeIds"])
        self.assertEqual(games_json["placeIds"]["2753915549"]["game"], "Blox Fruits")
        self.assertGreater(res["bundleSize"], 1000)

    def test_real_repository_passes_zero_leak_and_schema(self):
        res = run_build(ROOT, check_only=True)
        self.assertEqual(len(res["validation"]["coreErrors"]), 0)
        self.assertEqual(len(res["validation"]["quarantined"]), 0)
        self.assertGreaterEqual(len(res["validation"]["validated"]), 7)


class TestSmartScriptAnalyzer(unittest.TestCase):
    def test_jump_power_slider_detection(self):
        raw = """
local jump = 100

local function SetJump(value)
    game.Players.LocalPlayer.Character
        .Humanoid.JumpPower = value
end
"""
        res = analyze_script_logic(raw)
        self.assertEqual(len(res["controls"]), 1)
        c = res["controls"][0]
        self.assertEqual(c["title"], "Jump Power")
        self.assertEqual(c["type"], "Slider")
        self.assertEqual(c["min"], 0)
        self.assertEqual(c["max"], 300)
        self.assertEqual(c["default"], 100)
        self.assertFalse(c["uncertain"])
        self.assertGreaterEqual(c["confidence"], 0.9)

    def test_toggle_dropdown_button_and_logic_relationships(self):
        raw = """
local active = false
local mode = "Normal"
local retries = 3

local function Fly()
    local root = game.Players.LocalPlayer.Character.HumanoidRootPart
    root.Velocity = Vector3.new(0, 60, 0)
end

game:GetService("RunService").Heartbeat:Connect(function()
    if not active then return end
    if mode == "Normal" then
        print(retries)
    elseif mode == "Fast" then
        print(retries)
    elseif mode == "Silent" then
        print(retries)
    end
end)
"""
        res = analyze_script_logic(raw)
        by_type = {c["type"]: c for c in res["controls"]}
        self.assertIn("Toggle", by_type)
        self.assertFalse(by_type["Toggle"]["uncertain"])
        self.assertIn("Button", by_type)
        self.assertEqual(by_type["Button"]["title"], "Fly")
        self.assertIn("Dropdown", by_type)
        self.assertEqual(by_type["Dropdown"]["options"], ["Normal", "Fast", "Silent"])
        # `retries = 3` must NOT be turned into a Slider!
        self.assertNotIn("Slider", by_type)

    def test_uncertain_boolean_not_gating_logic(self):
        raw = """
local enabled = true
print(enabled)
"""
        res = analyze_script_logic(raw)
        self.assertTrue(res["hasUncertain"])
        self.assertEqual(len(res["controls"]), 1)
        self.assertTrue(res["controls"][0]["uncertain"])
        self.assertLess(res["controls"][0]["confidence"], 0.6)

    def test_never_assumes_random_numbers_are_sliders(self):
        raw = """
local a = 1
local b = 42
local total = 0
for i = 1, 10 do
    total = total + a + b
end
print(total)
"""
        res = analyze_script_logic(raw)
        self.assertEqual(res["controls"], [])


if __name__ == "__main__":
    unittest.main()
