local HttpService = game:GetService("HttpService")
local StarterGui = game:GetService("StarterGui")

local entryArg = ...
local env = (type(getgenv) == "function" and getgenv()) or _G
local sharedEnv = (type(shared) == "table" and shared) or {}

local CORE_FILES = {
    "core/maid.lua",
    "core/logger.lua",
    "core/state.lua",
    "core/config.lua",
    "core/ui_adapter.lua",
    "core/loader.lua",
}

local VALID_EXTS = {
    [".lua"] = true,
    [".luau"] = true,
    [".txt"] = true,
    [".list"] = true,
}

-- https://raw.githubusercontent.com/sofwanalfariz/Sofwan.GG/main
local DEFAULT_BASE_URL_BYTES = {
    104, 116, 116, 112, 115, 58, 47, 47, 114, 97, 119, 46, 103, 105, 116, 104, 117, 98, 117, 115, 101, 114, 99, 111,
    110, 116, 101, 110, 116, 46, 99, 111, 109, 47, 115, 111, 102, 119, 97, 110, 97, 108, 102, 97, 114, 105, 122, 47,
    83, 111, 102, 119, 97, 110, 46, 71, 71, 47, 109, 97, 105, 110,
}

local function decodeBytes(bytes)
    local chars = table.create(#bytes)
    for i, code in ipairs(bytes) do
        chars[i] = string.char(code)
    end
    return table.concat(chars)
end

local function sanitizeMessage(msg)
    local text = tostring(msg or "Unknown error")
    text = text:gsub("https?://[^%s\"'%)%]]+", "[endpoint]")
    text = text:gsub("[Ss][Oo][Ff][Ww][Aa][Nn][Aa][Ll][Ff][Aa][Rr][Ii][Zz]", "[redacted]")
    text = text:gsub("[Gg][Ii][Tt][Hh][Uu][Bb]", "[host]")
    text = text:gsub("[Mm][Aa][Nn][Ii][Ff][Ee][Ss][Tt]", "index")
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

local function getRequestFunction()
    if type(request) == "function" then return request end
    if type(http_request) == "function" then return http_request end
    if type(env.request) == "function" then return env.request end
    if type(env.http_request) == "function" then return env.http_request end
    if type(syn) == "table" and type(syn.request) == "function" then return syn.request end
    if type(http) == "table" and type(http.request) == "function" then return http.request end
    if type(fluxus) == "table" and type(fluxus.request) == "function" then return fluxus.request end
    if type(env.syn) == "table" and type(env.syn.request) == "function" then return env.syn.request end
    if type(env.http) == "table" and type(env.http.request) == "function" then return env.http.request end
    return nil
end

local function isNotFoundBody(body)
    if type(body) ~= "string" then
        return true
    end
    local trimmed = body:gsub("^%s+", ""):gsub("%s+$", "")
    if trimmed == "" then
        return true
    end
    if trimmed == "404: Not Found" or trimmed == "400: Invalid request" then
        return true
    end
    return false
end

local function httpGetOnce(url, headers)
    local lastErr = "network error"

    if type(headers) == "table" then
        local reqFn = getRequestFunction()
        if reqFn then
            local okReq, resp = pcall(reqFn, {
                Url = url,
                Method = "GET",
                Headers = headers,
            })
            if okReq and type(resp) == "table" then
                local status = tonumber(resp.StatusCode or resp.Status) or 0
                local body = resp.Body or resp.body
                if (status == 0 or (status >= 200 and status < 300)) and not isNotFoundBody(body) then
                    return true, body
                end
                lastErr = "HTTP " .. tostring(status)
            elseif not okReq then
                lastErr = tostring(resp)
            end
        end
    end

    local ok1, res1 = pcall(function()
        return game:HttpGet(url, true)
    end)
    if ok1 and type(res1) == "string" and not isNotFoundBody(res1) then
        return true, res1
    end
    if not ok1 then
        lastErr = tostring(res1)
    elseif res1 == "404: Not Found" then
        lastErr = "HTTP 404"
    end

    local ok2, res2 = pcall(function()
        return game:HttpGet(url)
    end)
    if ok2 and type(res2) == "string" and not isNotFoundBody(res2) then
        return true, res2
    end
    if not ok2 then
        lastErr = tostring(res2)
    end

    local ok3, res3 = pcall(function()
        return game:HttpGetAsync(url)
    end)
    if ok3 and type(res3) == "string" and not isNotFoundBody(res3) then
        return true, res3
    end

    if type(headers) ~= "table" then
        local reqFn = getRequestFunction()
        if reqFn then
            local okReq, resp = pcall(reqFn, {
                Url = url,
                Method = "GET",
                Headers = {
                    ["User-Agent"] = "SofwanGG/2.0",
                    ["Accept"] = "*/*",
                },
            })
            if okReq and type(resp) == "table" then
                local status = tonumber(resp.StatusCode or resp.Status) or 0
                local body = resp.Body or resp.body
                if (status == 0 or (status >= 200 and status < 300)) and not isNotFoundBody(body) then
                    return true, body
                end
                lastErr = "HTTP " .. tostring(status)
            elseif not okReq then
                lastErr = tostring(resp)
            end
        end
    end

    return false, lastErr
end

local function httpGetWithRetry(url, maxRetries, headers)
    local tries = maxRetries or 3
    local lastErr = "network error"
    for attempt = 1, tries do
        local ok, result = httpGetOnce(url, headers)
        if ok then
            return result
        end
        lastErr = tostring(result)
        if attempt < tries then
            task.wait(0.35 * attempt)
        end
    end
    error("fetch failed (" .. tostring(tries) .. "x): " .. sanitizeMessage(lastErr))
end

local function splitUrl(rawUrl)
    local str = tostring(rawUrl or "")
    local base, query = str:match("^([^?]+)%?(.*)$")
    if base then
        return (base:gsub("/+$", "")), query
    end
    return (str:gsub("/+$", "")), nil
end

local function makeCacheBust(cacheKey)
    return tostring(cacheKey or os.time()) .. "-" .. tostring(math.random(1000, 9999))
end

local function resolveBaseUrl()
    if type(entryArg) == "string" and entryArg ~= "" then
        return entryArg
    end
    if type(entryArg) == "table" and type(entryArg.BaseUrl) == "string" and entryArg.BaseUrl ~= "" then
        return entryArg.BaseUrl
    end
    if type(env.__SOFWAN_BASE_URL) == "string" and env.__SOFWAN_BASE_URL ~= "" then
        return env.__SOFWAN_BASE_URL
    end
    if type(_G.__SOFWAN_BASE_URL) == "string" and _G.__SOFWAN_BASE_URL ~= "" then
        return _G.__SOFWAN_BASE_URL
    end
    if type(sharedEnv.__SOFWAN_BASE_URL) == "string" and sharedEnv.__SOFWAN_BASE_URL ~= "" then
        return sharedEnv.__SOFWAN_BASE_URL
    end
    return decodeBytes(DEFAULT_BASE_URL_BYTES)
end

local function tryRunLocalBundle()
    if type(isfile) ~= "function" or type(readfile) ~= "function" then
        return false
    end
    for _, candidate in ipairs({ "dist/Sofwan.gg.lua", "Sofwan.gg.lua" }) do
        local okExists, exists = pcall(isfile, candidate)
        if okExists and exists then
            local okRead, src = pcall(readfile, candidate)
            if okRead and type(src) == "string" and #src > 0 then
                local fn = loadstring(src, "@Sofwan.gg")
                if fn then
                    local okRun, err = xpcall(fn, debug.traceback)
                    if not okRun then
                        notifyFatal("Sofwan.gg Error", err)
                    end
                    return true
                end
            end
        end
    end
    return false
end

local function buildPinnedBase(baseUrl, commitSha)
    local pathPart, queryPart = splitUrl(baseUrl)
    if type(commitSha) == "string" and commitSha:match("^[0-9a-fA-F]+$") and #commitSha >= 7 then
        local tpl = env.__SOFWAN_BASE_TEMPLATE
        if type(tpl) == "string" and tpl:find("{sha}", 1, true) then
            pathPart = (tpl:gsub("{sha}", commitSha))
            pathPart, queryPart = splitUrl(pathPart)
        elseif pathPart:find("/refs/heads/[^/]+$") then
            pathPart = (pathPart:gsub("/refs/heads/[^/]+$", "/" .. commitSha))
        elseif pathPart:find("/main$") then
            pathPart = (pathPart:gsub("/main$", "/" .. commitSha))
        elseif pathPart:find("/master$") then
            pathPart = (pathPart:gsub("/master$", "/" .. commitSha))
        end
    end
    if queryPart and queryPart ~= "" then
        return pathPart .. "?" .. queryPart
    end
    return pathPart
end

local function fetchRemoteAtBase(baseUrl, path, cacheKey)
    local pathPart, queryPart = splitUrl(baseUrl)
    local cleanPath = tostring(path):gsub("^/+", "")
    local bust = "v=" .. makeCacheBust(cacheKey)
    local fullQuery = (queryPart and queryPart ~= "") and (queryPart .. "&" .. bust) or bust
    local url = string.format("%s/%s?%s", pathPart, cleanPath, fullQuery)
    return httpGetWithRetry(url, 3)
end

local function deriveTreeApiUrl(baseUrl)
    local pathPart = splitUrl(baseUrl)
    local owner, repo, ref = pathPart:match("^https?://raw%.githubusercontent%.com/([^/]+)/([^/]+)/refs/heads/(.+)$")
    if not owner then
        owner, repo, ref = pathPart:match("^https?://raw%.githubusercontent%.com/([^/]+)/([^/]+)/([^/]+)$")
    end
    if not owner or not repo or not ref then
        return nil
    end
    return string.format("https://api.github.com/repos/%s/%s/git/trees/%s?recursive=1", owner, repo, ref)
end

local function splitPathParts(relPath)
    local parts = {}
    for part in tostring(relPath):gmatch("[^/]+") do
        table.insert(parts, part)
    end
    return parts
end

local function getFileExtAndStem(filename)
    local ext = filename:match("(%.[^%.]+)$")
    if not ext then
        return "", filename
    end
    local lowerExt = string.lower(ext)
    local stem = filename:sub(1, #filename - #ext)
    return lowerExt, stem
end

local function hasIgnoredSegment(parts)
    for _, part in ipairs(parts) do
        if part:sub(1, 1) == "_" then
            return true
        end
    end
    return false
end

local function extractDigitsFromParts(parts, lastIndex)
    local seen = {}
    local ids = {}
    for i = 1, lastIndex do
        for digits in tostring(parts[i]):gmatch("%d+") do
            local num = tonumber(digits)
            if num and not seen[num] then
                seen[num] = true
                table.insert(ids, num)
            end
        end
    end
    table.sort(ids)
    return ids
end

local function indexManifestLookup(manifest)
    local byPath = {}
    if type(manifest) ~= "table" then
        return byPath
    end
    for _, bucket in ipairs({ "universal", "games", "external" }) do
        if type(manifest[bucket]) == "table" then
            for _, entry in ipairs(manifest[bucket]) do
                if type(entry) == "table" and type(entry.path) == "string" then
                    byPath[entry.path] = entry
                end
            end
        end
    end
    return byPath
end

local function buildLiveIndexFromTree(treePayload, baseManifest)
    if type(treePayload) ~= "table" or type(treePayload.tree) ~= "table" then
        return nil, false
    end

    local manifestByPath = indexManifestLookup(baseManifest)
    local manifestBlobs = (type(baseManifest) == "table" and type(baseManifest.blobs) == "table") and baseManifest.blobs or nil
    local liveBlobs = {}
    local coreChanged = false
    local featuresChanged = false

    local coreSet = {}
    for _, p in ipairs(CORE_FILES) do
        coreSet[p] = true
    end

    local universal = {}
    local games = {}
    local external = {}
    local liveFeaturePaths = {}

    for _, item in ipairs(treePayload.tree) do
        if type(item) == "table" and item.type == "blob" and type(item.path) == "string" then
            local path = item.path
            local blobSha = type(item.sha) == "string" and item.sha or nil

            if coreSet[path] then
                liveBlobs[path] = blobSha
                if manifestBlobs and blobSha and manifestBlobs[path] ~= blobSha then
                    coreChanged = true
                end
            elseif path:sub(1, 9) == "features/" then
                local subPath = path:sub(10)
                local parts = splitPathParts(subPath)
                if #parts >= 1 and not hasIgnoredSegment(parts) then
                    local filename = parts[#parts]
                    local ext, stem = getFileExtAndStem(filename)
                    if VALID_EXTS[ext] then
                        liveFeaturePaths[path] = true
                        liveBlobs[path] = blobSha

                        local existing = manifestByPath[path]
                        if not existing then
                            featuresChanged = true
                        elseif manifestBlobs and blobSha and manifestBlobs[path] ~= blobSha then
                            featuresChanged = true
                        end

                        local bucket = parts[1]
                        local entry = {
                            path = path,
                            name = stem,
                        }

                        if existing then
                            if existing.title then entry.title = existing.title end
                            if existing.group then entry.group = existing.group end
                            if existing.ids then entry.ids = existing.ids end
                            if existing.pinned ~= nil then entry.pinned = existing.pinned end
                        end

                        if bucket == "universal" and #parts >= 2 then
                            if not entry.group and #parts > 2 then
                                local groupParts = {}
                                for i = 2, #parts - 1 do
                                    table.insert(groupParts, parts[i])
                                end
                                entry.group = table.concat(groupParts, " / ")
                            end
                            table.insert(universal, entry)
                        elseif bucket == "games" and #parts >= 2 then
                            local folderIds = extractDigitsFromParts(parts, #parts - 1)
                            if #folderIds > 0 and (not entry.ids or #entry.ids == 0) then
                                entry.ids = folderIds
                            end
                            if not entry.group and #parts > 3 then
                                local groupParts = {}
                                for i = 3, #parts - 1 do
                                    table.insert(groupParts, parts[i])
                                end
                                entry.group = table.concat(groupParts, " / ")
                            end
                            table.insert(games, entry)
                        elseif bucket == "external" and #parts >= 2 then
                            if not entry.group and #parts > 2 then
                                local groupParts = {}
                                for i = 2, #parts - 1 do
                                    table.insert(groupParts, parts[i])
                                end
                                entry.group = table.concat(groupParts, " / ")
                            end
                            table.insert(external, entry)
                        elseif #parts == 1 then
                            if ext == ".txt" or ext == ".list" then
                                table.insert(external, entry)
                            else
                                table.insert(universal, entry)
                            end
                        end
                    end
                end
            end
        end
    end

    for oldPath in pairs(manifestByPath) do
        if not liveFeaturePaths[oldPath] then
            featuresChanged = true
            break
        end
    end

    local function sortByPath(a, b)
        return a.path < b.path
    end
    table.sort(universal, sortByPath)
    table.sort(games, sortByPath)
    table.sort(external, sortByPath)

    local treeShort = type(treePayload.sha) == "string" and treePayload.sha:sub(1, 7) or "live"
    local baseBuildId = (type(baseManifest) == "table" and type(baseManifest.build_id) == "string") and baseManifest.build_id or nil
    local isDirty = coreChanged or featuresChanged or (type(baseManifest) ~= "table")

    local merged = {
        build_id = isDirty and ("live-" .. treeShort) or (baseBuildId or ("live-" .. treeShort)),
        commit = (not isDirty and type(baseManifest) == "table") and baseManifest.commit or nil,
        source_mode = isDirty and "Live" or "Synced",
        universal = universal,
        games = games,
        external = external,
        blobs = liveBlobs,
    }

    return merged, isDirty
end

local function tryFetchLiveTree(baseUrl)
    if env.__SOFWAN_DISABLE_LIVE_DISCOVERY == true then
        return nil
    end
    local apiUrl = deriveTreeApiUrl(baseUrl)
    if not apiUrl then
        return nil
    end

    local ok, raw = httpGetOnce(apiUrl, {
        ["User-Agent"] = "SofwanGG/2.0",
        ["Accept"] = "application/vnd.github+json",
    })
    if not ok or type(raw) ~= "string" then
        return nil
    end

    local okDec, decoded = pcall(function()
        return HttpService:JSONDecode(raw)
    end)
    if not okDec or type(decoded) ~= "table" or type(decoded.tree) ~= "table" then
        return nil
    end
    return decoded
end

local function prepareReleaseCache(baseUrl, embeddedBundle)
    local indexData, pinnedBase
    local coreSources = {}

    if type(embeddedBundle) == "table" and type(embeddedBundle.modules) == "table" and type(embeddedBundle.index) == "table" then
        indexData = embeddedBundle.index
        indexData.source_mode = indexData.source_mode or "Bundle"
        pinnedBase = nil
        for _, path in ipairs(CORE_FILES) do
            local src = embeddedBundle.modules[path]
            if type(src) ~= "string" then
                return nil, "Missing embedded core module"
            end
            coreSources[path] = src
        end
    else
        local baseManifest = nil
        local okIdx, rawIdx = pcall(fetchRemoteAtBase, baseUrl, "manifest.json", os.time())
        if okIdx and type(rawIdx) == "string" then
            local okDec, decoded = pcall(function()
                return HttpService:JSONDecode(rawIdx)
            end)
            if okDec and type(decoded) == "table" then
                baseManifest = decoded
            end
        end

        local liveTree = tryFetchLiveTree(baseUrl)
        local liveDirty = false
        if liveTree then
            local merged, dirty = buildLiveIndexFromTree(liveTree, baseManifest)
            if merged then
                indexData = merged
                liveDirty = dirty
            end
        end

        if not indexData then
            if type(baseManifest) ~= "table" then
                return nil, "Unable to fetch release index. Check connection or run dist/Sofwan.gg.lua."
            end
            indexData = baseManifest
            indexData.source_mode = indexData.source_mode or "Index"
        end

        if liveDirty then
            pinnedBase = baseUrl
        else
            pinnedBase = buildPinnedBase(baseUrl, indexData.commit)
        end
        local refKey = tostring((not liveDirty and indexData.commit) or indexData.build_id or os.time())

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
    local ui = UIAdapter.new({
        Logger = logger,
        Config = config,
        HttpGet = httpGetWithRetry,
    })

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
        SourceMode = tostring(cache.index.source_mode or "Live"),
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
    local modeTag = tostring(cache.index.source_mode or "Live")
    local summary = string.format("Ready (%s) | %d loaded", modeTag, totalLoaded)
    if stats.failed > 0 then
        summary = summary .. string.format(" | %d failed", stats.failed)
    end
    ui:Notify("Sofwan.gg", summary, 3)
end

waitGameLoaded()

local okStart, startErr = xpcall(function()
    local embeddedBundle = env.__SOFWAN_BUNDLE
    local baseUrl = resolveBaseUrl()
    local cache, err = prepareReleaseCache(baseUrl, embeddedBundle)
    if not cache then
        if type(embeddedBundle) ~= "table" and tryRunLocalBundle() then
            return
        end
        error(err)
    end
    bootFromCache(cache, baseUrl)
end, debug.traceback)

if not okStart then
    notifyFatal("Sofwan.gg Error", startErr)
end
