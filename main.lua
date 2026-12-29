local HttpService = game:GetService("HttpService")
local StarterGui = game:GetService("StarterGui")

local env = (type(getgenv) == "function" and getgenv()) or _G

local CORE_FILES = {
    "core/maid.lua",
    "core/logger.lua",
    "core/state.lua",
    "core/config.lua",
    "core/ui_adapter.lua",
    "core/loader.lua",
}

local function sanitizeMessage(msg)
    local text = tostring(msg or "Unknown error")
    text = text:gsub("https?://[^%s\"'%)%]]+", "[endpoint]")
    text = text:gsub("[Ss][Oo][Ff][Ww][Aa][Nn][Aa][Ll][Ff][Aa][Rr][Ii][Zz]", "[redacted]")
    text = text:gsub("[Gg][Ii][Tt][Hh][Uu][Bb]", "[host]")
    return text:sub(1, 180)
end

local function notifyFatal(title, msg)
    local clean = sanitizeMessage(msg)
    warn("[" .. tostring(title) .. "] " .. clean)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = tostring(title),
            Text = clean,
            Duration = 6,
        })
    end)
end

local function waitGameLoaded()
    if not game:IsLoaded() then
        pcall(function()
            game.Loaded:Wait()
        end)
    end
end

local function httpGetWithRetry(url, maxRetries)
    local tries = maxRetries or 3
    local lastErr = "network error"
    for attempt = 1, tries do
        local ok, result = pcall(function()
            return game:HttpGet(url, true)
        end)
        if ok and type(result) == "string" and #result > 0 then
            return result
        end
        lastErr = ok and "empty response" or tostring(result)
        if attempt < tries then
            task.wait(0.4 * attempt)
        end
    end
    error("fetch failed after " .. tostring(tries) .. " attempts: " .. sanitizeMessage(lastErr))
end

local function makeCacheBust(cacheKey)
    return tostring(cacheKey or os.time()) .. "-" .. tostring(math.random(1000, 9999))
end

local function buildPinnedBase(baseUrl, commitSha)
    local clean = tostring(baseUrl or ""):gsub("/+$", "")
    if type(commitSha) ~= "string" or not commitSha:match("^[0-9a-fA-F]+$") or #commitSha < 7 then
        return clean
    end
    local tpl = env.__SOFWAN_BASE_TEMPLATE
    if type(tpl) == "string" and tpl:find("{sha}", 1, true) then
        return (tpl:gsub("{sha}", commitSha))
    end
    if clean:find("/refs/heads/[^/]+$") then
        return (clean:gsub("/refs/heads/[^/]+$", "/" .. commitSha))
    end
    if clean:find("/main$") then
        return (clean:gsub("/main$", "/" .. commitSha))
    end
    if clean:find("/master$") then
        return (clean:gsub("/master$", "/" .. commitSha))
    end
    return clean
end

local function fetchRemoteAtBase(baseUrl, path, cacheKey)
    local cleanPath = tostring(path):gsub("^/+", "")
    local url = string.format("%s/%s?v=%s", baseUrl:gsub("/+$", ""), cleanPath, makeCacheBust(cacheKey))
    return httpGetWithRetry(url, 3)
end

local function prepareReleaseCache(baseUrl, embeddedBundle)
    local indexData, pinnedBase
    local coreSources = {}

    if type(embeddedBundle) == "table" and type(embeddedBundle.modules) == "table" and type(embeddedBundle.index) == "table" then
        indexData = embeddedBundle.index
        pinnedBase = nil
        for _, path in ipairs(CORE_FILES) do
            local src = embeddedBundle.modules[path]
            if type(src) ~= "string" then
                return nil, "Missing embedded core module"
            end
            coreSources[path] = src
        end
    else
        if type(baseUrl) ~= "string" or baseUrl == "" then
            return nil, "Remote base URL not configured; run the production bundle."
        end

        local okIdx, rawIdx = pcall(fetchRemoteAtBase, baseUrl, "manifest.json", os.time())
        if not okIdx then
            return nil, "Failed to fetch release index: " .. sanitizeMessage(rawIdx)
        end

        local okDec, decoded = pcall(function()
            return HttpService:JSONDecode(rawIdx)
        end)
        if not okDec or type(decoded) ~= "table" then
            return nil, "Invalid release index format"
        end

        indexData = decoded
        pinnedBase = buildPinnedBase(baseUrl, indexData.commit)
        local refKey = tostring(indexData.commit or indexData.build_id or os.time())

        for _, path in ipairs(CORE_FILES) do
            local okMod, src = pcall(fetchRemoteAtBase, pinnedBase, path, refKey)
            if not okMod then
                return nil, "Failed to fetch core module: " .. sanitizeMessage(src)
            end
            coreSources[path] = src
        end
    end

    local compiledCore = {}
    for _, path in ipairs(CORE_FILES) do
        local fn, compileErr = loadstring(coreSources[path], "@" .. path)
        if not fn then
            return nil, "Core compile error: " .. sanitizeMessage(compileErr)
        end
        compiledCore[path] = fn
    end

    return {
        index = indexData,
        pinnedBase = pinnedBase,
        coreSources = coreSources,
        compiledCore = compiledCore,
        embeddedBundle = embeddedBundle,
    }, nil
end

local function bootFromCache(cache, baseUrl)
    if env.__MODULAR_UI_INSTANCE and type(env.__MODULAR_UI_INSTANCE.Cleanup) == "function" then
        pcall(env.__MODULAR_UI_INSTANCE.Cleanup)
        task.wait(0.15)
    elseif _G.__MODULAR_UI_INSTANCE and type(_G.__MODULAR_UI_INSTANCE.Cleanup) == "function" then
        pcall(_G.__MODULAR_UI_INSTANCE.Cleanup)
        task.wait(0.15)
    end

    local function fetchRaw(path, cacheKey)
        local cleanPath = tostring(path):gsub("^/+", "")
        if type(cache.embeddedBundle) == "table" and type(cache.embeddedBundle.modules) == "table" then
            local src = cache.embeddedBundle.modules[cleanPath]
            if type(src) == "string" then
                return src
            end
            error("Missing embedded module")
        end
        if cache.coreSources[cleanPath] then
            return cache.coreSources[cleanPath]
        end
        return fetchRemoteAtBase(cache.pinnedBase, cleanPath, cacheKey or cache.index.commit or cache.index.build_id)
    end

    local function execCore(path)
        local ok, mod = xpcall(cache.compiledCore[path], debug.traceback)
        if not ok then
            error("Core execution error: " .. sanitizeMessage(mod))
        end
        return mod
    end

    local Maid = execCore("core/maid.lua")
    local Logger = execCore("core/logger.lua")
    local State = execCore("core/state.lua")
    local Config = execCore("core/config.lua")
    local UIAdapter = execCore("core/ui_adapter.lua")
    local Loader = execCore("core/loader.lua")

    local rootMaid = Maid.new()
    local logger = Logger.new()
    local state = State.new()
    local config = Config.new(logger)
    local ui = UIAdapter.new({ Logger = logger, Config = config })

    local instance = {}
    local isReloading = false

    local function cleanupInstance()
        pcall(function() config:Save() end)
        pcall(function() rootMaid:Destroy() end)
        pcall(function() ui:Destroy() end)
        if env.__MODULAR_UI_INSTANCE == instance then env.__MODULAR_UI_INSTANCE = nil end
        if _G.__MODULAR_UI_INSTANCE == instance then _G.__MODULAR_UI_INSTANCE = nil end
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
        HideSearchBar = false,
        Size = UDim2.fromOffset(580, 420),
    })

    local loader = Loader.new({
        FetchRaw = fetchRaw,
        FetchIndex = function() return cache.index end,
        HttpGet = httpGetWithRetry,
        Maid = rootMaid,
        Logger = logger,
        State = state,
        Config = config,
        UI = ui,
        UnloadCallback = cleanupInstance,
        ReloadCallback = function()
            if isReloading then
                return
            end
            isReloading = true
            local nextCache, err = prepareReleaseCache(baseUrl, cache.embeddedBundle)
            if not nextCache then
                isReloading = false
                logger:Error("reload", err)
                ui:Notify("Reload Failed", sanitizeMessage(err), 5)
                return
            end
            cleanupInstance()
            task.wait(0.1)
            local ok, bootErr = xpcall(function()
                bootFromCache(nextCache, baseUrl)
            end, debug.traceback)
            if not ok then
                notifyFatal("Sofwan.gg Reload Error", bootErr)
            end
        end,
    })

    loader:LoadAll()

    local stats = state:GetStats()
    local totalLoaded = stats.universal + stats.games + stats.external
    local summary = string.format("Ready • %d loaded", totalLoaded)
    if stats.failed > 0 then
        summary = summary .. string.format(" • %d failed", stats.failed)
    end
    ui:Notify("Sofwan.gg", summary, 3)
end

waitGameLoaded()

local okStart, startErr = xpcall(function()
    local baseUrl = env.__SOFWAN_BASE_URL
    local embeddedBundle = env.__SOFWAN_BUNDLE
    local cache, err = prepareReleaseCache(baseUrl, embeddedBundle)
    if not cache then
        error(err)
    end
    bootFromCache(cache, baseUrl)
end, debug.traceback)

if not okStart then
    notifyFatal("Sofwan.gg Error", startErr)
end
