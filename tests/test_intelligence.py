#!/usr/bin/env python3
"""
Python unit tests for Sofwan.GG 2.1 intelligence tooling:
- Authoritative Roblox API Knowledge Base (knowledge/roblox_api.json + api_data.lua)
- Zero-Leak audit on generated api_data.lua and all 2.1 core modules
- Official luau-ast bridge parity helper
- Labeled benchmark fixture corpus structure
"""

from __future__ import annotations

import json
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
sys.path.insert(0, str(ROOT / "tools" / "intelligence"))

import build_roblox_kb  # noqa: E402
import builder  # noqa: E402
from luau_ast_bridge import find_luau_ast, parse_with_luau_ast  # noqa: E402


class TestRobloxKnowledgeBase(unittest.TestCase):
    def test_knowledge_json_schema_provenance_and_consistency(self) -> None:
        kb_path = ROOT / "knowledge" / "roblox_api.json"
        self.assertTrue(kb_path.is_file(), "knowledge/roblox_api.json must exist")
        kb = json.loads(kb_path.read_text(encoding="utf-8"))
        self.assertEqual(kb["schemaVersion"], "2.1.0")
        self.assertTrue(kb["apiVersion"])
        self.assertTrue(kb["sourceProvenance"]["authoritative"])
        self.assertEqual(build_roblox_kb.verify_kb_consistency(kb), [])
        self.assertGreaterEqual(kb["stats"]["serviceCount"], 19)
        self.assertGreaterEqual(kb["stats"]["classCount"], 45)
        self.assertIn("WalkSpeed", kb["classes"]["Humanoid"]["properties"])
        self.assertIn("Died", kb["classes"]["Humanoid"]["events"])
        self.assertIn("FireServer", kb["classes"]["RemoteEvent"]["methods"])
        self.assertEqual(kb["classes"]["RemoteEvent"]["methods"]["FireServer"]["sideEffect"], "network_call")

    def test_generated_api_data_lua_zero_leak_and_matches_json(self) -> None:
        kb = json.loads((ROOT / "knowledge" / "roblox_api.json").read_text(encoding="utf-8"))
        generated = build_roblox_kb.generate_lua_api_data(kb)
        on_disk = (ROOT / "core" / "intelligence" / "roblox" / "api_data.lua").read_text(encoding="utf-8")
        self.assertEqual(generated, on_disk, "api_data.lua must be deterministically synced with knowledge/roblox_api.json")
        # Must pass builder's strict Zero-Leak audit cleanly!
        builder.verify_zero_leak(builder.strip_luau_comments(on_disk))


class TestLuauAstBridgeAndFixtures(unittest.TestCase):
    def test_benchmark_fixtures_well_formed(self) -> None:
        fx = json.loads((ROOT / "tests" / "fixtures" / "intelligence_benchmark.json").read_text(encoding="utf-8"))
        self.assertGreaterEqual(len(fx["validFixtures"]), 12)
        self.assertGreaterEqual(len(fx["malformedFixtures"]), 3)
        seen_ids = set()
        for item in fx["validFixtures"] + fx["malformedFixtures"]:
            self.assertNotIn(item["id"], seen_ids)
            seen_ids.add(item["id"])
            self.assertTrue(item["source"].strip())

    def test_official_luau_ast_bridge_if_available(self) -> None:
        if not find_luau_ast():
            self.skipTest("luau-ast binary not installed in this environment")
        res = parse_with_luau_ast("local x: number = 10\nlocal function f(v) return v * 2 end\n")
        self.assertTrue(res["ok"])
        self.assertEqual(res["topLevelStatementTypes"], ["LocalDecl", "LocalFunction"])


if __name__ == "__main__":
    unittest.main()
