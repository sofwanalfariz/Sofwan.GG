--[[
    core/loader.lua
    Auto-discovery engine, Smart Content Sniffer, game filter, and system tab builder.
]]

local HttpService = game:GetService("HttpService")
local MarketplaceService = game:GetService("MarketplaceService")

local Loader = {}
Loader.__index = Loader

local cachedGameName = nil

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
    clean = clean:gsub("%.lua[u]?$", ""):gsub("%.txt$", "")
    clean = clean:gsub("[_%-]+", " ")
    clean = clean:gsub("(%a)([%w']*)", function(first, rest)
        return string.upper(first) .. rest
    end)
    return trim(clean)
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

local function moduleMatchesCurrentGame(mod, manifestIds)
    if manifestIds and #manifestIds > 0 and not matchesGameIds(manifestIds) then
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

local function looksLikeModuleContract(source)
    local stripped = source:gsub("%-%-%[%[.-%]%]", ""):gsub("%-%-[^\n]*", "")
    local hasReturnTable = stripped:match("return%s*{") ~= nil
    local hasContractKey = stripped:match("Elements%s*=") ~= nil
        or stripped:match("Name%s*=") ~= nil
        or stripped:match("Tab%s*=") ~= nil
    return hasReturnTable and hasContractKey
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

function Loader.new(deps)
    return setmetatable({
        _fetchRaw = deps.FetchRaw,
        _maid = deps.Maid,
        _logger = deps.Logger,
        _state = deps.State,
        _config = deps.Config,
        _ui = deps.UI,
        _reloadCallback = deps.ReloadCallback,
        _unloadCallback = deps.UnloadCallback,
        _diagRefs = {},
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
        Notify = function(title, content, duration)
            ui:Notify(title, content, duration)
        end,
    }
end

function Loader:_renderModuleTable(category, entry, mod, defaultTab, defaultIcon)
    if mod.Enabled == false then
        self._state:RecordSkipped(category, entry.path, "Module disabled (Enabled = false)")
        self._logger:Info(entry.path, "Skipped because Enabled = false")
        return true
    end

    if not moduleMatchesCurrentGame(mod, entry.ids) then
        self._state:RecordSkipped(category, entry.path, "PlaceId/GameId mismatch")
        self._logger:Info(entry.path, "Skipped module for current PlaceId/GameId.")
        return true
    end

    local moduleName = tostring(mod.Name or prettifyName(entry.name))
    local moduleMaid = self._maid:CreateChildMaid()
    local ctx = self:_createContext(moduleName, moduleMaid)

    if type(mod.Init) == "function" then
        local okInit, initErr = xpcall(function()
            mod.Init(ctx)
        end, debug.traceback)
        if not okInit then
            moduleMaid:DoCleaning()
            self._state:RecordFailed(category, entry.path, initErr)
            self._logger:Error(entry.path, "Init failed: " .. tostring(initErr))
            return false
        end
    end

    local tabName = tostring(mod.Tab or defaultTab or "Universal")
    local tabIcon = mod.TabIcon or defaultIcon or "sliders-horizontal"
    local tabObj = self._ui:GetOrCreateTab(tabName, tabIcon)

    local elements = sortElements(mod.Elements or {})
    for _, el in ipairs(elements) do
        local sectionName = tostring(el.Section or mod.Section or moduleName)
        local sectionObj = self._ui:GetOrCreateSection(tabObj, sectionName)
        local okRender, renderErr = xpcall(function()
            self._ui:AddElement(sectionObj, el, ctx)
        end, debug.traceback)
        if not okRender then
            self._logger:Error(entry.path, "Element render error (" .. tostring(el.Title) .. "): " .. tostring(renderErr))
        end
    end

    self._state:RecordLoaded(category, {
        name = moduleName,
        path = entry.path,
        tab = tabName,
    })
    self._logger:Info(entry.path, "Loaded module '" .. moduleName .. "' into tab '" .. tabName .. "'.")
    return true
end

function Loader:_executeRawCode(sourceCode, chunkName, label)
    local fn, compileErr = loadstring(sourceCode, "@" .. chunkName)
    if not fn then
        self._logger:Error(chunkName, "Compile error: " .. tostring(compileErr))
        self._ui:Notify("External Script Error", label .. ": compile error", 4)
        return
    end

    local okExec, execErr = xpcall(fn, debug.traceback)
    if not okExec then
        self._logger:Error(chunkName, "Runtime error: " .. tostring(execErr))
        self._ui:Notify("External Script Error", label .. ": execution failed", 4)
    else
        self._logger:Info(chunkName, "Executed external script: " .. label)
        self._ui:Notify("External Script", label .. " launched.", 3)
    end
end

function Loader:_loadUniversalOrGame(category, entry, buildId)
    local defaultTab = category == "games" and ("Game: " .. getGameName()) or "Universal"
    local defaultIcon = category == "games" and "gamepad-2" or "sparkles"

    if category == "games" and entry.ids and #entry.ids > 0 and not matchesGameIds(entry.ids) then
        self._state:RecordSkipped(category, entry.path, "Manifest IDs do not match current game")
        self._logger:Info(entry.path, "Skipped game module (PlaceId/GameId mismatch).")
        return
    end

    local okFetch, source = pcall(self._fetchRaw, entry.path, buildId)
    if not okFetch or type(source) ~= "string" then
        self._state:RecordFailed(category, entry.path, source)
        self._logger:Error(entry.path, "HTTP fetch failed: " .. tostring(source))
        return
    end

    local fn, compileErr = loadstring(source, "@" .. entry.path)
    if not fn then
        self._state:RecordFailed(category, entry.path, compileErr)
        self._logger:Error(entry.path, "Compile error: " .. tostring(compileErr))
        return
    end

    local okExec, result = xpcall(fn, debug.traceback)
    if not okExec then
        self._state:RecordFailed(category, entry.path, result)
        self._logger:Error(entry.path, "Runtime error: " .. tostring(result))
        return
    end

    if type(result) == "function" then
        local title = prettifyName(entry.name)
        local tabObj = self._ui:GetOrCreateTab("Misc", "layers")
        local sectionObj = self._ui:GetOrCreateSection(tabObj, "Quick Functions")
        local moduleMaid = self._maid:CreateChildMaid()
        local ctx = self:_createContext(title, moduleMaid)

        self._ui:AddElement(sectionObj, {
            Type = "Button",
            Title = title,
            Desc = "Smart fallback action from " .. entry.path,
            Callback = function(btnCtx)
                result(btnCtx)
            end,
        }, ctx)

        self._state:RecordLoaded(category, { name = title, path = entry.path, tab = "Misc" })
        self._logger:Info(entry.path, "Wrapped standalone function into Misc button.")
        return
    end

    if type(result) ~= "table" then
        self._state:RecordFailed(category, entry.path, "Module must return a table or function, got " .. typeof(result))
        self._logger:Error(entry.path, "Unexpected return type: " .. typeof(result))
        return
    end

    self:_renderModuleTable(category, entry, result, defaultTab, defaultIcon)
end

function Loader:_loadExternal(entry, buildId)
    local okFetch, source = pcall(self._fetchRaw, entry.path, buildId)
    if not okFetch or type(source) ~= "string" then
        self._state:RecordFailed("external", entry.path, source)
        self._logger:Error(entry.path, "HTTP fetch failed: " .. tostring(source))
        return
    end

    local trimmed = trim(source)
    local title = prettifyName(entry.name)
    local groupName = tostring(entry.group or "Loaded Scripts")

    -- Case 1: Single-line raw URL
    if not trimmed:find("\n") and (trimmed:match("^https?://%S+$")) then
        local tabObj = self._ui:GetOrCreateTab("External Scripts", "terminal")
        local sectionObj = self._ui:GetOrCreateSection(tabObj, groupName)
        local ctx = self:_createContext(title, self._maid:CreateChildMaid())

        self._ui:AddElement(sectionObj, {
            Type = "Button",
            Title = title,
            Desc = trimmed,
            Icon = "external-link",
            Callback = function()
                self._ui:Notify("External Scripts", "Fetching " .. title .. "...", 2)
                local okGet, remoteSource = pcall(function()
                    return game:HttpGet(trimmed, true)
                end)
                if not okGet or type(remoteSource) ~= "string" then
                    self._logger:Error(entry.path, "HttpGet failed: " .. tostring(remoteSource))
                    self._ui:Notify("External Script Error", "Failed to download " .. title, 4)
                    return
                end
                self:_executeRawCode(remoteSource, entry.path, title)
            end,
        }, ctx)

        self._state:RecordLoaded("external", { name = title, path = entry.path, tab = "External Scripts" })
        self._logger:Info(entry.path, "Registered external URL button: " .. title)
        return
    end

    -- Case 3 check: Only evaluate immediately if source structurally looks like a standard module table
    if looksLikeModuleContract(trimmed) then
        local fn, compileErr = loadstring(source, "@" .. entry.path)
        if not fn then
            self._state:RecordFailed("external", entry.path, compileErr)
            self._logger:Error(entry.path, "Compile error: " .. tostring(compileErr))
            return
        end

        local okExec, result = xpcall(fn, debug.traceback)
        if not okExec then
            self._state:RecordFailed("external", entry.path, result)
            self._logger:Error(entry.path, "Runtime error: " .. tostring(result))
            return
        end

        if type(result) == "table" and (result.Elements or result.Name) then
            self:_renderModuleTable("external", entry, result, "External Scripts", "terminal")
            return
        end
    end

    -- Case 2: Raw Lua/loadstring script wrapped safely behind a manual execute button
    local tabObj = self._ui:GetOrCreateTab("External Scripts", "terminal")
    local sectionObj = self._ui:GetOrCreateSection(tabObj, groupName)
    local ctx = self:_createContext(title, self._maid:CreateChildMaid())

    self._ui:AddElement(sectionObj, {
        Type = "Button",
        Title = title,
        Desc = "Click to execute external script (" .. entry.path .. ")",
        Icon = "play",
        Callback = function()
            self._ui:Notify("External Scripts", "Running " .. title .. "...", 2)
            self:_executeRawCode(source, entry.path, title)
        end,
    }, ctx)

    self._state:RecordLoaded("external", { name = title, path = entry.path, tab = "External Scripts" })
    self._logger:Info(entry.path, "Wrapped raw external script into button: " .. title)
end

function Loader:_refreshDiagnosticsLabels()
    if not self._diagRefs.summary then
        return
    end

    local stats = self._state:GetStats()
    local counts = self._logger:GetCounts()
    local summaryText = string.format(
        "Universal: %d | Game-Specific: %d | External: %d\nSkipped: %d | Failed: %d | Log Entries: %d (%d errors)",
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
        self._diagRefs.errors:SetDesc("No errors recorded. All loaded modules are healthy.")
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
    local fwSection = self._ui:GetOrCreateSection(settingsTab, "Framework Controls")
    local infoSection = self._ui:GetOrCreateSection(settingsTab, "Environment Info")
    local sysCtx = self:_createContext("Settings", self._maid)

    self._ui:AddElement(fwSection, {
        Type = "Button",
        Title = "Hot-Reload Modules",
        Desc = "Clean active loops, pull fresh manifest.json, and reload all features.",
        Icon = "refresh-cw",
        Save = false,
        Callback = function()
            if type(self._reloadCallback) == "function" then
                self._ui:Notify("Sofwan.gg", "Hot-reloading framework...", 2)
                task.spawn(self._reloadCallback)
            end
        end,
    }, sysCtx)

    self._ui:AddElement(fwSection, {
        Type = "Button",
        Title = "Save Config Now",
        Desc = "Persist all toggle, slider, dropdown, and keybind states for this game.",
        Icon = "save",
        Save = false,
        Callback = function()
            local ok = self._config:Save()
            self._ui:Notify(
                "Config",
                ok and "Configuration saved." or "Failed to save configuration.",
                3
            )
        end,
    }, sysCtx)

    self._ui:AddElement(fwSection, {
        Type = "Button",
        Title = "Reset Config",
        Desc = "Clear saved configuration for the current game.",
        Icon = "rotate-ccw",
        Save = false,
        Callback = function()
            self._config:Reset()
            self._ui:Notify("Config", "Configuration cleared for this game.", 3)
        end,
    }, sysCtx)

    self._ui:AddElement(fwSection, {
        Type = "Button",
        Title = "Unload UI",
        Desc = "Stop all connections/loops and destroy the Sofwan.gg window.",
        Icon = "power",
        Save = false,
        Callback = function()
            if type(self._unloadCallback) == "function" then
                task.spawn(self._unloadCallback)
            end
        end,
    }, sysCtx)

    local repo = self._state:GetRepoInfo()
    local persistenceMode = self._config:IsPersistent()
        and ("Disk (" .. self._config:GetFilePath() .. ")")
        or "Memory Fallback (Studio / No FS)"

    self._ui:AddElement(infoSection, {
        Type = "Paragraph",
        Title = "Sofwan.gg Runtime",
        Content = string.format(
            "Repository: %s/%s (%s)\nBuild ID: %s\nPlaceId: %s | GameId: %s\nConfig Storage: %s",
            tostring(repo.owner or "?"),
            tostring(repo.name or "?"),
            tostring(repo.branch or "main"),
            self._state:GetBuildId(),
            tostring(game.PlaceId),
            tostring(game.GameId),
            persistenceMode
        ),
    }, sysCtx)

    local diagTab = self._ui:GetOrCreateTab("Diagnostics", "bug")
    local summarySec = self._ui:GetOrCreateSection(diagTab, "Module Summary")
    local errorsSec = self._ui:GetOrCreateSection(diagTab, "Recent Errors")
    local actionsSec = self._ui:GetOrCreateSection(diagTab, "Diagnostics Actions")
    local diagCtx = self:_createContext("Diagnostics", self._maid)

    self._diagRefs.summary = self._ui:AddElement(summarySec, {
        Type = "Paragraph",
        Title = "Loaded Modules",
        Content = "Loading summary...",
    }, diagCtx)

    self._diagRefs.errors = self._ui:AddElement(errorsSec, {
        Type = "Paragraph",
        Title = "Error Feed",
        Content = "Checking errors...",
    }, diagCtx)

    self._ui:AddElement(actionsSec, {
        Type = "Button",
        Title = "Copy Error Log",
        Desc = "Copy complete diagnostics report to clipboard for debugging.",
        Icon = "copy",
        Save = false,
        Callback = function()
            self._logger:CopyReport(self._ui)
        end,
    }, diagCtx)

    self._ui:AddElement(actionsSec, {
        Type = "Button",
        Title = "Clear Error Log",
        Desc = "Clear accumulated diagnostics history.",
        Icon = "trash-2",
        Save = false,
        Callback = function()
            self._logger:Clear()
            self:_refreshDiagnosticsLabels()
            self._ui:Notify("Diagnostics", "Log entries cleared.", 2)
        end,
    }, diagCtx)

    self:_refreshDiagnosticsLabels()
end

function Loader:LoadAll()
    local nonce = tostring(os.time()) .. "-" .. tostring(math.random(1000, 9999))
    local okManifest, rawManifest = pcall(self._fetchRaw, "manifest.json", nonce)
    if not okManifest or type(rawManifest) ~= "string" then
        self._logger:Error("manifest.json", "Failed to fetch manifest: " .. tostring(rawManifest))
        self._ui:Notify("Manifest Error", "Unable to download manifest.json", 5)
        self:BuildSystemTabs()
        return false
    end

    local okDecode, manifest = pcall(function()
        return HttpService:JSONDecode(rawManifest)
    end)
    if not okDecode or type(manifest) ~= "table" then
        self._logger:Error("manifest.json", "Invalid JSON in manifest: " .. tostring(manifest))
        self._ui:Notify("Manifest Error", "manifest.json contains invalid JSON", 5)
        self:BuildSystemTabs()
        return false
    end

    local buildId = tostring(manifest.build_id or nonce) .. "-" .. tostring(math.random(100, 999))
    self._state:SetBuildId(tostring(manifest.build_id or "local"))

    for _, entry in ipairs(manifest.universal or {}) do
        self:_loadUniversalOrGame("universal", entry, buildId)
    end

    for _, entry in ipairs(manifest.games or {}) do
        self:_loadUniversalOrGame("games", entry, buildId)
    end

    for _, entry in ipairs(manifest.external or {}) do
        self:_loadExternal(entry, buildId)
    end

    self:BuildSystemTabs()
    return true
end

return Loader
