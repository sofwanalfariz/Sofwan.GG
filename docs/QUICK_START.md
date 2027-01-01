# Sofwan.GG 2.0 — Quick Start Guide

Get your first plugin live in under 60 seconds — **zero edits to `main.lua` or `core/` required**.

---

## 1. Run Sofwan.GG in Your Executor

**Live Auto-Discovery Loader (recommended):**
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/sofwanalfariz/Sofwan.GG/main/main.lua"))()
```

**Single-File Self-Contained Bundle:**
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/sofwanalfariz/Sofwan.GG/main/dist/Sofwan.gg.lua"))()
```

---

## 2. Add Your First Plugin (3 Options)

### Option A — 1-Line Quick Add (`features/external/quick_list.list`)
Edit `features/external/quick_list.list` directly on GitHub and append one line:
```text
[Admin]
Nameless Admin = https://raw.githubusercontent.com/owner/repo/main/script.lua

[Blox Fruits | 2753915549,4442272183]
My Farm = https://example.com/farm.lua
```

### Option B — Upload a Raw Lua Script (Smart Auto UI — Zero Config!)
Upload a raw `.lua` file directly into `features/universal/` or `features/games/<PlaceId>/` — **no module boilerplate or metadata required**:
```lua
-- features/universal/jump_power.lua
local jump = 100

local function SetJump(value)
    game.Players.LocalPlayer.Character
        .Humanoid.JumpPower = value
end
```
Sofwan.GG statically analyzes the script (without executing it), detects `JumpPower` (`Slider`, `0..300`, default `100`), renders it automatically in the **Movement** tab behind an explicit confirmation prompt, and lets you rename/adjust bounds/change control types anytime in the **UI Editor** tab.

You can also upload a single URL `.txt` file into `features/external/<my_script>.txt`.

### Option C — Upload a Full SUPF UI Module (Single File)
Upload `features/universal/auto_sprint.lua`:
```lua
--[[
@name: Auto Sprint
@version: 1.0.0
@category: Movement
@author: YourName
@description: Boosts WalkSpeed while moving
@type: universal
@entry: true
@dependencies: Core.UI, Core.Config
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

return {
    Name = "Auto Sprint",
    Category = "Movement",
    Version = "1.0.0",
    Dependencies = { "Core.UI", "Core.Config" },
    Elements = {
        {
            Type = "Toggle",
            Id = "auto_sprint_on",
            Title = "Enable Auto Sprint",
            Default = false,
            Callback = function(enabled, ctx)
                if not enabled then return end
                ctx.Maid:GiveTask(RunService.Heartbeat:Connect(function()
                    local char = Players.LocalPlayer and Players.LocalPlayer.Character
                    local hum = char and char:FindFirstChildOfClass("Humanoid")
                    if hum and hum.MoveDirection.Magnitude > 0 then
                        hum.WalkSpeed = 28
                    end
                end))
            end,
        },
    },
}
```

---

## 3. What Happens Automatically After Upload

1. **Instant Live Discovery:** Open **Settings → Reload / Update** in-game to see newly uploaded files immediately (marked `unvalidated` and protected behind explicit user confirmation until CI validates them).
2. **GitHub Actions Auto-Register:** Within ~15 seconds on `main`, CI automatically runs:
   - `luau-compile --binary` syntax check
   - Deterministic static analysis (`tools/analyzer.py`)
   - Schema, dependency, duplicate, and URL validation (`tools/validator.py`)
   - Registry generation (`registry/manifest.json`, `catalog.json`, `categories.json`, `games.json`, `dependencies.json`, `changelog.json`)
   - Zero-Leak production bundle build (`dist/Sofwan.gg.lua`)
   - Python & Luau regression test suites
3. **In-Game Catalog & Updates:** Browse, search, filter, favorite, enable/disable plugins in the **Catalog** tab, preview updates with **Settings → Check Updates**, or revert with **Settings → Rollback**.
