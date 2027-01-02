local PluginExporter = {}
PluginExporter.__index = PluginExporter

-- SUPF 2.1 Plugin Exporter (Phase 7):
-- Converts an analyzed & manually edited UI mapping configuration into a clean,
-- syntactically valid, self-contained Sofwan Universal Plugin Format (SUPF)
-- Luau module ready to drop directly into features/universal/ or features/games/.

local function escapeLuaString(s)
    local str = tostring(s or "")
    str = str:gsub("\\", "\\\\")
    str = str:gsub('"', '\\"')
    str = str:gsub("\r", "")
    str = str:gsub("\n", "\\n")
    return '"' .. str .. '"'
end

local function slugId(raw)
    local s = tostring(raw or "ctl"):lower():gsub("[^a-z0-9]+", "_"):gsub("^_+", ""):gsub("_+$", "")
    if s == "" then s = "ctl" end
    return s
end

local function formatColorExpr(cfg)
    if type(cfg) == "table" and type(cfg.args) == "table" then
        local a = cfg.args
        if cfg.ctor == "Color3.fromRGB" and #a >= 3 then
            return string.format("Color3.fromRGB(%d, %d, %d)", tonumber(a[1]) or 255, tonumber(a[2]) or 255, tonumber(a[3]) or 255)
        elseif cfg.ctor == "Color3.new" and #a >= 3 then
            return string.format("Color3.new(%s, %s, %s)", tostring(tonumber(a[1]) or 1), tostring(tonumber(a[2]) or 1), tostring(tonumber(a[3]) or 1))
        elseif cfg.ctor == "Color3.fromHex" and type(a[1]) == "string" then
            return "Color3.fromHex(" .. escapeLuaString(a[1]) .. ")"
        end
    end
    return "Color3.fromRGB(10, 132, 255)"
end

local function buildTargetResolveSnippet(targetClass)
    if targetClass == "Humanoid" then
        return "local char = Players.LocalPlayer and Players.LocalPlayer.Character\n                    local target = char and char:FindFirstChildOfClass(\"Humanoid\")"
    elseif targetClass == "Camera" then
        return "local target = workspace and workspace.CurrentCamera"
    elseif targetClass == "Lighting" then
        return "local target = game:GetService(\"Lighting\")"
    elseif targetClass == "Workspace" then
        return "local target = workspace"
    elseif targetClass == "SoundService" then
        return "local target = game:GetService(\"SoundService\")"
    end
    return nil
end

function PluginExporter.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _layoutEngine = deps.LayoutEngine,
    }, PluginExporter)
end

function PluginExporter:Export(report, mappings, opts)
    opts = type(opts) == "table" and opts or {}
    local name = tostring(opts.name or (report and report.summary and report.summary.name) or "Generated Plugin")
    local version = tostring(opts.version or "1.0.0")
    local category = tostring(opts.category or "Utility")
    local tab = tostring(opts.tab or category)
    local author = tostring(opts.author or "Sofwan.GG")
    local description = tostring(opts.description or ("Generated plugin module for " .. name))
    local placeIds = opts.placeIds
    local list = mappings or (report and report.mappings) or {}

    local layout = self._layoutEngine
        and self._layoutEngine:BuildLayout(list, { includeDisabled = false, includeBlocked = false })
        or { sections = {} }

    local lines = {
        "--[[",
        "@name: " .. name,
        "@version: " .. version,
        "@category: " .. category,
        "@author: " .. author,
        "@description: " .. description,
        "@type: module",
        "@entry: true",
    }
    if type(placeIds) == "table" and #placeIds > 0 then
        local ids = {}
        for _, id in ipairs(placeIds) do table.insert(ids, tostring(id)) end
        table.insert(lines, "@placeid: " .. table.concat(ids, ","))
    end
    table.insert(lines, "]]")
    table.insert(lines, "")
    table.insert(lines, 'local Players = game:GetService("Players")')
    table.insert(lines, 'local RunService = game:GetService("RunService")')
    table.insert(lines, "")
    table.insert(lines, "return {")
    table.insert(lines, "    Name = " .. escapeLuaString(name) .. ",")
    table.insert(lines, "    Version = " .. escapeLuaString(version) .. ",")
    table.insert(lines, "    Category = " .. escapeLuaString(category) .. ",")
    table.insert(lines, "    Tab = " .. escapeLuaString(tab) .. ",")
    table.insert(lines, "    Order = " .. tostring(tonumber(opts.order) or 50) .. ",")
    table.insert(lines, "    Enabled = true,")
    if type(placeIds) == "table" and #placeIds > 0 then
        local nums = {}
        for _, id in ipairs(placeIds) do
            if tonumber(id) then table.insert(nums, tostring(tonumber(id))) end
        end
        if #nums > 0 then
            table.insert(lines, "    PlaceIds = { " .. table.concat(nums, ", ") .. " },")
        end
    end
    table.insert(lines, "")
    table.insert(lines, "    Init = function(ctx)")
    table.insert(lines, "        ctx.State:Set(" .. escapeLuaString(slugId(name) .. "_ready") .. ", true)")
    table.insert(lines, "    end,")
    table.insert(lines, "")
    table.insert(lines, "    Elements = {")

    local exportedCount = 0
    local orderCounter = 0

    for _, sec in ipairs(layout.sections or {}) do
        for _, item in ipairs(sec.items or {}) do
            local m = item.mapping
            local ctl = m.control
            local cfg = type(m.config) == "table" and m.config or {}
            local b = type(m.binding) == "table" and m.binding or {}
            local elemId = slugId(m.id or m.title)
            local stateKey = slugId(name) .. "_" .. elemId
            orderCounter = orderCounter + 10
            exportedCount = exportedCount + 1

            local targetSnippet = b.targetClass and b.targetProperty and buildTargetResolveSnippet(b.targetClass) or nil

            table.insert(lines, "        {")
            if ctl == "Custom" then
                table.insert(lines, '            Type = "Paragraph",')
            else
                table.insert(lines, "            Type = " .. escapeLuaString(ctl) .. ",")
            end
            table.insert(lines, "            Id = " .. escapeLuaString(elemId) .. ",")
            table.insert(lines, "            Section = " .. escapeLuaString(sec.name) .. ",")
            table.insert(lines, "            Title = " .. escapeLuaString(item.title) .. ",")
            if item.desc and item.desc ~= "" then
                table.insert(lines, "            Desc = " .. escapeLuaString(item.desc) .. ",")
            end
            table.insert(lines, "            Order = " .. tostring(orderCounter) .. ",")

            if ctl == "Toggle" then
                table.insert(lines, "            Default = " .. tostring(cfg.default == true) .. ",")
                table.insert(lines, "            RunOnLoad = false,")
                table.insert(lines, "            Callback = function(enabled, ctx)")
                table.insert(lines, "                ctx.State:Set(" .. escapeLuaString(stateKey) .. ", enabled == true)")
                if targetSnippet then
                    table.insert(lines, "                if enabled then")
                    table.insert(lines, "                    ctx.Maid:GiveTask(RunService.Heartbeat:Connect(function()")
                    table.insert(lines, "                        " .. targetSnippet)
                    table.insert(lines, "                        if target then pcall(function() target[" .. escapeLuaString(b.targetProperty) .. "] = true end) end")
                    table.insert(lines, "                    end))")
                    table.insert(lines, "                else")
                    table.insert(lines, "                    " .. targetSnippet)
                    table.insert(lines, "                    if target then pcall(function() target[" .. escapeLuaString(b.targetProperty) .. "] = false end) end")
                    table.insert(lines, "                end")
                end
                table.insert(lines, "            end,")
            elseif ctl == "Slider" then
                local lo = tonumber(cfg.min) or 0
                local hi = tonumber(cfg.max) or 100
                local st = tonumber(cfg.step) or 1
                local def = tonumber(cfg.default) or lo
                table.insert(lines, "            Min = " .. tostring(lo) .. ",")
                table.insert(lines, "            Max = " .. tostring(hi) .. ",")
                table.insert(lines, "            Step = " .. tostring(st) .. ",")
                table.insert(lines, "            Default = " .. tostring(def) .. ",")
                table.insert(lines, "            RunOnLoad = false,")
                table.insert(lines, "            Callback = function(value, ctx)")
                table.insert(lines, "                local clamped = math.clamp(tonumber(value) or " .. tostring(def) .. ", " .. tostring(lo) .. ", " .. tostring(hi) .. ")")
                table.insert(lines, "                ctx.State:Set(" .. escapeLuaString(stateKey) .. ", clamped)")
                if targetSnippet then
                    table.insert(lines, "                " .. targetSnippet)
                    table.insert(lines, "                if target then pcall(function() target[" .. escapeLuaString(b.targetProperty) .. "] = clamped end) end")
                end
                table.insert(lines, "            end,")
            elseif ctl == "Dropdown" then
                local optLits = {}
                for _, o in ipairs(cfg.options or { "Default" }) do
                    table.insert(optLits, escapeLuaString(o))
                end
                table.insert(lines, "            Options = { " .. table.concat(optLits, ", ") .. " },")
                table.insert(lines, "            Multi = " .. tostring(cfg.multi == true) .. ",")
                table.insert(lines, "            Default = " .. escapeLuaString(cfg.default or (cfg.options and cfg.options[1]) or "Default") .. ",")
                table.insert(lines, "            RunOnLoad = false,")
                table.insert(lines, "            Callback = function(selected, ctx)")
                table.insert(lines, "                ctx.State:Set(" .. escapeLuaString(stateKey) .. ", selected)")
                table.insert(lines, "            end,")
            elseif ctl == "Input" then
                table.insert(lines, "            Numeric = " .. tostring(cfg.numeric == true) .. ",")
                table.insert(lines, "            Default = " .. escapeLuaString(cfg.default or "") .. ",")
                table.insert(lines, "            Placeholder = " .. escapeLuaString(cfg.placeholder or "Enter value") .. ",")
                table.insert(lines, "            RunOnLoad = false,")
                table.insert(lines, "            Callback = function(value, ctx)")
                if cfg.numeric then
                    table.insert(lines, "                local num = tonumber(value)")
                    table.insert(lines, "                if not num then return end")
                    table.insert(lines, "                ctx.State:Set(" .. escapeLuaString(stateKey) .. ", num)")
                else
                    table.insert(lines, "                ctx.State:Set(" .. escapeLuaString(stateKey) .. ", tostring(value or \"\"))")
                end
                table.insert(lines, "            end,")
            elseif ctl == "Keybind" then
                table.insert(lines, "            Default = " .. escapeLuaString(cfg.default or "F") .. ",")
                table.insert(lines, "            RunOnLoad = false,")
                table.insert(lines, "            Callback = function(key, ctx)")
                table.insert(lines, "                ctx.State:Set(" .. escapeLuaString(stateKey) .. ", key)")
                table.insert(lines, "            end,")
            elseif ctl == "ColorPicker" then
                table.insert(lines, "            Default = " .. formatColorExpr(cfg.default) .. ",")
                table.insert(lines, "            RunOnLoad = false,")
                table.insert(lines, "            Callback = function(color, ctx)")
                table.insert(lines, "                ctx.State:Set(" .. escapeLuaString(stateKey) .. ", color)")
                if targetSnippet then
                    table.insert(lines, "                " .. targetSnippet)
                    table.insert(lines, "                if target then pcall(function() target[" .. escapeLuaString(b.targetProperty) .. "] = color end) end")
                end
                table.insert(lines, "            end,")
            elseif ctl == "Button" then
                table.insert(lines, "            Save = false,")
                table.insert(lines, "            Callback = function(ctx)")
                table.insert(lines, "                ctx.Notify(" .. escapeLuaString(name) .. ", " .. escapeLuaString("Executed " .. item.title) .. ", 2)")
                table.insert(lines, "            end,")
            else
                table.insert(lines, "            Save = false,")
                table.insert(lines, "            Content = " .. escapeLuaString(cfg.content or item.desc or "Read-only status") .. ",")
            end

            table.insert(lines, "        },")
        end
    end

    table.insert(lines, "    },")
    table.insert(lines, "}")
    table.insert(lines, "")

    local sourceOut = table.concat(lines, "\n")
    return {
        ok = true,
        source = sourceOut,
        exportedControls = exportedCount,
        suggestedFilename = slugId(name) .. ".lua",
    }
end

return PluginExporter
