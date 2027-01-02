#!/usr/bin/env python3
"""
Authoritative Roblox API Knowledge Base Compiler for Sofwan.GG 2.1.

Downloads official Roblox API-Dump.json and version.txt from
MaximumADHD/Roblox-Client-Tracker (or operates in --offline mode from existing
knowledge/roblox_api.json) and produces:
  1. knowledge/roblox_api.json          - Full versioned JSON knowledge base with provenance
  2. core/intelligence/roblox/api_data.lua - Compact offline Zero-Leak Luau runtime table

Zero paid infrastructure; Python standard library only.
"""

from __future__ import annotations

import argparse
import datetime as dt
import json
import re
import sys
import urllib.request
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parent.parent
KNOWLEDGE_DIR = ROOT / "knowledge"
JSON_OUT = KNOWLEDGE_DIR / "roblox_api.json"
LUA_OUT = ROOT / "core" / "intelligence" / "roblox" / "api_data.lua"

SCHEMA_VERSION = "2.1.0"
SOURCE_BASE = "https://raw.githubusercontent.com/MaximumADHD/Roblox-Client-Tracker/roblox"
API_DUMP_URL = f"{SOURCE_BASE}/API-Dump.json"
VERSION_URL = f"{SOURCE_BASE}/version.txt"

# Section 5.1 Services + core DataModel & common script services
TARGET_SERVICES = [
    "DataModel",
    "Players",
    "Workspace",
    "RunService",
    "UserInputService",
    "ContextActionService",
    "TweenService",
    "Lighting",
    "ReplicatedStorage",
    "ServerStorage",
    "ServerScriptService",
    "StarterGui",
    "StarterPlayer",
    "CollectionService",
    "PhysicsService",
    "SoundService",
    "Teams",
    "TextService",
    "MarketplaceService",
    "DataStoreService",
    "HttpService",
    "TeleportService",
    "GuiService",
    "ProximityPromptService",
    "VirtualUser",
    "Stats",
    "StarterPack",
]

# Section 5.2 Classes + essential UI/physics/value/character classes
TARGET_CLASSES = [
    "Instance",
    "PVInstance",
    "Model",
    "BasePart",
    "Part",
    "MeshPart",
    "Humanoid",
    "Player",
    "Camera",
    "Tool",
    "Attachment",
    "Constraint",
    "ScreenGui",
    "Frame",
    "TextButton",
    "TextLabel",
    "TextBox",
    "ScrollingFrame",
    "ImageLabel",
    "ImageButton",
    "UIListLayout",
    "UIGridLayout",
    "Animation",
    "Sound",
    "ParticleEmitter",
    "ProximityPrompt",
    "ClickDetector",
    "VehicleSeat",
    "RemoteEvent",
    "RemoteFunction",
    "Highlight",
    "BillboardGui",
    "LinearVelocity",
    "AlignPosition",
    "AlignOrientation",
    "BodyVelocity",
    "BodyGyro",
    "Animator",
    "AnimationTrack",
    "BoolValue",
    "NumberValue",
    "IntValue",
    "StringValue",
    "Color3Value",
    "ObjectValue",
    "Folder",
    "Team",
]

# Authoritative semantic child/property paths that aid static resolution without inventing APIs
SEMANTIC_PATHS: dict[str, dict[str, str]] = {
    "DataModel": {
        "Players": "Players",
        "Workspace": "Workspace",
        "Lighting": "Lighting",
        "ReplicatedStorage": "ReplicatedStorage",
        "ServerStorage": "ServerStorage",
        "ServerScriptService": "ServerScriptService",
        "StarterGui": "StarterGui",
        "StarterPlayer": "StarterPlayer",
        "SoundService": "SoundService",
        "Teams": "Teams",
        "RunService": "RunService",
        "UserInputService": "UserInputService",
        "TweenService": "TweenService",
        "HttpService": "HttpService",
    },
    "Players": {
        "LocalPlayer": "Player",
    },
    "Player": {
        "Character": "Model",
        "PlayerGui": "Instance",
        "Backpack": "Instance",
    },
    "Model": {
        "Humanoid": "Humanoid",
        "HumanoidRootPart": "BasePart",
        "Head": "BasePart",
        "PrimaryPart": "BasePart",
    },
    "Workspace": {
        "CurrentCamera": "Camera",
    },
    "Humanoid": {
        "RootPart": "BasePart",
        "Animator": "Animator",
    },
}

# Zero-Leak forbidden patterns (must match tools/builder.py)
FORBIDDEN_LUA_PATTERNS = [
    re.compile(r"https?://", re.IGNORECASE),
    re.compile(r"sofwanalfariz", re.IGNORECASE),
    re.compile(r"raw\.githubusercontent\.com", re.IGNORECASE),
    re.compile(r"github\.com", re.IGNORECASE),
    re.compile(r"\bgithub\b", re.IGNORECASE),
    re.compile(r"\bwindui\b", re.IGNORECASE),
    re.compile(r"\bfootagesus\b", re.IGNORECASE),
    re.compile(r"\bmanifest\b", re.IGNORECASE),
    re.compile(r"\binbox\b", re.IGNORECASE),
    re.compile(r"\bagents?\b", re.IGNORECASE),
    re.compile(r"\bAI\b"),
    re.compile(r"lura\.ph", re.IGNORECASE),
]

# Compact property/method/event security helpers
SCRIPT_READ_LEVELS = {"None", "PluginSecurity", "LocalUserSecurity"}
SCRIPT_WRITE_LEVELS = {"None"}


def fetch_text(url: str, timeout: int = 30) -> str:
    req = urllib.request.Request(url, headers={"Accept": "application/json, text/plain"})
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        return resp.read().decode("utf-8")


def has_tag(tags: list[Any], name: str) -> bool:
    for t in tags or []:
        if isinstance(t, str) and t == name:
            return True
        if isinstance(t, dict) and t.get("Name") == name:
            return True
    return False


def get_security(member: dict[str, Any]) -> tuple[str, str]:
    sec = member.get("Security", "None")
    if isinstance(sec, str):
        return sec, sec
    if isinstance(sec, dict):
        return str(sec.get("Read", "None")), str(sec.get("Write", "None"))
    return "None", "None"


def is_zero_leak_safe_token(text: str) -> bool:
    for pat in FORBIDDEN_LUA_PATTERNS:
        if pat.search(text):
            return False
    return True


def classify_method_side_effect(class_name: str, method_name: str) -> str | None:
    if method_name in ("FireServer", "InvokeServer", "FireClient", "FireAllClients", "RequestAsync", "GetAsync", "PostAsync"):
        return "network_call"
    if method_name in ("Destroy", "ClearAllChildren", "Remove"):
        return "instance_destroy"
    if method_name in ("Clone",):
        return "instance_create"
    if method_name in ("SetCore", "SetCoreGuiEnabled"):
        return "ui_mutation"
    if method_name in ("Teleport", "TeleportToPlaceInstance", "TeleportAsync"):
        return "external_call"
    if method_name in ("Play", "Stop", "Pause", "Resume", "PivotTo", "MoveTo", "LoadAnimation", "Create", "Jump"):
        return "action"
    if class_name == "Humanoid" and method_name in ("TakeDamage", "ChangeState", "EquipTool", "UnequipTools"):
        return "action"
    return None


def compile_from_api_dump(api_dump: dict[str, Any], api_version: str) -> dict[str, Any]:
    raw_classes: dict[str, dict[str, Any]] = {}
    for cls in api_dump.get("Classes", []):
        name = cls.get("Name")
        if isinstance(name, str):
            raw_classes[name] = cls

    # Include every target service, target class, and all superclasses up to Instance/<<<ROOT>>>
    selected: set[str] = set()
    queue = list(TARGET_SERVICES) + list(TARGET_CLASSES)
    while queue:
        cname = queue.pop(0)
        if cname in selected or cname not in raw_classes:
            continue
        selected.add(cname)
        sup = raw_classes[cname].get("Superclass")
        if isinstance(sup, str) and sup and sup != "<<<ROOT>>>" and sup not in selected:
            queue.append(sup)

    services_out: list[str] = []
    classes_out: dict[str, dict[str, Any]] = {}

    for cname in sorted(selected):
        raw = raw_classes[cname]
        tags = raw.get("Tags", [])
        is_service = has_tag(tags, "Service") or (cname in TARGET_SERVICES and cname != "DataModel")
        if is_service:
            services_out.append(cname)

        superclass = raw.get("Superclass")
        if superclass == "<<<ROOT>>>":
            superclass = None

        props_out: dict[str, dict[str, Any]] = {}
        methods_out: dict[str, dict[str, Any]] = {}
        events_out: dict[str, dict[str, Any]] = {}

        for m in raw.get("Members", []):
            mtype = m.get("MemberType")
            mname = m.get("Name")
            if not isinstance(mname, str) or not mname:
                continue
            mtags = m.get("Tags", [])
            if has_tag(mtags, "Hidden") and not has_tag(mtags, "Deprecated"):
                continue
            read_sec, write_sec = get_security(m)
            # Keep publicly script-accessible APIs (None) plus deprecated script APIs
            if read_sec != "None":
                continue
            deprecated = has_tag(mtags, "Deprecated")

            if mtype == "Property":
                vtype = m.get("ValueType", {}) or {}
                vcat = str(vtype.get("Category", "Primitive"))
                vname = str(vtype.get("Name", "any"))
                read_only = has_tag(mtags, "ReadOnly") or (write_sec != "None")
                props_out[mname] = {
                    "type": vname,
                    "category": vcat,
                    "readOnly": read_only,
                    "deprecated": deprecated,
                    "canScriptWrite": (not read_only) and (write_sec == "None"),
                }
            elif mtype == "Function":
                rtype = m.get("ReturnType", {}) or {}
                # ReturnType may be dict or list (multi-return in newer dumps)
                if isinstance(rtype, list) and rtype:
                    rtype = rtype[0] if isinstance(rtype[0], dict) else {}
                rcat = str(rtype.get("Category", "Primitive")) if isinstance(rtype, dict) else "Primitive"
                rname = str(rtype.get("Name", "void")) if isinstance(rtype, dict) else "void"
                params = []
                for p in m.get("Parameters", []) or []:
                    pt = p.get("Type", {}) or {}
                    params.append({
                        "name": str(p.get("Name", "arg")),
                        "type": str(pt.get("Name", "any")),
                    })
                se = classify_method_side_effect(cname, mname)
                rec: dict[str, Any] = {
                    "returnType": rname,
                    "returnCategory": rcat,
                    "params": params,
                    "deprecated": deprecated,
                }
                if se:
                    rec["sideEffect"] = se
                methods_out[mname] = rec
            elif mtype == "Event":
                params = []
                for p in m.get("Parameters", []) or []:
                    pt = p.get("Type", {}) or {}
                    params.append({
                        "name": str(p.get("Name", "arg")),
                        "type": str(pt.get("Name", "any")),
                    })
                events_out[mname] = {
                    "params": params,
                    "deprecated": deprecated,
                }

        classes_out[cname] = {
            "superclass": superclass,
            "isService": is_service,
            "notCreatable": has_tag(tags, "NotCreatable"),
            "deprecated": has_tag(tags, "Deprecated"),
            "properties": dict(sorted(props_out.items())),
            "methods": dict(sorted(methods_out.items())),
            "events": dict(sorted(events_out.items())),
        }

    total_props = sum(len(c["properties"]) for c in classes_out.values())
    total_methods = sum(len(c["methods"]) for c in classes_out.values())
    total_events = sum(len(c["events"]) for c in classes_out.values())

    return {
        "schemaVersion": SCHEMA_VERSION,
        "apiVersion": api_version.strip(),
        "sourceProvenance": {
            "upstream": "MaximumADHD/Roblox-Client-Tracker",
            "branch": "roblox",
            "files": ["API-Dump.json", "version.txt"],
            "authoritative": True,
        },
        "generatedAt": dt.datetime.now(dt.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "services": sorted(services_out),
        "semanticPaths": SEMANTIC_PATHS,
        "classes": classes_out,
        "stats": {
            "classCount": len(classes_out),
            "serviceCount": len(services_out),
            "propertyCount": total_props,
            "methodCount": total_methods,
            "eventCount": total_events,
        },
    }


def lua_str(s: str) -> str:
    escaped = s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n").replace("\r", "")
    return f'"{escaped}"'


def generate_lua_api_data(kb: dict[str, Any]) -> str:
    """
    Generate compact, Zero-Leak Luau runtime table for offline knowledge queries.
    Encoding format per member keeps file size lightweight for executor bundles:
      properties[name] = { type, categoryCode, flagsBitmask }
        categoryCode: "P" (Primitive), "C" (Class), "D" (DataType), "E" (Enum)
        flagsBitmask: 1 = readOnly, 2 = deprecated
      methods[name] = { returnType, returnCategoryCode, flagsBitmask, sideEffectOrNil }
      events[name] = flagsBitmask (0 = normal, 2 = deprecated)
    """
    cat_map = {"Primitive": "P", "Class": "C", "DataType": "D", "Enum": "E"}

    lines: list[str] = [
        "-- Generated offline API metadata table (compact runtime encoding)",
        "return {",
        f"    schemaVersion = {lua_str(kb['schemaVersion'])},",
        f"    apiVersion = {lua_str(kb['apiVersion'])},",
        "    semanticPaths = {",
    ]
    for parent, children in sorted(kb.get("semanticPaths", {}).items()):
        pairs = ", ".join(f"[{lua_str(k)}] = {lua_str(v)}" for k, v in sorted(children.items()))
        lines.append(f"        [{lua_str(parent)}] = {{ {pairs} }},")
    lines.append("    },")
    lines.append("    classes = {")

    for cname, cdata in sorted(kb.get("classes", {}).items()):
        if not is_zero_leak_safe_token(cname):
            continue
        sup = lua_str(cdata["superclass"]) if cdata.get("superclass") else "nil"
        svc = "true" if cdata.get("isService") else "false"
        dep_cls = "true" if cdata.get("deprecated") else "false"

        p_entries = []
        for pname, pinfo in sorted(cdata.get("properties", {}).items()):
            if not is_zero_leak_safe_token(pname) or not is_zero_leak_safe_token(pinfo["type"]):
                continue
            flags = (1 if pinfo.get("readOnly") else 0) | (2 if pinfo.get("deprecated") else 0)
            cc = cat_map.get(pinfo.get("category", "Primitive"), "P")
            p_entries.append(f"[{lua_str(pname)}]={{ {lua_str(pinfo['type'])},{lua_str(cc)},{flags} }}")

        m_entries = []
        for mname, minfo in sorted(cdata.get("methods", {}).items()):
            if not is_zero_leak_safe_token(mname) or not is_zero_leak_safe_token(minfo["returnType"]):
                continue
            flags = 2 if minfo.get("deprecated") else 0
            cc = cat_map.get(minfo.get("returnCategory", "Primitive"), "P")
            se = lua_str(minfo["sideEffect"]) if minfo.get("sideEffect") else "nil"
            m_entries.append(f"[{lua_str(mname)}]={{ {lua_str(minfo['returnType'])},{lua_str(cc)},{flags},{se} }}")

        e_entries = []
        for ename, einfo in sorted(cdata.get("events", {}).items()):
            if not is_zero_leak_safe_token(ename):
                continue
            flags = 2 if einfo.get("deprecated") else 0
            e_entries.append(f"[{lua_str(ename)}]={flags}")

        lines.append(f"        [{lua_str(cname)}] = {{")
        lines.append(f"            s = {sup}, svc = {svc}, dep = {dep_cls},")
        lines.append(f"            p = {{ {', '.join(p_entries)} }},")
        lines.append(f"            m = {{ {', '.join(m_entries)} }},")
        lines.append(f"            e = {{ {', '.join(e_entries)} }},")
        lines.append("        },")

    lines.append("    },")
    lines.append("}")
    content = "\n".join(lines) + "\n"

    # Strict Zero-Leak self-audit before writing
    for pat in FORBIDDEN_LUA_PATTERNS:
        m = pat.search(content)
        if m:
            raise RuntimeError(f"Zero-Leak violation in generated api_data.lua: matched {pat.pattern!r} ({m.group(0)!r})")
    return content


def verify_kb_consistency(kb: dict[str, Any]) -> list[str]:
    errors: list[str] = []
    classes = kb.get("classes", {})
    if not classes:
        return ["Knowledge base contains zero classes"]
    for cname, cdata in classes.items():
        sup = cdata.get("superclass")
        if sup is not None and sup not in classes:
            errors.append(f"Missing superclass {sup!r} referenced by {cname!r}")
        # Cycle check
        seen = {cname}
        cur = sup
        while cur is not None:
            if cur in seen:
                errors.append(f"Inheritance cycle detected at {cname!r} -> {cur!r}")
                break
            seen.add(cur)
            cur = classes.get(cur, {}).get("superclass")
    for req_svc in TARGET_SERVICES[:19]:
        if req_svc != "DataModel" and req_svc not in classes:
            errors.append(f"Required service missing: {req_svc}")
    for req_cls in TARGET_CLASSES[:28]:
        if req_cls not in classes:
            errors.append(f"Required class missing: {req_cls}")
    return errors


def main() -> int:
    ap = argparse.ArgumentParser(description="Compile authoritative Roblox API knowledge base")
    ap.add_argument("--offline", action="store_true", help="Do not fetch network; validate existing knowledge/roblox_api.json and regenerate api_data.lua")
    ap.add_argument("--check", action="store_true", help="Validate consistency without writing files")
    args = ap.parse_args()

    if args.offline:
        if not JSON_OUT.is_file():
            print(f"[ERROR] Offline mode requested but {JSON_OUT} does not exist.", file=sys.stderr)
            return 1
        kb = json.loads(JSON_OUT.read_text(encoding="utf-8"))
    else:
        print(f"[INFO] Fetching official API version from {VERSION_URL} ...")
        api_version = fetch_text(VERSION_URL).strip()
        print(f"[INFO] Official Roblox API version: {api_version}")
        print(f"[INFO] Downloading authoritative API-Dump.json ...")
        dump_text = fetch_text(API_DUMP_URL, timeout=60)
        api_dump = json.loads(dump_text)
        kb = compile_from_api_dump(api_dump, api_version)

    errors = verify_kb_consistency(kb)
    if errors:
        for e in errors:
            print(f"[ERROR] {e}", file=sys.stderr)
        return 1

    lua_code = generate_lua_api_data(kb)

    if args.check:
        print(f"[OK] KB check passed: apiVersion={kb['apiVersion']} classes={kb['stats']['classCount']} props={kb['stats']['propertyCount']} methods={kb['stats']['methodCount']} events={kb['stats']['eventCount']} luaBytes={len(lua_code)}")
        return 0

    KNOWLEDGE_DIR.mkdir(parents=True, exist_ok=True)
    LUA_OUT.parent.mkdir(parents=True, exist_ok=True)
    if not args.offline:
        JSON_OUT.write_text(json.dumps(kb, indent=2, sort_keys=False) + "\n", encoding="utf-8")
    LUA_OUT.write_text(lua_code, encoding="utf-8")

    print(
        f"[OK] Wrote {JSON_OUT.relative_to(ROOT)} and {LUA_OUT.relative_to(ROOT)} "
        f"(apiVersion={kb['apiVersion']}, classes={kb['stats']['classCount']}, "
        f"services={kb['stats']['serviceCount']}, props={kb['stats']['propertyCount']}, "
        f"methods={kb['stats']['methodCount']}, events={kb['stats']['eventCount']}, "
        f"luaKB={len(lua_code) / 1024:.1f} KB)"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
