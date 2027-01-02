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
    "core/security.lua",
    "core/cache.lua",
    "core/analyzer.lua",
    "core/intelligence/parser/lexer.lua",
    "core/intelligence/parser/ast_parser.lua",
    "core/intelligence/roblox/api_data.lua",
    "core/intelligence/roblox/knowledge.lua",
    "core/intelligence/analysis/scope.lua",
    "core/intelligence/analysis/dataflow.lua",
    "core/intelligence/analysis/controlflow.lua",
    "core/intelligence/analysis/callgraph.lua",
    "core/intelligence/analysis/sideeffects.lua",
    "core/intelligence/analysis/behavior.lua",
    "core/intelligence/analysis/confidence.lua",
    "core/intelligence/analysis/mapper.lua",
    "core/intelligence/init.lua",
    "core/intelligence/analysis/multimodule.lua",
    "core/smart_analyzer.lua",
    "core/discovery.lua",
    "core/dependency.lua",
    "core/updater.lua",
    "core/ui_adapter.lua",
    "core/ui_generator/binding_engine.lua",
    "core/ui_generator/callback_factory.lua",
    "core/ui_generator/layout_engine.lua",
    "core/ui_generator/control_factory.lua",
    "core/ui_generator/preview.lua",
    "core/ui_generator/exporter.lua",
    "core/ui_generator/editor.lua",
    "core/auto_ui.lua",
    "core/loader.lua",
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
    if type(fluxus) == "table" and type(fluxus.request) == "function" then return fluxus.request end
    if type(http) == "table" and type(http.request) == "function" then return http.request end
    if type(env.syn) == "table" and type(env.syn.request) == "function" then return env.syn.request end
    if type(env.fluxus) == "table" and type(env.fluxus.request) == "function" then return env.fluxus.request end
    if type(env.http) == "table" and type(env.http.request) == "function" then return env.http.request end
    return nil
end

local function isNotFoundBody(body)
    if type(body) ~= "string" then
        return true
    end
    local trimmed = body:gsub("^%s+", ""):gsub("%s+$", "")
    if trimmed == "" or trimmed == "404: Not Found" or trimmed == "400: Invalid request" then
        return true
    end
    return false
end

local function extractHeaderCI(headers, targetName)
    if type(headers) ~= "table" then
        return nil
    end
    local lowerTarget = string.lower(targetName)
    for k, v in pairs(headers) do
        if string.lower(tostring(k)) == lowerTarget then
            return tostring(v)
        end
    end
    return nil
end

local function httpGetDetailed(url, headers)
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
                local respHeaders = resp.Headers or resp.headers
                local etag = extractHeaderCI(respHeaders, "etag")
                if status == 304 then
                    return true, nil, etag, true
                end
                local body = resp.Body or resp.body
                if (status == 0 or (status >= 200 and status < 300)) and not isNotFoundBody(body) then
                    return true, body, etag, false
                end
                lastErr = "HTTP " .. tostring(status)
            elseif not okReq then
                lastErr = tostring(resp)
            end
        end
    end

    local ok1, res1 = pcall(function() return game:HttpGet(url, true) end)
    if ok1 and type(res1) == "string" and not isNotFoundBody(res1) then
        return true, res1, nil, false
    end
    if not ok1 then lastErr = tostring(res1) elseif res1 == "404: Not Found" then lastErr = "HTTP 404" end

    local ok2, res2 = pcall(function() return game:HttpGet(url) end)
    if ok2 and type(res2) == "string" and not isNotFoundBody(res2) then
        return true, res2, nil, false
    end
    if not ok2 then lastErr = tostring(res2) end

    local ok3, res3 = pcall(function() return game:HttpGetAsync(url) end)
    if ok3 and type(res3) == "string" and not isNotFoundBody(res3) then
        return true, res3, nil, false
    end

    if type(headers) ~= "table" then
        local reqFn = getRequestFunction()
        if reqFn then
            local okReq, resp = pcall(reqFn, {
                Url = url,
                Method = "GET",
                Headers = {
                    ["User-Agent"] = "SofwanGG/2.1",
                    ["Accept"] = "*/*",
                },
            })
            if okReq and type(resp) == "table" then
                local status = tonumber(resp.StatusCode or resp.Status) or 0
                local respHeaders = resp.Headers or resp.headers
                local etag = extractHeaderCI(respHeaders, "etag")
                local body = resp.Body or resp.body
                if (status == 0 or (status >= 200 and status < 300)) and not isNotFoundBody(body) then
                    return true, body, etag, false
                end
                lastErr = "HTTP " .. tostring(status)
            elseif not okReq then
                lastErr = tostring(resp)
            end
        end
    end

    return false, lastErr, nil, false
end

local function httpGetWithRetry(url, maxRetries, headers)
    local tries = maxRetries or 3
    local lastErr = "network error"
    for attempt = 1, tries do
        local ok, result = httpGetDetailed(url, headers)
        if ok and type(result) == "string" then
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

local function resolveChannelBase(baseUrl, channel)
    local ch = string.lower(tostring(channel or "stable"))
    if ch == "beta" then
        local pathPart, queryPart = splitUrl(baseUrl)
        if pathPart:find("/main$") then
            local betaPath = (pathPart:gsub("/main$", "/beta"))
            return queryPart and (betaPath .. "?" .. queryPart) or betaPath
        end
    end
    return baseUrl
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

local function fetchRegistryIndexAtBase(baseUrl)
    for _, idxPath in ipairs({ "registry/manifest.json", "manifest.json" }) do
        local okIdx, rawIdx = pcall(fetchRemoteAtBase, baseUrl, idxPath, os.time())
        if okIdx and type(rawIdx) == "string" then
            local okDec, decoded = pcall(function()
                return HttpService:JSONDecode(rawIdx)
            end)
            if okDec and type(decoded) == "table" then
                return decoded, nil
            end
        end
    end
    return nil, "Unable to fetch registry index"
end

local function makeLiveTreeFetcher(baseUrl)
    return function(cachedEtag)
        if env.__SOFWAN_DISABLE_LIVE_DISCOVERY == true then
            return nil, nil, false
        end
        local apiUrl = deriveTreeApiUrl(baseUrl)
        if not apiUrl then
            return nil, nil, false
        end
        local headers = {
            ["User-Agent"] = "SofwanGG/2.0",
            ["Accept"] = "application/vnd.github+json",
        }
        if type(cachedEtag) == "string" and cachedEtag ~= "" then
            headers["If-None-Match"] = cachedEtag
        end
        local ok, raw, newEtag, notModified = httpGetDetailed(apiUrl, headers)
        if not ok then
            return nil, nil, false
        end
        if notModified then
            return nil, newEtag or cachedEtag, true
        end
        if type(raw) ~= "string" then
            return nil, nil, false
        end
        local okDec, decoded = pcall(function()
            return HttpService:JSONDecode(raw)
        end)
        if not okDec or type(decoded) ~= "table" or type(decoded.tree) ~= "table" then
            return nil, nil, false
        end
        return decoded, newEtag, false
    end
end

local function buildCoreShaMap(indexData)
    local out = {}
    if type(indexData) == "table" and type(indexData.core) == "table" then
        for _, rec in ipairs(indexData.core) do
            if type(rec) == "table" and type(rec.path) == "string" and type(rec.sha256) == "string" then
                out[rec.path] = rec.sha256
            end
        end
    end
    return out
end

local function prepareReleaseCache(baseUrl, embeddedBundle, channel)
    local activeBase = resolveChannelBase(baseUrl, channel)
    local coreSources = {}
    local indexData = nil
    local pinnedBase = nil
    local usedFallbackBase = false

    if type(embeddedBundle) == "table" and type(embeddedBundle.modules) == "table" and type(embeddedBundle.index) == "table" then
        indexData = embeddedBundle.index
        indexData.source_mode = indexData.source_mode or "Bundle"
        for _, path in ipairs(CORE_FILES) do
            local src = embeddedBundle.modules[path]
            if type(src) ~= "string" then
                return nil, "Missing embedded core module: " .. path
            end
            coreSources[path] = src
        end
    else
        local baseManifest = fetchRegistryIndexAtBase(activeBase)
        if not baseManifest and activeBase ~= baseUrl then
            activeBase = baseUrl
            usedFallbackBase = true
            baseManifest = fetchRegistryIndexAtBase(baseUrl)
        end

        local liveTreeFn = makeLiveTreeFetcher(activeBase)
        local liveTree, _, _ = liveTreeFn(nil)

        -- Decide initial fetch base for core modules (prefer main if live tree sees newer core blobs or dev channel)
        local fetchBase = activeBase
        local liveCoreChanged = false
        if type(baseManifest) == "table" and channel ~= "dev" then
            local manifestBlobs = type(baseManifest.blobs) == "table" and baseManifest.blobs or nil
            if liveTree and manifestBlobs then
                local coreSet = {}
                for _, p in ipairs(CORE_FILES) do coreSet[p] = true end
                for _, item in ipairs(liveTree.tree or {}) do
                    if item.type == "blob" and coreSet[item.path] and manifestBlobs[item.path] ~= item.sha then
                        liveCoreChanged = true
                        break
                    end
                end
            end
            if not liveCoreChanged then
                fetchBase = buildPinnedBase(activeBase, baseManifest.commit)
            end
        end

        local refKey = tostring((not liveCoreChanged and baseManifest and baseManifest.commit) or os.time())

        -- Fetch core modules
        for _, path in ipairs(CORE_FILES) do
            local okMod, src = pcall(fetchRemoteAtBase, fetchBase, path, refKey)
            if not okMod then
                return nil, "Failed to fetch core module: " .. sanitizeMessage(src)
            end
            coreSources[path] = src
        end

        -- Compile core/security.lua + core/cache.lua + core/discovery.lua to verify integrity & merge live discovery
        local compiledPreview = {}
        for _, path in ipairs(CORE_FILES) do
            local fn, compileErr = loadstring(coreSources[path], "@" .. path)
            if not fn then
                return nil, "Core compile error: " .. sanitizeMessage(compileErr)
            end
            compiledPreview[path] = fn
        end

        local okSec, SecurityMod = xpcall(compiledPreview["core/security.lua"], debug.traceback)
        local okCache, CacheMod = xpcall(compiledPreview["core/cache.lua"], debug.traceback)
        local okDisc, DiscoveryMod = xpcall(compiledPreview["core/discovery.lua"], debug.traceback)

        local security = okSec and SecurityMod.new() or nil
        local cache = okCache and CacheMod.new({ Security = security }) or nil
        local discovery = okDisc and DiscoveryMod.new({
            Cache = cache,
            FetchLiveTree = function()
                return liveTree, nil, false
            end,
        }) or nil

        -- Verify core SHA-256 against validated manifest when not in dirty live core override
        if security and not liveCoreChanged and type(baseManifest) == "table" then
            local expectedCoreSha = buildCoreShaMap(baseManifest)
            for _, path in ipairs(CORE_FILES) do
                local expected = expectedCoreSha[path]
                if expected then
                    local okHash, _, hashErr = security:VerifyHash(coreSources[path], expected)
                    if not okHash then
                        return nil, "Core integrity error (" .. path .. "): " .. tostring(hashErr)
                    end
                end
            end
        end

        if discovery then
            local merged, isDirty = discovery:Discover({
                BaseIndex = baseManifest,
                CorePaths = CORE_FILES,
                EnableLive = (liveTree ~= nil),
            })
            if merged then
                indexData = merged
                pinnedBase = (isDirty or channel == "dev") and activeBase or buildPinnedBase(activeBase, merged.commit)
            end
        end

        if not indexData then
            if type(baseManifest) ~= "table" then
                return nil, "Unable to fetch release index. Check connection or run dist/Sofwan.gg.lua."
            end
            indexData = baseManifest
            indexData.source_mode = indexData.source_mode or "Index"
            pinnedBase = buildPinnedBase(activeBase, indexData.commit)
        end

        if usedFallbackBase then
            indexData.channel = "stable"
        elseif channel then
            indexData.channel = channel
        end

        return {
            index = indexData,
            baseUrl = activeBase,
            pinnedBase = pinnedBase,
            coreSources = coreSources,
            compiledCore = compiledPreview,
            embeddedBundle = embeddedBundle,
            channel = indexData.channel or "stable",
        }, nil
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
        baseUrl = activeBase,
        pinnedBase = pinnedBase,
        coreSources = coreSources,
        compiledCore = compiledCore,
        embeddedBundle = embeddedBundle,
        channel = channel or "stable",
    }, nil
end

local function bootFromCache(cache, rootBaseUrl, previousSnapshot, bootGen)
    local function isSuperseded()
        return bootGen ~= nil and env.__SOFWAN_BOOT_GEN ~= bootGen
    end

    if isSuperseded() then
        return
    end

    if env.__MODULAR_UI_INSTANCE and type(env.__MODULAR_UI_INSTANCE.Cleanup) == "function" then
        pcall(env.__MODULAR_UI_INSTANCE.Cleanup)
        task.wait(0.15)
    elseif _G.__MODULAR_UI_INSTANCE and type(_G.__MODULAR_UI_INSTANCE.Cleanup) == "function" then
        pcall(_G.__MODULAR_UI_INSTANCE.Cleanup)
        task.wait(0.15)
    end

    if isSuperseded() then
        return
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
    local Security = execCore("core/security.lua")
    local Cache = execCore("core/cache.lua")
    local Analyzer = execCore("core/analyzer.lua")
    local Lexer = execCore("core/intelligence/parser/lexer.lua")
    local AstParser = execCore("core/intelligence/parser/ast_parser.lua")
    local RobloxApiData = execCore("core/intelligence/roblox/api_data.lua")
    local RobloxKnowledge = execCore("core/intelligence/roblox/knowledge.lua")
    local ScopeAnalyzer = execCore("core/intelligence/analysis/scope.lua")
    local DataFlow = execCore("core/intelligence/analysis/dataflow.lua")
    local ControlFlow = execCore("core/intelligence/analysis/controlflow.lua")
    local CallGraph = execCore("core/intelligence/analysis/callgraph.lua")
    local SideEffects = execCore("core/intelligence/analysis/sideeffects.lua")
    local BehaviorDetector = execCore("core/intelligence/analysis/behavior.lua")
    local ConfidenceEngine = execCore("core/intelligence/analysis/confidence.lua")
    local ControlMapper = execCore("core/intelligence/analysis/mapper.lua")
    local IntelligenceEngine = execCore("core/intelligence/init.lua")
    local MultiModuleAnalyzer = execCore("core/intelligence/analysis/multimodule.lua")
    local SmartAnalyzer = execCore("core/smart_analyzer.lua")
    local Discovery = execCore("core/discovery.lua")
    local Dependency = execCore("core/dependency.lua")
    local Updater = execCore("core/updater.lua")
    local UIAdapter = execCore("core/ui_adapter.lua")
    local BindingEngine = execCore("core/ui_generator/binding_engine.lua")
    local CallbackFactory = execCore("core/ui_generator/callback_factory.lua")
    local LayoutEngine = execCore("core/ui_generator/layout_engine.lua")
    local ControlFactory = execCore("core/ui_generator/control_factory.lua")
    local PreviewEngine = execCore("core/ui_generator/preview.lua")
    local PluginExporter = execCore("core/ui_generator/exporter.lua")
    local SmartUIStudio = execCore("core/ui_generator/editor.lua")
    local AutoUI = execCore("core/auto_ui.lua")
    local Loader = execCore("core/loader.lua")

    local rootMaid = Maid.new()
    local logger = Logger.new()
    local state = State.new()
    local config = Config.new(logger)
    local security = Security.new({ Logger = logger })
    local localCache = Cache.new({ Logger = logger, Security = security })
    local analyzer = Analyzer.new({ Logger = logger })
    local robloxKB = RobloxKnowledge and RobloxKnowledge.new({ ApiData = RobloxApiData }) or nil
    local intelligence = IntelligenceEngine and IntelligenceEngine.new({
        Lexer = Lexer,
        AstParser = AstParser,
        ScopeAnalyzer = ScopeAnalyzer,
        DataFlow = DataFlow,
        ControlFlow = ControlFlow,
        CallGraph = CallGraph,
        SideEffects = SideEffects,
        BehaviorDetector = BehaviorDetector,
        ConfidenceEngine = ConfidenceEngine,
        ControlMapper = ControlMapper,
        RobloxKB = robloxKB,
        Security = security,
    }) or nil
    local multiModule = (MultiModuleAnalyzer and intelligence) and MultiModuleAnalyzer.new({ IntelligenceEngine = intelligence }) or nil
    local smartAnalyzer = SmartAnalyzer.new({ Logger = logger, IntelligenceEngine = intelligence })
    local discovery = Discovery.new({
        Logger = logger,
        Cache = localCache,
        Analyzer = analyzer,
        FetchLiveTree = makeLiveTreeFetcher(cache.baseUrl or rootBaseUrl),
        FetchBaseIndex = function()
            return fetchRegistryIndexAtBase(cache.baseUrl or rootBaseUrl)
        end,
    })
    local dependency = Dependency.new({ Logger = logger })

    local instance = {}
    local isReloading = false
    local activeLoader = nil

    local function cleanupInstance()
        if activeLoader and type(activeLoader.Abort) == "function" then
            pcall(function() activeLoader:Abort() end)
        end
        pcall(function() config:Save() end)
        pcall(function() rootMaid:Destroy() end)
        if instance.UI then
            pcall(function() instance.UI:Destroy() end)
        end
        if env.__MODULAR_UI_INSTANCE == instance then env.__MODULAR_UI_INSTANCE = nil end
        if _G.__MODULAR_UI_INSTANCE == instance then _G.__MODULAR_UI_INSTANCE = nil end
    end

    local updater = Updater.new({
        Logger = logger,
        Config = config,
        Security = security,
        Cache = localCache,
        CurrentIndex = cache.index,
        Channel = cache.channel,
        FetchRemoteIndex = function(ch)
            local targetBase = resolveChannelBase(rootBaseUrl, ch)
            local idx, err = fetchRegistryIndexAtBase(targetBase)
            if not idx and targetBase ~= rootBaseUrl then
                idx, err = fetchRegistryIndexAtBase(rootBaseUrl)
            end
            return idx, err
        end,
        RollbackCallback = function(snap)
            if type(snap) == "table" and snap.cache then
                local nextGen = (tonumber(env.__SOFWAN_BOOT_GEN) or 0) + 1
                env.__SOFWAN_BOOT_GEN = nextGen
                cleanupInstance()
                task.wait(0.1)
                bootFromCache(snap.cache, rootBaseUrl, nil, nextGen)
            end
        end,
    })

    if previousSnapshot then
        updater:CreateSnapshot(previousSnapshot)
    end

    local ui = UIAdapter.new({
        Logger = logger,
        Config = config,
        HttpGet = httpGetWithRetry,
    })

    local bindingEngine = BindingEngine and BindingEngine.new({ Security = security, RobloxKB = robloxKB }) or nil
    local callbackFactory = CallbackFactory and CallbackFactory.new({ Logger = logger, UI = ui }) or nil
    local layoutEngine = LayoutEngine and LayoutEngine.new() or nil
    local controlFactory = ControlFactory and ControlFactory.new({
        UI = ui,
        BindingEngine = bindingEngine,
        CallbackFactory = callbackFactory,
        LayoutEngine = layoutEngine,
        Logger = logger,
    }) or nil
    local previewEngine = PreviewEngine and PreviewEngine.new({ LayoutEngine = layoutEngine, BindingEngine = bindingEngine }) or nil
    local pluginExporter = PluginExporter and PluginExporter.new({ LayoutEngine = layoutEngine }) or nil
    local uiStudio = (SmartUIStudio and intelligence) and SmartUIStudio.new({
        IntelligenceEngine = intelligence,
        BindingEngine = bindingEngine,
        LayoutEngine = layoutEngine,
        Preview = previewEngine,
        Exporter = pluginExporter,
        UI = ui,
        Logger = logger,
    }) or nil

    local autoUI = AutoUI.new({
        Logger = logger,
        Config = config,
        Security = security,
        UI = ui,
        SmartAnalyzer = smartAnalyzer,
    })

    if isSuperseded() then
        pcall(function() ui:Destroy() end)
        return
    end

    instance.Cleanup = cleanupInstance
    instance.Maid = rootMaid
    instance.Logger = logger
    instance.State = state
    instance.Config = config
    instance.Security = security
    instance.Cache = localCache
    instance.Analyzer = analyzer
    instance.RobloxKB = robloxKB
    instance.Intelligence = intelligence
    instance.MultiModule = multiModule
    instance.SmartAnalyzer = smartAnalyzer
    instance.Discovery = discovery
    instance.Dependency = dependency
    instance.Updater = updater
    instance.UI = ui
    instance.ControlFactory = controlFactory
    instance.UIStudio = uiStudio
    instance.AutoUI = autoUI

    env.__MODULAR_UI_INSTANCE = instance
    _G.__MODULAR_UI_INSTANCE = instance

    ui:CreateWindow({
        Title = "Sofwan.gg",
        Folder = "SofwanGG",
        Transparent = true,
        Acrylic = true,
        HideSearchBar = false,
        Size = UDim2.fromOffset(600, 440),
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
        Security = security,
        Cache = localCache,
        Analyzer = analyzer,
        SmartAnalyzer = smartAnalyzer,
        Discovery = discovery,
        Dependency = dependency,
        Updater = updater,
        UI = ui,
        AutoUI = autoUI,
        Intelligence = intelligence,
        MultiModule = multiModule,
        ControlFactory = controlFactory,
        UIStudio = uiStudio,
        UnloadCallback = cleanupInstance,
        ReloadCallback = function()
            if isReloading then
                return
            end
            isReloading = true
            local targetChannel = updater:GetChannel()
            local nextCache, err = prepareReleaseCache(rootBaseUrl, cache.embeddedBundle, targetChannel)
            if not nextCache then
                isReloading = false
                logger:Error("reload", err)
                ui:Notify("Reload Failed", sanitizeMessage(err), 5)
                return
            end
            local prevSnap = { cache = cache, index = cache.index }
            local nextGen = (tonumber(env.__SOFWAN_BOOT_GEN) or 0) + 1
            env.__SOFWAN_BOOT_GEN = nextGen
            cleanupInstance()
            task.wait(0.1)
            local ok, bootErr = xpcall(function()
                bootFromCache(nextCache, rootBaseUrl, prevSnap, nextGen)
            end, debug.traceback)
            if not ok then
                notifyFatal("Sofwan.gg Reload Error", bootErr)
            end
        end,
    })

    activeLoader = loader
    instance.Loader = loader

    local loadedOk = loader:LoadAll()
    if not loadedOk or isSuperseded() or not ui:IsReady() then
        return
    end

    local stats = state:GetStats()
    local totalLoaded = stats.universal + stats.games + stats.external
    local modeTag = tostring(cache.index.source_mode or "Live")
    local summary = string.format("Ready (%s) | %d loaded", modeTag, totalLoaded)
    if stats.failed > 0 then
        summary = summary .. string.format(" | %d failed", stats.failed)
    end
    if (stats.quarantined or 0) > 0 then
        summary = summary .. string.format(" | %d quarantined", stats.quarantined)
    end
    ui:Notify("Sofwan.gg", summary, 3)
end

waitGameLoaded()

local myBootGen = (tonumber(env.__SOFWAN_BOOT_GEN) or 0) + 1
env.__SOFWAN_BOOT_GEN = myBootGen

local okStart, startErr = xpcall(function()
    local embeddedBundle = env.__SOFWAN_BUNDLE
    local baseUrl = resolveBaseUrl()
    local initialChannel = (type(entryArg) == "table" and entryArg.Channel) or env.__SOFWAN_CHANNEL or "stable"
    local cache, err = prepareReleaseCache(baseUrl, embeddedBundle, initialChannel)
    if env.__SOFWAN_BOOT_GEN ~= myBootGen then
        return
    end
    if not cache then
        if type(embeddedBundle) ~= "table" and tryRunLocalBundle() then
            return
        end
        error(err)
    end
    bootFromCache(cache, baseUrl, nil, myBootGen)
end, debug.traceback)

if not okStart then
    notifyFatal("Sofwan.gg Error", startErr)
end
