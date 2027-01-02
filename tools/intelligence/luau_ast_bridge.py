#!/usr/bin/env python3
"""
Official Roblox `luau-ast` JSON bridge for Sofwan.GG 2.1 CI & offline verification.
Parses Lua/Luau source via `luau-ast` (NEVER executes source) and normalizes AST node
kinds so CI can verify runtime parser parity against Roblox's official Luau parser.
"""

from __future__ import annotations

import json
import shutil
import subprocess
import tempfile
from pathlib import Path
from typing import Any


def find_luau_ast() -> str | None:
    found = shutil.which("luau-ast")
    if found:
        return found
    for cand in Path.home().glob(".gemini/antigravity/brain/*/scratch/luau/luau-ast.exe"):
        if cand.exists():
            return str(cand)
    return None


LUAU_TO_NORMALIZED = {
    "AstStatBlock": "Block",
    "AstStatLocal": "LocalDecl",
    "AstStatLocalFunction": "LocalFunction",
    "AstStatFunction": "FunctionDecl",
    "AstStatAssign": "Assign",
    "AstStatCompoundAssign": "CompoundAssign",
    "AstStatReturn": "Return",
    "AstStatBreak": "Break",
    "AstStatContinue": "Continue",
    "AstStatIf": "If",
    "AstStatWhile": "While",
    "AstStatRepeat": "Repeat",
    "AstStatFor": "NumericFor",
    "AstStatForIn": "GenericFor",
    "AstStatExpr": "CallStat",
    "AstStatTypeAlias": "TypeAlias",
    "AstExprLocal": "Identifier",
    "AstExprGlobal": "Identifier",
    "AstExprConstantNumber": "Number",
    "AstExprConstantString": "String",
    "AstExprConstantBool": "Boolean",
    "AstExprConstantNil": "Nil",
    "AstExprVarargs": "Vararg",
    "AstExprTable": "Table",
    "AstExprFunction": "FunctionExpr",
    "AstExprCall": "CallExpr",
    "AstExprIndexName": "MemberExpr",
    "AstExprIndexExpr": "IndexExpr",
    "AstExprUnary": "UnaryExpr",
    "AstExprBinary": "BinaryExpr",
    "AstExprIfElse": "IfExpr",
    "AstExprTypeAssertion": "TypeCastExpr",
    "AstExprInterpString": "InterpolatedString",
}


def parse_with_luau_ast(source: str, luau_ast_bin: str | None = None) -> dict[str, Any]:
    binary = luau_ast_bin or find_luau_ast()
    if not binary:
        return {
            "ok": False,
            "available": False,
            "errors": [{"line": 1, "col": 1, "message": "luau-ast binary not found on PATH"}],
            "rawAst": None,
            "topLevelStatementTypes": [],
        }

    with tempfile.NamedTemporaryFile("w", suffix=".luau", encoding="utf-8", delete=False) as tmp:
        tmp.write(source)
        tmp_path = Path(tmp.name)

    try:
        proc = subprocess.run([binary, str(tmp_path)], capture_output=True, text=True, check=False)
        if proc.returncode != 0:
            err_lines = [ln.strip() for ln in (proc.stderr or proc.stdout).splitlines() if ln.strip()]
            return {
                "ok": False,
                "available": True,
                "errors": [{"line": 1, "col": 1, "message": msg} for msg in err_lines] or [{"line": 1, "col": 1, "message": "syntax error"}],
                "rawAst": None,
                "topLevelStatementTypes": [],
            }
        data = json.loads(proc.stdout)
        root = data.get("root", {})
        top_types = []
        for stmt in root.get("body", []):
            raw_t = stmt.get("type", "")
            norm_t = LUAU_TO_NORMALIZED.get(raw_t, raw_t)
            if raw_t == "AstStatTypeAlias" and stmt.get("exported"):
                norm_t = "ExportTypeAlias"
            top_types.append(norm_t)
        return {
            "ok": True,
            "available": True,
            "errors": [],
            "rawAst": root,
            "topLevelStatementTypes": top_types,
        }
    finally:
        try:
            tmp_path.unlink()
        except OSError:
            pass
