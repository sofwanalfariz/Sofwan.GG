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

local function deriveTitleFromUrl(url)
    local clean = tostring(url or ""):gsub("%?.*$", ""):gsub("/+$", "")
    local lastSeg = clean:match("/([^/]+)$") or clean:match("://([^/]+)") or "Script"
    lastSeg = lastSeg:gsub("%%20", " ")
    if string.lower(lastSeg) == "source" or string.lower(lastSeg) == "main.lua" or string.lower(lastSeg) == "raw" then
        local prevSeg = clean:match("/([^/]+)/[^/]+$")
        if prevSeg and prevSeg ~= "" then
            lastSeg = prevSeg
        end
    end
    return prettifyName(lastSeg)
end

local TAB_HINTS = {
    { keywords = { "speed", "walk", "jump", "noclip", "fly", "dash", "sprint", "move" }, tab = "Movement", icon = "footprints" },
    { keywords = { "day", "night", "light", "fog", "esp", "cam", "fov", "bright", "sky", "visual" }, tab = "Visuals", icon = "eye" },
    { keywords = { "aim", "combat", "hit", "kill", "parry", "pvp", "weapon" }, tab = "Combat", icon = "crosshair" },
    { keywords = { "farm", "collect", "quest", "teleport", "tp", "grind" }, tab = "Farm", icon = "zap" },
    { keywords = { "admin", "hub", "addon", "script" }, tab = "Addons", icon = "terminal" },
}

local function inferTabAndIcon(rawName, groupName)
    local haystack = string.lower(tostring(rawName or "") .. " " .. tostring(groupName or ""))
    for _, rule in ipairs(TAB_HINTS) do
        for _, kw in ipairs(rule.keywords) do
            if haystack:find(kw, 1, true) then
                return rule.tab, rule.icon
            end
        end
    end
    return "Universal", "sparkles"
end

local function parseIdNumbers(rawText)
    local seen = {}
    local ids = {}
    for digits in tostring(rawText or ""):gmatch("%d+") do
        local num = tonumber(digits)
        if num and not seen[num] then
            seen[num] = true
            table.insert(ids, num)
        end
    end
    return ids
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

local function isMetaTagLine(line)
    local trimmed = trim(line)
    if trimmed == "" then
        return true, nil, nil
    end
    local body = trimmed:match("^%-%-%s*(.*)$")
        or trimmed:match("^#%s*(.*)$")
        or trimmed:match("^//%s*(.*)$")
    if not body then
        return false, nil, nil
    end
    local tag, val = body:match("^@([%w_%-]+)%s*:%s*(.*)$")
    if tag then
        return true, string.lower(tag), trim(val)
    end
    return false, nil, nil
end

local function parseMetaAndBody(source)
    local normalized = tostring(source or ""):gsub("\r\n", "\n"):gsub("\r", "\n")
    local lines = {}
    for line in (normalized .. "\n"):gmatch("(.-)\n") do
        table.insert(lines, line)
    end

    local meta = { ids = {} }
    local idSeen = {}
    local maxScan = math.min(#lines, 25)
    for i = 1, maxScan do
        local _, tag, val = isMetaTagLine(lines[i])
        if tag and val and val ~= "" then
            if tag == "title" and not meta.title then
                meta.title = val
            elseif (tag == "group" or tag == "section") and not meta.group then
                meta.group = val
            elseif tag == "tab" and not meta.tab then
                meta.tab = val
            elseif tag == "icon" and not meta.icon then
                meta.icon = val
            elseif tag == "desc" and not meta.desc then
                meta.desc = val
            elseif tag == "order" and not meta.order then
                meta.order = tonumber(val)
            elseif tag == "placeid" or tag == "gameid" or tag == "ids" then
                for _, num in ipairs(parseIdNumbers(val)) do
                    if not idSeen[num] then
                        idSeen[num] = true
                        table.insert(meta.ids, num)
                    end
                end
            end
        end
    end

    local startIdx = 1
    while startIdx <= #lines do
        local isHeader = isMetaTagLine(lines[startIdx])
        local trimmed = trim(lines[startIdx])
        if isHeader or trimmed:sub(1, 1) == "#" then
            startIdx = startIdx + 1
        else
            break
        end
    end

    local bodyLines = {}
    for i = startIdx, #lines do
        table.insert(bodyLines, lines[i])
    end
    local cleanBody = trim(table.concat(bodyLines, "\n"))
    return meta, cleanBody
end

local function extractSingleUrl(cleanBody)
    if cleanBody == "" then
        return nil
    end
    if not cleanBody:find("\n") and cleanBody:match("^https?://%S+$") then
        return cleanBody
    end

    local nonComment = {}
    for line in (cleanBody .. "\n"):gmatch("(.-)\n") do
        local t = trim(line)
        if t ~= ""
            and t:sub(1, 2) ~= "--"
            and t:sub(1, 1) ~= "#"
            and t:sub(1, 2) ~= "//" then
            table.insert(nonComment, t)
        end
    end
    if #nonComment == 1 and nonComment[1]:match("^https?://%S+$") then
        return nonComment[1]
    end
    return nil
end

local function looksLikeModuleContract(source)
    local stripped = source:gsub("%-%-%[%[.-%]%]", ""):gsub("%-%-[^\n]*", "")
    if stripped:match("return%s+function%s*%(") ~= nil then
        return true
    end
    if stripped:match("return%s*{") ~= nil then
        return stripped:match("Elements%s*=") ~= nil
            or stripped:match("Name%s*=") ~= nil
            or stripped:match("Tab%s*=") ~= nil
            or stripped:match("Init%s*=") ~= nil
            or stripped:match("__sofwan_quick_list%s*=") ~= nil
    end
    if stripped:match("return%s+[%a_][%w_]*%s*$") ~= nil then
        return stripped:match("Elements%s*=") ~= nil
            or stripped:match("__sofwan_quick_list%s*=") ~= nil
    end
    return false
end

local function parseQuickListText(source, defaultGroup)
    local normalized = tostring(source or ""):gsub("\r\n", "\n"):gsub("\r", "\n")
    local currentGroup = tostring(defaultGroup or "Quick Addons")
    local sectionIds = {}
    local items = {}

    for rawLine in (normalized .. "\n"):gmatch("(.-)\n") do
        local line = trim(rawLine)
        if line ~= ""
            and line:sub(1, 1) ~= "#"
            and line:sub(1, 2) ~= "--"
            and line:sub(1, 2) ~= "//" then
            local secHeader = line:match("^%[(.-)%]$")
            if secHeader then
                local secName, secIdPart = secHeader:match("^(.-)%s*|%s*(.+)$")
                if secName then
                    currentGroup = trim(secName)
                    sectionIds = parseIdNumbers(secIdPart)
                else
                    currentGroup = trim(secHeader)
                    sectionIds = {}
                end
            else
                local titlePart = nil
                local payloadRaw = line
                local lhs, maybeRhs = line:match("^(.-)%s*=%s*(.+)$")
                if lhs and maybeRhs then
                    local lhsClean = trim(lhs)
                    local lhsLow = string.lower(lhsClean)
                    if not lhsLow:match("^https?://")
                        and not lhsLow:match("^loadstring%s*%(")
                        and not lhsLow:match("^local%s+") then
                        titlePart = lhsClean
                        payloadRaw = trim(maybeRhs)
                    end
                end
                local payloadBody, idSuffix = payloadRaw:match("^(.-)%s*|%s*([%d,%s]+)$")
                local entryIds = mergeIdLists(sectionIds, idSuffix and parseIdNumbers(idSuffix) or nil)
                local payload = trim(payloadBody or payloadRaw)

                if payload ~= "" then
                    local isUrl = payload:match("^https?://%S+$") ~= nil
                    local title = titlePart and trim(titlePart) or nil
                    if not title or title == "" then
                        local quotedUrl = payload:match("[\"'](https?://[^\"'%s]+)[\"']")
                        if isUrl then
                            title = deriveTitleFromUrl(payload)
                        elseif quotedUrl then
                            title = deriveTitleFromUrl(quotedUrl)
                        else
                            title = "Script " .. tostring(#items + 1)
                        end
                    end

                    table.insert(items, {
                        title = title,
                        group = currentGroup ~= "" and currentGroup or "Quick Addons",
                        ids = entryIds,
                        isUrl = isUrl,
                        payload = payload,
                    })
                end
            end
        end
    end

    return items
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
        _ui = ui,
        _reloadCallback = deps.ReloadCallback,
        _unloadCallback = deps.UnloadCallback,
        _diagRefs = {},
        _inFlightAddons = {},
    }, Loader)
end

function Loader:_createContext(moduleName, moduleMaid)
    local logger = self._logger
    local ui = self._ui
    return {
        State = self._state,
        Maid = moduleMaid,
        Logger = logger,
        Config = self._config,
        UI = ui,
        ModuleName = moduleName,
        CheckRequires = checkRequires,
        Notify = function(title, content, duration)
            ui:Notify(title, content, duration)
        end,
    }
end

function Loader:_renderModuleTable(category, entry, mod, defaultTab, defaultIcon, meta)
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

    local moduleName = tostring(mod.Name or logSource)
    local groupName = (meta and meta.group) or entry.group
    local inferredTab, inferredIcon = inferTabAndIcon(moduleName, groupName)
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
            for k, v in pairs(el) do
                lockedCopy[k] = v
            end
            lockedCopy.Locked = true
            lockedCopy.LockedTitle = reasonText
            lockedCopy.RunOnLoad = false
            lockedCopy.Save = false
            lockedCopy.Callback = nil

            local sectionName = tostring(el.Section or defaultSection)
            local sectionObj = self._ui:GetOrCreateSection(tabObj, sectionName)
            pcall(function()
                self._ui:AddElement(sectionObj, lockedCopy, ctx)
            end)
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

    self._state:RecordLoaded(category, {
        name = moduleName,
        tab = tabName,
    })
    self._logger:Info(moduleName, "Loaded into tab '" .. tabName .. "'.")
    return true
end

function Loader:_executeRawCode(sourceCode, label)
    local fn, compileErr = loadstring(sourceCode, "@" .. tostring(label))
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
    local category = opts.category or "external"
    local tabName = tostring(opts.tabName or "Addons")
    local tabIcon = opts.tabIcon or "terminal"
    local groupName = tostring(opts.groupName or "Utility")
    local title = tostring(opts.title or "Script")
    local desc = opts.desc
    local addonKey = string.lower(tostring(opts.addonKey or (tabName .. "_" .. title))):gsub("[^%w_]+", "_")
    local isPinned = opts.isPinned
    local runFn = opts.runFn

    local tabObj = self._ui:GetOrCreateTab(tabName, tabIcon)
    local sectionObj = self._ui:GetOrCreateSection(tabObj, groupName)
    local ctx = self:_createContext(title, self._maid:CreateChildMaid())
    local launchedRegistry = getLaunchedRegistry()
    local alreadyLaunched = launchedRegistry[addonKey] == true
    local buttonHandle
    local warnText = (isPinned == false)
        and "External (dynamic) - tidak bisa di-unload."
        or "External - tidak bisa di-unload."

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

    self._state:RecordLoaded(category, { name = title, tab = tabName })
    self._logger:Info(title, "Registered script button in '" .. tabName .. "'.")
end

function Loader:_mountQuickListItems(category, entry, items, defaultTab, defaultIcon, baseKey)
    local count = 0
    for idx, item in ipairs(items) do
        local combinedIds = mergeIdLists(entry.ids, item.ids)
        if #combinedIds > 0 and not matchesGameIds(combinedIds) then
            self._state:RecordSkipped(category, tostring(item.title or "Script"), "Game mismatch")
        else
            local title = tostring(item.title or ("Script " .. tostring(idx)))
            local groupName = tostring(item.group or entry.group or "Quick Addons")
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
                    local okGet, remoteSource = pcall(self._httpGet, targetUrl, 3)
                    if not okGet or type(remoteSource) ~= "string" then
                        self._logger:Error(title, "Unable to fetch script payload.")
                        self._ui:Notify(defaultTab, "Failed: " .. title, 3.5)
                        return false
                    end
                    return self:_executeRawCode(remoteSource, title)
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
                runFn = runFn,
            })
            count = count + 1
        end
    end
    return count
end

function Loader:_fetchModule(category, entry, buildId)
    local fallbackLabel = tostring(entry.title or prettifyName(entry.name))

    if entry.ids and #entry.ids > 0 and not matchesGameIds(entry.ids) then
        self._state:RecordSkipped(category, fallbackLabel, "Game mismatch")
        self._logger:Info(fallbackLabel, "Skipped module (PlaceId/GameId mismatch).")
        return nil
    end

    local okFetch, source = pcall(self._fetchRaw, entry.path, buildId)
    if not okFetch or type(source) ~= "string" then
        self._state:RecordFailed(category, fallbackLabel, "Load failed")
        self._logger:Error(fallbackLabel, "Unable to read module source.")
        return nil
    end

    local meta, cleanBody = parseMetaAndBody(source)
    local label = tostring(meta.title or entry.title or prettifyName(entry.name))
    local combinedIds = mergeIdLists(entry.ids, meta.ids)
    if #combinedIds > 0 and not matchesGameIds(combinedIds) then
        self._state:RecordSkipped(category, label, "Game mismatch")
        self._logger:Info(label, "Skipped module (PlaceId/GameId mismatch).")
        return nil
    end

    local pathLower = string.lower(tostring(entry.path or ""))
    if pathLower:sub(-5) == ".list" then
        if looksLikeModuleContract(cleanBody) then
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

    local singleUrl = extractSingleUrl(cleanBody)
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

    if not looksLikeModuleContract(cleanBody) then
        return {
            kind = "raw_script",
            category = category,
            entry = entry,
            meta = meta,
            label = label,
            source = cleanBody,
            order = meta.order or 70,
        }
    end

    local fn, compileErr = loadstring(source, "@" .. label)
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
    local inferredTab, inferredIcon = inferTabAndIcon(label, groupName)
    local defaultTab = meta.tab or (category == "games" and ("Game: " .. getGameName()) or inferredTab)
    local defaultIcon = meta.icon or (category == "games" and "gamepad-2" or inferredIcon)

    if item.kind == "quick_list_table" then
        self:_mountQuickListItems(category, entry, item.items, defaultTab, defaultIcon, entry.name)
        return
    end

    if item.kind == "quick_list_text" then
        local parsed = parseQuickListText(item.source, groupName or "Scripts")
        self:_mountQuickListItems(category, entry, parsed, defaultTab, defaultIcon, entry.name)
        return
    end

    if item.kind == "url" then
        local targetUrl = item.url
        self:_registerScriptButton({
            category = category,
            tabName = defaultTab,
            tabIcon = defaultIcon,
            groupName = groupName or (category == "games" and "Game Scripts" or "Scripts"),
            title = label,
            desc = meta.desc,
            addonKey = category .. "_" .. tostring(entry.name or label),
            isPinned = entry.pinned,
            runFn = function()
                local okGet, remoteSource = pcall(self._httpGet, targetUrl, 3)
                if not okGet or type(remoteSource) ~= "string" then
                    self._logger:Error(label, "Unable to fetch script payload.")
                    self._ui:Notify(defaultTab, "Failed: " .. label, 3.5)
                    return false
                end
                return self:_executeRawCode(remoteSource, label)
            end,
        })
        return
    end

    if item.kind == "raw_script" then
        local rawSrc = item.source
        self:_registerScriptButton({
            category = category,
            tabName = defaultTab,
            tabIcon = defaultIcon,
            groupName = groupName or (category == "games" and "Game Scripts" or "Scripts"),
            title = label,
            desc = meta.desc,
            addonKey = category .. "_" .. tostring(entry.name or label),
            isPinned = entry.pinned,
            runFn = function()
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

        self._state:RecordLoaded(category, { name = label, tab = defaultTab })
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
    local fallbackTitle = tostring(entry.title or prettifyName(entry.name))
    local addonKey = string.lower(tostring(entry.name or fallbackTitle)):gsub("[^%w_]+", "_")

    if entry.ids and #entry.ids > 0 and not matchesGameIds(entry.ids) then
        self._state:RecordSkipped("external", fallbackTitle, "Game mismatch")
        self._logger:Info(fallbackTitle, "Skipped addon (PlaceId/GameId mismatch).")
        return
    end

    local okFetch, source = pcall(self._fetchRaw, entry.path, buildId)
    if not okFetch or type(source) ~= "string" then
        self._state:RecordFailed("external", fallbackTitle, "Load failed")
        self._logger:Error(fallbackTitle, "Unable to load addon source.")
        return
    end

    local meta, cleanBody = parseMetaAndBody(source)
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
        if looksLikeModuleContract(cleanBody) then
            local fn = loadstring(cleanBody, "@" .. title)
            if fn then
                local okExec, res = xpcall(fn, debug.traceback)
                if okExec and type(res) == "table" and res.__sofwan_quick_list then
                    self:_mountQuickListItems("external", entry, res.items or {}, tabName, tabIcon, addonKey)
                    return
                end
            end
        end
        local parsed = parseQuickListText(source, groupName)
        self:_mountQuickListItems("external", entry, parsed, tabName, tabIcon, addonKey)
        return
    end

    if cleanBody == "" then
        return
    end

    local singleUrl = extractSingleUrl(cleanBody)
    if singleUrl then
        self:_registerScriptButton({
            category = "external",
            tabName = tabName,
            tabIcon = tabIcon,
            groupName = groupName,
            title = title,
            desc = meta.desc,
            addonKey = addonKey,
            isPinned = isPinned,
            runFn = function()
                local okGet, remoteSource = pcall(self._httpGet, singleUrl, 3)
                if not okGet or type(remoteSource) ~= "string" then
                    self._logger:Error(title, "Unable to fetch addon payload.")
                    self._ui:Notify(tabName, "Failed: " .. title, 3.5)
                    return false
                end
                return self:_executeRawCode(remoteSource, title)
            end,
        })
        return
    end

    if looksLikeModuleContract(cleanBody) then
        local fn, compileErr = loadstring(source, "@" .. title)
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
        tabName = tabName,
        tabIcon = tabIcon,
        groupName = groupName,
        title = title,
        desc = meta.desc,
        addonKey = addonKey,
        isPinned = isPinned,
        runFn = function()
            return self:_executeRawCode(cleanBody, title)
        end,
    })
end

function Loader:_refreshDiagnosticsLabels()
    if not self._diagRefs.summary then
        return
    end

    local stats = self._state:GetStats()
    local counts = self._logger:GetCounts()
    local summaryText = string.format(
        "%dU | %dG | %dA | %d Skip | %d Fail\n%d logs (%d err)",
        stats.universal,
        stats.games,
        stats.external,
        stats.skipped,
        stats.failed,
        counts.TOTAL,
        counts.ERROR
    )
    self._diagRefs.summary:SetDesc(summaryText)

    local recentErrors = self._logger:GetRecentErrors(6)
    if #recentErrors == 0 then
        self._diagRefs.errors:SetDesc("All healthy")
    else
        local lines = {}
        for _, err in ipairs(recentErrors) do
            table.insert(lines, string.format("[%s] %s: %s", err.time, err.source, err.message))
        end
        self._diagRefs.errors:SetDesc(table.concat(lines, "\n"))
    end
end

function Loader:BuildSystemTabs()
    local settingsTab = self._ui:GetOrCreateTab("Settings", "settings")
    local fwSection = self._ui:GetOrCreateSection(settingsTab, "System")
    local infoSection = self._ui:GetOrCreateSection(settingsTab, "Runtime")
    local sysCtx = self:_createContext("Settings", self._maid)

    self._ui:AddElement(fwSection, {
        Type = "Button",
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

    self._ui:AddElement(fwSection, {
        Type = "Button",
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

    self._ui:AddElement(infoSection, {
        Type = "Paragraph",
        Title = "Sofwan.gg",
        Content = string.format(
            "Build %s (%s) | %s\nPlace %s | Game %s | %s",
            self._state:GetBuildId(),
            self._sourceMode,
            self._logger.GetExecutorName(),
            tostring(game.PlaceId),
            tostring(game.GameId),
            persistenceMode
        ),
    }, sysCtx)

    self._ui:AddElement(infoSection, {
        Type = "Button",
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
        Title = "Overview",
        Content = "Loading...",
    }, diagCtx)

    self._diagRefs.errors = self._ui:AddElement(errorsSec, {
        Type = "Paragraph",
        Title = "Feed",
        Content = "All healthy",
    }, diagCtx)

    self._ui:AddElement(actionsSec, {
        Type = "Button",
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
                pcall(function()
                    self:_refreshDiagnosticsLabels()
                end)
                refreshing = false
            end)
        end
    end)

    self._maid:GiveTask(function()
        self._logger:SetOnLog(nil)
    end)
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
    self._state:SetBuildId(tostring(indexData.build_id or "1.0.0"))

    local loadedItems = {}
    for _, entry in ipairs(indexData.universal or {}) do
        local item = self:_fetchModule("universal", entry, buildId)
        if item then
            table.insert(loadedItems, item)
        end
    end

    for _, entry in ipairs(indexData.games or {}) do
        local item = self:_fetchModule("games", entry, buildId)
        if item then
            table.insert(loadedItems, item)
        end
    end

    table.sort(loadedItems, function(a, b)
        if a.order ~= b.order then
            return a.order < b.order
        end
        return a.label < b.label
    end)

    for _, item in ipairs(loadedItems) do
        self:_mountModule(item)
    end

    for _, entry in ipairs(indexData.external or {}) do
        self:_loadExternal(entry, buildId)
    end

    self:BuildSystemTabs()
    if self._ui and type(self._ui.SelectTab) == "function" then
        self._ui:SelectTab(1)
    end
    return true
end

return Loader
