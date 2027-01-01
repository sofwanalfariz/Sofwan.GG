#!/usr/bin/env python3
"""
Three-stage static Smart Script Analyzer for raw Lua/Luau scripts (Sofwan.GG 2.0):
  Stage 1: Logic Detection — tokenizes/scans variables, functions, parameters,
           Roblox property assignments, loop/event guards, and mode comparisons
           WITHOUT executing any source code.
  Stage 2: Control Mapping — maps verified logic relationships to Slider, Toggle,
           Button, Dropdown, or Input with confidence, evidence, and uncertainty flags.
           Never assumes every number is a Slider or every 'enabled' var is a Toggle.
  Stage 3: Auto UI Schema Generation — produces deterministic UI descriptors that
           bind cleanly to the script's functions/variables after user confirmation.
"""

from __future__ import annotations

import re
from typing import Any

# Known Roblox numeric properties -> (Display Label, min, max, step, default_fallback)
NUMERIC_PROPERTY_SPECS: dict[str, tuple[str, float, float, float, float]] = {
    "jumppower": ("Jump Power", 0, 300, 1, 50),
    "jumpheight": ("Jump Height", 0, 100, 0.5, 7.2),
    "walkspeed": ("Walk Speed", 0, 300, 1, 16),
    "fieldofview": ("Field of View", 30, 120, 1, 70),
    "gravity": ("Gravity", 0, 400, 1, 196.2),
    "clocktime": ("Clock Time", 0, 24, 0.5, 12),
    "brightness": ("Brightness", 0, 10, 0.1, 2),
    "fogend": ("Fog End", 100, 100000, 500, 100000),
    "fogstart": ("Fog Start", 0, 50000, 100, 0),
    "hipheight": ("Hip Height", 0, 50, 0.5, 0),
    "transparency": ("Transparency", 0, 1, 0.05, 0),
    "maxslopeangle": ("Max Slope Angle", 0, 89, 1, 89),
}

# Variable / function semantic hints (ONLY used in combination with real logic evidence!)
CONTROL_NAME_BOUNDS: dict[str, tuple[str, float, float, float]] = {
    "jump": ("Jump Power", 0, 300, 1),
    "jumppower": ("Jump Power", 0, 300, 1),
    "jumpheight": ("Jump Height", 0, 100, 0.5),
    "speed": ("Speed", 0, 300, 1),
    "walkspeed": ("Walk Speed", 0, 300, 1),
    "flyspeed": ("Fly Speed", 10, 300, 1),
    "fov": ("Field of View", 30, 120, 1),
    "gravity": ("Gravity", 0, 400, 1),
    "delay": ("Delay", 0.05, 10, 0.05),
    "interval": ("Interval", 0.05, 10, 0.05),
    "range": ("Range", 5, 500, 5),
    "distance": ("Distance", 5, 500, 5),
    "radius": ("Radius", 5, 300, 5),
    "multiplier": ("Multiplier", 0.5, 10, 0.1),
    "scale": ("Scale", 0.1, 5, 0.1),
    "brightness": ("Brightness", 0, 10, 0.1),
}

# Names that are almost always internal constants/counters rather than user controls
INTERNAL_CONST_NAMES = {
    "i", "j", "k", "n", "idx", "index", "count", "len", "length", "tries",
    "retries", "maxretries", "max_retries", "attempt", "attempts", "version",
    "ver", "status", "code", "err", "error", "ok", "res", "result", "pos",
    "offset", "size", "cap", "limit", "pi", "tau", "eps", "epsilon", "dt",
    "tick", "last", "prev", "next", "curr", "current", "temp", "tmp",
}

HELPER_FN_PREFIXES = (
    "get", "find", "is", "has", "check", "calc", "compute", "format",
    "parse", "trim", "split", "clamp", "lerp", "round", "log", "warn",
    "debug", "helper", "util", "internal", "encode", "decode",
)

ACTION_BODY_SIGNALS = (
    "Humanoid", "HumanoidRootPart", "Character", "CFrame", "Velocity",
    "AssemblyLinearVelocity", "BodyVelocity", "BodyGyro", "LinearVelocity",
    "CanCollide", "Lighting", "Workspace", "Teleport", "Camera",
    "FireServer", "InvokeServer", "ChangeState", "Jump", "VirtualUser",
    "RunService", "UserInputService", "StarterGui",
)

EVENT_LOOP_SIGNALS = (
    "RenderStepped", "Heartbeat", "Stepped", "JumpRequest",
    "CharacterAdded", "InputBegan", "Idled", "while ", "repeat",
)


def _strip_comments_preserve_strings(src: str) -> str:
    """Remove Luau line and block comments while keeping string literals intact."""
    out: list[str] = []
    i = 0
    n = len(src)
    while i < n:
        ch = src[i]
        if ch == "-" and i + 1 < n and src[i + 1] == "-":
            if i + 2 < n and src[i + 2] == "[":
                j = i + 3
                while j < n and src[j] == "=":
                    j += 1
                if j < n and src[j] == "[":
                    close_tok = "]" + ("=" * (j - i - 3)) + "]"
                    end = src.find(close_tok, j + 1)
                    if end == -1:
                        break
                    out.append("\n" * src[i : end + len(close_tok)].count("\n"))
                    i = end + len(close_tok)
                    continue
            end = src.find("\n", i + 2)
            if end == -1:
                break
            i = end
            continue
        if ch in ('"', "'"):
            q = ch
            start = i
            i += 1
            while i < n:
                if src[i] == "\\":
                    i += 2
                    continue
                if src[i] == q:
                    i += 1
                    break
                i += 1
            out.append(src[start:i])
            continue
        out.append(ch)
        i += 1
    return "".join(out)


def _prettify_label(raw: str) -> str:
    # Split camelCase / PascalCase and underscores
    s = re.sub(r"^(?:set|toggle|update|change|apply|do|run)_?", "", raw, flags=re.IGNORECASE)
    s = re.sub(r"([a-z0-9])([A-Z])", r"\1 \2", s)
    s = re.sub(r"[_-]+", " ", s).strip()
    if not s:
        s = re.sub(r"([a-z0-9])([A-Z])", r"\1 \2", raw)
        s = re.sub(r"[_-]+", " ", s).strip()
    return " ".join(w[0].upper() + w[1:] if w else "" for w in s.split()) or "Control"


def _slug(raw: str) -> str:
    return re.sub(r"[^a-z0-9]+", "_", raw.lower()).strip("_") or "ctrl"


def _extract_functions(code: str) -> list[dict[str, Any]]:
    """Extract top-level and named Lua functions with their parameters and balanced bodies."""
    functions: list[dict[str, Any]] = []
    fn_re = re.compile(
        r"(?m)^[ \t]*(local\s+)?function\s+([A-Za-z_][A-Za-z0-9_.:]*)\s*\(([^)]*)\)"
    )
    assign_fn_re = re.compile(
        r"(?m)^[ \t]*(local\s+)?([A-Za-z_][A-Za-z0-9_.]*)\s*=\s*function\s*\(([^)]*)\)"
    )

    matches: list[tuple[int, int, bool, str, str]] = []
    for m in fn_re.finditer(code):
        matches.append((m.start(), m.end(), bool(m.group(1)), m.group(2), m.group(3)))
    for m in assign_fn_re.finditer(code):
        matches.append((m.start(), m.end(), bool(m.group(1)), m.group(2), m.group(3)))
    matches.sort(key=lambda t: t[0])

    word_re = re.compile(r"\b(function|if|for|while|repeat|do|end|until)\b")

    for start_pos, header_end, is_local, name, params_raw in matches:
        params = [p.strip().split(":")[0].strip() for p in params_raw.split(",") if p.strip() and p.strip() != "..."]
        # Find matching `end` by tracking block depth
        depth = 1
        pending_loop_do = 0
        body_end = len(code)
        for wm in word_re.finditer(code, header_end):
            w = wm.group(1)
            prev_char = code[wm.start() - 1] if wm.start() > 0 else " "
            if prev_char in (".", ":"):
                continue
            if w in ("for", "while"):
                pending_loop_do += 1
                depth += 1
            elif w == "do":
                if pending_loop_do > 0:
                    pending_loop_do -= 1
                else:
                    depth += 1
            elif w in ("function", "repeat"):
                depth += 1
            elif w == "if":
                # Skip Luau inline expression `if ... then ... else ...`
                before = code[max(0, wm.start() - 20) : wm.start()].rstrip()
                if not (before.endswith(("=", "(", ",", "{", "return", "and", "or", "not"))):
                    depth += 1
            elif w in ("end", "until"):
                depth -= 1
                if depth == 0:
                    body_end = wm.start()
                    break

        body = code[header_end:body_end]
        functions.append(
            {
                "name": name,
                "isLocal": is_local,
                "params": params,
                "body": body,
                "start": start_pos,
                "end": body_end,
                "line": code[:start_pos].count("\n") + 1,
            }
        )
    return functions


def _extract_top_level_vars(code: str, functions: list[dict[str, Any]]) -> list[dict[str, Any]]:
    """Extract top-level variable declarations & Config table fields outside function bodies."""
    fn_spans = [(f["start"], f["end"]) for f in functions]

    def in_fn(pos: int) -> bool:
        return any(s <= pos <= e for s, e in fn_spans)

    variables: list[dict[str, Any]] = []
    seen_names: set[str] = set()

    # 1) Direct top-level scalar declarations: `local jump = 100`, `Enabled = false`, `Mode = "Normal"`
    var_re = re.compile(
        r"""(?m)^[ \t]*(local\s+)?([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(true|false|-?\d+(?:\.\d+)?|['"][^'"\n]*['"])[ \t]*$"""
    )
    for m in var_re.finditer(code):
        if in_fn(m.start()):
            continue
        is_local = bool(m.group(1))
        name = m.group(2)
        raw_val = m.group(3).strip()
        if name in seen_names:
            continue
        seen_names.add(name)
        vtype, parsed = _parse_literal(raw_val)
        variables.append(
            {
                "name": name,
                "table": None,
                "isLocal": is_local,
                "valueType": vtype,
                "default": parsed,
                "line": code[: m.start()].count("\n") + 1,
            }
        )

    # 2) Config-style table literals: `local Config = { Speed = 100, Enabled = false, Mode = "Normal" }`
    tbl_re = re.compile(r"(?m)^[ \t]*(local\s+)?([A-Za-z_][A-Za-z0-9_]*)\s*=\s*\{([^{}]*)\}", re.DOTALL)
    field_re = re.compile(
        r"""\b([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(true|false|-?\d+(?:\.\d+)?|['"][^'"\n]*['"])"""
    )
    for tm in tbl_re.finditer(code):
        if in_fn(tm.start()):
            continue
        tbl_name = tm.group(2)
        if tbl_name.lower() in ("elements",):
            continue
        tbl_body = tm.group(3)
        for fm in field_re.finditer(tbl_body):
            fname = fm.group(1)
            full_name = f"{tbl_name}.{fname}"
            if full_name in seen_names:
                continue
            seen_names.add(full_name)
            vtype, parsed = _parse_literal(fm.group(2).strip())
            variables.append(
                {
                    "name": fname,
                    "table": tbl_name,
                    "isLocal": bool(tm.group(1)),
                    "valueType": vtype,
                    "default": parsed,
                    "line": code[: tm.start() + fm.start()].count("\n") + 1,
                }
            )

    return variables


def _parse_literal(raw_val: str) -> tuple[str, Any]:
    if raw_val == "true":
        return "boolean", True
    if raw_val == "false":
        return "boolean", False
    if (raw_val.startswith('"') and raw_val.endswith('"')) or (raw_val.startswith("'") and raw_val.endswith("'")):
        return "string", raw_val[1:-1]
    num = float(raw_val)
    return "number", int(num) if num.is_integer() else num


def _find_clamp_bounds(code: str, var_or_param: str) -> tuple[float, float] | None:
    pat = re.compile(
        rf"math\.clamp\s*\(\s*(?:tonumber\s*\(\s*)?{re.escape(var_or_param)}\s*\)?\s*,\s*(-?\d+(?:\.\d+)?)\s*,\s*(-?\d+(?:\.\d+)?)"
    )
    m = pat.search(code)
    if m:
        lo, hi = float(m.group(1)), float(m.group(2))
        if hi > lo:
            return (int(lo) if lo.is_integer() else lo, int(hi) if hi.is_integer() else hi)
    return None


def _extract_mode_options(code: str, var_ref: str) -> list[str]:
    """Extract string literal choices compared against `var_ref` (e.g., `mode == "Normal"`)."""
    escaped = re.escape(var_ref)
    options: list[str] = []
    # Match `mode == "Normal"` or `"Normal" == mode`
    for pat in (
        rf"""\b{escaped}\s*==\s*(['"])([^'"\n]+)\1""",
        rf"""(['"])([^'"\n]+)\1\s*==\s*\b{escaped}\b""",
    ):
        for m in re.finditer(pat, code):
            opt = m.group(2).strip()
            if opt and opt not in options:
                options.append(opt)
    return options


def _detect_property_sinks(code: str) -> list[dict[str, Any]]:
    """Find Roblox property assignments like `.Humanoid.JumpPower = value` or `Lighting.ClockTime = 12`."""
    sinks: list[dict[str, Any]] = []
    prop_re = re.compile(
        r"\.([A-Za-z_][A-Za-z0-9_]*)\s*=\s*([^\n;]+)"
    )
    for m in prop_re.finditer(code):
        prop = m.group(1)
        rhs = m.group(2).strip()
        if prop.lower() in NUMERIC_PROPERTY_SPECS or prop in ("CanCollide", "Anchored", "GlobalShadows", "AutoJumpEnabled"):
            sinks.append({"property": prop, "rhs": rhs, "pos": m.start()})
    return sinks


def analyze_script_logic(raw_source: str) -> dict[str, Any]:
    """
    Run 3-stage deterministic Smart Script Analysis (NEVER executes Lua).
    Returns:
      {
        "controls": [ ... ],
        "hasUncertain": bool,
        "confidence": float,
        "summary": { "variables": int, "functions": int, "propertySinks": int },
        "bindings": { "topLevelLocals": [...], "functions": [...] },
      }
    """
    code = _strip_comments_preserve_strings(raw_source.replace("\r\n", "\n"))
    functions = _extract_functions(code)
    variables = _extract_top_level_vars(code, functions)
    all_sinks = _detect_property_sinks(code)

    # Index numeric variables for linking defaults to setter functions (e.g., `local jump = 100` + `SetJump(value)`)
    vars_by_ref: dict[str, dict[str, Any]] = {}
    for v in variables:
        ref = f"{v['table']}.{v['name']}" if v["table"] else v["name"]
        vars_by_ref[ref] = v
        vars_by_ref[v["name"]] = v

    controls: list[dict[str, Any]] = []
    consumed_vars: set[str] = set()
    consumed_props: set[str] = set()

    # ------------------------------------------------------------------
    # STAGE 1 & 2A: Analyze Functions (Setters, Toggles, Action Buttons)
    # ------------------------------------------------------------------
    for fn in functions:
        fname = fn["name"]
        short_name = fname.split(".")[-1].split(":")[-1]
        low_name = short_name.lower()
        body = fn["body"]
        params = fn["params"]
        fn_sinks = _detect_property_sinks(body)

        # Case 1: 1-parameter setter function -> check if param flows into a Roblox property or variable
        if len(params) == 1:
            param = params[0]
            matched_prop = None
            for sink in fn_sinks:
                if re.search(rf"\b{re.escape(param)}\b", sink["rhs"]):
                    matched_prop = sink["property"]
                    break

            if matched_prop and matched_prop.lower() in NUMERIC_PROPERTY_SPECS:
                label, lo, hi, step, fallback_def = NUMERIC_PROPERTY_SPECS[matched_prop.lower()]
                clamp = _find_clamp_bounds(body, param)
                if clamp:
                    lo, hi = clamp

                # Look for a related default variable (e.g. `local jump = 100` for `SetJump` / `JumpPower`)
                default_val: float = fallback_def
                linked_var = None
                evidence = [f"func:{short_name}({param})->{matched_prop}"]
                for v in variables:
                    if v["valueType"] == "number":
                        vlow = v["name"].lower()
                        if (
                            vlow in matched_prop.lower()
                            or matched_prop.lower() in vlow
                            or vlow in low_name
                            or re.search(rf"\b{re.escape(short_name)}\s*\(\s*{re.escape(v['name'])}\s*\)", code)
                        ):
                            default_val = v["default"]
                            linked_var = f"{v['table']}.{v['name']}" if v["table"] else v["name"]
                            consumed_vars.add(linked_var)
                            evidence.append(f"var:{linked_var}={default_val}")
                            break

                # Ensure default fits within [lo, hi]
                if default_val > hi:
                    hi = max(hi, round(default_val * 2))
                if default_val < lo:
                    lo = min(lo, default_val)

                consumed_props.add(matched_prop.lower())
                controls.append(
                    {
                        "id": _slug(label),
                        "title": label,
                        "type": "Slider",
                        "min": lo,
                        "max": hi,
                        "step": step,
                        "default": default_val,
                        "confidence": 0.95,
                        "uncertain": False,
                        "evidence": evidence,
                        "binding": {
                            "kind": "function_param",
                            "funcName": fname,
                            "varName": linked_var,
                            "property": matched_prop,
                        },
                    }
                )
                continue

            # Setter function assigning a known controllable variable (e.g., `SetSpeed(v) speed = v`)
            assigned_var = None
            for v in variables:
                vref = f"{v['table']}.{v['name']}" if v["table"] else v["name"]
                if re.search(rf"\b{re.escape(vref)}\s*=\s*(?:tonumber\s*\(\s*)?{re.escape(param)}\b", body):
                    assigned_var = (vref, v)
                    break
            if assigned_var:
                vref, v = assigned_var
                if v["valueType"] == "number":
                    bounds = _infer_numeric_bounds(v["name"], short_name, v["default"], code)
                    if bounds:
                        label, lo, hi, step, conf, ev = bounds
                        consumed_vars.add(vref)
                        controls.append(
                            {
                                "id": _slug(label),
                                "title": label,
                                "type": "Slider",
                                "min": lo,
                                "max": hi,
                                "step": step,
                                "default": v["default"],
                                "confidence": min(0.92, conf + 0.1),
                                "uncertain": conf < 0.70,
                                "evidence": [f"func:{short_name}({param})->{vref}"] + ev,
                                "binding": {"kind": "function_param", "funcName": fname, "varName": vref},
                            }
                        )
                        continue
                elif v["valueType"] == "boolean":
                    label = _prettify_label(short_name)
                    consumed_vars.add(vref)
                    controls.append(
                        {
                            "id": _slug(label),
                            "title": label,
                            "type": "Toggle",
                            "default": bool(v["default"]),
                            "confidence": 0.90,
                            "uncertain": False,
                            "evidence": [f"func:{short_name}({param})->bool:{vref}"],
                            "binding": {"kind": "function_param", "funcName": fname, "varName": vref},
                        }
                    )
                    continue
                elif v["valueType"] == "string":
                    opts = _extract_mode_options(code, vref)
                    if len(opts) >= 2:
                        if v["default"] and v["default"] not in opts:
                            opts.insert(0, str(v["default"]))
                        label = _prettify_label(short_name)
                        consumed_vars.add(vref)
                        controls.append(
                            {
                                "id": _slug(label),
                                "title": label,
                                "type": "Dropdown",
                                "options": opts,
                                "default": v["default"] or opts[0],
                                "confidence": 0.92,
                                "uncertain": False,
                                "evidence": [f"func:{short_name}({param})->mode:{vref}", f"options:{','.join(opts)}"],
                                "binding": {"kind": "function_param", "funcName": fname, "varName": vref},
                            }
                        )
                        continue

            # Boolean toggle function: `SetNoclip(state)` gating `CanCollide = not state` or `if state then`
            if re.search(rf"\bif\s+(?:not\s+)?{re.escape(param)}\b", body) and any(sig in body for sig in ACTION_BODY_SIGNALS):
                label = _prettify_label(short_name)
                controls.append(
                    {
                        "id": _slug(label),
                        "title": label,
                        "type": "Toggle",
                        "default": False,
                        "confidence": 0.80,
                        "uncertain": False,
                        "evidence": [f"func:{short_name}({param})->branch+rbx_action"],
                        "binding": {"kind": "function_param", "funcName": fname},
                    }
                )
                continue

        # Case 2: 0-parameter action function -> Button (skip pure helper functions!)
        if len(params) == 0:
            if any(low_name.startswith(pref) for pref in HELPER_FN_PREFIXES):
                continue
            has_action = any(sig in body for sig in ACTION_BODY_SIGNALS) or bool(fn_sinks)
            if has_action:
                label = _prettify_label(short_name)
                controls.append(
                    {
                        "id": _slug(label),
                        "title": label,
                        "type": "Button",
                        "confidence": 0.86,
                        "uncertain": False,
                        "evidence": [f"func:{short_name}()->action"],
                        "binding": {"kind": "function_call", "funcName": fname},
                    }
                )

    # ------------------------------------------------------------------
    # STAGE 1 & 2B: Analyze Remaining Variables by Real Logic Usage
    # ------------------------------------------------------------------
    for v in variables:
        vref = f"{v['table']}.{v['name']}" if v["table"] else v["name"]
        if vref in consumed_vars:
            continue
        vlow = v["name"].lower()
        if vlow in INTERNAL_CONST_NAMES:
            continue

        # Count references outside the declaration line
        uses = len(re.findall(rf"\b{re.escape(vref)}\b", code)) - 1
        if v["table"]:
            # Also count field usage if table is referenced
            uses = max(uses, len(re.findall(rf"\.{re.escape(v['name'])}\b", code)) - 1)

        if v["valueType"] == "boolean":
            # Stage 1 Logic Check: Is this boolean ACTUALLY gating logic (branch, loop, event, or property)?
            gates_branch = bool(re.search(rf"\b(?:if|elseif|while|until)\b[^\n]*\b{re.escape(vref)}\b", code))
            gates_not = bool(re.search(rf"\bnot\s+{re.escape(vref)}\b", code))
            has_loop_or_event = any(sig in code for sig in EVENT_LOOP_SIGNALS)
            sets_prop = any(re.search(rf"\b{re.escape(vref)}\b", s["rhs"]) for s in all_sinks)

            if gates_branch or gates_not or sets_prop:
                conf = 0.90 if (has_loop_or_event or sets_prop) else 0.78
                ev = [f"var:{vref}=bool"]
                if gates_branch or gates_not:
                    ev.append("logic:branch_or_loop_guard")
                if sets_prop:
                    ev.append("logic:property_sink")
                if has_loop_or_event:
                    ev.append("logic:event_or_loop_context")
                label = _prettify_label(v["name"])
                controls.append(
                    {
                        "id": _slug(label),
                        "title": label,
                        "type": "Toggle",
                        "default": bool(v["default"]),
                        "confidence": conf,
                        "uncertain": conf < 0.70,
                        "evidence": ev,
                        "binding": {"kind": "variable", "varName": vref},
                    }
                )
            elif uses > 0:
                # Used somewhere (e.g. print(enabled)), NOT gating any control logic -> mark UNCERTAIN!
                label = _prettify_label(v["name"])
                controls.append(
                    {
                        "id": _slug(label),
                        "title": label,
                        "type": "Toggle",
                        "default": bool(v["default"]),
                        "confidence": 0.40,
                        "uncertain": True,
                        "evidence": [f"var:{vref}=bool", "uncertain:no_branch_or_loop_guard"],
                        "binding": {"kind": "variable", "varName": vref},
                    }
                )

        elif v["valueType"] == "number":
            # NEVER assume every number is a slider! Require real logic evidence:
            # 1) Flows into a known Roblox numeric property sink
            linked_prop = None
            for sink in all_sinks:
                if sink["property"].lower() in NUMERIC_PROPERTY_SPECS and re.search(rf"\b{re.escape(vref)}\b", sink["rhs"]):
                    linked_prop = sink["property"]
                    break
            # 2) Used in task.wait(var) / wait(var)
            used_in_wait = bool(re.search(rf"\b(?:task\.)?wait\s*\(\s*{re.escape(vref)}\b", code))
            # 3) Clamped via math.clamp(var, lo, hi)
            clamp_bounds = _find_clamp_bounds(code, vref)
            # 4) Used in arithmetic with Roblox movement/camera/lighting API
            used_in_rbx = uses > 0 and any(sig in code for sig in ACTION_BODY_SIGNALS) and any(
                k in vlow for k in CONTROL_NAME_BOUNDS
            )

            if linked_prop and linked_prop.lower() not in consumed_props:
                label, lo, hi, step, _ = NUMERIC_PROPERTY_SPECS[linked_prop.lower()]
                if clamp_bounds:
                    lo, hi = clamp_bounds
                val = v["default"]
                if val > hi:
                    hi = max(hi, round(val * 2))
                if val < lo:
                    lo = min(lo, val)
                consumed_props.add(linked_prop.lower())
                controls.append(
                    {
                        "id": _slug(label),
                        "title": label,
                        "type": "Slider",
                        "min": lo,
                        "max": hi,
                        "step": step,
                        "default": val,
                        "confidence": 0.93,
                        "uncertain": False,
                        "evidence": [f"var:{vref}={val}", f"logic:assigns->{linked_prop}"],
                        "binding": {"kind": "variable", "varName": vref, "property": linked_prop},
                    }
                )
            elif used_in_wait:
                val = v["default"]
                lo, hi = clamp_bounds or (0.05, max(5, round(val * 3, 2)))
                label = _prettify_label(v["name"])
                controls.append(
                    {
                        "id": _slug(label),
                        "title": label,
                        "type": "Slider",
                        "min": lo,
                        "max": hi,
                        "step": 0.05,
                        "default": val,
                        "confidence": 0.85,
                        "uncertain": False,
                        "evidence": [f"var:{vref}={val}", "logic:wait_delay"],
                        "binding": {"kind": "variable", "varName": vref},
                    }
                )
            elif clamp_bounds or used_in_rbx:
                bounds = _infer_numeric_bounds(v["name"], v["name"], v["default"], code)
                if bounds:
                    label, lo, hi, step, conf, ev = bounds
                    if clamp_bounds:
                        lo, hi = clamp_bounds
                        conf = max(conf, 0.85)
                        ev.append(f"logic:clamp({lo},{hi})")
                    controls.append(
                        {
                            "id": _slug(label),
                            "title": label,
                            "type": "Slider",
                            "min": lo,
                            "max": hi,
                            "step": step,
                            "default": v["default"],
                            "confidence": conf,
                            "uncertain": conf < 0.70,
                            "evidence": [f"var:{vref}={v['default']}"] + ev,
                            "binding": {"kind": "variable", "varName": vref},
                        }
                    )

        elif v["valueType"] == "string":
            opts = _extract_mode_options(code, vref)
            if len(opts) >= 2:
                if v["default"] and v["default"] not in opts:
                    opts.insert(0, str(v["default"]))
                label = _prettify_label(v["name"])
                controls.append(
                    {
                        "id": _slug(label),
                        "title": label,
                        "type": "Dropdown",
                        "options": opts,
                        "default": v["default"] or opts[0],
                        "confidence": 0.92,
                        "uncertain": False,
                        "evidence": [f"var:{vref}='{v['default']}'", f"logic:mode_comparisons({len(opts)})"],
                        "binding": {"kind": "variable", "varName": vref},
                    }
                )
            elif uses > 0 and any(k in vlow for k in ("target", "player", "name", "key", "text", "msg", "message", "query", "search", "item", "weapon", "quest")):
                label = _prettify_label(v["name"])
                controls.append(
                    {
                        "id": _slug(label),
                        "title": label,
                        "type": "Input",
                        "default": str(v["default"]),
                        "placeholder": f"Enter {label.lower()}...",
                        "confidence": 0.74,
                        "uncertain": False,
                        "evidence": [f"var:{vref}=string", "logic:referenced_text_param"],
                        "binding": {"kind": "variable", "varName": vref},
                    }
                )

    # ------------------------------------------------------------------
    # STAGE 2C: Direct Literal Property Assignments (e.g., `Humanoid.JumpPower = 100`)
    # ------------------------------------------------------------------
    for sink in all_sinks:
        plow = sink["property"].lower()
        if plow in consumed_props or plow not in NUMERIC_PROPERTY_SPECS:
            continue
        m_num = re.match(r"^(-?\d+(?:\.\d+)?)$", sink["rhs"])
        if m_num:
            val = float(m_num.group(1))
            val = int(val) if val.is_integer() else val
            label, lo, hi, step, _ = NUMERIC_PROPERTY_SPECS[plow]
            if val > hi:
                hi = max(hi, round(val * 2))
            if val < lo:
                lo = min(lo, val)
            consumed_props.add(plow)
            controls.append(
                {
                    "id": _slug(label),
                    "title": label,
                    "type": "Slider",
                    "min": lo,
                    "max": hi,
                    "step": step,
                    "default": val,
                    "confidence": 0.82,
                    "uncertain": False,
                    "evidence": [f"logic:direct_property->{sink['property']}={val}"],
                    "binding": {"kind": "property", "property": sink["property"]},
                }
            )

    # Deduplicate control IDs
    seen_ids: set[str] = set()
    unique_controls: list[dict[str, Any]] = []
    for c in controls:
        cid = c["id"]
        if cid in seen_ids:
            suffix = 2
            while f"{cid}_{suffix}" in seen_ids:
                suffix += 1
            c["id"] = f"{cid}_{suffix}"
        seen_ids.add(c["id"])
        unique_controls.append(c)

    has_uncertain = any(c.get("uncertain") for c in unique_controls)
    avg_conf = (
        round(sum(c["confidence"] for c in unique_controls) / len(unique_controls), 2)
        if unique_controls
        else 0.0
    )

    return {
        "controls": unique_controls,
        "hasUncertain": has_uncertain,
        "confidence": avg_conf,
        "summary": {
            "variables": len(variables),
            "functions": len(functions),
            "propertySinks": len(all_sinks),
        },
        "bindings": {
            "topLevelLocals": sorted({v["name"] for v in variables if v["isLocal"] and not v["table"]}),
            "configTables": sorted({v["table"] for v in variables if v["table"]}),
            "functions": [f["name"] for f in functions if "." not in f["name"] and ":" not in f["name"]],
        },
    }


def _infer_numeric_bounds(
    var_name: str, fn_name: str, default_val: float, code: str
) -> tuple[str, float, float, float, float, list[str]] | None:
    key_hay = f"{var_name} {fn_name}".lower()
    for kw, (label, lo, hi, step) in CONTROL_NAME_BOUNDS.items():
        if kw in key_hay:
            if default_val > hi:
                hi = max(hi, round(default_val * 2))
            if default_val < lo:
                lo = min(lo, default_val)
            return label, lo, hi, step, 0.76, [f"semantic:{kw}"]
    clamp = _find_clamp_bounds(code, var_name)
    if clamp:
        lo, hi = clamp
        step = 1 if (hi - lo) >= 10 else 0.1
        return _prettify_label(var_name), lo, hi, step, 0.78, [f"clamp:{lo}..{hi}"]
    return None
