local HttpService = game:GetService("HttpService")
local MarketplaceService = game:GetService("MarketplaceService")

local Loader = {}
Loader.__index = Loader

local cachedGameName = nil

local function getRuntimeEnv()
    return (type(getgenv) == "function" and getgenv()) or _G
end

local function isGlobalCallable(name)
    local env = getRuntimeEnv()
    if type(env[name]) == "function" then
        return true
    end
    if type(_G[name]) == "function" then
        return true
    end
    return false
end

local CAPABILITY_ALIASES = {
    metahook = {
        globals = { "getrawmetatable", "setreadonly", "newcclosure", "checkcaller" },
        reason = "Executor lacks MetaHook support",
    },
    filesystem = {
        globals = { "writefile", "readfile", "isfile", "isfolder", "makefolder" },
        reason = "Executor lacks filesystem support",
    },
    clipboard = {
        anyOf = { "setclipboard", "toclipboard" },
        reason = "Executor lacks clipboard support",
    },
    http = {
        custom = function()
            if pcall(function() return type(game.HttpGet) == "function" end) and type(game.HttpGet) == "function" then
                return true
            end
            return isGlobalCallable("request") or isGlobalCallable("http_request")
        end,
        reason = "Executor lacks HTTP support",
    },
}

local function checkRequires(requiresSpec)
    if requiresSpec == nil then
        return true, nil
    end
    if type(requiresSpec) == "function" then
        local okCall, supported, reason = pcall(requiresSpec, getRuntimeEnv())
        if not okCall then
            return false, "Requirement check failed"
        end
        if supported == false then
            return false, tostring(reason or "Unsupported by executor")
        end
        return true, nil
    end
    if type(requiresSpec) == "string" then
        local alias = CAPABILITY_ALIASES[string.lower(requiresSpec)]
        if alias then
            if alias.custom then
                local okCustom, res = pcall(alias.custom)
                if okCustom and res then
                    return true, nil
                end
                return false, alias.reason
            end
            if alias.anyOf then
                for _, fnName in ipairs(alias.anyOf) do
                    if isGlobalCallable(fnName) then
                        return true, nil
                    end
                end
                return false, alias.reason
            end
            for _, fnName in ipairs(alias.globals or {}) do
                if not isGlobalCallable(fnName) then
                    return false, alias.reason .. " (" .. fnName .. ")"
                end
            end
            return true, nil
        end
        if isGlobalCallable(requiresSpec) then
            return true, nil
        end
        return false, "Missing: " .. requiresSpec
    end
    if type(requiresSpec) == "table" then
        if type(requiresSpec.Check) == "function" then
            local okCall, supported, reason = pcall(requiresSpec.Check, getRuntimeEnv())
            if not okCall then
                return false, tostring(requiresSpec.Reason or "Requirement check failed")
            end
            if supported == false then
                return false, tostring(reason or requiresSpec.Reason or "Unsupported by executor")
            end
        end
        local list = requiresSpec.Globals or requiresSpec
        local customReason = requiresSpec.Reason
        if type(list) == "table" then
            local missing = {}
            for _, item in ipairs(list) do
                local okItem, reason = checkRequires(item)
                if not okItem then
                    table.insert(missing, reason or tostring(item))
                end
            end
            if #missing > 0 then
                if customReason and tostring(customReason) ~= "" then
                    return false, tostring(customReason)
                end
                return false, table.concat(missing, ", ")
            end
        end
    end
    return true, nil
end

local function getGameName()
    if cachedGameName then
        return cachedGameName
    end
    local ok, info = pcall(function()
        return MarketplaceService:GetProductInfo(game.PlaceId)
    end)
    if ok and type(info) == "table" and info.Name then
        cachedGameName = tostring(info.Name)
    else
        cachedGameName = "Game " .. tostring(game.GameId > 0 and game.GameId or game.PlaceId)
    end
    return cachedGameName
end

local function trim(str)
    return (tostring(str or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function prettifyName(rawName)
    local clean = tostring(rawName or "Feature")
    clean = clean:gsub("%.lua[u]?$", ""):gsub("%.txt$", ""):gsub("%.list$", "")
    clean = clean:gsub("[_%-]+", " ")
    clean = clean:gsub("(%a)([%w']*)", function(first, rest)
        return string.upper(first) .. rest
    end)
    return trim(clean)
end

local TAB_HINTS = {
    { keywords = { "speed", "walk", "jump", "noclip", "fly", "dash", "sprint", "move" }, tab = "Movement", icon = "footprints" },
    { keywords = { "day", "night", "light", "fog", "esp", "cam", "fov", "bright", "sky", "visual", "interface" }, tab = "Visuals", icon = "eye" },
    { keywords = { "aim", "combat", "hit", "kill", "parry", "pvp", "weapon" }, tab = "Combat", icon = "crosshair" },
    { keywords = { "farm", "farming", "collect", "quest", "teleport", "tp", "grind" }, tab = "Farm", icon = "zap" },
    { keywords = { "admin", "hub", "addon", "script" }, tab = "Addons", icon = "terminal" },
}

local function inferTabAndIcon(rawName, groupName, categoryName)
    local haystack = string.lower(tostring(rawName or "") .. " " .. tostring(groupName or "") .. " " .. tostring(categoryName or ""))
    for _, rule in ipairs(TAB_HINTS) do
        for _, kw in ipairs(rule.keywords) do
            if haystack:find(kw, 1, true) then
                return rule.tab, rule.icon
            end
        end
    end
    return "Universal", "sparkles"
end

local function mergeIdLists(listA, listB)
    local seen = {}
    local out = {}
    local function appendList(list)
        if type(list) ~= "table" then
            return
        end
        for _, rawId in ipairs(list) do
            local num = tonumber(rawId)
            if num and not seen[num] then
                seen[num] = true
                table.insert(out, num)
            end
        end
    end
    appendList(listA)
    appendList(listB)
    table.sort(out)
    return out
end

local function matchesGameIds(idList)
    if type(idList) ~= "table" or #idList == 0 then
        return true
    end
    local currentPlace = game.PlaceId
    local currentGame = game.GameId
    for _, rawId in ipairs(idList) do
        local numId = tonumber(rawId)
        if numId and (numId == currentPlace or (currentGame > 0 and numId == currentGame)) then
            return true
        end
    end
    return false
end

local function moduleMatchesCurrentGame(mod, indexIds)
    if indexIds and #indexIds > 0 and not matchesGameIds(indexIds) then
        return false
    end
    if type(mod) == "table" then
        local hasPlaceFilter = type(mod.PlaceIds) == "table" and #mod.PlaceIds > 0
        local hasGameFilter = type(mod.GameIds) == "table" and #mod.GameIds > 0
        if hasPlaceFilter or hasGameFilter then
            local placeOk = hasPlaceFilter and matchesGameIds(mod.PlaceIds)
            local gameOk = hasGameFilter and matchesGameIds(mod.GameIds)
            return placeOk or gameOk
        end
    end
    return true
end

local function sortElements(elements)
    local indexed = {}
    for idx, el in ipairs(elements) do
        indexed[idx] = { idx = idx, el = el }
    end
    table.sort(indexed, function(a, b)
        local orderA = tonumber(a.el.Order) or 100
        local orderB = tonumber(b.el.Order) or 100
        if orderA == orderB then
            return a.idx < b.idx
        end
        return orderA < orderB
    end)
    local sorted = {}
    for i, item in ipairs(indexed) do
        sorted[i] = item.el
    end
    return sorted
end

local function defaultHttpGetRetry(url, maxRetries)
    local tries = maxRetries or 3
    local lastErr = "network error"
    for attempt = 1, tries do
        local ok, result = pcall(function()
            return game:HttpGet(url, true)
        end)
        if not ok or type(result) ~= "string" or #result == 0 or result == "404: Not Found" then
            ok, result = pcall(function()
                return game:HttpGet(url)
            end)
        end
        if ok and type(result) == "string" and #result > 0 and result ~= "404: Not Found" then
            return result
        end
        lastErr = ok and "empty response" or tostring(result)
        if attempt < tries then
            task.wait(0.4 * attempt)
        end
    end
    error("fetch failed: " .. tostring(lastErr))
end

local function getLaunchedRegistry()
    local env = getRuntimeEnv()
    if type(env.__SOFWAN_LAUNCHED_ADDONS) ~= "table" then
        env.__SOFWAN_LAUNCHED_ADDONS = {}
    end
    return env.__SOFWAN_LAUNCHED_ADDONS
end

-- Fallback minimal parser when Analyzer module is not injected (backward compat)
local function fallbackParseMeta(source)
    local normalized = tostring(source or ""):gsub("\r\n", "\n"):gsub("\r", "\n")
    return { ids = {}, placeIds = {}, gameIds = {}, dependencies = {}, permissions = {} }, trim(normalized), {}
end

function Loader.new(deps)
    local ui = deps.UI
    if ui and type(ui.SetRequiresChecker) == "function" then
        ui:SetRequiresChecker(checkRequires)
    end

    return setmetatable({
        _fetchRaw = deps.FetchRaw,
        _fetchIndex = deps.FetchIndex,
        _httpGet = deps.HttpGet or defaultHttpGetRetry,
        _sourceMode = tostring(deps.SourceMode or "Live"),
        _indexPath = deps.IndexPath,
        _maid = deps.Maid,
        _logger = deps.Logger,
        _state = deps.State,
        _config = deps.Config,
        _security = deps.Security,
        _cache = deps.Cache,
        _analyzer = deps.Analyzer,
        _smartAnalyzer = deps.SmartAnalyzer,
        _discovery = deps.Discovery,
        _dependency = deps.Dependency,
        _updater = deps.Updater,
        _ui = ui,
        _autoUI = deps.AutoUI,
        _intelligence = deps.Intelligence,
        _multiModule = deps.MultiModule,
        _uiStudio = deps.UIStudio,
        _controlFactory = deps.ControlFactory,
        _reloadCallback = deps.ReloadCallback,
        _unloadCallback = deps.UnloadCallback,
        _aborted = false,
        _diagRefs = {},
        _inFlightAddons = {},
        _catalogItems = {},
        _catalogState = {
            query = "",
            category = "All",
            compatibleOnly = false,
            favoritesOnly = false,
            selectedId = nil,
        },
        _catalogRefs = {},
    }, Loader)
end

function Loader:Abort()
    self._aborted = true
end

function Loader:_isCancelled()
    if self._aborted then
        return true
    end
    if self._ui and type(self._ui.IsReady) == "function" and not self._ui:IsReady() then
        return true
    end
    return false
end

function Loader:_parseMetaAndBody(source)
    if self._analyzer and type(self._analyzer.ParseMetadata) == "function" then
        return self._analyzer.ParseMetadata(source)
    end
    return fallbackParseMeta(source)
end

function Loader:_extractSingleUrl(source)
    if self._analyzer and type(self._analyzer.ExtractSingleUrl) == "function" then
        return self._analyzer.ExtractSingleUrl(source)
    end
    local _, body = self:_parseMetaAndBody(source)
    if body ~= "" and not body:find("\n") and body:match("^https?://%S+$") then
        return body
    end
    return nil
end

function Loader:_looksLikeModuleContract(body)
    if self._analyzer and type(self._analyzer.LooksLikeModuleContract) == "function" then
        return self._analyzer.LooksLikeModuleContract(body)
    end
    local stripped = tostring(body or ""):gsub("%-%-%[%[.-%]%]", ""):gsub("%-%-[^\n]*", "")
    return stripped:match("return%s*{") ~= nil and stripped:match("Elements%s*=") ~= nil
end

function Loader:_parseQuickList(source, defaultGroup)
    if self._analyzer and type(self._analyzer.ParseQuickList) == "function" then
        return self._analyzer.ParseQuickList(source, defaultGroup)
    end
    return {}
end

function Loader:_getDisabledMap()
    if not self._config then
        return {}
    end
    local raw = self._config:Get("SofwanGG::DisabledPlugins", {})
    return type(raw) == "table" and raw or {}
end

function Loader:_setPluginDisabled(pluginId, isDisabled)
    if not self._config then
        return
    end
    local map = self:_getDisabledMap()
    if isDisabled then
        map[tostring(pluginId)] = true
    else
        map[tostring(pluginId)] = nil
    end
    self._config:Set("SofwanGG::DisabledPlugins", map)
    self._config:Save()
end

function Loader:_getFavoritesMap()
    if not self._config then
        return {}
    end
    local raw = self._config:Get("SofwanGG::Favorites", {})
    return type(raw) == "table" and raw or {}
end

function Loader:_toggleFavorite(pluginId)
    if not self._config then
        return false
    end
    local map = self:_getFavoritesMap()
    local key = tostring(pluginId)
    local nextVal = not (map[key] == true)
    if nextVal then
        map[key] = true
    else
        map[key] = nil
    end
    self._config:Set("SofwanGG::Favorites", map)
    self._config:Save()
    return nextVal
end

function Loader:_createContext(moduleName, moduleMaid)
    local logger = self._logger
    local ui = self._ui
    return {
        State = self._state,
        Maid = moduleMaid,
        Logger = logger,
        Config = self._config,
        Security = self._security,
        Cache = self._cache,
        Analyzer = self._analyzer,
        SmartAnalyzer = self._smartAnalyzer,
        Dependency = self._dependency,
        Updater = self._updater,
        UI = ui,
        AutoUI = self._autoUI,
        ModuleName = moduleName,
        CheckRequires = checkRequires,
        Notify = function(title, content, duration)
            ui:Notify(title, content, duration)
        end,
    }
end

function Loader:_fetchPluginSource(entry, buildId)
    local pluginId = tostring(entry.id or entry.path or entry.name or "plugin")
    local expectedSha = (self._sourceMode ~= "Bundle" and type(entry.sha256) == "string" and #entry.sha256 == 64)
        and entry.sha256
        or nil

    -- Try validated cache first (never overrides newer online hash because expectedSha must match)
    if self._cache and expectedSha then
        local cachedSrc = self._cache:GetPlugin(pluginId, expectedSha)
        if type(cachedSrc) == "string" and #cachedSrc > 0 then
            return true, cachedSrc, true
        end
    end

    local okFetch, source = pcall(self._fetchRaw, entry.path, buildId)
    if not okFetch or type(source) ~= "string" then
        return false, "Unable to read plugin source", false
    end

    -- Verify SHA-256 integrity against registry when available
    if self._security and expectedSha then
        local okHash, _, hashErr = self._security:VerifyHash(source, expectedSha)
        if not okHash then
            self._security:Quarantine(pluginId, hashErr or "SHA-256 mismatch")
            return false, hashErr or "SHA-256 integrity mismatch", false
        end
    end

    -- Cache validated payload
    if self._cache and expectedSha then
        self._cache:SetPlugin(pluginId, source, expectedSha, entry.version or "1.0.0")
    end

    return true, source, false
end

function Loader:_renderModuleTable(category, entry, mod, defaultTab, defaultIcon, meta)
    if self:_isCancelled() then
        return false
    end
    local logSource = tostring((meta and meta.title) or entry.title or prettifyName(entry.name))
    local combinedIds = mergeIdLists(entry.ids, meta and meta.ids or nil)

    if mod.Enabled == false then
        self._state:RecordSkipped(category, logSource, "Disabled")
        self._logger:Info(logSource, "Skipped disabled module.")
        return true
    end

    if not moduleMatchesCurrentGame(mod, combinedIds) then
        self._state:RecordSkipped(category, logSource, "Game mismatch")
        self._logger:Info(logSource, "Skipped module for current PlaceId/GameId.")
        return true
    end

    -- Check module-level Dependencies if declared in returned table
    if self._dependency and type(mod.Dependencies) == "table" and #mod.Dependencies > 0 then
        local okDep, depErrs = self._dependency:CheckSingle(mod)
        if not okDep then
            local reason = table.concat(depErrs, "; ")
            if self._security then
                self._security:Quarantine(entry.id or logSource, reason)
            end
            self._state:RecordQuarantined(category, logSource, reason)
            self._logger:Error(logSource, "Dependency failed: " .. reason)
            return false
        end
    end

    local moduleName = tostring(mod.Name or logSource)
    local groupName = (meta and meta.group) or entry.group
    local categoryName = mod.Category or (meta and meta.category) or entry.category
    local inferredTab, inferredIcon = inferTabAndIcon(moduleName, groupName, categoryName)
    local tabName = tostring(mod.Tab or (meta and meta.tab) or (category == "games" and defaultTab) or inferredTab or defaultTab or "Universal")
    local tabIcon = mod.TabIcon or (meta and meta.icon) or (category == "games" and defaultIcon) or inferredIcon or defaultIcon or "sliders-horizontal"
    local defaultSection = tostring(mod.Section or groupName or moduleName)

    local reqOk, reqReason = checkRequires(mod.Requires)
    if not reqOk then
        local reasonText = tostring(reqReason or "Unsupported")
        self._state:RecordSkipped(category, moduleName, reasonText)
        self._logger:Warn(moduleName, "Disabled module: " .. reasonText)

        local tabObj = self._ui:GetOrCreateTab(tabName, tabIcon)
        local moduleMaid = self._maid:CreateChildMaid()
        local ctx = self:_createContext(moduleName, moduleMaid)
        local elements = sortElements(mod.Elements or {})
        local bannerSectionName = tostring((elements[1] and elements[1].Section) or defaultSection)
        local bannerSection = self._ui:GetOrCreateSection(tabObj, bannerSectionName)

        self._ui:AddElement(bannerSection, {
            Type = "Paragraph",
            Title = moduleName,
            Content = reasonText,
        }, ctx)

        for _, el in ipairs(elements) do
            local lockedCopy = {}
            for k, v in pairs(el) do lockedCopy[k] = v end
            lockedCopy.Locked = true
            lockedCopy.LockedTitle = reasonText
            lockedCopy.RunOnLoad = false
            lockedCopy.Save = false
            lockedCopy.Callback = nil
            local sectionName = tostring(el.Section or defaultSection)
            local sectionObj = self._ui:GetOrCreateSection(tabObj, sectionName)
            pcall(function() self._ui:AddElement(sectionObj, lockedCopy, ctx) end)
        end
        return true
    end

    local moduleMaid = self._maid:CreateChildMaid()
    local ctx = self:_createContext(moduleName, moduleMaid)

    if type(mod.Init) == "function" then
        local okInit, initErr = xpcall(function()
            mod.Init(ctx)
        end, debug.traceback)
        if not okInit then
            moduleMaid:DoCleaning()
            self._state:RecordFailed(category, moduleName, initErr)
            self._logger:Error(moduleName, "Init failed: " .. tostring(initErr))
            return false
        end
    end

    local tabObj = self._ui:GetOrCreateTab(tabName, tabIcon)
    local elements = sortElements(mod.Elements or {})
    for _, el in ipairs(elements) do
        local sectionName = tostring(el.Section or defaultSection)
        local sectionObj = self._ui:GetOrCreateSection(tabObj, sectionName)
        local okRender, renderErr = xpcall(function()
            self._ui:AddElement(sectionObj, el, ctx)
        end, debug.traceback)
        if not okRender then
            self._logger:Error(moduleName, "Control error (" .. tostring(el.Title) .. "): " .. tostring(renderErr))
        end
    end

    self._state:RecordLoaded(category, { name = moduleName, tab = tabName, id = entry.id })
    self._logger:Info(moduleName, "Loaded into tab '" .. tabName .. "'.")
    return true
end

function Loader:_executeRawCode(sourceCode, label)
    local cleanSource = self._analyzer and self._analyzer.StripHeaders(sourceCode) or sourceCode
    local fn, compileErr = loadstring(cleanSource, "@" .. tostring(label))
    if not fn then
        self._logger:Error(label, "Compile error: " .. tostring(compileErr))
        self._ui:Notify("Script Error", label .. ": compile error", 4)
        return false
    end
    local okExec, execErr = xpcall(fn, debug.traceback)
    if not okExec then
        self._logger:Error(label, "Runtime error: " .. tostring(execErr))
        self._ui:Notify("Script Error", label .. ": execution failed", 4)
        return false
    end
    self._logger:Info(label, "Launched script.")
    self._ui:Notify("Sofwan.gg", label .. " launched.", 3)
    return true
end

function Loader:_registerScriptButton(opts)
    if self:_isCancelled() then
        return
    end
    local category = opts.category or "external"
    local tabName = tostring(opts.tabName or "Addons")
    local tabIcon = opts.tabIcon or "terminal"
    local groupName = tostring(opts.groupName or "Utility")
    local title = tostring(opts.title or "Script")
    local desc = opts.desc
    local addonKey = string.lower(tostring(opts.addonKey or (tabName .. "_" .. title))):gsub("[^%w_]+", "_")
    local isPinned = opts.isPinned
    local validationStatus = tostring(opts.validationStatus or "published")
    local runFn = opts.runFn

    local tabObj = self._ui:GetOrCreateTab(tabName, tabIcon)
    local sectionObj = self._ui:GetOrCreateSection(tabObj, groupName)
    local ctx = self:_createContext(title, self._maid:CreateChildMaid())
    local launchedRegistry = getLaunchedRegistry()
    local alreadyLaunched = launchedRegistry[addonKey] == true
    local buttonHandle

    local warnText
    if validationStatus == "unvalidated" then
        warnText = "Newly discovered (unvalidated) - review before running."
    elseif isPinned == false then
        warnText = "External (dynamic) - tidak bisa di-unload."
    else
        warnText = "External - tidak bisa di-unload."
    end

    buttonHandle = self._ui:AddElement(sectionObj, {
        Type = "Button",
        Id = "addon_" .. addonKey,
        Title = title,
        Desc = desc,
        Icon = "play",
        Save = false,
        Locked = alreadyLaunched,
        LockedTitle = alreadyLaunched and "Launched" or nil,
        Callback = function()
            if launchedRegistry[addonKey] then
                self._ui:Notify(tabName, title .. " already running.", 2.5)
                return
            end
            if self._inFlightAddons[addonKey] then
                return
            end

            self._ui:Confirm({
                Icon = "shield-alert",
                Title = "Run " .. title .. "?",
                Content = warnText,
                ConfirmText = "Run",
                CancelText = "Cancel",
                OnConfirm = function()
                    if launchedRegistry[addonKey] or self._inFlightAddons[addonKey] then
                        return
                    end
                    self._inFlightAddons[addonKey] = true

                    local okRun, launched = pcall(runFn)
                    self._inFlightAddons[addonKey] = nil

                    if okRun and launched == true then
                        launchedRegistry[addonKey] = true
                        if buttonHandle and type(buttonHandle.Lock) == "function" then
                            pcall(buttonHandle.Lock, buttonHandle, "Launched")
                        end
                    elseif not okRun then
                        self._logger:Error(title, "Launch error: " .. tostring(launched))
                        self._ui:Notify(tabName, "Failed: " .. title, 3.5)
                    end
                end,
            })
        end,
    }, ctx)

    self._state:RecordLoaded(category, { name = title, tab = tabName, id = opts.pluginId })
    self._logger:Info(title, "Registered script button in '" .. tabName .. "'.")
end

function Loader:_executeValidatedUrl(targetUrl, label, tabName)
    if self._security then
        local okUrl, urlErr = self._security:ValidateUrl(targetUrl)
        if not okUrl then
            self._security:Quarantine(label, urlErr or "Invalid URL")
            self._logger:Error(label, "Blocked URL: " .. tostring(urlErr))
            self._ui:Notify("Security", "Blocked invalid URL for " .. label, 4)
            return false
        end
    end

    local okGet, remoteSource = pcall(self._httpGet, targetUrl, 3)
    if not okGet or type(remoteSource) ~= "string" then
        self._logger:Error(label, "Unable to fetch script payload.")
        self._ui:Notify(tabName, "Failed: " .. label, 3.5)
        return false
    end
    return self:_executeRawCode(remoteSource, label)
end

function Loader:_mountQuickListItems(category, entry, items, defaultTab, defaultIcon, baseKey)
    local count = 0
    for idx, item in ipairs(items) do
        local combinedIds = mergeIdLists(entry.ids, item.ids)
        if #combinedIds > 0 and not matchesGameIds(combinedIds) then
            self._state:RecordSkipped(category, tostring(item.title or "Script"), "Game mismatch")
        else
            local title = tostring(item.title or ("Script " .. tostring(idx)))
            local groupName = tostring(item.group or entry.group or "Utility")
            local itemKey = tostring(baseKey or entry.name or "list") .. "_" .. tostring(idx) .. "_" .. title
            local runFn
            if type(item.run) == "function" then
                runFn = function()
                    local okRun, res = xpcall(item.run, debug.traceback)
                    if not okRun then
                        self._logger:Error(title, "Runtime error: " .. tostring(res))
                        self._ui:Notify("Script Error", title .. ": execution failed", 4)
                        return false
                    end
                    self._logger:Info(title, "Launched script.")
                    self._ui:Notify("Sofwan.gg", title .. " launched.", 3)
                    return true
                end
            elseif item.isUrl then
                local targetUrl = item.payload
                runFn = function()
                    return self:_executeValidatedUrl(targetUrl, title, defaultTab)
                end
            else
                local rawPayload = item.payload
                runFn = function()
                    return self:_executeRawCode(rawPayload, title)
                end
            end

            self:_registerScriptButton({
                category = category,
                tabName = defaultTab,
                tabIcon = defaultIcon,
                groupName = groupName,
                title = title,
                addonKey = itemKey,
                isPinned = item.pinned,
                validationStatus = entry.validationStatus,
                runFn = runFn,
            })
            count = count + 1
        end
    end
    return count
end

function Loader:_fetchModule(category, entry, buildId)
    local pluginId = tostring(entry.id or entry.path or entry.name)
    local fallbackLabel = tostring(entry.title or prettifyName(entry.name))

    local disabledMap = self:_getDisabledMap()
    if disabledMap[pluginId] == true then
        self._state:RecordSkipped(category, fallbackLabel, "Disabled by user")
        self._logger:Info(fallbackLabel, "Skipped user-disabled plugin.")
        return nil
    end

    if self._security and self._security:IsQuarantined(pluginId) then
        self._state:RecordQuarantined(category, fallbackLabel, "Quarantined")
        return nil
    end

    if entry.ids and #entry.ids > 0 and not matchesGameIds(entry.ids) then
        self._state:RecordSkipped(category, fallbackLabel, "Game mismatch")
        self._logger:Info(fallbackLabel, "Skipped module (PlaceId/GameId mismatch).")
        return nil
    end

    local okFetch, source = self:_fetchPluginSource(entry, buildId)
    if not okFetch or type(source) ~= "string" then
        if self._security and self._security:IsQuarantined(pluginId) then
            self._state:RecordQuarantined(category, fallbackLabel, tostring(source))
        else
            self._state:RecordFailed(category, fallbackLabel, tostring(source))
        end
        self._logger:Error(fallbackLabel, tostring(source))
        return nil
    end

    local meta, cleanBody = self:_parseMetaAndBody(source)
    local label = tostring(meta.title or entry.title or prettifyName(entry.name))
    local combinedIds = mergeIdLists(entry.ids, meta.ids)
    if #combinedIds > 0 and not matchesGameIds(combinedIds) then
        self._state:RecordSkipped(category, label, "Game mismatch")
        self._logger:Info(label, "Skipped module (PlaceId/GameId mismatch).")
        return nil
    end

    local pathLower = string.lower(tostring(entry.path or ""))
    if pathLower:sub(-5) == ".list" then
        if self:_looksLikeModuleContract(cleanBody) then
            local fn = loadstring(cleanBody, "@" .. label)
            if fn then
                local okExec, res = xpcall(fn, debug.traceback)
                if okExec and type(res) == "table" and res.__sofwan_quick_list then
                    return {
                        kind = "quick_list_table",
                        category = category,
                        entry = entry,
                        meta = meta,
                        label = label,
                        items = res.items or {},
                        order = meta.order or 80,
                    }
                end
            end
        end
        return {
            kind = "quick_list_text",
            category = category,
            entry = entry,
            meta = meta,
            label = label,
            source = source,
            order = meta.order or 80,
        }
    end

    if cleanBody == "" then
        self._state:RecordSkipped(category, label, "Empty file")
        return nil
    end

    local singleUrl = self:_extractSingleUrl(source)
    if singleUrl then
        return {
            kind = "url",
            category = category,
            entry = entry,
            meta = meta,
            label = label,
            url = singleUrl,
            order = meta.order or 70,
        }
    end

    -- Security invariant: NEVER auto-execute unvalidated newly discovered live files!
    local isUnvalidated = tostring(entry.validationStatus or "") == "unvalidated"
    if isUnvalidated or not self:_looksLikeModuleContract(cleanBody) then
        return {
            kind = "raw_script",
            category = category,
            entry = entry,
            meta = meta,
            label = label,
            source = cleanBody,
            isUnvalidated = isUnvalidated,
            order = meta.order or 70,
        }
    end

    local fn, compileErr = loadstring(cleanBody, "@" .. label)
    if not fn then
        self._state:RecordFailed(category, label, compileErr)
        self._logger:Error(label, "Compile error: " .. tostring(compileErr))
        return nil
    end

    local okExec, result = xpcall(fn, debug.traceback)
    if not okExec then
        self._state:RecordFailed(category, label, result)
        self._logger:Error(label, "Runtime error: " .. tostring(result))
        return nil
    end

    if type(result) == "table" and result.__sofwan_quick_list then
        return {
            kind = "quick_list_table",
            category = category,
            entry = entry,
            meta = meta,
            label = label,
            items = result.items or {},
            order = meta.order or 80,
        }
    end

    return {
        kind = "module",
        category = category,
        entry = entry,
        meta = meta,
        label = label,
        result = result,
        order = (type(result) == "table" and tonumber(result.Order)) or meta.order or 50,
    }
end

function Loader:_mountModule(item)
    local category = item.category
    local entry = item.entry
    local meta = item.meta or {}
    local label = item.label
    local groupName = meta.group or entry.group
    local inferredTab, inferredIcon = inferTabAndIcon(label, groupName, meta.category or entry.category)
    local defaultTab = meta.tab or (category == "games" and ("Game: " .. getGameName()) or inferredTab)
    local defaultIcon = meta.icon or (category == "games" and "gamepad-2" or inferredIcon)

    if item.kind == "quick_list_table" then
        self:_mountQuickListItems(category, entry, item.items, defaultTab, defaultIcon, entry.name)
        return
    end
    if item.kind == "quick_list_text" then
        local parsed = self:_parseQuickList(item.source, groupName or "Scripts")
        self:_mountQuickListItems(category, entry, parsed, defaultTab, defaultIcon, entry.name)
        return
    end
    if item.kind == "url" then
        local targetUrl = item.url
        self:_registerScriptButton({
            category = category,
            pluginId = entry.id,
            tabName = defaultTab,
            tabIcon = defaultIcon,
            groupName = groupName or (category == "games" and "Game Scripts" or "Scripts"),
            title = label,
            desc = meta.desc,
            addonKey = category .. "_" .. tostring(entry.name or label),
            isPinned = entry.pinned,
            validationStatus = entry.validationStatus,
            runFn = function()
                return self:_executeValidatedUrl(targetUrl, label, defaultTab)
            end,
        })
        return
    end
    if item.kind == "raw_script" then
        local rawSrc = item.source
        if self._autoUI and self._smartAnalyzer and not self:_looksLikeModuleContract(rawSrc) then
            local analysis = self._smartAnalyzer:Analyze(rawSrc)
            local pluginId = tostring(entry.id or (category .. "_" .. tostring(entry.name or label)))
            local scriptSpec = {
                pluginId = pluginId,
                title = label,
                source = rawSrc,
                validationStatus = item.isUnvalidated and "unvalidated" or entry.validationStatus,
                isPinned = entry.pinned,
                analysis = analysis,
            }
            if #analysis.controls > 0 then
                local tabObj = self._ui:GetOrCreateTab(defaultTab, defaultIcon)
                local secObj = self._ui:GetOrCreateSection(tabObj, tostring(groupName or label))
                local ctx = self:_createContext(label, self._maid:CreateChildMaid())
                if self._autoUI:MountScript(secObj, scriptSpec, ctx) then
                    self._state:RecordLoaded(category, {
                        name = label,
                        tab = defaultTab,
                        id = entry.id,
                        autoUiControls = #analysis.controls,
                    })
                    self._logger:Info(label, string.format("Auto-UI mounted (%d controls) in '%s'.", #analysis.controls, defaultTab))
                    return
                end
            else
                self._autoUI:RegisterScript(scriptSpec)
            end
        end

        self:_registerScriptButton({
            category = category,
            pluginId = entry.id,
            tabName = defaultTab,
            tabIcon = defaultIcon,
            groupName = groupName or (category == "games" and "Game Scripts" or "Scripts"),
            title = label,
            desc = item.isUnvalidated and "Unvalidated (confirm to run)" or meta.desc,
            addonKey = category .. "_" .. tostring(entry.name or label),
            isPinned = entry.pinned,
            validationStatus = item.isUnvalidated and "unvalidated" or entry.validationStatus,
            runFn = function()
                if self:_looksLikeModuleContract(rawSrc) then
                    local fn, cErr = loadstring(rawSrc, "@" .. label)
                    if not fn then
                        self._logger:Error(label, "Compile error: " .. tostring(cErr))
                        self._ui:Notify("Script Error", label .. ": compile error", 4)
                        return false
                    end
                    local okRun, mod = xpcall(fn, debug.traceback)
                    if not okRun then
                        self._logger:Error(label, "Runtime error: " .. tostring(mod))
                        return false
                    end
                    if type(mod) == "table" and (mod.Elements or mod.Name) then
                        return self:_renderModuleTable(category, entry, mod, defaultTab, defaultIcon, meta)
                    elseif type(mod) == "function" then
                        local ctx = self:_createContext(label, self._maid:CreateChildMaid())
                        local okFn, fnErr = xpcall(function() mod(ctx) end, debug.traceback)
                        if not okFn then
                            self._logger:Error(label, "Runtime error: " .. tostring(fnErr))
                            return false
                        end
                        return true
                    end
                end
                return self:_executeRawCode(rawSrc, label)
            end,
        })
        return
    end

    local result = item.result
    if type(result) == "function" then
        local tabObj = self._ui:GetOrCreateTab(defaultTab, defaultIcon)
        local sectionObj = self._ui:GetOrCreateSection(tabObj, tostring(groupName or "Actions"))
        local moduleMaid = self._maid:CreateChildMaid()
        local ctx = self:_createContext(label, moduleMaid)

        self._ui:AddElement(sectionObj, {
            Type = "Button",
            Title = label,
            Desc = meta.desc,
            Save = false,
            Callback = function(btnCtx)
                result(btnCtx)
            end,
        }, ctx)

        self._state:RecordLoaded(category, { name = label, tab = defaultTab, id = entry.id })
        self._logger:Info(label, "Registered quick action.")
        return
    end

    if type(result) ~= "table" then
        self._state:RecordFailed(category, label, "Invalid module return type: " .. typeof(result))
        self._logger:Error(label, "Unexpected module return type: " .. typeof(result))
        return
    end

    self:_renderModuleTable(category, entry, result, defaultTab, defaultIcon, meta)
end

function Loader:_loadExternal(entry, buildId)
    if self:_isCancelled() then
        return
    end
    local pluginId = tostring(entry.id or entry.path or entry.name)
    local fallbackTitle = tostring(entry.title or prettifyName(entry.name))
    local addonKey = string.lower(tostring(entry.name or fallbackTitle)):gsub("[^%w_]+", "_")

    local disabledMap = self:_getDisabledMap()
    if disabledMap[pluginId] == true then
        self._state:RecordSkipped("external", fallbackTitle, "Disabled by user")
        return
    end
    if self._security and self._security:IsQuarantined(pluginId) then
        self._state:RecordQuarantined("external", fallbackTitle, "Quarantined")
        return
    end
    if entry.ids and #entry.ids > 0 and not matchesGameIds(entry.ids) then
        self._state:RecordSkipped("external", fallbackTitle, "Game mismatch")
        self._logger:Info(fallbackTitle, "Skipped addon (PlaceId/GameId mismatch).")
        return
    end

    local okFetch, source = self:_fetchPluginSource(entry, buildId)
    if not okFetch or type(source) ~= "string" then
        if self._security and self._security:IsQuarantined(pluginId) then
            self._state:RecordQuarantined("external", fallbackTitle, tostring(source))
        else
            self._state:RecordFailed("external", fallbackTitle, tostring(source))
        end
        self._logger:Error(fallbackTitle, tostring(source))
        return
    end

    local meta, cleanBody = self:_parseMetaAndBody(source)
    local title = tostring(meta.title or entry.title or prettifyName(entry.name))
    local combinedIds = mergeIdLists(entry.ids, meta.ids)
    if #combinedIds > 0 and not matchesGameIds(combinedIds) then
        self._state:RecordSkipped("external", title, "Game mismatch")
        self._logger:Info(title, "Skipped addon (PlaceId/GameId mismatch).")
        return
    end

    local tabName = tostring(meta.tab or "Addons")
    local tabIcon = meta.icon or "terminal"
    local groupName = tostring(meta.group or entry.group or "Utility")
    if groupName == "Loaded Scripts" or groupName == "Utility Addons" then
        groupName = "Utility"
    end
    local isPinned = entry.pinned

    local pathLower = string.lower(tostring(entry.path or ""))
    if pathLower:sub(-5) == ".list" then
        if self:_looksLikeModuleContract(cleanBody) then
            local fn = loadstring(cleanBody, "@" .. title)
            if fn then
                local okExec, res = xpcall(fn, debug.traceback)
                if okExec and type(res) == "table" and res.__sofwan_quick_list then
                    self:_mountQuickListItems("external", entry, res.items or {}, tabName, tabIcon, addonKey)
                    return
                end
            end
        end
        local parsed = self:_parseQuickList(source, groupName)
        self:_mountQuickListItems("external", entry, parsed, tabName, tabIcon, addonKey)
        return
    end

    if cleanBody == "" then
        return
    end

    local singleUrl = self:_extractSingleUrl(source)
    if singleUrl then
        self:_registerScriptButton({
            category = "external",
            pluginId = entry.id,
            tabName = tabName,
            tabIcon = tabIcon,
            groupName = groupName,
            title = title,
            desc = meta.desc,
            addonKey = addonKey,
            isPinned = isPinned,
            validationStatus = entry.validationStatus,
            runFn = function()
                return self:_executeValidatedUrl(singleUrl, title, tabName)
            end,
        })
        return
    end

    local isUnvalidated = tostring(entry.validationStatus or "") == "unvalidated"
    if (not isUnvalidated) and self:_looksLikeModuleContract(cleanBody) then
        local fn, compileErr = loadstring(cleanBody, "@" .. title)
        if not fn then
            self._state:RecordFailed("external", title, compileErr)
            self._logger:Error(title, "Compile error: " .. tostring(compileErr))
            return
        end
        local okExec, result = xpcall(fn, debug.traceback)
        if not okExec then
            self._state:RecordFailed("external", title, result)
            self._logger:Error(title, "Runtime error: " .. tostring(result))
            return
        end
        if type(result) == "table" and result.__sofwan_quick_list then
            self:_mountQuickListItems("external", entry, result.items or {}, tabName, tabIcon, addonKey)
            return
        end
        if type(result) == "table" and (result.Elements or result.Name) then
            self:_renderModuleTable("external", entry, result, tabName, tabIcon, meta)
            return
        end
    end

    self:_registerScriptButton({
        category = "external",
        pluginId = entry.id,
        tabName = tabName,
        tabIcon = tabIcon,
        groupName = groupName,
        title = title,
        desc = meta.desc,
        addonKey = addonKey,
        isPinned = isPinned,
        validationStatus = entry.validationStatus,
        runFn = function()
            return self:_executeRawCode(cleanBody, title)
        end,
    })
end

function Loader:_filterCatalog()
    local q = string.lower(trim(self._catalogState.query or ""))
    local cat = tostring(self._catalogState.category or "All")
    local compatOnly = self._catalogState.compatibleOnly == true
    local favOnly = self._catalogState.favoritesOnly == true
    local favs = self:_getFavoritesMap()
    local results = {}

    for _, item in ipairs(self._catalogItems) do
        local keep = true
        if cat ~= "All" and tostring(item.category or "Other") ~= cat then
            keep = false
        end
        if keep and compatOnly then
            local ids = mergeIdLists(item.placeIds, item.gameIds)
            if #ids > 0 and not matchesGameIds(ids) then
                keep = false
            end
        end
        if keep and favOnly and favs[item.id] ~= true then
            keep = false
        end
        if keep and q ~= "" then
            local hay = string.lower(
                tostring(item.name or "")
                .. " " .. tostring(item.id or "")
                .. " " .. tostring(item.category or "")
                .. " " .. tostring(item.game or "")
                .. " " .. tostring(item.author or "")
                .. " " .. table.concat(item.tags or {}, " ")
            )
            if not hay:find(q, 1, true) then
                keep = false
            end
        end
        if keep then
            table.insert(results, item)
        end
    end
    return results
end

function Loader:_refreshCatalogUI()
    if not self._catalogRefs.results then
        return
    end
    local matched = self:_filterCatalog()
    local favs = self:_getFavoritesMap()
    local disabled = self:_getDisabledMap()

    if #matched == 0 then
        self._catalogRefs.results:SetDesc("No matching plugins.")
    else
        local lines = {}
        local limit = math.min(#matched, 15)
        for i = 1, limit do
            local p = matched[i]
            local star = favs[p.id] and "[*] " or ""
            local off = disabled[p.id] and " [OFF]" or ""
            table.insert(
                lines,
                string.format(
                    "%s%s v%s | %s | %s%s",
                    star,
                    tostring(p.name or p.id),
                    tostring(p.version or "1.0.0"),
                    tostring(p.category or "Utility"),
                    tostring(p.game or "Universal"),
                    off
                )
            )
        end
        if #matched > limit then
            table.insert(lines, string.format("... +%d more", #matched - limit))
        end
        self._catalogRefs.results:SetDesc(table.concat(lines, "\n"))
    end

    -- Refresh selected plugin details
    if self._catalogRefs.details then
        local sel = nil
        local selId = self._catalogState.selectedId
        for _, p in ipairs(self._catalogItems) do
            if p.id == selId then
                sel = p
                break
            end
        end
        if not sel then
            sel = matched[1]
            self._catalogState.selectedId = sel and sel.id or nil
        end
        if sel then
            local statusStr = disabled[sel.id] and "Disabled" or tostring(sel.validationStatus or "published")
            local favStr = favs[sel.id] and "Yes" or "No"
            local depsStr = (type(sel.dependencies) == "table" and #sel.dependencies > 0)
                and table.concat(sel.dependencies, ", ")
                or "None"
            self._catalogRefs.details:SetDesc(string.format(
                "%s (v%s) by %s\nCategory: %s | Game: %s | Status: %s\nFavorite: %s | Deps: %s",
                tostring(sel.name or sel.id),
                tostring(sel.version or "1.0.0"),
                tostring(sel.author or "Sofwan.GG"),
                tostring(sel.category or "Utility"),
                tostring(sel.game or "Universal"),
                statusStr,
                favStr,
                depsStr
            ))
        else
            self._catalogRefs.details:SetDesc("Select a plugin to view details.")
        end
    end
end

function Loader:BuildCatalogTab()
    local tab = self._ui:GetOrCreateTab("Catalog", "layout-grid")
    local filterSec = self._ui:GetOrCreateSection(tab, "Browse")
    local listSec = self._ui:GetOrCreateSection(tab, "Plugins")
    local detailSec = self._ui:GetOrCreateSection(tab, "Details")
    local catCtx = self:_createContext("Catalog", self._maid)

    self._ui:AddElement(filterSec, {
        Type = "Input",
        Id = "catalog_search",
        Title = "Search",
        Placeholder = "Name, category, game, tag...",
        Save = false,
        Callback = function(text)
            self._catalogState.query = tostring(text or "")
            self:_refreshCatalogUI()
        end,
    }, catCtx)

    self._ui:AddElement(filterSec, {
        Type = "Dropdown",
        Id = "catalog_category",
        Title = "Category",
        Options = { "All", "Admin", "Farming", "Combat", "Utility", "Movement", "Teleport", "Interface", "Performance", "Universal", "Other" },
        Default = "All",
        Save = false,
        Callback = function(val)
            self._catalogState.category = tostring(val or "All")
            self:_refreshCatalogUI()
        end,
    }, catCtx)

    self._ui:AddElement(filterSec, {
        Type = "Toggle",
        Id = "catalog_compat_only",
        Title = "Compatible Only",
        Default = false,
        Save = false,
        Callback = function(enabled)
            self._catalogState.compatibleOnly = enabled == true
            self:_refreshCatalogUI()
        end,
    }, catCtx)

    self._ui:AddElement(filterSec, {
        Type = "Toggle",
        Id = "catalog_fav_only",
        Title = "Favorites Only",
        Default = false,
        Save = false,
        Callback = function(enabled)
            self._catalogState.favoritesOnly = enabled == true
            self:_refreshCatalogUI()
        end,
    }, catCtx)

    self._catalogRefs.results = self._ui:AddElement(listSec, {
        Type = "Paragraph",
        Id = "catalog_results",
        Title = string.format("Catalog (%d)", #self._catalogItems),
        Content = "Loading...",
    }, catCtx)

    local idOptions = {}
    for _, item in ipairs(self._catalogItems) do
        table.insert(idOptions, tostring(item.id))
    end
    if #idOptions > 0 then
        self._catalogState.selectedId = idOptions[1]
        self._ui:AddElement(detailSec, {
            Type = "Dropdown",
            Id = "catalog_select_plugin",
            Title = "Plugin",
            Options = idOptions,
            Default = idOptions[1],
            Save = false,
            Callback = function(val)
                self._catalogState.selectedId = tostring(val or "")
                self:_refreshCatalogUI()
            end,
        }, catCtx)
    end

    self._catalogRefs.details = self._ui:AddElement(detailSec, {
        Type = "Paragraph",
        Id = "catalog_details",
        Title = "Plugin Info",
        Content = "Select a plugin to view details.",
    }, catCtx)

    self._ui:AddElement(detailSec, {
        Type = "Button",
        Id = "catalog_toggle_fav",
        Title = "Toggle Favorite",
        Icon = "star",
        Save = false,
        Callback = function()
            local sid = self._catalogState.selectedId
            if not sid then return end
            local isFav = self:_toggleFavorite(sid)
            self:_refreshCatalogUI()
            self._ui:Notify("Catalog", sid .. (isFav and " favorited." or " unfavorited."), 2)
        end,
    }, catCtx)

    self._ui:AddElement(detailSec, {
        Type = "Button",
        Id = "catalog_toggle_enable",
        Title = "Enable / Disable Plugin",
        Icon = "power",
        Save = false,
        Callback = function()
            local sid = self._catalogState.selectedId
            if not sid then return end
            local disabledMap = self:_getDisabledMap()
            local nextDisabled = not (disabledMap[sid] == true)
            self:_setPluginDisabled(sid, nextDisabled)
            self:_refreshCatalogUI()
            self._ui:Notify("Catalog", sid .. (nextDisabled and " disabled (Reload to apply)." or " enabled (Reload to apply)."), 3)
        end,
    }, catCtx)

    self:_refreshCatalogUI()
end

function Loader:_refreshDiagnosticsLabels()
    if not self._diagRefs.summary then
        return
    end
    local stats = self._state:GetStats()
    local counts = self._logger:GetCounts()
    local cacheInfo = ""
    if self._cache then
        local cs = self._cache:GetStats()
        cacheInfo = string.format(" | Cache %d (%s)", cs.cachedPlugins, cs.diskSupported and "Disk" or "Mem")
    end
    local summaryText = string.format(
        "%dU | %dG | %dA | %d Skip | %d Quar | %d Fail\n%d logs (%d err)%s",
        stats.universal,
        stats.games,
        stats.external,
        stats.skipped,
        stats.quarantined or 0,
        stats.failed,
        counts.TOTAL,
        counts.ERROR,
        cacheInfo
    )
    self._diagRefs.summary:SetDesc(summaryText)

    local lines = {}
    if self._security then
        for _, q in ipairs(self._security:GetQuarantined()) do
            table.insert(lines, string.format("[QUAR] %s: %s", q.id, q.reason))
        end
    end
    for _, err in ipairs(self._logger:GetRecentErrors(6)) do
        table.insert(lines, string.format("[%s] %s: %s", err.time, err.source, err.message))
    end
    if #lines == 0 then
        self._diagRefs.errors:SetDesc("All healthy")
    else
        self._diagRefs.errors:SetDesc(table.concat(lines, "\n"))
    end
end

function Loader:BuildSystemTabs()
    if self:_isCancelled() then
        return
    end
    self:BuildCatalogTab()
    if self._autoUI and type(self._autoUI.BuildManualEditorTab) == "function" then
        self._autoUI:BuildManualEditorTab(self:_createContext("UI Editor", self._maid))
    end

    local settingsTab = self._ui:GetOrCreateTab("Settings", "settings")
    local fwSection = self._ui:GetOrCreateSection(settingsTab, "System")
    local infoSection = self._ui:GetOrCreateSection(settingsTab, "Runtime")
    local sysCtx = self:_createContext("Settings", self._maid)

    if self._updater then
        self._ui:AddElement(fwSection, {
            Type = "Dropdown",
            Id = "settings_release_channel",
            Title = "Channel",
            Options = self._updater:GetChannels(),
            Default = self._updater:GetChannel(),
            Save = false,
            Callback = function(ch)
                self._updater:SetChannel(ch)
                self._state:SetChannel(ch)
                self._ui:Notify("Updater", "Channel set to " .. tostring(ch), 2.5)
            end,
        }, sysCtx)

        self._ui:AddElement(fwSection, {
            Type = "Button",
            Id = "settings_check_updates",
            Title = "Check Updates",
            Icon = "download",
            Save = false,
            Callback = function()
                local preview, err = self._updater:CheckUpdates()
                if not preview then
                    self._ui:Notify("Updater", tostring(err or "Unable to check updates"), 3.5)
                    return
                end
                self._ui:Notify("Updater", self._updater:FormatPreview(preview), 5)
            end,
        }, sysCtx)
    end

    self._ui:AddElement(fwSection, {
        Type = "Button",
        Id = "settings_reload",
        Title = "Reload / Update",
        Icon = "refresh-cw",
        Save = false,
        Callback = function()
            if type(self._reloadCallback) == "function" then
                self._ui:Notify("Sofwan.gg", "Updating...", 2)
                task.spawn(self._reloadCallback)
            end
        end,
    }, sysCtx)

    if self._updater then
        self._ui:AddElement(fwSection, {
            Type = "Button",
            Id = "settings_rollback",
            Title = "Rollback",
            Icon = "history",
            Save = false,
            Callback = function()
                if not self._updater:HasRollback() then
                    self._ui:Notify("Updater", "No previous snapshot available.", 2.5)
                    return
                end
                local ok, err = self._updater:Rollback()
                self._ui:Notify("Updater", ok and "Rolled back." or ("Rollback failed: " .. tostring(err)), 3)
            end,
        }, sysCtx)
    end

    if self._cache then
        self._ui:AddElement(fwSection, {
            Type = "Button",
            Id = "settings_clear_cache",
            Title = "Clear Cache",
            Icon = "trash",
            Save = false,
            Callback = function()
                self._cache:ClearAll()
                self._ui:Notify("Cache", "Cleared.", 2)
            end,
        }, sysCtx)
    end

    self._ui:AddElement(fwSection, {
        Type = "Button",
        Id = "settings_save_config",
        Title = "Save Config",
        Icon = "save",
        Save = false,
        Callback = function()
            local ok = self._config:Save()
            self._ui:Notify("Config", ok and "Saved." or "Save failed.", 2)
        end,
    }, sysCtx)

    self._ui:AddElement(fwSection, {
        Type = "Button",
        Id = "settings_reset_config",
        Title = "Reset Config",
        Icon = "rotate-ccw",
        Save = false,
        Callback = function()
            self._ui:Confirm({
                Icon = "rotate-ccw",
                Title = "Reset Config?",
                Content = "Clear saved settings for this game?",
                ConfirmText = "Reset",
                CancelText = "Cancel",
                OnConfirm = function()
                    self._config:Reset()
                    self._ui:Notify("Config", "Cleared.", 2)
                end,
            })
        end,
    }, sysCtx)

    self._ui:AddElement(fwSection, {
        Type = "Button",
        Id = "settings_unload",
        Title = "Unload",
        Icon = "power",
        Save = false,
        Callback = function()
            self._ui:Confirm({
                Icon = "power",
                Title = "Unload UI?",
                Content = "Stop loops and close Sofwan.gg?",
                ConfirmText = "Unload",
                CancelText = "Cancel",
                OnConfirm = function()
                    if type(self._unloadCallback) == "function" then
                        task.spawn(self._unloadCallback)
                    end
                end,
            })
        end,
    }, sysCtx)

    local persistenceMode = self._config:IsPersistent() and "Local" or "Memory"
    local cacheMode = (self._cache and self._cache:IsDiskSupported()) and "Disk" or "Memory"

    self._ui:AddElement(infoSection, {
        Type = "Paragraph",
        Id = "settings_runtime_info",
        Title = "Sofwan.gg",
        Content = string.format(
            "v%s (%s) | Build %s (%s) | %s\nPlace %s | Game %s | Config %s | Cache %s",
            self._state:GetVersion(),
            self._state:GetChannel(),
            self._state:GetBuildId(),
            self._sourceMode,
            self._logger.GetExecutorName(),
            tostring(game.PlaceId),
            tostring(game.GameId),
            persistenceMode,
            cacheMode
        ),
    }, sysCtx)

    self._ui:AddElement(infoSection, {
        Type = "Button",
        Id = "settings_copy_ids",
        Title = "Copy PlaceId / GameId",
        Icon = "copy",
        Save = false,
        Callback = function()
            local infoText = string.format("PlaceId: %s | GameId: %s", tostring(game.PlaceId), tostring(game.GameId))
            local clipFn = (typeof(setclipboard) == "function" and setclipboard)
                or (typeof(toclipboard) == "function" and toclipboard)
            if clipFn and pcall(clipFn, infoText) then
                self._ui:Notify("Runtime", "Copied: " .. infoText, 2.5)
            else
                self._ui:Notify("Runtime", infoText, 4)
            end
        end,
    }, sysCtx)

    local diagTab = self._ui:GetOrCreateTab("Diagnostics", "activity")
    local summarySec = self._ui:GetOrCreateSection(diagTab, "Status")
    local errorsSec = self._ui:GetOrCreateSection(diagTab, "Errors")
    local actionsSec = self._ui:GetOrCreateSection(diagTab, "Actions")
    local diagCtx = self:_createContext("Diagnostics", self._maid)

    self._diagRefs.summary = self._ui:AddElement(summarySec, {
        Type = "Paragraph",
        Id = "diag_overview",
        Title = "Overview",
        Content = "Loading...",
    }, diagCtx)

    self._diagRefs.errors = self._ui:AddElement(errorsSec, {
        Type = "Paragraph",
        Id = "diag_feed",
        Title = "Feed",
        Content = "All healthy",
    }, diagCtx)

    self._ui:AddElement(actionsSec, {
        Type = "Button",
        Id = "diag_copy_report",
        Title = "Salin Laporan",
        Icon = "copy",
        Save = false,
        Callback = function()
            self._logger:CopyReport(self._ui, {
                BuildId = self._state:GetBuildId(),
                Stats = self._state:GetStats(),
            })
        end,
    }, diagCtx)

    self._ui:AddElement(actionsSec, {
        Type = "Button",
        Id = "diag_clear_log",
        Title = "Clear Log",
        Icon = "trash-2",
        Save = false,
        Callback = function()
            self._logger:Clear()
            self:_refreshDiagnosticsLabels()
            self._ui:Notify("Diagnostics", "Cleared.", 2)
        end,
    }, diagCtx)

    self:_refreshDiagnosticsLabels()

    local refreshing = false
    self._logger:SetOnLog(function(entry)
        if refreshing or not self._diagRefs.summary then
            return
        end
        if entry.level == "ERROR" or entry.level == "WARN" then
            refreshing = true
            task.defer(function()
                pcall(function() self:_refreshDiagnosticsLabels() end)
                refreshing = false
            end)
        end
    end)

    self._maid:GiveTask(function()
        self._logger:SetOnLog(nil)
    end)

    if self._uiStudio and type(self._uiStudio.MountTab) == "function" then
        pcall(function()
            self._uiStudio:MountTab(self._ui, self:_createContext("UIStudio", self._maid), { TabName = "UI Studio" })
        end)
    end
end

function Loader:LoadAll()
    local nonce = tostring(os.time()) .. "-" .. tostring(math.random(1000, 9999))
    local indexData = nil

    if type(self._fetchIndex) == "function" then
        local okIdx, idx = pcall(self._fetchIndex)
        if okIdx and type(idx) == "table" then
            indexData = idx
        end
    end

    if not indexData then
        if type(self._indexPath) ~= "string" or self._indexPath == "" then
            self._logger:Error("bootstrap", "Module index unavailable.")
            self._ui:Notify("Loader Error", "Unable to initialize module index.", 5)
            self:BuildSystemTabs()
            return false
        end
        local okRaw, rawIndex = pcall(self._fetchRaw, self._indexPath, nonce)
        if not okRaw or type(rawIndex) ~= "string" then
            self._logger:Error("bootstrap", "Failed to load module index.")
            self._ui:Notify("Loader Error", "Unable to initialize module index.", 5)
            self:BuildSystemTabs()
            return false
        end
        local okDecode, decoded = pcall(function()
            return HttpService:JSONDecode(rawIndex)
        end)
        if not okDecode or type(decoded) ~= "table" then
            self._logger:Error("bootstrap", "Invalid module index payload.")
            self._ui:Notify("Loader Error", "Module index format error.", 5)
            self:BuildSystemTabs()
            return false
        end
        indexData = decoded
    end

    if indexData.source_mode then
        self._sourceMode = tostring(indexData.source_mode)
    end

    local buildId = tostring(indexData.build_id or nonce) .. "-" .. tostring(math.random(100, 999))
    self._state:SetBuildId(tostring(indexData.build_id or "2.0.0"))
    self._state:SetVersion(tostring(indexData.version or "2.0.0"))
    if indexData.channel then
        self._state:SetChannel(tostring(indexData.channel))
    end

    -- Record pre-quarantined entries from registry validation
    for _, q in ipairs(indexData.quarantined or {}) do
        local qid = tostring(q.id or q.name or "plugin")
        local reason = (type(q.validationErrors) == "table" and table.concat(q.validationErrors, "; "))
            or tostring(q.reason or "Validation failed")
        if self._security then
            self._security:Quarantine(qid, reason)
        end
        self._state:RecordQuarantined("registry", tostring(q.name or qid), reason)
    end

    -- Build catalog items from indexData.plugins (or synthesize from buckets)
    local catalog = {}
    if type(indexData.plugins) == "table" and #indexData.plugins > 0 then
        for _, p in ipairs(indexData.plugins) do
            table.insert(catalog, p)
        end
    else
        for _, bucket in ipairs({ "universal", "games", "external" }) do
            for _, entry in ipairs(indexData[bucket] or {}) do
                table.insert(catalog, {
                    id = entry.id or (bucket .. "." .. tostring(entry.name)),
                    name = entry.title or prettifyName(entry.name),
                    category = entry.category or "Utility",
                    version = entry.version or "1.0.0",
                    author = "Sofwan.GG",
                    game = "Universal",
                    placeIds = entry.ids or {},
                    gameIds = {},
                    dependencies = entry.dependencies or {},
                    validationStatus = entry.validationStatus or "published",
                    sourceBucket = bucket,
                })
            end
        end
    end
    self._catalogItems = catalog
    self._state:SetCatalog(catalog)

    -- Resolve dependency ordering across universal + game plugins
    local allModRecords = {}
    local bucketById = {}
    for _, entry in ipairs(indexData.universal or {}) do
        local recId = tostring(entry.id or ("universal." .. tostring(entry.name)))
        entry.id = recId
        bucketById[recId] = "universal"
        table.insert(allModRecords, entry)
    end
    for _, entry in ipairs(indexData.games or {}) do
        local recId = tostring(entry.id or ("games." .. tostring(entry.name)))
        entry.id = recId
        bucketById[recId] = "games"
        table.insert(allModRecords, entry)
    end

    local resolvedEntries = allModRecords
    if self._dependency and #allModRecords > 0 then
        local depRes = self._dependency:Resolve(allModRecords)
        for pid, errs in pairs(depRes.errors or {}) do
            local reason = table.concat(errs, "; ")
            if self._security then
                self._security:Quarantine(pid, reason)
            end
            self._state:RecordQuarantined(bucketById[pid] or "module", pid, reason)
            self._logger:Error(pid, "Quarantined (dependency): " .. reason)
        end
        resolvedEntries = depRes.ordered
    end

    local loadedItems = {}
    for _, entry in ipairs(resolvedEntries) do
        if self:_isCancelled() then
            return false
        end
        local cat = bucketById[entry.id] or "universal"
        local item = self:_fetchModule(cat, entry, buildId)
        if item then
            table.insert(loadedItems, item)
        end
    end

    -- Preserve topological order first, then explicit module Order
    for _, item in ipairs(loadedItems) do
        if self:_isCancelled() then
            return false
        end
        self:_mountModule(item)
    end

    for _, entry in ipairs(indexData.external or {}) do
        if self:_isCancelled() then
            return false
        end
        entry.id = entry.id or ("external." .. tostring(entry.name))
        self:_loadExternal(entry, buildId)
    end

    if self:_isCancelled() then
        return false
    end

    -- Prune stale cached plugins no longer in active index
    if self._cache then
        local activeIds = {}
        for _, p in ipairs(catalog) do
            if p.id then table.insert(activeIds, p.id) end
        end
        self._cache:Prune(activeIds)
    end

    self:BuildSystemTabs()
    if self._ui and type(self._ui.SelectTab) == "function" then
        self._ui:SelectTab(1)
    end
    return true
end

return Loader
