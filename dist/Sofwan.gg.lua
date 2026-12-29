do
    local BUNDLE_INDEX = {
        build_id = "1-local",
        universal = {
            { path = "features/universal/day_lock.lua", name = "day_lock" },
            { path = "features/universal/movement_hub.lua", name = "movement_hub" },
            { path = "features/universal/noclip.lua", name = "noclip" },
        },
        games = {
        },
        external = {
            { path = "features/external/ak_admin.txt", name = "ak_admin", title = "AK Admin", group = "Admin", pinned = false },
            { path = "features/external/infinite_yield.txt", name = "infinite_yield", title = "Infinite Yield", group = "Admin", pinned = true },
            { path = "features/external/speed_hub_x.txt", name = "speed_hub_x", title = "Speed Hub X", group = "Hubs", pinned = true },
            { path = "features/external/talentless.txt", name = "talentless", title = "Talentless", group = "Utility", pinned = false },
        },
    }
    local BUNDLE_MODULES = {}
    BUNDLE_MODULES["core/maid.lua"] = [=[
local Maid = {}
Maid.__index = Maid

local function cleanupTask(taskItem)
    if taskItem == nil then
        return
    end

    local taskType = typeof(taskItem)
    if taskType == "RBXScriptConnection" then
        if taskItem.Connected then
            pcall(function()
                taskItem:Disconnect()
            end)
        end
        return
    end

    if taskType == "Instance" then
        pcall(function()
            taskItem:Destroy()
        end)
        return
    end

    if taskType == "function" then
        pcall(taskItem)
        return
    end

    if taskType == "thread" then
        pcall(task.cancel, taskItem)
        return
    end

    if type(taskItem) == "table" then
        if type(taskItem.DoCleaning) == "function" then
            pcall(function()
                taskItem:DoCleaning()
            end)
        elseif type(taskItem.Destroy) == "function" then
            pcall(function()
                taskItem:Destroy()
            end)
        elseif type(taskItem.Disconnect) == "function" then
            pcall(function()
                taskItem:Disconnect()
            end)
        end
    end
end

function Maid.new()
    return setmetatable({
        _tasks = {},
        _named = {},
        _cleaned = false,
    }, Maid)
end

function Maid:GiveTask(taskItem)
    if taskItem == nil then
        return nil
    end

    if self._cleaned then
        cleanupTask(taskItem)
        return nil
    end

    table.insert(self._tasks, taskItem)
    return taskItem
end

function Maid:SetTask(key, taskItem)
    assert(key ~= nil, "Maid:SetTask requires a non-nil key")

    if self._named[key] ~= nil then
        cleanupTask(self._named[key])
        self._named[key] = nil
    end

    if taskItem == nil then
        return nil
    end

    if self._cleaned then
        cleanupTask(taskItem)
        return nil
    end

    self._named[key] = taskItem
    return taskItem
end

function Maid:CleanTask(key)
    if self._named[key] ~= nil then
        local existing = self._named[key]
        self._named[key] = nil
        cleanupTask(existing)
    end
end

function Maid:CreateChildMaid()
    local child = Maid.new()
    self:GiveTask(child)
    return child
end

function Maid:DoCleaning()
    local named = self._named
    local tasks = self._tasks
    self._named = {}
    self._tasks = {}

    for key, taskItem in pairs(named) do
        named[key] = nil
        cleanupTask(taskItem)
    end

    for i = #tasks, 1, -1 do
        local taskItem = tasks[i]
        tasks[i] = nil
        cleanupTask(taskItem)
    end
end

function Maid:Destroy()
    self._cleaned = true
    self:DoCleaning()
end

return Maid
]=]
    BUNDLE_MODULES["core/logger.lua"] = [=[
local Players = game:GetService("Players")

local Logger = {}
Logger.__index = Logger

local MAX_ENTRIES = 400
local REPORT_TAIL_LIMIT = 40

local function sanitizeText(value)
    local text = tostring(value or "")
    text = text:gsub("https?://[^%s\"'%)%]]+", "[redacted-endpoint]")
    text = text:gsub("[Ss][Oo][Ff][Ww][Aa][Nn][Aa][Ll][Ff][Aa][Rr][Ii][Zz]", "[redacted]")
    text = text:gsub("[Ss][Oo][Ff][Ww][Aa][Nn]%.[Gg][Gg]/[Mm][Aa][Ii][Nn]", "[redacted]")
    text = text:gsub("[Rr][Aa][Ww]%.[Gg][Ii][Tt][Hh][Uu][Bb][Uu][Ss][Ee][Rr][Cc][Oo][Nn][Tt][Ee][Nn][Tt]%.[Cc][Oo][Mm]", "[redacted]")
    text = text:gsub("[Gg][Ii][Tt][Hh][Uu][Bb]", "[redacted]")
    text = text:gsub("[Ff][Oo][Oo][Tt][Aa][Gg][Ee][Ss][Uu][Ss]", "[redacted]")
    text = text:gsub("[Ww][Ii][Nn][Dd][Uu][Ii]", "[redacted]")
    text = text:gsub("[Ll][Uu][Rr][Aa]%.[Pp][Hh]", "[redacted]")
    text = text:gsub("[Mm][Aa][Nn][Ii][Ff][Ee][Ss][Tt]", "index")
    text = text:gsub("%f[%a][Ii][Nn][Bb][Oo][Xx]%f[%A]", "[redacted]")
    text = text:gsub("%f[%a][Aa][Gg][Ee][Nn][Tt][Ss]?%f[%A]", "[redacted]")
    text = text:gsub("%f[%a][Aa][Ii]%f[%A]", "[redacted]")
    return text
end

local function detectExecutor()
    local env = (type(getgenv) == "function" and getgenv()) or _G
    local idFn = (type(identifyexecutor) == "function" and identifyexecutor)
        or (type(env.identifyexecutor) == "function" and env.identifyexecutor)
    if idFn then
        local ok, name, version = pcall(idFn)
        if ok and name ~= nil then
            local label = tostring(name)
            if version ~= nil and tostring(version) ~= "" then
                label = label .. " " .. tostring(version)
            end
            return sanitizeText(label)
        end
    end

    local nameFn = (type(getexecutorname) == "function" and getexecutorname)
        or (type(env.getexecutorname) == "function" and env.getexecutorname)
    if nameFn then
        local ok, name = pcall(nameFn)
        if ok and name ~= nil and tostring(name) ~= "" then
            return sanitizeText(tostring(name))
        end
    end

    return "Unknown"
end

function Logger.new()
    return setmetatable({
        _entries = {},
        _onLog = nil,
    }, Logger)
end

function Logger.Sanitize(value)
    return sanitizeText(value)
end

function Logger.GetExecutorName()
    return detectExecutor()
end

function Logger:SetOnLog(callback)
    if callback == nil or type(callback) == "function" then
        self._onLog = callback
    end
end

local function formatTimestamp()
    local ok, formatted = pcall(function()
        return os.date("%H:%M:%S")
    end)
    if ok and formatted then
        return formatted
    end
    return string.format("%.2fs", os.clock())
end

function Logger:Log(level, source, message)
    local normalizedLevel = string.upper(tostring(level or "INFO"))
    if normalizedLevel ~= "INFO" and normalizedLevel ~= "WARN" and normalizedLevel ~= "ERROR" then
        normalizedLevel = "INFO"
    end

    local entry = {
        time = formatTimestamp(),
        level = normalizedLevel,
        source = sanitizeText(source or "core"),
        message = sanitizeText(message or ""),
    }

    table.insert(self._entries, entry)
    if #self._entries > MAX_ENTRIES then
        table.remove(self._entries, 1)
    end

    if normalizedLevel == "ERROR" then
        warn(string.format("[Sofwan.gg][ERROR][%s] %s", entry.source, entry.message))
    elseif normalizedLevel == "WARN" then
        warn(string.format("[Sofwan.gg][WARN][%s] %s", entry.source, entry.message))
    end

    if self._onLog then
        pcall(self._onLog, entry)
    end

    return entry
end

function Logger:Info(source, message)
    return self:Log("INFO", source, message)
end

function Logger:Warn(source, message)
    return self:Log("WARN", source, message)
end

function Logger:Error(source, message)
    return self:Log("ERROR", source, message)
end

function Logger:GetEntries(levelFilter)
    if not levelFilter then
        local copy = {}
        for i, entry in ipairs(self._entries) do
            copy[i] = entry
        end
        return copy
    end

    local target = string.upper(tostring(levelFilter))
    local filtered = {}
    for _, entry in ipairs(self._entries) do
        if entry.level == target then
            table.insert(filtered, entry)
        end
    end
    return filtered
end

function Logger:GetCounts()
    local counts = { INFO = 0, WARN = 0, ERROR = 0, TOTAL = #self._entries }
    for _, entry in ipairs(self._entries) do
        counts[entry.level] = (counts[entry.level] or 0) + 1
    end
    return counts
end

function Logger:GetRecentErrors(limit)
    local maxCount = tonumber(limit) or 10
    local errors = self:GetEntries("ERROR")
    local startIdx = math.max(1, #errors - maxCount + 1)
    local recent = {}
    for i = startIdx, #errors do
        table.insert(recent, errors[i])
    end
    return recent
end

function Logger:GetLastError()
    for i = #self._entries, 1, -1 do
        if self._entries[i].level == "ERROR" then
            return self._entries[i]
        end
    end
    return nil
end

function Logger:Clear()
    self._entries = {}
end

function Logger:FormatReport(contextInfo)
    contextInfo = type(contextInfo) == "table" and contextInfo or {}
    local buildId = sanitizeText(contextInfo.BuildId or "unknown")
    local executorName = detectExecutor()
    local lastErr = self:GetLastError()
    local counts = self:GetCounts()

    local lines = {
        "=== Sofwan.gg Diagnostics Report ===",
        "Build: " .. buildId,
        "Executor: " .. executorName,
        string.format("PlaceId: %s | GameId: %s", tostring(game.PlaceId), tostring(game.GameId)),
        string.format("Counts: %d INFO | %d WARN | %d ERROR", counts.INFO, counts.WARN, counts.ERROR),
    }

    if type(contextInfo.Stats) == "table" then
        local s = contextInfo.Stats
        table.insert(
            lines,
            string.format(
                "Modules: %d universal | %d game | %d addons | %d skipped | %d failed",
                tonumber(s.universal) or 0,
                tonumber(s.games) or 0,
                tonumber(s.external) or 0,
                tonumber(s.skipped) or 0,
                tonumber(s.failed) or 0
            )
        )
    end

    if lastErr then
        table.insert(
            lines,
            string.format("Last Error: [%s][%s] %s", lastErr.time, lastErr.source, lastErr.message)
        )
    else
        table.insert(lines, "Last Error: (none)")
    end

    table.insert(lines, "------------------------------------")

    if #self._entries == 0 then
        table.insert(lines, "(no log entries recorded)")
    else
        local startIdx = math.max(1, #self._entries - REPORT_TAIL_LIMIT + 1)
        if startIdx > 1 then
            table.insert(lines, string.format("(showing last %d of %d entries)", REPORT_TAIL_LIMIT, #self._entries))
        end
        for i = startIdx, #self._entries do
            local entry = self._entries[i]
            table.insert(
                lines,
                string.format("[%s][%s][%s] %s", entry.time, entry.level, entry.source, entry.message)
            )
        end
    end

    return sanitizeText(table.concat(lines, "\n"))
end

local function showFallbackTextBox(reportText)
    local localPlayer = Players.LocalPlayer
    if not localPlayer then
        return false
    end

    local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
    if not playerGui then
        return false
    end

    local existing = playerGui:FindFirstChild("SofwanDiagnosticsFallback")
    if existing then
        existing:Destroy()
    end

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "SofwanDiagnosticsFallback"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromOffset(560, 360)
    frame.Position = UDim2.new(0.5, -280, 0.5, -180)
    frame.BackgroundColor3 = Color3.fromRGB(20, 24, 34)
    frame.BackgroundTransparency = 0.08
    frame.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = frame

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -90, 0, 34)
    title.Position = UDim2.new(0, 12, 0, 6)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBold
    title.TextSize = 14
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.TextColor3 = Color3.fromRGB(240, 245, 255)
    title.Text = "Diagnostics Log (Ctrl+A then Ctrl+C)"
    title.Parent = frame

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.fromOffset(68, 26)
    closeBtn.Position = UDim2.new(1, -78, 0, 10)
    closeBtn.BackgroundColor3 = Color3.fromRGB(220, 70, 70)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 12
    closeBtn.TextColor3 = Color3.new(1, 1, 1)
    closeBtn.Text = "Close"
    closeBtn.Parent = frame

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = closeBtn

    closeBtn.MouseButton1Click:Connect(function()
        screenGui:Destroy()
    end)

    local box = Instance.new("TextBox")
    box.Size = UDim2.new(1, -24, 1, -54)
    box.Position = UDim2.new(0, 12, 0, 44)
    box.BackgroundColor3 = Color3.fromRGB(12, 15, 22)
    box.TextColor3 = Color3.fromRGB(225, 232, 245)
    box.Font = Enum.Font.Code
    box.TextSize = 13
    box.TextXAlignment = Enum.TextXAlignment.Left
    box.TextYAlignment = Enum.TextYAlignment.Top
    box.MultiLine = true
    box.TextWrapped = true
    box.ClearTextOnFocus = false
    box.TextEditable = false
    box.Text = reportText
    box.Parent = frame

    local boxCorner = Instance.new("UICorner")
    boxCorner.CornerRadius = UDim.new(0, 8)
    boxCorner.Parent = box

    return true
end

function Logger:CopyReport(uiAdapter, contextInfo)
    local report = self:FormatReport(contextInfo)
    local clipboardFn = (typeof(setclipboard) == "function" and setclipboard)
        or (typeof(toclipboard) == "function" and toclipboard)

    if clipboardFn then
        local ok, err = pcall(clipboardFn, report)
        if ok then
            if uiAdapter then
                uiAdapter:Notify("Diagnostics", "Copied.", 2)
            end
            return true, "clipboard"
        end
        self:Warn("logger", "Clipboard call failed: " .. tostring(err))
    end

    local shown = showFallbackTextBox(report)
    if shown then
        if uiAdapter then
            uiAdapter:Notify("Diagnostics", "Copy manually from window.", 3)
        end
        return true, "textbox"
    end

    print(report)
    if uiAdapter then
        uiAdapter:Notify("Diagnostics", "Printed to console.", 2.5)
    end
    return false, "console"
end

return Logger
]=]
    BUNDLE_MODULES["core/state.lua"] = [=[
local State = {}
State.__index = State

function State.new()
    return setmetatable({
        _values = {},
        _buildId = "1.0.0",
        Loaded = {
            universal = {},
            games = {},
            external = {},
        },
        Failed = {},
        Skipped = {},
    }, State)
end

function State:Get(key, defaultValue)
    local val = self._values[key]
    if val == nil then
        return defaultValue
    end
    return val
end

function State:Set(key, value)
    self._values[key] = value
    return value
end

function State:SetBuildId(buildId)
    self._buildId = tostring(buildId or "1.0.0")
end

function State:GetBuildId()
    return self._buildId
end

function State:RecordLoaded(category, entry)
    local bucket = self.Loaded[category]
    if not bucket then
        bucket = {}
        self.Loaded[category] = bucket
    end
    table.insert(bucket, entry)
end

function State:RecordFailed(category, source, errMessage)
    table.insert(self.Failed, {
        category = tostring(category or "unknown"),
        source = tostring(source or "module"),
        error = tostring(errMessage or "unknown error"),
    })
end

function State:RecordSkipped(category, source, reason)
    table.insert(self.Skipped, {
        category = tostring(category or "unknown"),
        source = tostring(source or "module"),
        reason = tostring(reason or ""),
    })
end

function State:GetStats()
    return {
        universal = #(self.Loaded.universal or {}),
        games = #(self.Loaded.games or {}),
        external = #(self.Loaded.external or {}),
        failed = #self.Failed,
        skipped = #self.Skipped,
    }
end

function State:ResetRuntime()
    self._values = {}
    self.Loaded = {
        universal = {},
        games = {},
        external = {},
    }
    self.Failed = {}
    self.Skipped = {}
end

return State
]=]
    BUNDLE_MODULES["core/config.lua"] = [=[
local HttpService = game:GetService("HttpService")

local Config = {}
Config.__index = Config

local ROOT_FOLDER = "SofwanGG"
local CONFIG_FOLDER = ROOT_FOLDER .. "/configs"

local function hasDiskAPI()
    return type(writefile) == "function"
        and type(readfile) == "function"
        and type(isfile) == "function"
        and type(isfolder) == "function"
        and type(makefolder) == "function"
end

local function ensureFolders()
    if not hasDiskAPI() then
        return false
    end
    if not isfolder(ROOT_FOLDER) then
        makefolder(ROOT_FOLDER)
    end
    if not isfolder(CONFIG_FOLDER) then
        makefolder(CONFIG_FOLDER)
    end
    return true
end

local function getScopeId()
    if game.GameId and game.GameId > 0 then
        return "game_" .. tostring(game.GameId)
    end
    return "place_" .. tostring(game.PlaceId)
end

local function serializeValue(value)
    local valueType = typeof(value)
    if valueType == "EnumItem" then
        return value.Name
    end
    if valueType == "Color3" then
        return {
            __type = "Color3",
            r = value.R,
            g = value.G,
            b = value.B,
        }
    end
    if valueType == "table" then
        local out = {}
        for k, v in pairs(value) do
            if type(k) == "string" or type(k) == "number" then
                out[k] = serializeValue(v)
            end
        end
        return out
    end
    if valueType == "boolean" or valueType == "number" or valueType == "string" then
        return value
    end
    return tostring(value)
end

local function deserializeValue(value)
    if type(value) == "table" and value.__type == "Color3" then
        return Color3.new(value.r or 1, value.g or 1, value.b or 1)
    end
    return value
end

function Config.new(logger)
    local diskSupported = false
    pcall(function()
        diskSupported = ensureFolders()
    end)

    local self = setmetatable({
        _logger = logger,
        _diskSupported = diskSupported,
        _filePath = CONFIG_FOLDER .. "/" .. getScopeId() .. ".json",
        _data = {},
    }, Config)

    if not self._diskSupported and self._logger then
        self._logger:Info("config", "Filesystem API unavailable; using in-memory config fallback.")
    end

    self:Load()
    return self
end

function Config.MakeLegacyKey(moduleName, elementDef)
    local mod = tostring(moduleName or "Global")
    local title = tostring(elementDef.Title or elementDef.Type or "Control")
    return mod .. "::" .. title
end

function Config.MakeKey(moduleName, elementDef)
    if elementDef.Flag and tostring(elementDef.Flag) ~= "" then
        return tostring(elementDef.Flag)
    end
    local mod = tostring(moduleName or "Global")
    if elementDef.Id and tostring(elementDef.Id) ~= "" then
        return mod .. "::" .. tostring(elementDef.Id)
    end
    return Config.MakeLegacyKey(mod, elementDef)
end

function Config:Has(key)
    return key ~= nil and self._data[key] ~= nil
end

function Config:IsPersistent()
    return self._diskSupported
end

function Config:GetFilePath()
    return self._filePath
end

function Config:Get(key, defaultValue)
    local val = self._data[key]
    if val == nil then
        return defaultValue
    end
    return deserializeValue(val)
end

function Config:Set(key, value)
    if key == nil then
        return
    end
    self._data[key] = serializeValue(value)
end

function Config:Load()
    if not self._diskSupported then
        return true
    end

    local okExists, exists = pcall(isfile, self._filePath)
    if not okExists or not exists then
        return true
    end

    local okRead, raw = pcall(readfile, self._filePath)
    if not okRead or type(raw) ~= "string" or raw == "" then
        return false
    end

    local okDecode, decoded = pcall(function()
        return HttpService:JSONDecode(raw)
    end)

    if okDecode and type(decoded) == "table" then
        self._data = decoded
        return true
    end

    if self._logger then
        self._logger:Warn("config", "Corrupt config JSON detected; starting fresh.")
    end
    self._data = {}
    return false
end

function Config:Save()
    if not self._diskSupported then
        return true
    end

    local okEnsure = pcall(ensureFolders)
    if not okEnsure then
        return false
    end

    local okEncode, encoded = pcall(function()
        return HttpService:JSONEncode(self._data)
    end)
    if not okEncode then
        if self._logger then
            self._logger:Error("config", "Failed to encode config: " .. tostring(encoded))
        end
        return false
    end

    local okWrite, err = pcall(writefile, self._filePath, encoded)
    if not okWrite then
        if self._logger then
            self._logger:Error("config", "Failed to write config file: " .. tostring(err))
        end
        return false
    end

    return true
end

function Config:Reset()
    self._data = {}
    if self._diskSupported and type(delfile) == "function" then
        pcall(function()
            if isfile(self._filePath) then
                delfile(self._filePath)
            end
        end)
    else
        self:Save()
    end
end

return Config
]=]
    BUNDLE_MODULES["core/ui_adapter.lua"] = [=[
local StarterGui = game:GetService("StarterGui")
local TweenService = game:GetService("TweenService")

local UIAdapter = {}
UIAdapter.__index = UIAdapter

local IOS_SPRING = TweenInfo.new(0.32, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
local IOS_TAB = TweenInfo.new(0.26, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
local IOS_TAP = TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

local function ensureMotionScale(target)
    if typeof(target) ~= "Instance" then
        return nil
    end
    local existing = target:FindFirstChild("SofwanMotionScale")
    if existing and existing:IsA("UIScale") then
        return existing
    end
    local scale = Instance.new("UIScale")
    scale.Name = "SofwanMotionScale"
    scale.Scale = 1
    scale.Parent = target
    return scale
end

local function inferElementType(elementDef)
    if elementDef.Type and tostring(elementDef.Type) ~= "" then
        return tostring(elementDef.Type)
    end
    if type(elementDef.Options) == "table" or type(elementDef.Values) == "table" then
        return "Dropdown"
    end
    if elementDef.Min ~= nil and elementDef.Max ~= nil then
        return "Slider"
    end
    if elementDef.Placeholder ~= nil or elementDef.Numeric ~= nil or elementDef.MultiLine ~= nil then
        return "Input"
    end
    if type(elementDef.Default) == "boolean" then
        return "Toggle"
    end
    if typeof(elementDef.Default) == "EnumItem" then
        return "Keybind"
    end
    if elementDef.Content ~= nil and type(elementDef.Callback) ~= "function" then
        return "Paragraph"
    end
    return "Button"
end

local function decodeBytes(bytes)
    local chars = table.create(#bytes)
    for i, code in ipairs(bytes) do
        chars[i] = string.char(code)
    end
    return table.concat(chars)
end

local ENGINE_ENDPOINTS = {

    { 104, 116, 116, 112, 115, 58, 47, 47, 114, 97, 119, 46, 103, 105, 116, 104, 117, 98, 117, 115, 101, 114, 99, 111, 110, 116, 101, 110, 116, 46, 99, 111, 109, 47, 70, 111, 111, 116, 97, 103, 101, 115, 117, 115, 47, 87, 105, 110, 100, 85, 73, 47, 55, 98, 49, 100, 53, 54, 49, 99, 102, 54, 53, 56, 100, 97, 49, 102, 50, 102, 52, 57, 101, 55, 48, 48, 99, 102, 53, 50, 57, 54, 51, 101, 55, 98, 100, 99, 98, 50, 51, 97, 47, 100, 105, 115, 116, 47, 109, 97, 105, 110, 46, 108, 117, 97 },

    { 104, 116, 116, 112, 115, 58, 47, 47, 103, 105, 116, 104, 117, 98, 46, 99, 111, 109, 47, 70, 111, 111, 116, 97, 103, 101, 115, 117, 115, 47, 87, 105, 110, 100, 85, 73, 47, 114, 101, 108, 101, 97, 115, 101, 115, 47, 100, 111, 119, 110, 108, 111, 97, 100, 47, 49, 46, 54, 46, 54, 54, 47, 109, 97, 105, 110, 46, 108, 117, 97 },
}

local function loadUIEngine(logger)
    local lastErr = "initialization failed"
    for _, byteList in ipairs(ENGINE_ENDPOINTS) do
        local endpoint = decodeBytes(byteList)
        for attempt = 1, 3 do
            local okFetch, body = pcall(function()
                return game:HttpGet(endpoint, true)
            end)
            if okFetch and type(body) == "string" and #body > 0 then
                local fn, compileErr = loadstring(body, "@UIEngine")
                if fn then
                    local okExec, lib = pcall(fn)
                    if okExec and type(lib) == "table" then
                        return lib
                    end
                    lastErr = "runtime execution error"
                    break
                else
                    lastErr = tostring(compileErr)
                    break
                end
            else
                lastErr = "network fetch failed"
                if attempt < 3 then
                    task.wait(0.4 * attempt)
                end
            end
        end
    end

    if logger then
        logger:Error("ui_adapter", "Unable to initialize UI engine: " .. lastErr)
    end
    error("Unable to initialize UI engine")
end

local function maskEngineInstances(engine)
    local map = {
        { prop = "ScreenGui", name = "SofwanGG_Main" },
        { prop = "NotificationGui", name = "SofwanGG_Toast" },
        { prop = "DropdownGui", name = "SofwanGG_Menu" },
        { prop = "TooltipGui", name = "SofwanGG_Tip" },
    }
    for _, item in ipairs(map) do
        local gui = engine[item.prop]
        if typeof(gui) == "Instance" then
            pcall(function()
                gui.Name = item.name
            end)
        end
    end
end

local function registerGlassTheme(engine)
    if type(engine.AddTheme) ~= "function" then
        return "Dark"
    end

    local ok = pcall(function()
        engine:AddTheme({
            Name = "SofwanGlass",

            Accent = Color3.fromHex("#0B1220"),
            Dialog = Color3.fromHex("#151F30"),
            Outline = Color3.fromHex("#FFFFFF"),
            Text = Color3.fromHex("#F5F7FA"),
            Placeholder = Color3.fromHex("#7D8B9F"),
            Background = Color3.fromHex("#070B14"),
            Button = Color3.fromHex("#0A84FF"),
            Icon = Color3.fromHex("#9AD0FF"),
            Primary = Color3.fromHex("#0A84FF"),

            Toggle = Color3.fromHex("#30D158"),
            Slider = Color3.fromHex("#0A84FF"),
            Checkbox = Color3.fromHex("#0A84FF"),
            SliderIcon = Color3.fromHex("#CBD5E1"),

            PanelBackground = Color3.fromHex("#FFFFFF"),
            PanelBackgroundTransparency = 0.93,

            LabelBackground = Color3.fromHex("#0F172A"),
            LabelBackgroundTransparency = 0.68,

            ElementBackground = Color3.fromHex("#E2E8F0"),
            ElementBackgroundTransparency = 0.88,

            SectionBoxBackground = Color3.fromHex("#FFFFFF"),
            SectionBoxBackgroundTransparency = 0.92,
            SectionBoxBorder = Color3.fromHex("#FFFFFF"),
            SectionBoxBorderTransparency = 0.84,

            TabBackground = Color3.fromHex("#FFFFFF"),
            TabBackgroundHoverTransparency = 0.94,
            TabBackgroundActiveTransparency = 0.84,
            TabBorder = Color3.fromHex("#FFFFFF"),
            TabBorderTransparencyActive = 0.78,
        })
    end)

    return ok and "SofwanGlass" or "Dark"
end

local function cloneArray(arr)
    local out = {}
    for i, v in ipairs(arr) do
        out[i] = v
    end
    return out
end

local function wrapControlHandle(raw)
    if type(raw) ~= "table" then
        return raw
    end
    if type(raw.Lock) ~= "function" then
        raw.Lock = function() end
    end
    if type(raw.Unlock) ~= "function" then
        raw.Unlock = function() end
    end
    return raw
end

function UIAdapter.new(deps)
    local logger = deps and deps.Logger
    local config = deps and deps.Config
    local checkRequires = deps and deps.CheckRequires

    local engine = loadUIEngine(logger)
    maskEngineInstances(engine)
    local themeName = registerGlassTheme(engine)

    engine.TransparencyValue = 0.16

    return setmetatable({
        _engine = engine,
        _themeName = themeName,
        _logger = logger,
        _config = config,
        _checkRequires = checkRequires,
        _window = nil,
        _tabs = {},
        _sections = setmetatable({}, { __mode = "k" }),
        _dialogOpen = false,
        _motionConns = {},
        _activeTweens = {},
    }, UIAdapter)
end

function UIAdapter:_playTween(slot, obj, info, props)
    local prev = self._activeTweens[slot]
    if prev then
        pcall(function() prev:Cancel() end)
    end
    local ok, tw = pcall(function()
        local created = TweenService:Create(obj, info, props)
        created:Play()
        return created
    end)
    if ok and tw then
        self._activeTweens[slot] = tw
    end
end

function UIAdapter:_attachMotionHooks(window)
    if not window then
        return
    end

    local mainRoot = window.UIElements and window.UIElements.Main and window.UIElements.Main.Main
    local mainScale = ensureMotionScale(mainRoot)

    local function pulseOpen()
        if not mainScale then
            return
        end
        mainScale.Scale = 0.94
        self:_playTween("windowOpen", mainScale, IOS_SPRING, { Scale = 1 })
    end

    if type(window.OnOpen) == "function" then
        pcall(function()
            window:OnOpen(pulseOpen)
        end)
    end
    pulseOpen()

    if window.TabModule and type(window.TabModule.OnChange) == "function" then
        local prevOnChange = window.TabModule.OnChangeFunc
        pcall(function()
            window.TabModule:OnChange(function(tabIndex)
                if type(prevOnChange) == "function" then
                    prevOnChange(tabIndex)
                end
                local container = window.TabModule.Containers and window.TabModule.Containers[tabIndex]
                local cScale = ensureMotionScale(container)
                if cScale then
                    cScale.Scale = 0.985
                    self:_playTween("tabSwitch", cScale, IOS_TAB, { Scale = 1 })
                end
            end)
        end)
    end

    local openBtnWrap = window.OpenButtonMain and window.OpenButtonMain.Button
    local openBtn = openBtnWrap and openBtnWrap.TextButton
    if typeof(openBtn) == "Instance" then
        local pillScale = ensureMotionScale(openBtnWrap.Frame or openBtn)
        if pillScale then
            local function tweenPill(targetScale)
                self:_playTween("openPill", pillScale, IOS_TAP, { Scale = targetScale })
            end
            table.insert(self._motionConns, openBtn.MouseEnter:Connect(function()
                tweenPill(1.04)
            end))
            table.insert(self._motionConns, openBtn.MouseLeave:Connect(function()
                tweenPill(1)
            end))
            table.insert(self._motionConns, openBtn.MouseButton1Down:Connect(function()
                tweenPill(0.92)
            end))
            table.insert(self._motionConns, openBtn.MouseButton1Up:Connect(function()
                tweenPill(1)
            end))
        end
    end
end

function UIAdapter:SelectTab(index)
    if self._window and type(self._window.SelectTab) == "function" then
        pcall(function()
            self._window:SelectTab(index or 1)
        end)
    end
end

function UIAdapter:SetRequiresChecker(fn)
    if type(fn) == "function" or fn == nil then
        self._checkRequires = fn
    end
end

function UIAdapter:CreateWindow(opts)
    opts = opts or {}
    local title = tostring(opts.Title or "Sofwan.gg")

    local window = self._engine:CreateWindow({
        Title = title,
        Author = opts.Author,
        Icon = opts.Icon or "sparkles",
        Folder = opts.Folder or "SofwanGG",
        Size = opts.Size or UDim2.fromOffset(580, 420),
        SideBarWidth = opts.SideBarWidth or 178,
        Radius = opts.Radius or 20,
        ElementsRadius = opts.ElementsRadius or 12,
        Theme = opts.Theme or self._themeName,
        Transparent = opts.Transparent ~= false,
        Acrylic = opts.Acrylic ~= false,
        NewElements = true,
        HideSearchBar = opts.HideSearchBar == true,
        IgnoreAlerts = opts.IgnoreAlerts == true,
        ToggleKey = opts.ToggleKey or Enum.KeyCode.RightControl,
        Topbar = {
            Height = 42,
            ButtonsType = "Mac",
        },
        OpenButton = {
            Title = title,
            Icon = opts.Icon or "sparkles",
            CornerRadius = UDim.new(1, 0),
            StrokeThickness = 1.2,
            Enabled = true,
            Draggable = true,
            OnlyMobile = opts.OnlyMobile == true,
            Scale = opts.OpenButtonScale or 0.58,
            Color = ColorSequence.new(
                Color3.fromHex("#38BDF8"),
                Color3.fromHex("#0A84FF")
            ),
        },
    })

    maskEngineInstances(self._engine)
    self:_attachMotionHooks(window)
    self._window = window
    return window
end

function UIAdapter:Confirm(opts)
    opts = type(opts) == "table" and opts or {}
    local title = tostring(opts.Title or "Konfirmasi")
    local content = tostring(opts.Content or "Lanjutkan tindakan ini?")
    local confirmText = tostring(opts.ConfirmText or "Lanjutkan")
    local cancelText = tostring(opts.CancelText or "Batal")
    local icon = opts.Icon or "shield-alert"

    if self._dialogOpen then
        return false
    end

    if not self._window or type(self._window.Dialog) ~= "function" then
        self:Notify(title, "Dialog tidak tersedia; tindakan dibatalkan.", 4)
        if type(opts.OnCancel) == "function" then
            pcall(opts.OnCancel)
        end
        return false
    end

    self._dialogOpen = true
    local settled = false

    local function finish(callback)
        if settled then
            return
        end
        settled = true
        self._dialogOpen = false
        if type(callback) == "function" then
            task.defer(function()
                self:_safeInvoke("dialog", callback)
            end)
        end
    end

    local ok, err = pcall(function()
        self._window:Dialog({
            Icon = icon,
            Title = title,
            Content = content,
            Buttons = {
                {
                    Title = cancelText,
                    Variant = "Secondary",
                    Callback = function()
                        finish(opts.OnCancel)
                    end,
                },
                {
                    Title = confirmText,
                    Variant = "Primary",
                    Callback = function()
                        finish(opts.OnConfirm)
                    end,
                },
            },
        })
    end)

    if not ok then
        self._dialogOpen = false
        if self._logger then
            self._logger:Warn("ui_adapter", "Dialog error: " .. tostring(err))
        end
        self:Notify(title, "Gagal membuka dialog konfirmasi.", 4)
        if type(opts.OnCancel) == "function" then
            pcall(opts.OnCancel)
        end
        return false
    end

    return true
end

function UIAdapter:GetOrCreateTab(tabName, icon)
    local key = tostring(tabName or "General")
    if self._tabs[key] then
        return self._tabs[key]
    end

    if not self._window then
        error("UIAdapter: Window must be created before GetOrCreateTab")
    end

    local tabObj = self._window:Tab({
        Title = key,
        Icon = icon or "sliders-horizontal",
        Border = true,
    })

    self._tabs[key] = tabObj
    self._sections[tabObj] = {}
    return tabObj
end

function UIAdapter:GetOrCreateSection(tabObj, sectionName)
    assert(tabObj ~= nil, "UIAdapter:GetOrCreateSection requires a valid tabObj")

    local key = tostring(sectionName or "General")
    self._sections[tabObj] = self._sections[tabObj] or {}

    if self._sections[tabObj][key] then
        return self._sections[tabObj][key]
    end

    local sectionObj = tabObj:Section({
        Title = key,
        Box = true,
        BoxBorder = true,
        Opened = true,
    })

    self._sections[tabObj][key] = sectionObj
    return sectionObj
end

function UIAdapter:_safeInvoke(sourceName, callback, ...)
    if type(callback) ~= "function" then
        return true
    end

    local args = { ... }
    local ok, err = xpcall(function()
        callback(table.unpack(args))
    end, debug.traceback)

    if not ok then
        if self._logger then
            self._logger:Error(sourceName, tostring(err))
        else
            warn("[Sofwan.gg][" .. tostring(sourceName) .. "] execution error")
        end
        self:Notify("Module Error", string.format("%s failed. See Diagnostics.", tostring(sourceName)), 4)
    end

    return ok
end

function UIAdapter:_buildElementCtx(baseCtx, elementMaid)
    return {
        State = baseCtx.State,
        Maid = elementMaid or baseCtx.Maid,
        RootMaid = baseCtx.Maid,
        Notify = baseCtx.Notify,
        Logger = baseCtx.Logger,
        Config = baseCtx.Config,
        UI = baseCtx.UI,
        ModuleName = baseCtx.ModuleName,
        CheckRequires = baseCtx.CheckRequires or self._checkRequires,
    }
end

function UIAdapter:_readSavedValue(moduleName, elementDef, configKey)
    if not self._config or not configKey then
        return nil
    end

    local val = self._config:Get(configKey, nil)
    if val ~= nil then
        return val
    end

    if elementDef.Id and tostring(elementDef.Id) ~= "" and type(self._config.MakeLegacyKey) == "function" then
        local legacyKey = self._config.MakeLegacyKey(moduleName, elementDef)
        if legacyKey ~= configKey then
            local legacyVal = self._config:Get(legacyKey, nil)
            if legacyVal ~= nil then
                self._config:Set(configKey, legacyVal)
                return legacyVal
            end
        end
    end

    return nil
end

function UIAdapter:_resolveLockState(elementDef)
    if elementDef.Locked == true then
        return true, tostring(elementDef.LockedTitle or "Unavailable")
    end

    if elementDef.Requires ~= nil and type(self._checkRequires) == "function" then
        local ok, reason = self._checkRequires(elementDef.Requires)
        if not ok then
            return true, tostring(reason or "Unsupported by executor")
        end
    end

    return false, nil
end

function UIAdapter:AddElement(sectionObj, elementDef, ctx)
    assert(sectionObj ~= nil, "UIAdapter:AddElement requires sectionObj")
    assert(type(elementDef) == "table", "UIAdapter:AddElement requires elementDef table")

    ctx = ctx or {}
    local moduleName = tostring(ctx.ModuleName or "Module")
    local elType = inferElementType(elementDef)
    local title = tostring(elementDef.Title or elType)
    local desc = elementDef.Desc
    local saveEnabled = elementDef.Save ~= false and self._config ~= nil
    local configKey = saveEnabled and self._config.MakeKey(moduleName, elementDef) or nil
    local sourceLabel = moduleName .. ":" .. title
    local isLocked, lockReason = self:_resolveLockState(elementDef)

    if isLocked and lockReason and not desc then
        desc = lockReason
    end

    if elType == "Toggle" then
        local savedVal = (not isLocked) and self:_readSavedValue(moduleName, elementDef, configKey) or nil
        local initialBool = if isLocked then false elseif savedVal ~= nil then (savedVal == true) else (elementDef.Default == true)
        local elementMaid = ctx.Maid and ctx.Maid:CreateChildMaid() or nil
        local elementCtx = self:_buildElementCtx(ctx, elementMaid)
        local mounted = false

        local function handleToggle(state)
            if isLocked then
                self:Notify(title, lockReason or "Unavailable", 3)
                return
            end
            local active = state == true
            if saveEnabled and mounted then
                self._config:Set(configKey, active)
            end
            if active then
                if elementMaid then
                    elementMaid:DoCleaning()
                end
                self:_safeInvoke(sourceLabel, elementDef.Callback, true, elementCtx)
            else
                self:_safeInvoke(sourceLabel, elementDef.Callback, false, elementCtx)
                if elementMaid then
                    elementMaid:DoCleaning()
                end
            end
        end

        local control = sectionObj:Toggle({
            Title = title,
            Desc = desc,
            Icon = elementDef.Icon,
            Value = initialBool,
            Locked = isLocked,
            LockedTitle = lockReason,
            Callback = handleToggle,
        })

        mounted = true
        if (not isLocked) and initialBool and elementDef.RunOnLoad ~= false then
            task.defer(function()
                handleToggle(true)
            end)
        end

        return wrapControlHandle(control)
    elseif elType == "Slider" then
        local minVal = tonumber(elementDef.Min) or 0
        local maxVal = tonumber(elementDef.Max) or 100
        local stepVal = tonumber(elementDef.Step) or 1
        local savedVal = (not isLocked) and tonumber(self:_readSavedValue(moduleName, elementDef, configKey)) or nil
        local defaultVal = savedVal or tonumber(elementDef.Default) or minVal
        defaultVal = math.clamp(defaultVal, minVal, maxVal)

        local sliderDesc = desc
        if elementDef.Suffix and tostring(elementDef.Suffix) ~= "" then
            local suffixText = tostring(elementDef.Suffix)
            sliderDesc = sliderDesc and (sliderDesc .. " (" .. suffixText .. ")") or suffixText
        end

        local elementCtx = self:_buildElementCtx(ctx, ctx.Maid)
        local mounted = false

        local control = sectionObj:Slider({
            Title = title,
            Desc = sliderDesc,
            Step = stepVal,
            IsTooltip = true,
            Locked = isLocked,
            LockedTitle = lockReason,
            Value = {
                Min = minVal,
                Max = maxVal,
                Default = defaultVal,
            },
            Callback = function(value)
                if isLocked then
                    return
                end
                local num = tonumber(value) or defaultVal
                if saveEnabled and mounted then
                    self._config:Set(configKey, num)
                end
                self:_safeInvoke(sourceLabel, elementDef.Callback, num, elementCtx)
            end,
        })

        mounted = true
        if (not isLocked) and savedVal ~= nil and elementDef.RunOnLoad ~= false then
            task.defer(function()
                self:_safeInvoke(sourceLabel, elementDef.Callback, defaultVal, elementCtx)
            end)
        end

        return wrapControlHandle(control)
    elseif elType == "Button" then
        local elementCtx = self:_buildElementCtx(ctx, ctx.Maid)
        local control = sectionObj:Button({
            Title = title,
            Desc = desc,
            Icon = elementDef.Icon or "play",
            Locked = isLocked,
            LockedTitle = lockReason,
            Callback = function()
                if isLocked then
                    self:Notify(title, lockReason or "Unavailable", 3)
                    return
                end
                self:_safeInvoke(sourceLabel, elementDef.Callback, elementCtx)
            end,
        })
        return wrapControlHandle(control)
    elseif elType == "Dropdown" then
        local options = cloneArray(elementDef.Options or elementDef.Values or {})
        local isMulti = elementDef.Multi == true
        local savedVal = (not isLocked) and self:_readSavedValue(moduleName, elementDef, configKey) or nil
        local initialSelection = if savedVal ~= nil then savedVal else elementDef.Default
        local elementCtx = self:_buildElementCtx(ctx, ctx.Maid)
        local mounted = false

        local control = sectionObj:Dropdown({
            Title = title,
            Desc = desc,
            Values = options,
            Value = initialSelection,
            Multi = isMulti,
            AllowNone = elementDef.AllowNone,
            SearchBarEnabled = elementDef.SearchBarEnabled,
            Locked = isLocked,
            LockedTitle = lockReason,
            Callback = function(selected)
                if isLocked then
                    return
                end
                if saveEnabled and mounted then
                    self._config:Set(configKey, selected)
                end
                self:_safeInvoke(sourceLabel, elementDef.Callback, selected, elementCtx)
            end,
        })

        mounted = true
        if (not isLocked) and savedVal ~= nil and elementDef.RunOnLoad ~= false then
            task.defer(function()
                self:_safeInvoke(sourceLabel, elementDef.Callback, initialSelection, elementCtx)
            end)
        end

        return wrapControlHandle(control)
    elseif elType == "Input" then
        local savedVal = (not isLocked) and self:_readSavedValue(moduleName, elementDef, configKey) or nil
        local initialText = tostring(if savedVal ~= nil then savedVal else (elementDef.Default or ""))
        local elementCtx = self:_buildElementCtx(ctx, ctx.Maid)
        local initialized = false

        local control = sectionObj:Input({
            Title = title,
            Desc = desc,
            Placeholder = elementDef.Placeholder or "Enter text...",
            Value = initialText,
            InputIcon = elementDef.Icon,
            Type = elementDef.MultiLine and "Textarea" or "Input",
            Locked = isLocked,
            LockedTitle = lockReason,
            Callback = function(text)
                if not initialized or isLocked then
                    return
                end
                local strText = tostring(text or "")
                if elementDef.Numeric then
                    local num = tonumber(strText)
                    if not num then
                        self:Notify(title, "Please enter a valid number.", 3)
                        return
                    end
                    strText = tostring(num)
                end
                if saveEnabled then
                    self._config:Set(configKey, strText)
                end
                self:_safeInvoke(sourceLabel, elementDef.Callback, strText, elementCtx)
            end,
        })

        initialized = true
        if (not isLocked) and savedVal ~= nil and elementDef.RunOnLoad ~= false then
            task.defer(function()
                self:_safeInvoke(sourceLabel, elementDef.Callback, initialText, elementCtx)
            end)
        end

        return wrapControlHandle(control)
    elseif elType == "Keybind" then
        local savedVal = (not isLocked) and self:_readSavedValue(moduleName, elementDef, configKey) or nil
        local initialKey = savedVal or elementDef.Default or "F"
        if typeof(initialKey) == "EnumItem" then
            initialKey = initialKey.Name
        end
        local elementCtx = self:_buildElementCtx(ctx, ctx.Maid)

        local control = sectionObj:Keybind({
            Title = title,
            Desc = desc,
            Value = tostring(initialKey),
            Locked = isLocked,
            LockedTitle = lockReason,
            Callback = function(keyName)
                if isLocked then
                    return
                end
                if saveEnabled then
                    self._config:Set(configKey, tostring(keyName))
                end
                self:_safeInvoke(sourceLabel, elementDef.Callback, keyName, elementCtx)
            end,
        })
        return wrapControlHandle(control)
    elseif elType == "Label" or elType == "Paragraph" then
        local contentText = tostring(elementDef.Content or elementDef.Desc or "")
        local para = sectionObj:Paragraph({
            Title = title,
            Desc = contentText,
        })

        return {
            _raw = para,
            SetTitle = function(_, newTitle)
                if para and type(para.SetTitle) == "function" then
                    pcall(para.SetTitle, para, tostring(newTitle))
                end
            end,
            SetDesc = function(_, newContent)
                if para and type(para.SetDesc) == "function" then
                    pcall(para.SetDesc, para, tostring(newContent))
                end
            end,
            SetContent = function(_, newTitle, newContent)
                if para and type(para.SetTitle) == "function" and newTitle ~= nil then
                    pcall(para.SetTitle, para, tostring(newTitle))
                end
                if para and type(para.SetDesc) == "function" and newContent ~= nil then
                    pcall(para.SetDesc, para, tostring(newContent))
                end
            end,
            Lock = function() end,
            Unlock = function() end,
        }
    end

    if self._logger then
        self._logger:Warn(sourceLabel, "Unsupported control type '" .. elType .. "', rendering button fallback.")
    end
    return wrapControlHandle(sectionObj:Button({
        Title = title,
        Desc = desc or "Run action",
        Locked = isLocked,
        LockedTitle = lockReason,
        Callback = function()
            if isLocked then
                self:Notify(title, lockReason or "Unavailable", 3)
                return
            end
            self:_safeInvoke(sourceLabel, elementDef.Callback, self:_buildElementCtx(ctx, ctx.Maid))
        end,
    }))
end

function UIAdapter:Notify(title, content, duration)
    local t = tostring(title or "Sofwan.gg")
    local c = tostring(content or "")
    local d = tonumber(duration) or 3

    local ok = false
    if self._engine and type(self._engine.Notify) == "function" then
        ok = pcall(function()
            self._engine:Notify({
                Title = t,
                Content = c,
                Icon = "bell",
                Duration = d,
            })
        end)
    end

    if not ok then
        pcall(function()
            StarterGui:SetCore("SendNotification", {
                Title = t,
                Text = c,
                Duration = d,
            })
        end)
    end
end

function UIAdapter:Destroy()
    self._dialogOpen = false
    for slot, tw in pairs(self._activeTweens) do
        pcall(function() tw:Cancel() end)
        self._activeTweens[slot] = nil
    end
    for i, conn in ipairs(self._motionConns) do
        pcall(function() conn:Disconnect() end)
        self._motionConns[i] = nil
    end
    if self._window then
        pcall(function()
            self._window:Destroy()
        end)
        self._window = nil
    end

    if self._engine then
        local guis = {
            self._engine.ScreenGui,
            self._engine.NotificationGui,
            self._engine.DropdownGui,
            self._engine.TooltipGui,
        }
        for _, gui in ipairs(guis) do
            if typeof(gui) == "Instance" then
                pcall(function()
                    gui:Destroy()
                end)
            end
        end
    end

    self._tabs = {}
    self._sections = setmetatable({}, { __mode = "k" })
end

return UIAdapter
]=]
    BUNDLE_MODULES["core/loader.lua"] = [=[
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
    clean = clean:gsub("%.lua[u]?$", ""):gsub("%.txt$", "")
    clean = clean:gsub("[_%-]+", " ")
    clean = clean:gsub("(%a)([%w']*)", function(first, rest)
        return string.upper(first) .. rest
    end)
    return trim(clean)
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

local function defaultHttpGetRetry(url, maxRetries)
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

function Loader:_renderModuleTable(category, entry, mod, defaultTab, defaultIcon)
    local logSource = tostring(entry.title or prettifyName(entry.name))

    if mod.Enabled == false then
        self._state:RecordSkipped(category, logSource, "Disabled")
        self._logger:Info(logSource, "Skipped disabled module.")
        return true
    end

    if not moduleMatchesCurrentGame(mod, entry.ids) then
        self._state:RecordSkipped(category, logSource, "Game mismatch")
        self._logger:Info(logSource, "Skipped module for current PlaceId/GameId.")
        return true
    end

    local moduleName = tostring(mod.Name or logSource)
    local inferredTab, inferredIcon = inferTabAndIcon(moduleName, entry.group)
    local tabName = tostring(mod.Tab or (category == "games" and defaultTab) or inferredTab or defaultTab or "Universal")
    local tabIcon = mod.TabIcon or (category == "games" and defaultIcon) or inferredIcon or defaultIcon or "sliders-horizontal"
    local defaultSection = tostring(mod.Section or entry.group or moduleName)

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
        self._ui:Notify("Addon Error", label .. ": compile error", 4)
        return false
    end

    local okExec, execErr = xpcall(fn, debug.traceback)
    if not okExec then
        self._logger:Error(label, "Runtime error: " .. tostring(execErr))
        self._ui:Notify("Addon Error", label .. ": execution failed", 4)
        return false
    end

    self._logger:Info(label, "Launched addon module.")
    self._ui:Notify("Addons", label .. " launched.", 3)
    return true
end

function Loader:_registerExternalButton(groupName, title, addonKey, isPinned, runFn)
    local tabObj = self._ui:GetOrCreateTab("Addons", "terminal")
    local sectionObj = self._ui:GetOrCreateSection(tabObj, groupName)
    local ctx = self:_createContext(title, self._maid:CreateChildMaid())
    local launchedRegistry = getLaunchedRegistry()
    local alreadyLaunched = launchedRegistry[addonKey] == true
    local buttonHandle
    local warnText = (isPinned == false)
        and "External (dynamic) • tidak bisa di-unload."
        or "External • tidak bisa di-unload."

    buttonHandle = self._ui:AddElement(sectionObj, {
        Type = "Button",
        Id = "addon_" .. addonKey,
        Title = title,
        Icon = "play",
        Save = false,
        Locked = alreadyLaunched,
        LockedTitle = alreadyLaunched and "Launched" or nil,
        Callback = function()
            if launchedRegistry[addonKey] then
                self._ui:Notify("Addons", title .. " already running.", 2.5)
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
                        self._ui:Notify("Addons", "Failed: " .. title, 3.5)
                    end
                end,
            })
        end,
    }, ctx)

    self._state:RecordLoaded("external", { name = title, tab = "Addons" })
    self._logger:Info(title, "Registered addon button.")
end

function Loader:_fetchModule(category, entry, buildId)
    local label = tostring(entry.title or prettifyName(entry.name))

    if entry.ids and #entry.ids > 0 and not matchesGameIds(entry.ids) then
        self._state:RecordSkipped(category, label, "Game mismatch")
        self._logger:Info(label, "Skipped module (PlaceId/GameId mismatch).")
        return nil
    end

    local okFetch, source = pcall(self._fetchRaw, entry.path, buildId)
    if not okFetch or type(source) ~= "string" then
        self._state:RecordFailed(category, label, "Load failed")
        self._logger:Error(label, "Unable to read module source.")
        return nil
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

    return {
        category = category,
        entry = entry,
        label = label,
        result = result,
        order = (type(result) == "table" and tonumber(result.Order)) or 50,
    }
end

function Loader:_mountModule(item)
    local category = item.category
    local entry = item.entry
    local label = item.label
    local result = item.result
    local defaultTab = category == "games" and ("Game: " .. getGameName()) or "Universal"
    local defaultIcon = category == "games" and "gamepad-2" or "sparkles"

    if type(result) == "function" then
        local inferredTab, inferredIcon = inferTabAndIcon(label, entry.group)
        local tabObj = self._ui:GetOrCreateTab(category == "games" and defaultTab or inferredTab, category == "games" and defaultIcon or inferredIcon)
        local sectionObj = self._ui:GetOrCreateSection(tabObj, tostring(entry.group or "Actions"))
        local moduleMaid = self._maid:CreateChildMaid()
        local ctx = self:_createContext(label, moduleMaid)

        self._ui:AddElement(sectionObj, {
            Type = "Button",
            Title = label,
            Save = false,
            Callback = function(btnCtx)
                result(btnCtx)
            end,
        }, ctx)

        self._state:RecordLoaded(category, { name = label, tab = inferredTab })
        self._logger:Info(label, "Registered quick action.")
        return
    end

    if type(result) ~= "table" then
        self._state:RecordFailed(category, label, "Invalid module return type: " .. typeof(result))
        self._logger:Error(label, "Unexpected module return type: " .. typeof(result))
        return
    end

    self:_renderModuleTable(category, entry, result, defaultTab, defaultIcon)
end

function Loader:_loadExternal(entry, buildId)
    local title = tostring(entry.title or prettifyName(entry.name))
    local addonKey = string.lower(tostring(entry.name or title)):gsub("[^%w_]+", "_")

    if entry.ids and #entry.ids > 0 and not matchesGameIds(entry.ids) then
        self._state:RecordSkipped("external", title, "Game mismatch")
        self._logger:Info(title, "Skipped addon (PlaceId/GameId mismatch).")
        return
    end

    local okFetch, source = pcall(self._fetchRaw, entry.path, buildId)
    if not okFetch or type(source) ~= "string" then
        self._state:RecordFailed("external", title, "Load failed")
        self._logger:Error(title, "Unable to load addon source.")
        return
    end

    local trimmed = trim(source)
    local groupName = tostring(entry.group or "Utility")
    if groupName == "Loaded Scripts" or groupName == "Utility Addons" then
        groupName = "Utility"
    end
    local isPinned = entry.pinned

    if not trimmed:find("\n") and (trimmed:match("^https?://%S+$")) then
        self:_registerExternalButton(groupName, title, addonKey, isPinned, function()
            local okGet, remoteSource = pcall(self._httpGet, trimmed, 3)
            if not okGet or type(remoteSource) ~= "string" then
                self._logger:Error(title, "Unable to fetch addon payload.")
                self._ui:Notify("Addons", "Failed: " .. title, 3.5)
                return false
            end
            return self:_executeRawCode(remoteSource, title)
        end)
        return
    end

    if looksLikeModuleContract(trimmed) then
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

        if type(result) == "table" and (result.Elements or result.Name) then
            self:_renderModuleTable("external", entry, result, "Addons", "terminal")
            return
        end
    end

    self:_registerExternalButton(groupName, title, addonKey, isPinned, function()
        return self:_executeRawCode(source, title)
    end)
end

function Loader:_refreshDiagnosticsLabels()
    if not self._diagRefs.summary then
        return
    end

    local stats = self._state:GetStats()
    local counts = self._logger:GetCounts()
    local summaryText = string.format(
        "%dU • %dG • %dA • %d Skip • %d Fail\n%d logs (%d err)",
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
        Title = "Reload",
        Icon = "refresh-cw",
        Save = false,
        Callback = function()
            if type(self._reloadCallback) == "function" then
                self._ui:Notify("Sofwan.gg", "Reloading...", 2)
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
            "Build %s • %s\nPlace %s • %s",
            self._state:GetBuildId(),
            self._logger.GetExecutorName(),
            tostring(game.PlaceId),
            persistenceMode
        ),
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
]=]
    BUNDLE_MODULES["features/universal/day_lock.lua"] = [=[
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
            Id = "day_lock_enabled",
            Section = "Day Lock",
            Title = "Day Lock",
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
            Id = "day_lock_clock_time",
            Section = "Day Lock",
            Title = "Clock Time",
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
            Id = "day_lock_adjust_look",
            Section = "Day Lock",
            Title = "Lighting & Fog",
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
            Id = "day_lock_brightness",
            Section = "Day Lock",
            Title = "Brightness",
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
            Id = "day_lock_fog_end",
            Section = "Day Lock",
            Title = "Fog End",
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
]=]
    BUNDLE_MODULES["features/universal/movement_hub.lua"] = [=[
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")

local env = (type(getgenv) == "function" and getgenv()) or _G

local SpeedConfig = {
    Enabled = false,
    Speed = 100,
    UseMetaHook = false,
    ForceMetaHook = false,
    InfJump = false,
    AntiAFK = false,
    DebugMode = false,
}

local function getHumanoid(char)
    local character = char or (Players.LocalPlayer and Players.LocalPlayer.Character)
    if not character then
        return nil
    end
    return character:FindFirstChildOfClass("Humanoid")
end

local function applyWalkSpeed(hum, value)
    if not hum then
        return
    end
    pcall(function()
        hum.AutoJumpEnabled = false
        hum.WalkSpeed = value
    end)
end

local function supportsMetaHook()
    return type(getrawmetatable) == "function"
        and type(setreadonly) == "function"
        and type(newcclosure) == "function"
        and type(checkcaller) == "function"
end

local function installMetaHook(logger)
    if env.SofwanMetaHookInstalled then
        return true
    end

    if not supportsMetaHook() then
        if logger then
            logger:Warn("movement_hub", "MetaHook functions unavailable in this environment.")
        end
        return false
    end

    local ok, err = pcall(function()
        local mt = getrawmetatable(game)
        setreadonly(mt, false)

        if not env._SofwanOriginalNewIndex then
            env._SofwanOriginalNewIndex = mt.__newindex
        end

        local originalFunc = env._SofwanOriginalNewIndex
        mt.__newindex = newcclosure(function(self, idx, val)
            if idx == "WalkSpeed" and not checkcaller() then
                if SpeedConfig.Enabled and (SpeedConfig.UseMetaHook or SpeedConfig.ForceMetaHook) then
                    return originalFunc(self, idx, SpeedConfig.Speed)
                end
            end
            return originalFunc(self, idx, val)
        end)

        setreadonly(mt, true)
        env.SofwanMetaHookInstalled = true
    end)

    if not ok and logger then
        logger:Warn("movement_hub", "Failed to install MetaHook: " .. tostring(err))
    end
    return ok
end

return {
    Name = "Movement Hub",
    Tab = "Movement",
    TabIcon = "footprints",
    Order = 10,
    Enabled = true,

    Init = function(ctx)
        if type(env.CleanupWalkspeedSystem) == "function" then
            pcall(env.CleanupWalkspeedSystem)
            env.WalkspeedSystemLoaded = false
        end

        ctx.State:Set("SpeedConfig", SpeedConfig)
        env.SofwanSpeedConfig = SpeedConfig

        ctx.Maid:GiveTask(function()
            SpeedConfig.Enabled = false
            SpeedConfig.UseMetaHook = false
            SpeedConfig.InfJump = false
            SpeedConfig.AntiAFK = false
        end)
    end,

    Elements = {
        {
            Type = "Toggle",
            Id = "walkspeed_enabled",
            Section = "WalkSpeed",
            Title = "WalkSpeed",
            Order = 10,
            Default = false,
            Callback = function(enabled, ctx)
                local player = Players.LocalPlayer
                if not player then
                    return
                end

                SpeedConfig.Enabled = enabled
                if not enabled then
                    SpeedConfig.UseMetaHook = false
                    local hum = getHumanoid()
                    if hum then
                        pcall(function()
                            hum.WalkSpeed = 16
                        end)
                    end
                    return
                end

                local smartCheckToken = 0

                local function bindCharacter(char)
                    if not char or not SpeedConfig.Enabled then
                        return
                    end
                    local hum = char:WaitForChild("Humanoid", 10)
                    if not hum or not SpeedConfig.Enabled then
                        return
                    end

                    ctx.Maid:SetTask("speedLock", hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
                        if not SpeedConfig.Enabled then
                            return
                        end
                        if SpeedConfig.UseMetaHook or SpeedConfig.ForceMetaHook then
                            return
                        end
                        if math.abs(hum.WalkSpeed - SpeedConfig.Speed) > 1 then
                            applyWalkSpeed(hum, SpeedConfig.Speed)
                        end
                    end))

                    smartCheckToken = smartCheckToken + 1
                    local currentToken = smartCheckToken
                    ctx.Maid:SetTask("smartCheck", task.spawn(function()
                        task.wait(1.0)
                        if not SpeedConfig.Enabled or currentToken ~= smartCheckToken then
                            return
                        end
                        if player.Character ~= char then
                            return
                        end

                        if SpeedConfig.ForceMetaHook then
                            installMetaHook(ctx.Logger)
                            SpeedConfig.UseMetaHook = true
                            applyWalkSpeed(hum, SpeedConfig.Speed)
                            return
                        end

                        applyWalkSpeed(hum, SpeedConfig.Speed)
                        task.wait(0.4)
                        if not SpeedConfig.Enabled or currentToken ~= smartCheckToken then
                            return
                        end

                        local diff = math.abs(hum.WalkSpeed - SpeedConfig.Speed)
                        if diff <= 1 then
                            SpeedConfig.UseMetaHook = false
                        else
                            if installMetaHook(ctx.Logger) then
                                SpeedConfig.UseMetaHook = true
                                applyWalkSpeed(hum, SpeedConfig.Speed)
                            end
                        end
                    end))
                end

                ctx.Maid:SetTask("charAdded", player.CharacterAdded:Connect(function(char)
                    task.wait(0.4)
                    bindCharacter(char)
                end))

                if player.Character then
                    bindCharacter(player.Character)
                end
            end,
        },
        {
            Type = "Slider",
            Id = "walkspeed_value",
            Section = "WalkSpeed",
            Title = "Speed",
            Order = 20,
            Min = 16,
            Max = 300,
            Default = 100,
            Step = 1,
            Suffix = "ws",
            Callback = function(value)
                SpeedConfig.Speed = value
                if SpeedConfig.Enabled then
                    local hum = getHumanoid()
                    if hum then
                        applyWalkSpeed(hum, value)
                    end
                end
            end,
        },
        {
            Type = "Toggle",
            Id = "walkspeed_force_compat",
            Section = "WalkSpeed",
            Title = "Compat Mode",
            Order = 30,
            Default = false,
            Requires = "metahook",
            Callback = function(enabled, ctx)
                SpeedConfig.ForceMetaHook = enabled
                if enabled then
                    local ok = installMetaHook(ctx.Logger)
                    if not ok then
                        ctx.Notify("WalkSpeed", "Unsupported here.", 2.5)
                    else
                        SpeedConfig.UseMetaHook = true
                    end
                elseif not SpeedConfig.Enabled then
                    SpeedConfig.UseMetaHook = false
                end
            end,
        },
        {
            Type = "Toggle",
            Id = "infinite_jump",
            Section = "Utilities",
            Title = "Infinite Jump",
            Order = 40,
            Default = false,
            Callback = function(enabled, ctx)
                SpeedConfig.InfJump = enabled
                if not enabled then
                    return
                end

                ctx.Maid:GiveTask(UserInputService.JumpRequest:Connect(function()
                    if not SpeedConfig.InfJump then
                        return
                    end
                    local hum = getHumanoid()
                    if hum then
                        hum:ChangeState(Enum.HumanoidStateType.Jumping)
                    end
                end))
            end,
        },
        {
            Type = "Toggle",
            Id = "anti_afk",
            Section = "Utilities",
            Title = "Anti-AFK",
            Order = 50,
            Default = true,
            Callback = function(enabled, ctx)
                SpeedConfig.AntiAFK = enabled
                if not enabled then
                    return
                end

                local player = Players.LocalPlayer
                if not player then
                    return
                end

                local lastAction = 0
                ctx.Maid:GiveTask(player.Idled:Connect(function()
                    if not SpeedConfig.AntiAFK then
                        return
                    end
                    if tick() - lastAction < 3 then
                        return
                    end
                    lastAction = tick()

                    pcall(function()
                        VirtualUser:CaptureController()
                        VirtualUser:ClickButton2(Vector2.new())
                    end)
                end))
            end,
        },
    },
}
]=]
    BUNDLE_MODULES["features/universal/noclip.lua"] = [=[
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

return {
    Name = "Noclip System",
    Tab = "Movement",
    TabIcon = "footprints",
    Order = 20,
    Enabled = true,

    Elements = {
        {
            Type = "Toggle",
            Id = "noclip_enabled",
            Section = "Collision",
            Title = "Noclip",
            Order = 10,
            Default = false,
            Callback = function(enabled, ctx)
                local player = Players.LocalPlayer
                if not player then
                    return
                end

                local parts = {}
                local changed = {}

                local function unbind()
                    ctx.Maid:CleanTask("noclipStepped")
                    ctx.Maid:CleanTask("noclipAdded")
                    ctx.Maid:CleanTask("noclipRemoving")

                    for part in pairs(changed) do
                        if typeof(part) == "Instance" and part.Parent then
                            pcall(function()
                                part.CanCollide = true
                            end)
                        end
                    end
                    parts = {}
                    changed = {}
                end

                if not enabled then
                    unbind()
                    return
                end

                local function bind(char)
                    unbind()
                    if not char then
                        return
                    end

                    local function addPart(obj)
                        if obj:IsA("BasePart") then
                            parts[obj] = true
                        end
                    end

                    for _, obj in ipairs(char:GetDescendants()) do
                        addPart(obj)
                    end

                    ctx.Maid:SetTask("noclipAdded", char.DescendantAdded:Connect(addPart))
                    ctx.Maid:SetTask("noclipRemoving", char.DescendantRemoving:Connect(function(obj)
                        if changed[obj] then
                            pcall(function()
                                obj.CanCollide = true
                            end)
                        end
                        parts[obj] = nil
                        changed[obj] = nil
                    end))

                    ctx.Maid:SetTask("noclipStepped", RunService.Stepped:Connect(function()
                        for part in pairs(parts) do
                            if part.Parent == nil then
                                parts[part] = nil
                                changed[part] = nil
                            elseif part.CanCollide then
                                changed[part] = true
                                part.CanCollide = false
                            end
                        end
                    end))
                end

                ctx.Maid:GiveTask(unbind)
                ctx.Maid:SetTask("noclipCharAdded", player.CharacterAdded:Connect(function(char)
                    task.wait(0.2)
                    bind(char)
                end))

                if player.Character then
                    bind(player.Character)
                end
            end,
        },
    },
}
]=]
    BUNDLE_MODULES["features/external/ak_admin.txt"] = [=[
local function _d(t) local c={} for i=1,#t do c[i]=string.char(t[i]) end return table.concat(c) end
loadstring(game:HttpGet(_d({ 104, 116, 116, 112, 115, 58, 47, 47, 97, 107, 97, 100, 109, 105, 110, 46, 110, 101, 116 }), true))()
]=]
    BUNDLE_MODULES["features/external/infinite_yield.txt"] = [=[
local function _d(t) local c={} for i=1,#t do c[i]=string.char(t[i]) end return table.concat(c) end
loadstring(game:HttpGet(_d({ 104, 116, 116, 112, 115, 58, 47, 47, 114, 97, 119, 46, 103, 105, 116, 104, 117, 98, 117, 115, 101, 114, 99, 111, 110, 116, 101, 110, 116, 46, 99, 111, 109, 47, 69, 100, 103, 101, 73, 89, 47, 105, 110, 102, 105, 110, 105, 116, 101, 121, 105, 101, 108, 100, 47, 99, 102, 97, 49, 97, 56, 57, 51, 57, 50, 48, 102, 55, 100, 53, 53, 98, 57, 50, 48, 97, 50, 49, 99, 51, 51, 97, 56, 55, 97, 56, 50, 51, 100, 101, 57, 57, 54, 102, 55, 47, 115, 111, 117, 114, 99, 101 }), true))()
]=]
    BUNDLE_MODULES["features/external/speed_hub_x.txt"] = [=[
local function _d(t) local c={} for i=1,#t do c[i]=string.char(t[i]) end return table.concat(c) end
loadstring(game:HttpGet(_d({ 104, 116, 116, 112, 115, 58, 47, 47, 114, 97, 119, 46, 103, 105, 116, 104, 117, 98, 117, 115, 101, 114, 99, 111, 110, 116, 101, 110, 116, 46, 99, 111, 109, 47, 65, 104, 109, 97, 100, 86, 57, 57, 47, 83, 112, 101, 101, 100, 45, 72, 117, 98, 45, 88, 47, 102, 53, 101, 97, 54, 99, 99, 97, 49, 52, 99, 98, 101, 57, 55, 48, 57, 101, 102, 55, 50, 55, 49, 56, 54, 52, 100, 49, 98, 55, 50, 97, 55, 50, 102, 57, 55, 102, 97, 49, 47, 83, 112, 101, 101, 100, 37, 50, 48, 72, 117, 98, 37, 50, 48, 88, 46, 108, 117, 97 }), true))()
]=]
    BUNDLE_MODULES["features/external/talentless.txt"] = [=[
local function _d(t) local c={} for i=1,#t do c[i]=string.char(t[i]) end return table.concat(c) end
loadstring(game:HttpGet(_d({ 104, 116, 116, 112, 115, 58, 47, 47, 104, 101, 108, 108, 111, 104, 101, 108, 108, 111, 104, 101, 108, 108, 48, 46, 99, 111, 109, 47, 116, 97, 108, 101, 110, 116, 108, 101, 115, 115, 45, 114, 97, 119, 47, 84, 65, 76, 69, 78, 84, 76, 69, 83, 83, 46, 108, 117, 97 }), true))()
]=]
    local env = (type(getgenv) == 'function' and getgenv()) or _G
    local CORE_PATHS = { "core/maid.lua", "core/logger.lua", "core/state.lua", "core/config.lua", "core/ui_adapter.lua", "core/loader.lua" }
    local function notifyFatal(msg)
        local text = tostring(msg or 'Startup failed'):sub(1, 180)
        warn('[Sofwan.gg] ' .. text)
        pcall(function()
            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = 'Sofwan.gg Error',
                Text = text,
                Duration = 6,
            })
        end)
    end
    local function waitGameLoaded()
        if not game:IsLoaded() then
            pcall(function() game.Loaded:Wait() end)
        end
    end
    local function compileCoreCache(cache)
        local compiled = {}
        for _, path in ipairs(CORE_PATHS) do
            local src = cache[path]
            if type(src) ~= 'string' then
                return nil, 'Missing core module'
            end
            local fn, compileErr = loadstring(src, '@' .. tostring(path))
            if not fn then
                return nil, 'Core compile error: ' .. tostring(compileErr)
            end
            compiled[path] = fn
        end
        return compiled, nil
    end
    local runEntry
    runEntry = function(precompiledCore)
        waitGameLoaded()
        local function fetchRaw(path)
            local cleanPath = tostring(path):gsub('^/+', '')
            local src = BUNDLE_MODULES[cleanPath]
            if type(src) ~= 'string' then
                error('Missing embedded module')
            end
            return src
        end
        local function fetchIndex()
            return BUNDLE_INDEX
        end
        local compiled = precompiledCore
        if not compiled then
            local err
            compiled, err = compileCoreCache(BUNDLE_MODULES)
            if not compiled then
                notifyFatal(err)
                return false
            end
        end
        if env.__MODULAR_UI_INSTANCE and type(env.__MODULAR_UI_INSTANCE.Cleanup) == 'function' then
            pcall(env.__MODULAR_UI_INSTANCE.Cleanup)
            task.wait(0.15)
        elseif _G.__MODULAR_UI_INSTANCE and type(_G.__MODULAR_UI_INSTANCE.Cleanup) == 'function' then
            pcall(_G.__MODULAR_UI_INSTANCE.Cleanup)
            task.wait(0.15)
        end
        local function execCore(path)
            local ok, mod = xpcall(compiled[path], debug.traceback)
            if not ok then
                error('Core execution error: ' .. tostring(mod))
            end
            return mod
        end
        local okBoot, bootErr = xpcall(function()
            local Maid = execCore('core/maid.lua')
            local Logger = execCore('core/logger.lua')
            local State = execCore('core/state.lua')
            local Config = execCore('core/config.lua')
            local UIAdapter = execCore('core/ui_adapter.lua')
            local Loader = execCore('core/loader.lua')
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
            ui:CreateWindow({ Title = 'Sofwan.gg', Folder = 'SofwanGG', Transparent = true, Acrylic = true, HideSearchBar = false, Size = UDim2.fromOffset(580, 420) })
            local loader = Loader.new({
                FetchRaw = fetchRaw,
                FetchIndex = fetchIndex,
                Maid = rootMaid,
                Logger = logger,
                State = state,
                Config = config,
                UI = ui,
                UnloadCallback = cleanupInstance,
                ReloadCallback = function()
                    if isReloading then return end
                    isReloading = true
                    local nextCore, err = compileCoreCache(BUNDLE_MODULES)
                    if not nextCore then
                        isReloading = false
                        ui:Notify('Reload Failed', tostring(err), 4)
                        logger:Error('reload', tostring(err))
                        return
                    end
                    cleanupInstance()
                    task.wait(0.1)
                    runEntry(nextCore)
                end,
            })
            loader:LoadAll()
            local stats = state:GetStats()
            local totalLoaded = stats.universal + stats.games + stats.external
            local summary = string.format('Ready • %d loaded', totalLoaded)
            if stats.failed > 0 then summary = summary .. string.format(' • %d failed', stats.failed) end
            ui:Notify('Sofwan.gg', summary, 3)
        end, debug.traceback)
        if not okBoot then
            notifyFatal(bootErr)
            return false
        end
        return true
    end
    runEntry()
end
