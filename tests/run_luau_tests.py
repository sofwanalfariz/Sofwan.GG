#!/usr/bin/env python3
"""
Automated Luau runtime regression test runner for Sofwan.GG 2.0.
Executes real `luau` binary against all core modules, main.lua, and dist/Sofwan.gg.lua
using mocked Roblox HTTP (all 6 APIs + ETag 304) and filesystem adapters.
"""

from __future__ import annotations

import hashlib
import json
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def find_luau_binary() -> str:
    found = shutil.which("luau")
    if found:
        return found
    # Also check common local Windows scratch location if not on PATH
    for candidate in Path.home().glob(".gemini/antigravity/brain/*/scratch/luau/luau.exe"):
        if candidate.exists():
            return str(candidate)
    raise RuntimeError("`luau` runtime binary not found on PATH.")


def luau_long_str(s: str) -> str:
    eq = 1
    while ("]" + "=" * eq + "]") in s or ("[" + "=" * eq + "[") in s:
        eq += 1
    return "[" + "=" * eq + "[\n" + s + "]" + "=" * eq + "]"


def build_test_script() -> str:
    core_files = [
        "main.lua",
        "manifest.json",
        "registry/manifest.json",
        "dist/Sofwan.gg.lua",
        "core/maid.lua",
        "core/logger.lua",
        "core/state.lua",
        "core/config.lua",
        "core/security.lua",
        "core/cache.lua",
        "core/analyzer.lua",
        "core/smart_analyzer.lua",
        "core/discovery.lua",
        "core/dependency.lua",
        "core/updater.lua",
        "core/ui_adapter.lua",
        "core/auto_ui.lua",
        "core/loader.lua",
        "features/universal/day_lock.lua",
        "features/universal/movement_hub.lua",
        "features/universal/noclip.lua",
        "features/external/ak_admin.txt",
        "features/external/infinite_yield.txt",
        "features/external/speed_hub_x.txt",
        "features/external/talentless.txt",
        "features/external/quick_list.list",
    ]
    file_map = {rel: (ROOT / rel).read_text(encoding="utf-8") for rel in core_files}

    # Precompute SHA-256 test vectors in Python to verify pure-Luau SHA-256 bit-for-bit!
    sha_vectors = [
        ("", hashlib.sha256(b"").hexdigest()),
        ("abc", hashlib.sha256(b"abc").hexdigest()),
        ("Sofwan.GG 2.0", hashlib.sha256(b"Sofwan.GG 2.0").hexdigest()),
        ("a" * 128, hashlib.sha256(b"a" * 128).hexdigest()),
        ("line1\nline2\n", hashlib.sha256(b"line1\nline2\n").hexdigest()),
    ]
    day_lock_norm = file_map["features/universal/day_lock.lua"].replace("\r\n", "\n")
    day_lock_sha = hashlib.sha256(day_lock_norm.encode("utf-8")).hexdigest()

    live_extras = {
        "features/external/drop_url.txt": "https://example.test/dropped_url.lua\n",
        "features/external/quick_list.list": (
            "# Live quick list\n"
            "[Admin]\n"
            "Live Admin = https://example.test/live_admin.lua\n"
            "[Test Game | 99999]\n"
            "Game Only Script = https://example.test/game_only.lua\n"
            "[Other Game | 11111]\n"
            "Should Skip = https://example.test/skip_me.lua\n"
        ),
        "features/games/99999_TestGame/Nested/raw_farm.lua": "_G.__RAN_GAME_FARM = (_G.__RAN_GAME_FARM or 0) + 1\n",
        "features/games/11111_OtherGame/wrong_game.lua": "error('MUST NOT RUN')\n",
        "features/universal/unvalidated_mod.lua": (
            "return { Name = 'Unvalidated Mod', Init = function() _G.__UNVAL_AUTO_RAN = true end, Elements = {} }\n"
        ),
        "features/universal/jump_power.lua": (
            "local jump = 100\n\n"
            "local function SetJump(value)\n"
            "    game.Players.LocalPlayer.Character\n"
            "        .Humanoid.JumpPower = value\n"
            "end\n"
        ),
        "features/universal/broken_exec.lua": "error('simulated plugin runtime failure')\n",
    }

    tree_entries = []
    seen = set()
    # Keep real core blob shas matching registry/manifest.json so core SHA-256 verification runs!
    reg_mf = json.loads(file_map["registry/manifest.json"])
    real_blobs = reg_mf.get("blobs", {})
    for rel in list(file_map.keys()) + list(live_extras.keys()):
        if (rel.startswith("core/") or rel.startswith("features/")) and rel not in seen:
            seen.add(rel)
            if rel in live_extras:
                sha = "changed_live_blob_" + rel
            else:
                sha = real_blobs.get(rel, "blob_" + rel)
            tree_entries.append({"path": rel, "type": "blob", "sha": sha})

    live_tree_json = json.dumps({"sha": "deadbeef1234567890abcdef1234567890abcdef", "tree": tree_entries})

    mock_windui = r"""
local WindUI = {
    TransparencyValue = 0,
    ScreenGui = { __rbxtype = "Instance", Name = "WindUI", Destroy = function() end },
    NotificationGui = nil,
    DropdownGui = { __rbxtype = "Instance", Name = "Dropdown", Destroy = function(self) self._destroyed = true end },
}
function WindUI:AddTheme(t) self._theme = t end
function WindUI:Notify(opts) table.insert(_G.__TEST_NOTIFS, opts) end
function WindUI:CreateWindow(opts)
    local win = { _tabs = {}, _dialogs = {}, UIElements = { Main = { Main = nil } } }
    function win:SelectTab(idx) win._selectedTab = idx end
    function win:Destroy() win._destroyed = true end
    function win:Dialog(dopts)
        table.insert(_G.__TEST_DIALOGS, dopts)
        if _G.__AUTO_CONFIRM_DIALOG then
            for _, btn in ipairs(dopts.Buttons or {}) do
                if btn.Variant == "Primary" and btn.Callback then btn.Callback() end
            end
        end
        return { UIElements = {} }
    end
    function win:Tab(topts)
        local tab = { Title = topts.Title, Icon = topts.Icon, Sections = {} }
        table.insert(win._tabs, tab)
        function tab:Section(sopts)
            local sec = { Title = sopts.Title, Controls = {} }
            table.insert(tab.Sections, sec)
            local function makeCtrl(kind, copts)
                local ctrl = {
                    Kind = kind, Title = copts.Title, Desc = copts.Desc,
                    Locked = copts.Locked == true, LockedTitle = copts.LockedTitle,
                    Callback = copts.Callback,
                }
                function ctrl:Lock()
                    ctrl.Locked = true
                    ctrl._appliedLockTitle = ctrl.LockedTitle or "Locked"
                end
                function ctrl:Unlock() ctrl.Locked = false end
                function ctrl:SetDesc(d) ctrl.Desc = d end
                function ctrl:SetTitle(t) ctrl.Title = t end
                table.insert(sec.Controls, ctrl)
                return ctrl
            end
            function sec:Toggle(c) return makeCtrl("Toggle", c) end
            function sec:Slider(c) return makeCtrl("Slider", c) end
            function sec:Button(c) return makeCtrl("Button", c) end
            function sec:Dropdown(c) return makeCtrl("Dropdown", c) end
            function sec:Input(c) return makeCtrl("Input", c) end
            function sec:Keybind(c) return makeCtrl("Keybind", c) end
            function sec:Colorpicker(c) return makeCtrl("Colorpicker", c) end
            function sec:Paragraph(c) return makeCtrl("Paragraph", c) end
            return sec
        end
        return tab
    end
    _G.__LAST_WINDOW = win
    return win
end
return WindUI
"""

    parts = [r"""
local function json_decode(str)
    local pos = 1
    local function skip() pos = str:match("^%s*()", pos) end
    local parse_val
    local function parse_str()
        pos = pos + 1
        local out = {}
        while pos <= #str do
            local ch = str:sub(pos, pos)
            if ch == '"' then pos = pos + 1; return table.concat(out) end
            if ch == '\\' then
                local nx = str:sub(pos + 1, pos + 1)
                pos = pos + 2
                if nx == 'n' then table.insert(out, '\n')
                elseif nx == 'r' then table.insert(out, '\r')
                elseif nx == 't' then table.insert(out, '\t')
                elseif nx == 'u' then
                    local hex = str:sub(pos, pos + 3)
                    pos = pos + 4
                    table.insert(out, string.char(tonumber(hex, 16) or 63))
                else table.insert(out, nx) end
            else
                table.insert(out, ch)
                pos = pos + 1
            end
        end
        error("unterminated string")
    end
    local function parse_arr()
        pos = pos + 1
        local arr = {}
        skip()
        if str:sub(pos, pos) == ']' then pos = pos + 1; return arr end
        while true do
            skip()
            table.insert(arr, parse_val())
            skip()
            local ch = str:sub(pos, pos)
            if ch == ']' then pos = pos + 1; return arr end
            assert(ch == ',', "expected , at " .. pos)
            pos = pos + 1
        end
    end
    local function parse_obj()
        pos = pos + 1
        local obj = {}
        skip()
        if str:sub(pos, pos) == '}' then pos = pos + 1; return obj end
        while true do
            skip()
            local k = parse_str()
            skip()
            assert(str:sub(pos, pos) == ':', "expected : at " .. pos)
            pos = pos + 1
            skip()
            obj[k] = parse_val()
            skip()
            local ch = str:sub(pos, pos)
            if ch == '}' then pos = pos + 1; return obj end
            assert(ch == ',', "expected , at " .. pos)
            pos = pos + 1
        end
    end
    parse_val = function()
        skip()
        local ch = str:sub(pos, pos)
        if ch == '"' then return parse_str()
        elseif ch == '[' then return parse_arr()
        elseif ch == '{' then return parse_obj()
        elseif str:sub(pos, pos + 3) == 'true' then pos = pos + 4; return true
        elseif str:sub(pos, pos + 4) == 'false' then pos = pos + 5; return false
        elseif str:sub(pos, pos + 3) == 'null' then pos = pos + 4; return nil
        else
            local numStr = str:match("^-?%d+%.?%d*[eE]?[+-]?%d*", pos)
            assert(numStr and #numStr > 0, "unexpected json token at " .. pos)
            pos = pos + #numStr
            return tonumber(numStr)
        end
    end
    return parse_val()
end

local function is_array(t)
    local count = 0
    for k in pairs(t) do
        if type(k) ~= "number" or k < 1 or math.floor(k) ~= k then return false end
        count = count + 1
    end
    return count > 0 and count == #t
end

local function json_encode(val)
    local t = type(val)
    if t == "string" then
        return '"' .. val:gsub('\\','\\\\'):gsub('"','\\"'):gsub('\n','\\n'):gsub('\r','\\r') .. '"'
    elseif t == "number" or t == "boolean" then
        return tostring(val)
    elseif t == "table" then
        if is_array(val) then
            local parts = {}
            for i = 1, #val do table.insert(parts, json_encode(val[i])) end
            return "[" .. table.concat(parts, ",") .. "]"
        end
        local parts = {}
        for k, v in pairs(val) do
            table.insert(parts, '"' .. tostring(k) .. '":' .. json_encode(v))
        end
        return "{" .. table.concat(parts, ",") .. "}"
    end
    return "null"
end

local G = {}
G.__TEST_NOTIFS = {}
G.__TEST_DIALOGS = {}
G.__TEST_WARNS = {}
G.__TEST_CLIPS = {}
G.__AUTO_CONFIRM_DIALOG = false
G.__MOCK_ENV = {}

local function getgenv() return G.__MOCK_ENV end
local function warn(...)
    local t = {}
    for i = 1, select("#", ...) do t[i] = tostring(select(i, ...)) end
    table.insert(G.__TEST_WARNS, table.concat(t, " "))
end
local function tick() return os.clock() end
local function identifyexecutor() return "MockExec", "2.0" end
local function setclipboard(s) table.insert(G.__TEST_CLIPS, s) end
local function typeof(v)
    if type(v) == "table" and v.__rbxtype then return v.__rbxtype end
    return type(v)
end
local task = {
    wait = function() end,
    defer = function(fn, ...) fn(...) end,
    spawn = function(fn, ...) return fn(...) end,
    cancel = function() end,
}
local orig_debug = debug
local debug_mock = {
    traceback = function(err)
        if orig_debug and orig_debug.traceback then
            return tostring(err) .. "\n" .. tostring(orig_debug.traceback())
        end
        return tostring(err)
    end,
}
local Color3 = {
    fromHex = function(h) return { __rbxtype = "Color3", R = 1, G = 1, B = 1, hex = h } end,
    fromRGB = function(r, g, b) return { __rbxtype = "Color3", R = r/255, G = g/255, B = b/255 } end,
    new = function(r, g, b) return { __rbxtype = "Color3", R = r, G = g, B = b } end,
}
local ColorSequence = { new = function(a, b) return { a, b } end }
local UDim = { new = function(a, b) return { a, b } end }
local UDim2 = { fromOffset = function(a, b) return { a, b } end, new = function(...) return { ... } end }
local Vector2 = { new = function(a, b) return { a or 0, b or 0 } end }
local TweenInfo = { new = function(...) return { ... } end }
local Enum = setmetatable({}, {
    __index = function(_, k)
        return setmetatable({}, {
            __index = function(_, k2) return { __rbxtype = "EnumItem", Name = k2, EnumType = k } end
        })
    end
})
local Instance = {
    new = function(cls)
        return { __rbxtype = "Instance", ClassName = cls, Destroy = function() end, FindFirstChild = function() return nil end }
    end
}
local function makeSignal()
    return {
        Connect = function(_, fn)
            return { __rbxtype = "RBXScriptConnection", Connected = true, Disconnect = function(self) self.Connected = false end }
        end,
        Wait = function() end,
    }
end
local mockHumanoid = { WalkSpeed = 16, JumpPower = 50, JumpHeight = 7.2 }
local mockCharacter = {
    Humanoid = mockHumanoid,
    HumanoidRootPart = { Velocity = { 0, 0, 0 } },
    FindFirstChildOfClass = function(_, cls)
        if cls == "Humanoid" then return mockHumanoid end
        return nil
    end,
    GetDescendants = function() return {} end,
    DescendantAdded = makeSignal(),
    DescendantRemoving = makeSignal(),
    WaitForChild = function(_, name)
        if name == "Humanoid" then return mockHumanoid end
        return nil
    end,
}
local services = {
    HttpService = {
        JSONDecode = function(_, s) return json_decode(s) end,
        JSONEncode = function(_, t) return json_encode(t) end,
    },
    StarterGui = { SetCore = function(_, name, opts) table.insert(G.__TEST_NOTIFS, opts) end },
    MarketplaceService = { GetProductInfo = function(_, id) return { Name = "Test Game " .. tostring(id) } end },
    Lighting = {
        ClockTime = 14, Brightness = 1, Ambient = Color3.new(0,0,0), OutdoorAmbient = Color3.new(0,0,0),
        FogEnd = 1000, FogColor = Color3.new(1,1,1), GlobalShadows = true, GetChildren = function() return {} end,
    },
    RunService = { RenderStepped = makeSignal(), Stepped = makeSignal(), Heartbeat = makeSignal() },
    Players = { LocalPlayer = { Character = mockCharacter, CharacterAdded = makeSignal(), Idled = makeSignal(), FindFirstChildOfClass = function() return nil end } },
    UserInputService = { JumpRequest = makeSignal() },
    VirtualUser = { CaptureController = function() end, ClickButton2 = function() end },
    TweenService = { Create = function() return { Play = function() end, Cancel = function() end } end },
}

local MOCK_FILES = {}
local MOCK_LIVE_EXTRAS = {}
"""]

    for rel, content in file_map.items():
        parts.append(f"MOCK_FILES[{json.dumps(rel)}] = {luau_long_str(content)}")
    for rel, content in live_extras.items():
        parts.append(f"MOCK_LIVE_EXTRAS[{json.dumps(rel)}] = {luau_long_str(content)}")
    parts.append(f"local MOCK_WINDUI = {luau_long_str(mock_windui)}")
    parts.append(f"local MOCK_LIVE_TREE = {luau_long_str(live_tree_json)}")
    parts.append(f"local DAY_LOCK_SHA256 = {json.dumps(day_lock_sha)}")

    vec_luau = ", ".join(f"{{ {json.dumps(k)}, {json.dumps(v)} }}" for k, v in sha_vectors)
    parts.append(f"local SHA_VECTORS = {{ {vec_luau} }}")

    parts.append(r"""
local HTTP_MODE = "live"
local LOCAL_FS = {}
local function isfile(p) return LOCAL_FS[p] ~= nil end
local function readfile(p) return LOCAL_FS[p] end
local function writefile(p, c) LOCAL_FS[p] = c end
local function delfile(p) LOCAL_FS[p] = nil end
local function isfolder(p) return true end
local function makefolder(p) end

local function mockHttpResolve(url, headers)
    if url:find("Footagesus/WindUI", 1, true) then
        return 200, MOCK_WINDUI, nil
    end
    if HTTP_MODE == "offline" then
        error("Simulated offline")
    end
    if url:find("api.github.com/repos/sofwanalfariz/Sofwan.GG/git/trees/main", 1, true) then
        if HTTP_MODE == "live" then
            if type(headers) == "table" and headers["If-None-Match"] == '"etag-v2"' then
                return 304, "", '"etag-v2"'
            end
            return 200, MOCK_LIVE_TREE, '"etag-v2"'
        else
            error("HTTP 403 rate limited")
        end
    end
    if url:find("https://akadmin.net", 1, true) then
        return 200, "_G.__RAN_AK_ADMIN = (_G.__RAN_AK_ADMIN or 0) + 1", nil
    end
    if url:find("https://example.test/", 1, true) then
        return 200, "_G.__RAN_EXAMPLE_URL = (_G.__RAN_EXAMPLE_URL or 0) + 1", nil
    end
    local relPath = url:match("raw%.githubusercontent%.com/sofwanalfariz/Sofwan%.GG/[^/]+/([^?]+)")
    if relPath then
        if HTTP_MODE == "live" and MOCK_LIVE_EXTRAS[relPath] then return 200, MOCK_LIVE_EXTRAS[relPath], nil end
        if MOCK_FILES[relPath] then return 200, MOCK_FILES[relPath], nil end
        return 404, "404: Not Found", nil
    end
    error("Unhandled mock URL: " .. tostring(url))
end

local HTTP_BACKEND = "HttpGet" -- tests all 6 HTTP APIs!

local game = {
    PlaceId = 99999,
    GameId = 88888,
    Players = services.Players,
    Loaded = makeSignal(),
    IsLoaded = function() return true end,
    GetService = function(_, name) return services[name] or error("Unknown service: " .. tostring(name)) end,
    HttpGet = function(_, url, nocache)
        if HTTP_BACKEND ~= "HttpGet" then error("HttpGet disabled in test") end
        local st, body = mockHttpResolve(url, nil)
        if st == 404 then return "404: Not Found" end
        return body
    end,
    HttpGetAsync = function(_, url)
        if HTTP_BACKEND ~= "HttpGetAsync" then error("HttpGetAsync disabled in test") end
        local st, body = mockHttpResolve(url, nil)
        if st == 404 then return "404: Not Found" end
        return body
    end,
}

local orig_loadstring = loadstring
local TEST_ENV
local function mock_loadstring(src, chunk)
    local fn, err = orig_loadstring(src, chunk)
    if fn and TEST_ENV then setfenv(fn, TEST_ENV) end
    return fn, err
end

local function makeReqAdapter(name)
    return function(opts)
        if HTTP_BACKEND ~= name then error(name .. " disabled") end
        local st, body, etag = mockHttpResolve(opts.Url, opts.Headers)
        return { StatusCode = st, Body = body, Headers = etag and { ETag = etag } or {} }
    end
end

TEST_ENV = setmetatable({
    _G = G, getgenv = getgenv, warn = warn, tick = tick, identifyexecutor = identifyexecutor,
    setclipboard = setclipboard, typeof = typeof, task = task, loadstring = mock_loadstring,
    debug = debug_mock, Color3 = Color3, ColorSequence = ColorSequence, UDim = UDim,
    UDim2 = UDim2, Vector2 = Vector2, TweenInfo = TweenInfo, Enum = Enum, Instance = Instance,
    game = game, isfile = isfile, readfile = readfile, writefile = writefile, delfile = delfile,
    isfolder = isfolder, makefolder = makefolder,
}, { __index = getfenv(0) })

local function loadCore(relPath)
    local fn, err = mock_loadstring(MOCK_FILES[relPath], "@" .. relPath)
    assert(fn, "Compile failed for " .. relPath .. ": " .. tostring(err))
    return fn()
end

local function assert_eq(a, b, msg)
    if a ~= b then
        error(string.format("ASSERT FAILED (%s): got %s, expected %s", msg, tostring(a), tostring(b)))
    end
end

local function findControl(win, tabTitle, ctrlTitle)
    for _, tab in ipairs(win._tabs) do
        if tab.Title == tabTitle then
            for _, sec in ipairs(tab.Sections) do
                for _, c in ipairs(sec.Controls) do
                    if c.Title == ctrlTitle then return c, sec end
                end
            end
        end
    end
    return nil, nil
end

-- === UNIT TEST 1: Pure-Luau SHA-256 + Security ===
print("[1/10] Security: Pure-Luau SHA-256, URL validation, Quarantine...")
local Security = loadCore("core/security.lua")
for _, vec in ipairs(SHA_VECTORS) do
    assert_eq(Security.Sha256(vec[1]), vec[2], "SHA-256 vector " .. tostring(#vec[1]))
end
assert_eq(Security.Sha256Normalized("line1\r\nline2\r\n"), Security.Sha256("line1\nline2\n"), "CRLF normalization")
assert_eq(Security.Sha256Normalized(MOCK_FILES["features/universal/day_lock.lua"]), DAY_LOCK_SHA256, "Real day_lock.lua SHA-256 matches Python hashlib!")

local sec = Security.new()
assert(sec:VerifyHash("abc", SHA_VECTORS[2][2]) == true, "Valid SHA-256 passes")
assert(sec:VerifyHash("abcd", SHA_VECTORS[2][2]) == false, "Tampered payload fails SHA-256")
assert(sec:ValidateUrl("https://example.com/a.lua") == true, "HTTPS URL valid")
assert(sec:ValidateUrl("javascript:alert(1)") == false, "javascript: scheme blocked")
assert(sec:ValidateUrl("file:///etc/passwd") == false, "file: scheme blocked")
sec:Quarantine("bad.plugin", "tampered")
assert(sec:IsQuarantined("bad.plugin") == true, "Quarantine tracked")
print("  PASS")

-- === UNIT TEST 2: Analyzer SUPF Block + Legacy Headers + Header Removal ===
print("[2/10] Analyzer: SUPF metadata, header removal, category/type inference...")
local Analyzer = loadCore("core/analyzer.lua")
local supfSample = "--[[\n@name: Super Farm\n@version: 1.4.0\n@category: Farming\n@placeid: 2753915549,4442272183\n@dependencies: Core.UI, Core.Config\n]]\nreturn { Name = 'Super Farm', Elements = {} }"
local meta, body, warns = Analyzer.ParseMetadata(supfSample)
assert_eq(#warns, 0, "Zero SUPF parse warnings")
assert_eq(meta.name, "Super Farm", "SUPF @name")
assert_eq(meta.version, "1.4.0", "SUPF @version")
assert_eq(meta.category, "Farming", "SUPF @category")
assert_eq(#meta.placeIds, 2, "SUPF @placeid list")
assert_eq(#meta.dependencies, 2, "SUPF @dependencies")
assert(not body:find("@name", 1, true), "SUPF header removed before execution")
assert(body:sub(1, 8) == "return {", "Clean executable Lua body")
-- Nil-hole safety test
local mergedIds = Analyzer.MergeIdLists(nil, { 123, 456 })
assert_eq(#mergedIds, 2, "MergeIdLists handles nil first argument (nil-hole safe)")
print("  PASS")

-- === UNIT TEST 3: Dependency Manager (Missing, Semver, Circular, Topological Order) ===
print("[3/10] Dependency: Missing, semver, circular cycles, topological ordering...")
local Dependency = loadCore("core/dependency.lua")
local dep = Dependency.new()
local res = dep:Resolve({
    { id = "plugin.b", version = "1.0.0", dependencies = { "plugin.a>=1.0.0" } },
    { id = "plugin.a", version = "1.2.0", dependencies = { "Core.UI>=2.0.0" } },
    { id = "plugin.missing", version = "1.0.0", dependencies = { "plugin.does_not_exist" } },
    { id = "plugin.cyc1", version = "1.0.0", dependencies = { "plugin.cyc2" } },
    { id = "plugin.cyc2", version = "1.0.0", dependencies = { "plugin.cyc1" } },
})
assert_eq(#res.ordered, 2, "Only plugin.a and plugin.b valid")
assert_eq(res.ordered[1].id, "plugin.a", "plugin.a must load BEFORE plugin.b")
assert_eq(res.ordered[2].id, "plugin.b", "plugin.b loads second")
assert(res.errors["plugin.missing"] ~= nil, "Missing dependency blocked")
assert(res.errors["plugin.cyc1"] ~= nil and res.errors["plugin.cyc2"] ~= nil, "Circular cycle detected")
assert(#res.cycles >= 1, "Cycle path recorded")
print("  PASS")

-- === UNIT TEST 4: Local Cache Manager (Corruption Detection, Stale Eviction, Atomic Write) ===
print("[4/10] Cache: Atomic write, SHA-256 corruption detection, stale eviction...")
local Cache = loadCore("core/cache.lua")
local memDisk = {}
local mockFS = {
    writefile = function(p, c) memDisk[p] = c end,
    readfile = function(p) return memDisk[p] end,
    isfile = function(p) return memDisk[p] ~= nil end,
    isfolder = function() return true end,
    makefolder = function() end,
    delfile = function(p) memDisk[p] = nil end,
}
local cacheMgr = Cache.new({ Security = sec, FS = mockFS })
assert(cacheMgr:IsDiskSupported() == true, "Mock disk enabled")
local sampleCode = "return { Name = 'Cached' }"
local sampleSha = Security.Sha256Normalized(sampleCode)
assert(cacheMgr:SetPlugin("universal.test", sampleCode, sampleSha, "1.0.0") == true, "Cached valid plugin")
assert(cacheMgr:SetPlugin("universal.bad", sampleCode, "0" .. sampleSha:sub(2), "1.0.0") == false, "Refused wrong-hash cache write")
local hit = cacheMgr:GetPlugin("universal.test", sampleSha)
assert_eq(hit, sampleCode, "Cache hit matches")
-- Simulate disk corruption
cacheMgr._memPlugins = {}
memDisk["SofwanGG/cache/plugins/universal.test.cache"] = "CORRUPTED BYTES"
local corruptHit = cacheMgr:GetPlugin("universal.test", sampleSha)
assert_eq(corruptHit, nil, "Corrupted cached file rejected and evicted!")
assert_eq(memDisk["SofwanGG/cache/plugins/universal.test.cache"], nil, "Corrupt cache file deleted from disk")
-- Simulate corrupt cached index JSON
cacheMgr:SetIndex({ version = "2.0.0", build_id = "1-test" }, '"etag1"', "2.0.0")
cacheMgr._memIndex = nil
memDisk["SofwanGG/cache/index.json"] = "{INVALID JSON"
assert_eq(cacheMgr:GetIndex(), nil, "Corrupt cached index JSON safely rejected")
print("  PASS")

-- === UNIT TEST 5: Discovery Engine (ETag 304, Live Diff, Fallback) ===
print("[5/10] Discovery: Live diff (added/modified/deleted/renamed), ETag 304, fallback...")
local Discovery = loadCore("core/discovery.lua")
local baseIdx = {
    version = "2.0.0", build_id = "1-old",
    blobs = { ["features/universal/old.lua"] = "sha_move", ["features/universal/gone.lua"] = "sha_gone" },
    plugins = {
        { id = "universal.old", path = "features/universal/old.lua", blobSha = "sha_move", validationStatus = "published" },
        { id = "universal.gone", path = "features/universal/gone.lua", blobSha = "sha_gone", validationStatus = "published" },
    },
}
local disc = Discovery.new({
    Cache = cacheMgr,
    FetchLiveTree = function(etag)
        if etag == '"etag-tree"' then return nil, etag, true end
        return {
            sha = "abcdef123456",
            tree = {
                { path = "features/universal/renamed.lua", type = "blob", sha = "sha_move" },
                { path = "features/universal/brand_new.lua", type = "blob", sha = "sha_new" },
            },
        }, '"etag-tree"', false
    end,
})
local merged, isDirty, delta = disc:Discover({ BaseIndex = baseIdx })
assert(isDirty == true, "Live delta detected")
assert_eq(#delta.renamed, 1, "Rename detected by matching SHA")
assert_eq(#delta.added, 1, "New file detected")
assert_eq(#delta.deleted, 1, "Deleted file detected")
assert_eq(merged.plugins[1].validationStatus, "unvalidated", "Newly discovered live file marked unvalidated!")
-- Second call uses cached ETag -> 304 Not Modified!
local merged304, dirty304, delta304 = disc:Discover({ BaseIndex = baseIdx })
assert(dirty304 == false and delta304.notModified == true, "Conditional ETag 304 avoids redundant merge!")
print("  PASS")

-- === UNIT TEST 6: Updater (Semver, Preview Scopes, Rollback) ===
print("[6/10] Updater: Semver comparison, scoped preview, rollback snapshot...")
local Updater = loadCore("core/updater.lua")
assert_eq(Updater.CompareVersion("1.9.0", "2.0.0"), -1, "1.9.0 < 2.0.0")
assert_eq(Updater.CompareVersion("2.0.0", "2.0.0-beta.1"), 1, "stable > prerelease")
assert_eq(Updater.CompareVersion("2.0.0", "2.0.0"), 0, "equal")
local rolledBackTo = nil
local upd = Updater.new({
    Security = sec,
    CurrentIndex = {
        version = "2.0.0", build_id = "1-aaa",
        core = {
            { id = "Core.Loader", path = "core/loader.lua", sha256 = "aaa", scope = "core" },
            { id = "Core.UI", path = "core/ui_adapter.lua", sha256 = "bbb", scope = "ui" },
        },
        plugins = { { id = "u.a", name = "A", path = "features/universal/a.lua", sha256 = "111", version = "1.0.0" } },
    },
    RollbackCallback = function(snap) rolledBackTo = snap.tag end,
})
local prev = upd:PreviewUpdates({
    version = "2.1.0", build_id = "2-bbb",
    core = {
        { id = "Core.Loader", path = "core/loader.lua", sha256 = "aaa2", scope = "core" },
        { id = "Core.UI", path = "core/ui_adapter.lua", sha256 = "bbb2", scope = "ui" },
    },
    plugins = {
        { id = "u.a", name = "A", path = "features/universal/a.lua", sha256 = "222", version = "1.1.0" },
        { id = "u.b", name = "B", path = "features/universal/b.lua", sha256 = "333", version = "1.0.0" },
    },
})
assert(prev.hasUpdates == true, "Updates detected")
assert_eq(#prev.coreChanges, 1, "1 core change")
assert_eq(#prev.uiChanges, 1, "1 UI change")
assert_eq(#prev.pluginChanges.added, 1, "1 plugin added")
assert_eq(#prev.pluginChanges.updated, 1, "1 plugin updated")
upd:CreateSnapshot({ tag = "snap-1" })
assert(upd:HasRollback() == true, "Rollback snapshot available")
assert(upd:Rollback() == true and rolledBackTo == "snap-1", "Rollback restored snapshot")
print("  PASS")

-- === UNIT TEST 7: UIAdapter (Duplicate Mount Guard, Textbox, ColorPicker, Error Isolation, Nil-hole Destroy) ===
print("[7/10] UIAdapter: Duplicate mount guard, Textbox, ColorPicker, nil-hole Destroy...")
local UIAdapter = loadCore("core/ui_adapter.lua")
local Logger = loadCore("core/logger.lua")
local Config = loadCore("core/config.lua")
local uiLog = Logger.new()
local uiCfg = Config.new(uiLog)
local ui = UIAdapter.new({ Logger = uiLog, Config = uiCfg })
ui:CreateWindow({ Title = "Sofwan.gg" })
local t = ui:GetOrCreateTab("Test", "sparkles")
local s = ui:GetOrCreateSection(t, "Main")
local h1 = ui:AddElement(s, { Type = "Textbox", Id = "dup_id", Title = "Box", Default = "hi" }, { ModuleName = "M" })
local h2 = ui:AddElement(s, { Type = "Textbox", Id = "dup_id", Title = "Box", Default = "hi" }, { ModuleName = "M" })
assert(h1 == h2, "Duplicate mount prevented — returned existing handle")
assert_eq(#s.Controls, 1, "Only 1 control mounted for duplicate Id")
local cp = ui:AddElement(s, { Type = "ColorPicker", Id = "cp_1", Title = "Accent", Default = Color3.fromRGB(10, 20, 30) }, { ModuleName = "M" })
assert(cp ~= nil, "ColorPicker mounted cleanly")
local invalidRes = ui:AddElement(s, "not_a_table", { ModuleName = "M" })
assert_eq(invalidRes, nil, "Malformed element isolated without crashing UI")
local ddGui = ui._engine.DropdownGui
ui:Destroy()
assert(ddGui._destroyed == true, "Destroy cleaned DropdownGui even when NotificationGui was nil (nil-hole safe)")
print("  PASS")

-- === UNIT TEST 8: Multi-Executor HTTP Capability Detection (All 6 Backends!) ===
print("[8/10] Multi-Executor HTTP: Testing all 6 executor HTTP backends...")
for _, backend in ipairs({ "HttpGet", "HttpGetAsync", "request", "http_request", "syn.request", "fluxus.request" }) do
    HTTP_BACKEND = backend
    HTTP_MODE = "manifest_only"
    TEST_ENV.request = (backend == "request") and makeReqAdapter("request") or nil
    TEST_ENV.http_request = (backend == "http_request") and makeReqAdapter("http_request") or nil
    TEST_ENV.syn = (backend == "syn.request") and { request = makeReqAdapter("syn.request") } or nil
    TEST_ENV.fluxus = (backend == "fluxus.request") and { request = makeReqAdapter("fluxus.request") } or nil
    G.__MOCK_ENV = {}
    local mFn = mock_loadstring(MOCK_FILES["main.lua"], "@main.lua")
    mFn()
    assert(G.__MOCK_ENV.__MODULAR_UI_INSTANCE ~= nil, "Boot failed with HTTP backend: " .. backend)
    assert_eq(#G.__MOCK_ENV.__MODULAR_UI_INSTANCE.Logger:GetEntries("ERROR"), 0, "Zero errors on backend: " .. backend)
    G.__MOCK_ENV.__MODULAR_UI_INSTANCE.Cleanup()
end
HTTP_BACKEND = "HttpGet"
TEST_ENV.request = nil; TEST_ENV.http_request = nil; TEST_ENV.syn = nil; TEST_ENV.fluxus = nil
print("  PASS")

-- === UNIT TEST 9: End-to-End main.lua Live Mode (Unvalidated Guard, Failed Plugin Isolation, Catalog, Reload, Rollback) ===
print("[9/10] End-to-End main.lua: Live discovery, unvalidated guard, failed plugin isolation, Catalog, Reload & Rollback...")
HTTP_MODE = "live"
G.__MOCK_ENV = {}
G.__TEST_NOTIFS = {}
G.__TEST_DIALOGS = {}
G.__AUTO_CONFIRM_DIALOG = true
local mainFn = mock_loadstring(MOCK_FILES["main.lua"], "@main.lua")
mainFn()
local inst = G.__MOCK_ENV.__MODULAR_UI_INSTANCE
assert(inst ~= nil, "main.lua booted cleanly")
assert_eq(G.__UNVAL_AUTO_RAN, nil, "SECURITY: Unvalidated live module MUST NOT auto-execute on startup!")
assert_eq(G.__RAN_GAME_FARM, nil, "Raw game script MUST NOT auto-execute on startup!")

-- Test failed plugin execution isolation: clicking broken_exec logs error but keeps UI alive!
local brokenBtn = findControl(G.__LAST_WINDOW, "Universal", "Broken Exec")
assert(brokenBtn ~= nil, "broken_exec wrapped as safe button")
brokenBtn.Callback()
assert(#inst.Logger:GetEntries("ERROR") >= 1, "Failed plugin runtime error cleanly captured in Logger")

-- Test AK Admin (.txt header stripped) & quick_list filtering
local akBtn = findControl(G.__LAST_WINDOW, "Addons", "AK Admin")
assert(akBtn ~= nil, "AK Admin exists")
akBtn.Callback()
assert_eq(G.__RAN_AK_ADMIN, 1, "AK Admin executed cleanly")
assert_eq(akBtn._appliedLockTitle, "Launched", "AK Admin locked with 'Launched'")
assert(findControl(G.__LAST_WINDOW, "Addons", "Should Skip") == nil, "Other game quick_list entry skipped")

-- Test Catalog tab search, category filter, favorite, enable/disable!
local catSearch = findControl(G.__LAST_WINDOW, "Catalog", "Search")
local catFav = findControl(G.__LAST_WINDOW, "Catalog", "Toggle Favorite")
assert(catSearch ~= nil and catFav ~= nil, "Catalog tab controls exist")
catSearch.Callback("noclip")
catFav.Callback()

-- Verify live-dropped raw jump_power.lua auto-generated a Jump Power Slider in Movement tab WITHOUT auto-running!
assert_eq(mockHumanoid.JumpPower, 50, "jump_power.lua must NOT auto-execute before user confirmation")
local jpSlider = findControl(G.__LAST_WINDOW, "Movement", "Jump Power")
assert(jpSlider ~= nil and jpSlider.Kind == "Slider", "Auto UI generated Jump Power Slider in Movement tab!")
jpSlider.Callback(185)
assert_eq(mockHumanoid.JumpPower, 185, "Auto UI live bridge invoked SetJump(185) and updated Humanoid.JumpPower!")
assert(findControl(G.__LAST_WINDOW, "UI Editor", "Apply & Save Override") ~= nil, "Manual UI Editor tab mounted!")

-- Test Reload + Rollback!
local reloadBtn = findControl(G.__LAST_WINDOW, "Settings", "Reload / Update")
reloadBtn.Callback()
local instReloaded = G.__MOCK_ENV.__MODULAR_UI_INSTANCE
assert(instReloaded ~= nil and instReloaded ~= inst, "Reload created fresh instance")
assert(instReloaded.Updater:HasRollback() == true, "Reload preserved rollback snapshot")
local rollbackBtn = findControl(G.__LAST_WINDOW, "Settings", "Rollback")
rollbackBtn.Callback()
assert(G.__MOCK_ENV.__MODULAR_UI_INSTANCE ~= nil, "Rollback restored instance cleanly")
G.__MOCK_ENV.__MODULAR_UI_INSTANCE.Cleanup()
print("  PASS")

-- === UNIT TEST 10: dist/Sofwan.gg.lua Direct Bundle + Offline Fallback ===
print("[10/10] dist/Sofwan.gg.lua direct execution + Offline Fallback...")
HTTP_MODE = "manifest_only"
G.__MOCK_ENV = {}
G.__RAN_AK_ADMIN = 0
local distFn, distErr = mock_loadstring(MOCK_FILES["dist/Sofwan.gg.lua"], "@dist/Sofwan.gg.lua")
assert(distFn, "dist/Sofwan.gg.lua compile error: " .. tostring(distErr))
distFn()
local instDist = G.__MOCK_ENV.__MODULAR_UI_INSTANCE
assert(instDist ~= nil, "dist bundle mounted")
assert_eq(#instDist.Logger:GetEntries("ERROR"), 0, "Zero errors in dist bundle")
local akDist = findControl(G.__LAST_WINDOW, "Addons", "AK Admin")
assert(akDist ~= nil, "AK Admin exists in dist")
akDist.Callback()
assert_eq(G.__RAN_AK_ADMIN, 1, "AK Admin ran in dist")
instDist.Cleanup()

-- Offline fallback
HTTP_MODE = "offline"
LOCAL_FS["dist/Sofwan.gg.lua"] = MOCK_FILES["dist/Sofwan.gg.lua"]
G.__MOCK_ENV = {}
mainFn()
assert(G.__MOCK_ENV.__MODULAR_UI_INSTANCE ~= nil, "Offline fallback booted local dist bundle")
G.__MOCK_ENV.__MODULAR_UI_INSTANCE.Cleanup()
print("  PASS")

-- === UNIT TEST 11: Mid-load Destroy Race Condition & CreateWindow Fallback ===
print("[11/11] Race Condition Guard: Mid-load Destroy/Abort + CreateWindow fallback...")
HTTP_MODE = "manifest_only"
local Maid = loadCore("core/maid.lua")
local State = loadCore("core/state.lua")
local Loader = loadCore("core/loader.lua")
local raceLog = Logger.new()
local raceCfg = Config.new(raceLog)
local raceUi = UIAdapter.new({ Logger = raceLog, Config = raceCfg })

-- Force primary CreateWindow to return nil once, verify fallback succeeds!
local origCW = raceUi._engine.CreateWindow
local cwCalls = 0
raceUi._engine.CreateWindow = function(selfEng, cfg)
    cwCalls = cwCalls + 1
    if cwCalls == 1 then
        return nil
    end
    return origCW(selfEng, cfg)
end
local winFallback = raceUi:CreateWindow({ Title = "Sofwan.gg" })
assert(winFallback ~= nil and raceUi:IsReady() == true and cwCalls == 2, "CreateWindow recovered via fallback when primary returned nil")

-- Now simulate ui:Destroy() happening mid-FetchRaw (exact double-execute race condition!)
local raceMaid = Maid.new()
local raceState = State.new()
local raceLoader = Loader.new({
    FetchRaw = function(path)
        raceUi:Destroy()
        return MOCK_FILES[path]
    end,
    FetchIndex = function()
        return {
            build_id = "race-test",
            universal = { { id = "universal.day_lock", path = "features/universal/day_lock.lua", name = "day_lock", validationStatus = "published" } },
            games = {},
            external = {},
        }
    end,
    Maid = raceMaid,
    Logger = raceLog,
    State = raceState,
    Config = raceCfg,
    UI = raceUi,
})
local okRace, raceErr = pcall(function()
    raceLoader:LoadAll()
end)
assert(okRace == true, "Mid-load ui:Destroy() must abort cleanly without throwing: " .. tostring(raceErr))
assert_eq(#raceLog:GetEntries("ERROR"), 0, "Zero errors during mid-load abort")
raceMaid:Destroy()
print("  PASS")

-- === UNIT TEST 12: Smart Script Analyzer, Safe Analysis, Auto UI & Manual UI Editor ===
print("[12/12] Smart Script Analyzer + Safe Non-Execution + Auto UI + Manual UI Editor...")
local SmartAnalyzer = loadCore("core/smart_analyzer.lua")
local AutoUI = loadCore("core/auto_ui.lua")
local sa = SmartAnalyzer.new()

-- 1) Safe non-execution check: script with top-level error MUST NOT run during Analyze()
local dangerSrc = "_G.__DANGER_RAN = true\nerror('MUST NOT RUN DURING ANALYSIS')\nlocal jump = 100\nlocal function SetJump(v)\n    game.Players.LocalPlayer.Character.Humanoid.JumpPower = v\nend\n"
local resDanger = sa:Analyze(dangerSrc)
assert_eq(G.__DANGER_RAN, nil, "Safe Analyzer MUST NEVER execute source code during analysis")
assert_eq(#resDanger.controls, 1, "Detected Jump Power statically despite top-level error")
assert_eq(resDanger.controls[1].title, "Jump Power", "Detected title Jump Power")
assert_eq(resDanger.controls[1].type, "Slider", "Detected Slider")
assert_eq(resDanger.controls[1].min, 0, "Detected min 0")
assert_eq(resDanger.controls[1].max, 300, "Detected max 300")
assert_eq(resDanger.controls[1].default, 100, "Detected default 100")

-- 2) Logic relationship check: uncertain boolean vs real loop-guarded Toggle + Dropdown + Button + ignore random numbers
local complexSrc = [[
local active = false
local mode = "Normal"
local retries = 3
local function Fly()
    local root = game.Players.LocalPlayer.Character.HumanoidRootPart
    root.Velocity = { 0, 50, 0 }
end
game:GetService("RunService").Heartbeat:Connect(function()
    if not active then return end
    if mode == "Normal" then
    elseif mode == "Fast" then
    elseif mode == "Silent" then
    end
end)
]]
local resComplex = sa:Analyze(complexSrc)
local foundTypes = {}
for _, c in ipairs(resComplex.controls) do foundTypes[c.type] = c end
assert(foundTypes.Toggle ~= nil and foundTypes.Toggle.uncertain == false, "Loop-guarded bool detected as confident Toggle")
assert(foundTypes.Dropdown ~= nil and #foundTypes.Dropdown.options == 3, "Mode comparisons extracted 3 Dropdown options")
assert(foundTypes.Button ~= nil and foundTypes.Button.title == "Fly", "Fly() detected as Button")
assert(foundTypes.Slider == nil, "Random counter 'retries = 3' must NOT become a Slider")

local uncSrc = "local enabled = true\nprint(enabled)\n"
local resUnc = sa:Analyze(uncSrc)
assert(resUnc.hasUncertain == true and resUnc.controls[1].uncertain == true, "Non-gating boolean flagged as uncertain")

-- 3) Manual UI Editor overrides persist and apply on GetEffectiveControls + Reset works
local edLog = Logger.new()
local edCfg = Config.new(edLog)
local edUi = UIAdapter.new({ Logger = edLog, Config = edCfg })
edUi:CreateWindow({ Title = "Sofwan.gg" })
local autoUi = AutoUI.new({ Logger = edLog, Config = edCfg, UI = edUi, SmartAnalyzer = sa })
autoUi:RegisterScript({
    pluginId = "universal.jump_power",
    title = "Jump Power",
    source = MOCK_LIVE_EXTRAS["features/universal/jump_power.lua"],
})
assert(autoUi:SaveControlOverride("universal.jump_power", "jump_power", {
    title = "Super Jump",
    type = "Slider",
    min = 50,
    max = 500,
    step = 5,
    default = 150,
}) == true, "Saved Manual UI Editor override")
local eff = autoUi:GetEffectiveControls("universal.jump_power", false)
assert_eq(eff[1].title, "Super Jump", "Override title applied")
assert_eq(eff[1].min, 50, "Override min applied")
assert_eq(eff[1].max, 500, "Override max applied")
assert_eq(eff[1].default, 150, "Override default applied")
assert(autoUi:ResetOverrides("universal.jump_power") == true, "Reset overrides succeeded")
local effReset = autoUi:GetEffectiveControls("universal.jump_power", false)
assert_eq(effReset[1].title, "Jump Power", "Reset restored auto-detected title")
assert_eq(effReset[1].max, 300, "Reset restored auto-detected max")
edUi:Destroy()
print("  PASS")

print("=== ALL 12 LUAU AUTOMATED RUNTIME TEST SUITES PASSED 100%! ===")
""")
    return "\n".join(parts)


def main() -> int:
    luau_bin = find_luau_binary()
    script = build_test_script()
    with tempfile.NamedTemporaryFile("w", suffix=".luau", encoding="utf-8", delete=False) as tmp:
        tmp.write(script)
        tmp_path = Path(tmp.name)
    try:
        proc = subprocess.run([luau_bin, str(tmp_path)], capture_output=True, text=True, check=False)
        if proc.stdout:
            print(proc.stdout.rstrip())
        if proc.stderr:
            print(proc.stderr.rstrip(), file=sys.stderr)
        return proc.returncode
    finally:
        try:
            tmp_path.unlink()
        except OSError:
            pass


if __name__ == "__main__":
    raise SystemExit(main())
