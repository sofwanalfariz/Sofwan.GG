# Sofwan.GG 2.0 — Plugin Development Guide

This guide covers building plugins using the **Sofwan Universal Plugin Format (SUPF)** and integrating cleanly with the Sofwan.GG 2.0 runtime.

---

## 1. Where to Put Your Plugin

| Folder | Visibility | Use Case |
| --- | --- | --- |
| `features/universal/` | All Roblox games | Movement, Visuals, Utility, Performance modules |
| `features/games/<PlaceId>/` | Only matching `PlaceId` / `GameId` | Game-specific autofarms, teleports, helpers (nested folders supported, e.g. `features/games/2753915549_BloxFruits/Combat/aim.lua`) |
| `features/external/` | **Addons** tab (explicit user approval required) | External URLs, `loadstring` hubs, third-party scripts, `quick_list.list` |

> Files or folders prefixed with `_` (such as `_template_*.example`) are ignored by scanner and discovery.

---

## 2. Adding a Lua Module Plugin (SUPF)

Add a SUPF metadata block at the top of your `.lua` file:

```lua
--[[
@name: My Auto Farm
@version: 1.0.0
@category: Farming
@game: Blox Fruits
@placeid: 2753915549,4442272183
@author: Developer
@description: Automatic farming module
@type: game
@entry: true
@dependencies: Core.UI, Core.Config>=2.0.0
@permissions: http
]]

return {
    Name = "My Auto Farm",
    Category = "Farming",
    Version = "1.0.0",
    Tab = "Farm",            -- Optional: inferred automatically if omitted
    TabIcon = "zap",         -- Optional: Lucide icon name
    Section = "Auto Farm",   -- Optional: defaults to module/folder name
    Order = 20,
    Enabled = true,
    PlaceIds = { 2753915549, 4442272183 },
    Dependencies = { "Core.UI", "Core.Config>=2.0.0" },
    -- Requires = "metahook", -- Optional executor capability guard

    Init = function(ctx)
        ctx.Logger:Info(ctx.ModuleName, "Initialized")
    end,

    Elements = {
        {
            Type = "Toggle",
            Id = "farm_enabled",
            Title = "Auto Farm",
            Default = false,
            Callback = function(enabled, ctx)
                if not enabled then return end
                -- Attach all loops/connections to ctx.Maid for automatic cleanup!
            end,
        },
    },
}
```

### Runtime Context (`ctx`)

Every `Init(ctx)` and element `Callback(..., ctx)` receives:
- `ctx.Maid` — lifecycle cleaner (auto-cleaned on Toggle OFF, Reload, or Unload; in element callbacks `ctx.RootMaid` is the module-level maid)
- `ctx.State` — shared runtime state store (`Get`, `Set`, `GetStats`, `GetBuildId`)
- `ctx.Config` — per-game JSON config persistence (`Get`, `Set`, `Save`, `Reset`)
- `ctx.Logger` — sanitized logger (`Info`, `Warn`, `Error`)
- `ctx.Security` — SHA-256 hashing, URL validation, quarantine API
- `ctx.Cache` — local validated cache API
- `ctx.Dependency` — dependency resolver
- `ctx.Updater` — channel/version update engine
- `ctx.UI` — UI adapter (`Notify`, `Confirm`, `GetOrCreateTab`, `GetOrCreateSection`, `AddElement`)
- `ctx.Notify(title, content, duration)` — toast notification helper

---

## 3. Supported UI Components

All components are defined inside `Elements = { ... }` and support optional `Id` (recommended for stable saved config keys and duplicate mount prevention), `Title`, `Desc`, `Section`, `Order`, `Save`, `RunOnLoad`, `Requires`, `Locked`, `LockedTitle`:

| `Type` | Key Fields | Callback Signature |
| --- | --- | --- |
| `Toggle` | `Default` (bool), `Icon` | `function(enabled, ctx)` |
| `Button` | `Icon`, `Save = false` | `function(ctx)` |
| `Slider` | `Min`, `Max`, `Default`, `Step`, `Suffix` | `function(number, ctx)` |
| `Dropdown` | `Options` / `Values`, `Default`, `Multi`, `AllowNone`, `SearchBarEnabled` | `function(selected, ctx)` |
| `Input` / `Textbox` | `Default`, `Placeholder`, `Numeric`, `MultiLine`, `Icon` | `function(text, ctx)` |
| `Keybind` | `Default` (`"F"` or `Enum.KeyCode.F`) | `function(keyName, ctx)` |
| `ColorPicker` | `Default` (`Color3`), `Transparency` | `function(color3, ctx)` |
| `Label` / `Paragraph` | `Content` | Returns handle with `:SetTitle()`, `:SetDesc()`, `:SetContent()` |

> `Type` is optional: `UIAdapter` infers it automatically from your element properties (`Min`+`Max` → `Slider`, `Options` → `Dropdown`, `Default = Color3` → `ColorPicker`, boolean `Default` → `Toggle`, etc.).

---

## 4. Adding a Raw Lua Script (Smart Analyzer + Auto UI + Manual UI Editor)

For simple scripts, you do **not** need to write a module table or metadata header. Just drop a plain `.lua` file into `features/universal/` or `features/games/<PlaceId>/`:

1. **Stage 1 — Logic Detection (Safe Static Only):** `core/smart_analyzer.lua` and `tools/script_analyzer.py` statically inspect variables, functions, parameter flows into Roblox properties (`JumpPower`, `WalkSpeed`, `FieldOfView`, `ClockTime`, `Gravity`, etc.), loop/event guards (`if not active then return end`), and string mode comparisons (`if mode == "Normal" ... elseif mode == "Fast"`). **No code is ever executed during analysis.**
2. **Stage 2 — Control Mapping:** Maps verified logic relationships to `Slider`, `Toggle`, `Button`, `Dropdown`, or `Input` with confidence scores and evidence. Non-control numbers (counters, retries) are ignored; ambiguous detections (e.g., an unused/print-only boolean) are flagged `uncertain = true`.
3. **Stage 3 — Auto UI & Safe Execution:** Controls appear in the Sofwan.GG menu but **never auto-execute**; the first interaction displays an explicit confirmation dialog before activating a live closure bridge.
4. **Manual UI Editor (`UI Editor` tab):** Rename any detected control, switch its type (`Slider`, `Toggle`, `Button`, `Dropdown`, `Input`, `Hidden`), adjust Slider `Min`/`Max`/`Step`/`Default` or Dropdown options, save overrides to `Config`, or reset to auto-detected defaults.

### Text-Based Addons & Quick List
- **Single URL (`features/external/my_hub.txt`):**
  ```text
  -- @name: My Hub
  -- @category: Utility
  -- @group: Hubs
  https://raw.githubusercontent.com/owner/repo/<40-char-commit-sha>/hub.lua
  ```
- **Quick List (`features/external/quick_list.list`):** Add `Name = https://...` or `Name = https://... | PlaceId` under `[Section Name]`.

---

## 5. Declaring Dependencies

Declare dependencies via SUPF `@dependencies:` or Lua `Dependencies = { ... }`:
```lua
Dependencies = {
    "Core.UI",
    "Core.Config>=2.0.0",
    "universal.movement_hub>=1.0.0",
}
```
Supported operators: `>=`, `<=`, `>`, `<`, `=`, `^`, `~`.
Built-in core providers: `Core.Maid`, `Core.Logger`, `Core.State`, `Core.Config`, `Core.Security`, `Core.Cache`, `Core.Analyzer`, `Core.Discovery`, `Core.Dependency`, `Core.Updater`, `Core.UI`, `Core.Loader`.

Plugins with missing or circular dependencies are automatically **quarantined** and never executed silently.

---

## 6. Local Validation & Scaffolding

```powershell
# Scaffold a new SUPF plugin
python tools/builder.py --new universal my_feature
python tools/builder.py --new game 2753915549 my_farm
python tools/builder.py --new external Admin my_admin https://...
python tools/builder.py --new list Admin "My Admin" https://...

# Validate schemas, Luau syntax, dependencies, security, and Zero-Leak
python tools/builder.py --check --require-luau --fail-on-quarantine

# Build registry/* + manifest.json + dist/Sofwan.gg.lua
python tools/builder.py --require-luau

# Run automated test suites
python -m unittest discover -s tests -p "test_*.py" -v
python tests/run_luau_tests.py
```
