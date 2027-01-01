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

### Option B — Upload a Single URL or Raw Lua File
Upload a file into:
- `features/external/<my_script>.txt` — paste a URL or `loadstring(...)()` snippet.
- `features/games/<PlaceId>/<my_script>.lua` — game-specific script (get the exact `PlaceId` from **Settings → Copy PlaceId / GameId**).
- `features/universal/<my_feature>.lua` — runs across all games.

No boilerplate required — filename becomes the display name and subfolder becomes the section.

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
