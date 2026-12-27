--[[
    main.lua
    Single entry point for Sofwan.gg Modular Plug-and-Play GUI Framework.
    Includes single-instance guard, anti-cache GitHub fetcher, and hot-reload support.
]]

local REPO_OWNER = "sofwanalfariz"
local REPO_NAME = "Sofwan.GG"
local BRANCH = "main"

local env = (type(getgenv) == "function" and getgenv()) or _G

if env.__MODULAR_UI_INSTANCE and type(env.__MODULAR_UI_INSTANCE.Cleanup) == "function" then
    warn("[Sofwan.gg] Existing instance detected. Cleaning up before reload...")
    pcall(env.__MODULAR_UI_INSTANCE.Cleanup)
    task.wait(0.15)
elseif _G.__MODULAR_UI_INSTANCE and type(_G.__MODULAR_UI_INSTANCE.Cleanup) == "function" then
    warn("[Sofwan.gg] Existing global instance detected. Cleaning up before reload...")
    pcall(_G.__MODULAR_UI_INSTANCE.Cleanup)
    task.wait(0.15)
end

local function fetchRaw(path, cacheKey)
    local cleanPath = tostring(path):gsub("^/+", "")
    local bust = tostring(cacheKey or os.time()) .. "-" .. tostring(math.random(1000, 9999))
    local url = string.format(
        "https://raw.githubusercontent.com/%s/%s/%s/%s?v=%s",
        REPO_OWNER,
        REPO_NAME,
        BRANCH,
        cleanPath,
        bust
    )
    local ok, result = pcall(function()
        return game:HttpGet(url, true)
    end)
    if not ok then
        error("HTTP fetch failed for " .. cleanPath .. ": " .. tostring(result))
    end
    if type(result) ~= "string" or result == "" then
        error("Empty response received for " .. cleanPath)
    end
    return result
end

local function loadCoreModule(path, cacheKey)
    local source = fetchRaw(path, cacheKey)
    local fn, compileErr = loadstring(source, "@" .. path)
    if not fn then
        error("Failed to compile core module " .. path .. ": " .. tostring(compileErr))
    end
    local ok, mod = xpcall(fn, debug.traceback)
    if not ok then
        error("Failed to execute core module " .. path .. ": " .. tostring(mod))
    end
    return mod
end

local bootstrapCacheKey = tostring(os.time()) .. "-" .. tostring(math.random(1000, 9999))

local Maid = loadCoreModule("core/maid.lua", bootstrapCacheKey)
local Logger = loadCoreModule("core/logger.lua", bootstrapCacheKey)
local State = loadCoreModule("core/state.lua", bootstrapCacheKey)
local Config = loadCoreModule("core/config.lua", bootstrapCacheKey)
local UIAdapter = loadCoreModule("core/ui_adapter.lua", bootstrapCacheKey)
local Loader = loadCoreModule("core/loader.lua", bootstrapCacheKey)

local rootMaid = Maid.new()
local logger = Logger.new()
local state = State.new({
    owner = REPO_OWNER,
    name = REPO_NAME,
    branch = BRANCH,
})
local config = Config.new(logger)
local ui = UIAdapter.new({
    Logger = logger,
    Config = config,
})

local instance = {}

local function cleanupInstance()
    pcall(function()
        config:Save()
    end)
    pcall(function()
        rootMaid:Destroy()
    end)
    pcall(function()
        ui:Destroy()
    end)
    if env.__MODULAR_UI_INSTANCE == instance then
        env.__MODULAR_UI_INSTANCE = nil
    end
    if _G.__MODULAR_UI_INSTANCE == instance then
        _G.__MODULAR_UI_INSTANCE = nil
    end
end

instance.Cleanup = cleanupInstance
instance.Maid = rootMaid
instance.Logger = logger
instance.State = state
instance.Config = config
instance.UI = ui

env.__MODULAR_UI_INSTANCE = instance
_G.__MODULAR_UI_INSTANCE = instance

ui:CreateWindow({
    Title = "Sofwan.gg",
    Folder = "SofwanGG",
    Transparent = true,
    Acrylic = true,
})

local loader
loader = Loader.new({
    FetchRaw = fetchRaw,
    Maid = rootMaid,
    Logger = logger,
    State = state,
    Config = config,
    UI = ui,
    UnloadCallback = function()
        cleanupInstance()
    end,
    ReloadCallback = function()
        cleanupInstance()
        task.wait(0.1)
        local freshSource = fetchRaw("main.lua", tostring(os.time()) .. "-" .. tostring(math.random(1000, 9999)))
        local fn, err = loadstring(freshSource, "@main.lua")
        if fn then
            xpcall(fn, function(e)
                warn("[Sofwan.gg] Hot-reload failed: " .. tostring(e))
            end)
        else
            warn("[Sofwan.gg] Hot-reload compile error: " .. tostring(err))
        end
    end,
})

loader:LoadAll()

local stats = state:GetStats()
ui:Notify(
    "Sofwan.gg Ready",
    string.format(
        "Loaded %d universal, %d game, %d external (%d failed)",
        stats.universal,
        stats.games,
        stats.external,
        stats.failed
    ),
    4
)
