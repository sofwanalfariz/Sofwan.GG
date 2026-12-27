--[[
    features/universal/day_lock.lua
    Client-side Day & Lighting lock.
    Locks Lighting properties before each frame via RenderStepped and cleanly restores
    the original Lighting & Sky properties when toggled OFF or unloaded.
]]

local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")

local env = (type(getgenv) == "function" and getgenv()) or _G

local DayConfig = {
    Enabled = false,
    TargetClockTime = 12,
    AdjustBrightness = true,
    Brightness = 2,
    Ambient = Color3.fromRGB(70, 70, 70),
    OutdoorAmbient = Color3.fromRGB(128, 128, 128),
    FogEnd = 100000,
    FogColor = Color3.fromRGB(192, 192, 192),
    GlobalShadows = true,
}

local LOOK_PROPS = {
    "Brightness",
    "Ambient",
    "OutdoorAmbient",
    "FogEnd",
    "FogColor",
    "GlobalShadows",
}

local saved = {}

local function forceProperty(obj, prop, value)
    local okGet, current = pcall(function()
        return obj[prop]
    end)
    if not okGet then
        return
    end

    if type(value) == "number" then
        if math.abs((tonumber(current) or 0) - value) < 0.01 then
            return
        end
    elseif current == value then
        return
    end

    saved[obj] = saved[obj] or {}
    if saved[obj][prop] == nil then
        saved[obj][prop] = current
    end

    pcall(function()
        obj[prop] = value
    end)
end

local function applyDayLock()
    if not DayConfig.Enabled then
        return
    end

    forceProperty(Lighting, "ClockTime", DayConfig.TargetClockTime)
    if DayConfig.AdjustBrightness then
        for _, prop in ipairs(LOOK_PROPS) do
            forceProperty(Lighting, prop, DayConfig[prop])
        end
    end

    for _, child in ipairs(Lighting:GetChildren()) do
        if child:IsA("Sky") then
            forceProperty(child, "StarCount", 0)
        end
    end
end

local function restoreSavedProperties()
    for obj, props in pairs(saved) do
        if typeof(obj) == "Instance" and obj.Parent then
            for prop, value in pairs(props) do
                pcall(function()
                    obj[prop] = value
                end)
            end
        end
    end
    saved = {}
end

return {
    Name = "Day & Lighting Lock",
    Tab = "Visuals",
    TabIcon = "sun",
    Order = 10,
    Enabled = true,

    Init = function(ctx)
        if type(env.CleanupDayNightSystem) == "function" then
            pcall(env.CleanupDayNightSystem)
        end

        ctx.State:Set("DayNightConfig", DayConfig)
        env.SofwanDayNightConfig = DayConfig

        ctx.Maid:GiveTask(function()
            DayConfig.Enabled = false
            restoreSavedProperties()
        end)
    end,

    Elements = {
        {
            Type = "Toggle",
            Section = "Day Lock",
            Title = "Enable Day Lock",
            Desc = "Locks client ClockTime and removes darkness/night stars per frame",
            Order = 10,
            Default = true,
            Callback = function(enabled, ctx)
                DayConfig.Enabled = enabled
                if not enabled then
                    restoreSavedProperties()
                    return
                end

                applyDayLock()
                ctx.Maid:GiveTask(restoreSavedProperties)
                ctx.Maid:GiveTask(RunService.RenderStepped:Connect(applyDayLock))
            end,
        },
        {
            Type = "Slider",
            Section = "Day Lock",
            Title = "Clock Time",
            Desc = "Target time of day (12 = Noon)",
            Order = 20,
            Min = 0,
            Max = 24,
            Default = 12,
            Step = 0.5,
            Suffix = "h",
            Callback = function(value)
                DayConfig.TargetClockTime = value
                if DayConfig.Enabled then
                    applyDayLock()
                end
            end,
        },
        {
            Type = "Toggle",
            Section = "Day Lock",
            Title = "Adjust Brightness & Fog",
            Desc = "Override ambient brightness, shadows, and clear fog",
            Order = 30,
            Default = true,
            Callback = function(enabled)
                DayConfig.AdjustBrightness = enabled
                if not enabled then
                    for _, prop in ipairs(LOOK_PROPS) do
                        if saved[Lighting] and saved[Lighting][prop] ~= nil then
                            pcall(function()
                                Lighting[prop] = saved[Lighting][prop]
                            end)
                            saved[Lighting][prop] = nil
                        end
                    end
                elseif DayConfig.Enabled then
                    applyDayLock()
                end
            end,
        },
        {
            Type = "Slider",
            Section = "Day Lock",
            Title = "Brightness",
            Desc = "Target Lighting.Brightness when adjustment is active",
            Order = 40,
            Min = 0,
            Max = 10,
            Default = 2,
            Step = 0.1,
            Callback = function(value)
                DayConfig.Brightness = value
                if DayConfig.Enabled and DayConfig.AdjustBrightness then
                    applyDayLock()
                end
            end,
        },
        {
            Type = "Slider",
            Section = "Day Lock",
            Title = "Fog End",
            Desc = "Visibility distance (100000 disables near fog)",
            Order = 50,
            Min = 500,
            Max = 100000,
            Default = 100000,
            Step = 500,
            Callback = function(value)
                DayConfig.FogEnd = value
                if DayConfig.Enabled and DayConfig.AdjustBrightness then
                    applyDayLock()
                end
            end,
        },
    },
}
