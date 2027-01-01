do
    local BUNDLE_INDEX = {
        schemaVersion = "2.0.0",
        version = "2.0.0",
        build_id = "2-bc0a99d",
        channel = "stable",
        source_mode = "Bundle",
        core = {
            { id = "Core.Maid", path = "core/maid.lua", version = "2.0.0", sha256 = "7527f912623bad677201af227a64f19a51ce6307613f99d344d0aa00c3d6a5e3", scope = "core" },
            { id = "Core.Logger", path = "core/logger.lua", version = "2.0.0", sha256 = "cd53d00e37ee18ce03e3506476d9790a9eb3bdffba98f40a12d037e0d47bdb35", scope = "core" },
            { id = "Core.State", path = "core/state.lua", version = "2.0.0", sha256 = "de68cb619a85845f98caf7eacec420897edf1f31980d8f561f318cb0e8738974", scope = "core" },
            { id = "Core.Config", path = "core/config.lua", version = "2.0.0", sha256 = "2f4791c14bc3f9370e5112a4c6d8a012a0b6d778502c72747f45bbe13a2d84f9", scope = "core" },
            { id = "Core.Security", path = "core/security.lua", version = "2.0.0", sha256 = "e90bc2a1e226df8ed264e879f011cac7ef9faee73100df874e602cc78ee43259", scope = "core" },
            { id = "Core.Cache", path = "core/cache.lua", version = "2.0.0", sha256 = "752d4ff62073bad1b98f604e1d062e2764e552aed35f15634ef656812207b97c", scope = "core" },
            { id = "Core.Analyzer", path = "core/analyzer.lua", version = "2.0.0", sha256 = "b5f7120b90d0dafc182a7a0c4525436451d3657e395c4d5d2a659458179aaa70", scope = "core" },
            { id = "Core.SmartAnalyzer", path = "core/smart_analyzer.lua", version = "2.0.0", sha256 = "ebb6cb1ea985a9e9c0ff9dc3afaca0769dc1447d054b36ea1ab094b612eca3be", scope = "core" },
            { id = "Core.Discovery", path = "core/discovery.lua", version = "2.0.0", sha256 = "6d6c1210a480d3fae1833a430d4781b0d2b7be15eb145b672885b058624941fc", scope = "core" },
            { id = "Core.Dependency", path = "core/dependency.lua", version = "2.0.0", sha256 = "2a7b4385b1a546a37afbef41a54bab0bf907cfdb4501520b4bf3d5eac335bd25", scope = "core" },
            { id = "Core.Updater", path = "core/updater.lua", version = "2.0.0", sha256 = "13ec42a787a8f46382451949f8fa39504fdc222c16ebd32cef1bda16ed72faaa", scope = "core" },
            { id = "Core.UI", path = "core/ui_adapter.lua", version = "2.0.0", sha256 = "393ca77f03c737bd0dfc525b60ff997ee9c066b82786e12eee99fbcfc7d1e456", scope = "ui" },
            { id = "Core.AutoUI", path = "core/auto_ui.lua", version = "2.0.0", sha256 = "cd7425b719bd4ad0be00bdbd785e54eb5cbc9d7b09ce0427ac4930ef18915a4e", scope = "ui" },
            { id = "Core.Loader", path = "core/loader.lua", version = "2.0.0", sha256 = "1c2efa0f30f7cd0b7ef5b34833a1686ecdbc0ecfd5c5450a07568701fd445142", scope = "core" },
        },
        plugins = {
            { id = "external.ak_admin", name = "AK Admin", description = "", category = "Admin", version = "1.0.0", author = "Sofwan.GG", type = "external_url", sourceBucket = "external", path = "features/external/ak_admin.txt", game = "Universal", placeIds = {  }, gameIds = {  }, dependencies = {  }, permissions = { "external_exec", "http" }, tags = { "admin", "external", "external_url" }, enabled = true, pinned = false, validationStatus = "published", sha256 = "9f881bf1889549e0bb441addddb282758215659daf3ca15e994809c49d69dd8f" },
            { id = "external.infinite_yield", name = "Infinite Yield", description = "", category = "Admin", version = "1.0.0", author = "Sofwan.GG", type = "external_url", sourceBucket = "external", path = "features/external/infinite_yield.txt", game = "Universal", placeIds = {  }, gameIds = {  }, dependencies = {  }, permissions = { "external_exec", "http" }, tags = { "admin", "external", "external_url" }, enabled = true, pinned = true, validationStatus = "published", sha256 = "5cc3256b1f17df814bf67ce118cf0229b07aa2090a4711775dc29f80ccdc37af" },
            { id = "external.quick_list", name = "Quick List", description = "", category = "Interface", version = "1.0.0", author = "Sofwan.GG", type = "quick_list", sourceBucket = "external", path = "features/external/quick_list.list", game = "Universal", placeIds = {  }, gameIds = {  }, dependencies = {  }, permissions = { "external_exec" }, tags = { "external", "interface", "quick_list" }, enabled = true, pinned = true, validationStatus = "published", sha256 = "f0a81b65577650b03cc0639cf7e4bed51fbf2bdacfc934c5c56a2e0978987ebf" },
            { id = "external.speed_hub_x", name = "Speed Hub X", description = "", category = "Utility", version = "1.0.0", author = "Sofwan.GG", type = "external_url", sourceBucket = "external", path = "features/external/speed_hub_x.txt", game = "Universal", placeIds = {  }, gameIds = {  }, dependencies = {  }, permissions = { "external_exec", "http" }, tags = { "external", "external_url", "utility" }, enabled = true, pinned = true, validationStatus = "published", sha256 = "9cada01280c8090c0296c34c6efdafe577139795ef640bec103cd1bb2555c037" },
            { id = "external.talentless", name = "Talentless", description = "", category = "Utility", version = "1.0.0", author = "Sofwan.GG", type = "external_url", sourceBucket = "external", path = "features/external/talentless.txt", game = "Universal", placeIds = {  }, gameIds = {  }, dependencies = {  }, permissions = { "external_exec", "http" }, tags = { "external", "external_url", "utility" }, enabled = true, pinned = false, validationStatus = "published", sha256 = "2303b2aad523fc65badaac20bf570f599030f4a5d2d8e34ed8dab870249131ba" },
            { id = "universal.day_lock", name = "Day & Lighting Lock", description = "", category = "Interface", version = "1.0.0", author = "Sofwan.GG", type = "universal", sourceBucket = "universal", path = "features/universal/day_lock.lua", game = "Universal", placeIds = {  }, gameIds = {  }, dependencies = { "Core.UI" }, permissions = {  }, tags = { "interface", "universal" }, enabled = false, pinned = true, validationStatus = "published", sha256 = "a48acc3652ddaa12058f80a5f35f1056a67dcb02a1b465cc874bec2955d1d0af" },
            { id = "universal.movement_hub", name = "Movement Hub", description = "", category = "Movement", version = "1.0.0", author = "Sofwan.GG", type = "universal", sourceBucket = "universal", path = "features/universal/movement_hub.lua", game = "Universal", placeIds = {  }, gameIds = {  }, dependencies = { "Core.UI" }, permissions = { "metahook" }, tags = { "movement", "universal" }, enabled = false, pinned = true, validationStatus = "published", sha256 = "807e1cc4c13b9ab3eccc0d3198681ffb587d3c89fa8061845c30ad463f79bf0e" },
            { id = "universal.noclip", name = "Noclip System", description = "", category = "Movement", version = "1.0.0", author = "Sofwan.GG", type = "universal", sourceBucket = "universal", path = "features/universal/noclip.lua", game = "Universal", placeIds = {  }, gameIds = {  }, dependencies = { "Core.UI" }, permissions = {  }, tags = { "movement", "universal" }, enabled = true, pinned = true, validationStatus = "published", sha256 = "c893a05ba2224fd1c0b3bf2f7bdf00bf7cb1878dc6d728f1af6808ec694a506b" },
        },
        quarantined = {
        },
        universal = {
            { id = "universal.day_lock", path = "features/universal/day_lock.lua", name = "day_lock", title = "Day & Lighting Lock", version = "1.0.0", category = "Interface", type = "universal", sha256 = "a48acc3652ddaa12058f80a5f35f1056a67dcb02a1b465cc874bec2955d1d0af", validationStatus = "published", group = "Day Lock", dependencies = { "Core.UI" } },
            { id = "universal.movement_hub", path = "features/universal/movement_hub.lua", name = "movement_hub", title = "Movement Hub", version = "1.0.0", category = "Movement", type = "universal", sha256 = "807e1cc4c13b9ab3eccc0d3198681ffb587d3c89fa8061845c30ad463f79bf0e", validationStatus = "published", group = "WalkSpeed", dependencies = { "Core.UI" }, permissions = { "metahook" } },
            { id = "universal.noclip", path = "features/universal/noclip.lua", name = "noclip", title = "Noclip System", version = "1.0.0", category = "Movement", type = "universal", sha256 = "c893a05ba2224fd1c0b3bf2f7bdf00bf7cb1878dc6d728f1af6808ec694a506b", validationStatus = "published", group = "Collision", dependencies = { "Core.UI" } },
        },
        games = {
        },
        external = {
            { id = "external.ak_admin", path = "features/external/ak_admin.txt", name = "ak_admin", title = "AK Admin", version = "1.0.0", category = "Admin", type = "external_url", sha256 = "9f881bf1889549e0bb441addddb282758215659daf3ca15e994809c49d69dd8f", validationStatus = "published", group = "Admin", permissions = { "external_exec", "http" }, pinned = false },
            { id = "external.infinite_yield", path = "features/external/infinite_yield.txt", name = "infinite_yield", title = "Infinite Yield", version = "1.0.0", category = "Admin", type = "external_url", sha256 = "5cc3256b1f17df814bf67ce118cf0229b07aa2090a4711775dc29f80ccdc37af", validationStatus = "published", group = "Admin", permissions = { "external_exec", "http" }, pinned = true },
            { id = "external.quick_list", path = "features/external/quick_list.list", name = "quick_list", title = "Quick List", version = "1.0.0", category = "Interface", type = "quick_list", sha256 = "f0a81b65577650b03cc0639cf7e4bed51fbf2bdacfc934c5c56a2e0978987ebf", validationStatus = "published", group = "Utility", permissions = { "external_exec" }, pinned = true },
            { id = "external.speed_hub_x", path = "features/external/speed_hub_x.txt", name = "speed_hub_x", title = "Speed Hub X", version = "1.0.0", category = "Utility", type = "external_url", sha256 = "9cada01280c8090c0296c34c6efdafe577139795ef640bec103cd1bb2555c037", validationStatus = "published", group = "Hubs", permissions = { "external_exec", "http" }, pinned = true },
            { id = "external.talentless", path = "features/external/talentless.txt", name = "talentless", title = "Talentless", version = "1.0.0", category = "Utility", type = "external_url", sha256 = "2303b2aad523fc65badaac20bf570f599030f4a5d2d8e34ed8dab870249131ba", validationStatus = "published", group = "Utility", permissions = { "external_exec", "http" }, pinned = false },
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
        _buildId = "2.0.0",
        _version = "2.0.0",
        _channel = "stable",
        _catalog = {},
        Loaded = {
            universal = {},
            games = {},
            external = {},
        },
        Failed = {},
        Skipped = {},
        Quarantined = {},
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
    self._buildId = tostring(buildId or "2.0.0")
end

function State:GetBuildId()
    return self._buildId
end

function State:SetVersion(ver)
    self._version = tostring(ver or "2.0.0")
end

function State:GetVersion()
    return self._version
end

function State:SetChannel(ch)
    self._channel = tostring(ch or "stable")
end

function State:GetChannel()
    return self._channel
end

function State:SetCatalog(items)
    self._catalog = type(items) == "table" and items or {}
end

function State:GetCatalog()
    return self._catalog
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

function State:RecordQuarantined(category, source, reason)
    table.insert(self.Quarantined, {
        category = tostring(category or "unknown"),
        source = tostring(source or "module"),
        reason = tostring(reason or "quarantined"),
    })
end

function State:GetStats()
    return {
        universal = #(self.Loaded.universal or {}),
        games = #(self.Loaded.games or {}),
        external = #(self.Loaded.external or {}),
        failed = #self.Failed,
        skipped = #self.Skipped,
        quarantined = #self.Quarantined,
    }
end

function State:ResetRuntime()
    self._values = {}
    self._catalog = {}
    self.Loaded = {
        universal = {},
        games = {},
        external = {},
    }
    self.Failed = {}
    self.Skipped = {}
    self.Quarantined = {}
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
    BUNDLE_MODULES["core/security.lua"] = [=[
local Security = {}
Security.__index = Security

local band = bit32.band
local bnot = bit32.bnot
local bxor = bit32.bxor
local rrotate = bit32.rrotate
local rshift = bit32.rshift

local SHA256_K = {
    0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
    0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
    0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
    0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
    0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
    0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
    0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
    0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
}

local VALID_CATEGORIES = {
    Admin = true,
    Farming = true,
    Combat = true,
    Utility = true,
    Movement = true,
    Teleport = true,
    Interface = true,
    Performance = true,
    Universal = true,
    Other = true,
}

local VALID_PERMISSIONS = {
    http = true,
    metahook = true,
    filesystem = true,
    clipboard = true,
    external_exec = true,
}

local function sha256Raw(message)
    local msg = tostring(message or "")
    local len = #msg
    local bitLen = len * 8

    local padZeroCount = (55 - len) % 64
    local hiBits = math.floor(bitLen / 4294967296)
    local loBits = bitLen % 4294967296

    local padded = msg
        .. "\128"
        .. string.rep("\0", padZeroCount)
        .. string.char(
            band(rshift(hiBits, 24), 0xFF),
            band(rshift(hiBits, 16), 0xFF),
            band(rshift(hiBits, 8), 0xFF),
            band(hiBits, 0xFF),
            band(rshift(loBits, 24), 0xFF),
            band(rshift(loBits, 16), 0xFF),
            band(rshift(loBits, 8), 0xFF),
            band(loBits, 0xFF)
        )

    local h0 = 0x6a09e667
    local h1 = 0xbb67ae85
    local h2 = 0x3c6ef372
    local h3 = 0xa54ff53a
    local h4 = 0x510e527f
    local h5 = 0x9b05688c
    local h6 = 0x1f83d9ab
    local h7 = 0x5be0cd19

    local w = table.create(64, 0)
    local totalLen = #padded

    for offset = 1, totalLen, 64 do
        for i = 0, 15 do
            local b1, b2, b3, b4 = string.byte(padded, offset + i * 4, offset + i * 4 + 3)
            w[i + 1] = b1 * 16777216 + b2 * 65536 + b3 * 256 + b4
        end
        for i = 17, 64 do
            local v15 = w[i - 15]
            local s0 = bxor(rrotate(v15, 7), rrotate(v15, 18), rshift(v15, 3))
            local v2 = w[i - 2]
            local s1 = bxor(rrotate(v2, 17), rrotate(v2, 19), rshift(v2, 10))
            w[i] = (w[i - 16] + s0 + w[i - 7] + s1) % 4294967296
        end

        local a, b, c, d, e, f, g, h = h0, h1, h2, h3, h4, h5, h6, h7
        for i = 1, 64 do
            local S1 = bxor(rrotate(e, 6), rrotate(e, 11), rrotate(e, 25))
            local ch = bxor(band(e, f), band(bnot(e), g))
            local temp1 = (h + S1 + ch + SHA256_K[i] + w[i]) % 4294967296
            local S0 = bxor(rrotate(a, 2), rrotate(a, 13), rrotate(a, 22))
            local maj = bxor(band(a, b), band(a, c), band(b, c))
            local temp2 = (S0 + maj) % 4294967296

            h = g
            g = f
            f = e
            e = (d + temp1) % 4294967296
            d = c
            c = b
            b = a
            a = (temp1 + temp2) % 4294967296
        end

        h0 = (h0 + a) % 4294967296
        h1 = (h1 + b) % 4294967296
        h2 = (h2 + c) % 4294967296
        h3 = (h3 + d) % 4294967296
        h4 = (h4 + e) % 4294967296
        h5 = (h5 + f) % 4294967296
        h6 = (h6 + g) % 4294967296
        h7 = (h7 + h) % 4294967296
    end

    return string.format("%08x%08x%08x%08x%08x%08x%08x%08x", h0, h1, h2, h3, h4, h5, h6, h7)
end

function Security.Sha256(message)
    return sha256Raw(message)
end

function Security.Sha256Normalized(message)
    local norm = tostring(message or ""):gsub("\r\n", "\n"):gsub("\r", "\n")
    return sha256Raw(norm)
end

function Security.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _logger = deps.Logger,
        _trustedHosts = type(deps.TrustedHosts) == "table" and deps.TrustedHosts or nil,
        _quarantined = {},
    }, Security)
end

function Security:VerifyHash(content, expectedSha256)
    if type(expectedSha256) ~= "string" or expectedSha256 == "" then
        return true, Security.Sha256Normalized(content), nil
    end
    local expected = string.lower(expectedSha256)
    if not expected:match("^[0-9a-f]+$") or #expected ~= 64 then
        return false, nil, "Invalid SHA-256 format"
    end
    local actual = Security.Sha256Normalized(content)
    if actual ~= expected then
        return false, actual, "SHA-256 integrity mismatch"
    end
    return true, actual, nil
end

function Security:ValidateUrl(url, opts)
    opts = type(opts) == "table" and opts or {}
    if type(url) ~= "string" then
        return false, "URL must be a string", nil
    end
    local trimmed = url:gsub("^%s+", ""):gsub("%s+$", "")
    if trimmed == "" then
        return false, "Empty URL", nil
    end
    if trimmed:find("[%s%c]") then
        return false, "URL contains whitespace or control characters", nil
    end

    local scheme, rest = trimmed:match("^([%a][%w%+%-%.]*)://(.+)$")
    if not scheme or not rest then
        return false, "Malformed URL scheme", nil
    end
    scheme = string.lower(scheme)
    if scheme ~= "https" and scheme ~= "http" then
        return false, "Disallowed URL scheme: " .. scheme, nil
    end
    if opts.RequireHttps and scheme ~= "https" then
        return false, "HTTPS is required", nil
    end

    local host = rest:match("^([^/%?#]+)")
    if not host or host == "" or not host:find(".", 1, true) then
        return false, "Invalid URL host", nil
    end
    host = string.lower(host:gsub(":%d+$", ""))

    local trusted = opts.TrustedHosts or self._trustedHosts
    if type(trusted) == "table" and #trusted > 0 then
        local allowed = false
        for _, h in ipairs(trusted) do
            if string.lower(tostring(h)) == host then
                allowed = true
                break
            end
        end
        if not allowed then
            return false, "Host not in trusted list", { scheme = scheme, host = host }
        end
    end

    return true, nil, {
        scheme = scheme,
        host = host,
        isSecureScheme = (scheme == "https"),
    }
end

function Security:ValidateMetadata(meta)
    local errors = {}
    if type(meta) ~= "table" then
        return false, { "Metadata must be a table" }
    end
    if meta.version ~= nil and tostring(meta.version) ~= "" then
        if not tostring(meta.version):match("^%d+%.%d+%.%d+") then
            table.insert(errors, "Invalid semver version")
        end
    end
    if meta.category ~= nil and tostring(meta.category) ~= "" then
        if not VALID_CATEGORIES[tostring(meta.category)] then
            table.insert(errors, "Unsupported category: " .. tostring(meta.category))
        end
    end
    if type(meta.permissions) == "table" then
        for _, perm in ipairs(meta.permissions) do
            local p = string.lower(tostring(perm))
            if not VALID_PERMISSIONS[p] then
                table.insert(errors, "Unknown permission: " .. tostring(perm))
            end
        end
    end
    return #errors == 0, errors
end

function Security:Quarantine(pluginId, reason, details)
    local key = tostring(pluginId or "unknown")
    local rec = {
        id = key,
        reason = tostring(reason or "Validation failed"),
        details = details,
        at = os.time(),
    }
    self._quarantined[key] = rec
    if self._logger then
        self._logger:Warn("security", "Quarantined '" .. key .. "': " .. rec.reason)
    end
    return rec
end

function Security:IsQuarantined(pluginId)
    return self._quarantined[tostring(pluginId or "")] ~= nil
end

function Security:GetQuarantined()
    local list = {}
    for _, rec in pairs(self._quarantined) do
        table.insert(list, rec)
    end
    table.sort(list, function(a, b)
        return a.id < b.id
    end)
    return list
end

function Security:ClearQuarantine(pluginId)
    if pluginId == nil then
        self._quarantined = {}
    else
        self._quarantined[tostring(pluginId)] = nil
    end
end

function Security:RequiresApproval(pluginRecord)
    if type(pluginRecord) ~= "table" then
        return true, "External script - tidak bisa di-unload."
    end
    local status = tostring(pluginRecord.validationStatus or "unvalidated")
    if status == "quarantined" then
        return true, "Blocked: plugin is quarantined."
    end
    if status == "unvalidated" then
        return true, "Newly discovered (unvalidated) - review before running."
    end
    local ptype = tostring(pluginRecord.type or "")
    if ptype == "external_url" or ptype == "loadstring" or ptype == "external_text" or ptype == "raw_lua" or ptype == "quick_list" then
        if pluginRecord.pinned == false then
            return true, "External (dynamic) - tidak bisa di-unload."
        end
        return true, "External - tidak bisa di-unload."
    end
    if type(pluginRecord.permissions) == "table" then
        for _, perm in ipairs(pluginRecord.permissions) do
            if string.lower(tostring(perm)) == "external_exec" then
                return true, "Requires external execution approval."
            end
        end
    end
    return false, nil
end

return Security
]=]
    BUNDLE_MODULES["core/cache.lua"] = [=[
local HttpService = game:GetService("HttpService")

local Cache = {}
Cache.__index = Cache

local ROOT_DIR = "SofwanGG"
local CACHE_DIR = ROOT_DIR .. "/cache"
local PLUGINS_DIR = CACHE_DIR .. "/plugins"
local INDEX_FILE = CACHE_DIR .. "/index.json"
local META_FILE = CACHE_DIR .. "/meta.json"
local DEFAULT_MAX_PLUGINS = 80

local function detectFS(customFS)
    if type(customFS) == "table" then
        return {
            writefile = customFS.writefile,
            readfile = customFS.readfile,
            isfile = customFS.isfile,
            isfolder = customFS.isfolder,
            makefolder = customFS.makefolder,
            delfile = customFS.delfile,
            listfiles = customFS.listfiles,
        }
    end
    return {
        writefile = type(writefile) == "function" and writefile or nil,
        readfile = type(readfile) == "function" and readfile or nil,
        isfile = type(isfile) == "function" and isfile or nil,
        isfolder = type(isfolder) == "function" and isfolder or nil,
        makefolder = type(makefolder) == "function" and makefolder or nil,
        delfile = type(delfile) == "function" and delfile or nil,
        listfiles = type(listfiles) == "function" and listfiles or nil,
    }
end

local function hasCoreFS(fs)
    return type(fs.writefile) == "function"
        and type(fs.readfile) == "function"
        and type(fs.isfile) == "function"
        and type(fs.isfolder) == "function"
        and type(fs.makefolder) == "function"
end

local function sanitizeId(id)
    local clean = string.lower(tostring(id or "item")):gsub("[^%w_%-%.]+", "_")
    clean = clean:gsub("%.%.+", "_")
    if clean == "" then
        clean = "item"
    end
    return clean
end

function Cache.new(deps)
    deps = type(deps) == "table" and deps or {}
    local fs = detectFS(deps.FS)
    local diskOk = false

    if hasCoreFS(fs) then
        local okEnsure = pcall(function()
            if not fs.isfolder(ROOT_DIR) then fs.makefolder(ROOT_DIR) end
            if not fs.isfolder(CACHE_DIR) then fs.makefolder(CACHE_DIR) end
            if not fs.isfolder(PLUGINS_DIR) then fs.makefolder(PLUGINS_DIR) end
        end)
        diskOk = okEnsure
    end

    local self = setmetatable({
        _fs = fs,
        _diskSupported = diskOk,
        _logger = deps.Logger,
        _security = deps.Security,
        _maxPlugins = tonumber(deps.MaxPlugins) or DEFAULT_MAX_PLUGINS,
        _memIndex = nil,
        _memPlugins = {},
        _meta = {
            version = "2.0.0",
            indexSha256 = nil,
            etags = {},
            plugins = {},
        },
    }, Cache)

    if diskOk then
        self:_loadMeta()
    elseif self._logger then
        self._logger:Info("cache", "Filesystem cache unavailable; using memory cache.")
    end

    return self
end

function Cache:IsDiskSupported()
    return self._diskSupported
end

function Cache:_hash(text)
    if self._security and type(self._security.Sha256Normalized) == "function" then
        return self._security.Sha256Normalized(text)
    end
    return tostring(#tostring(text or ""))
end

function Cache:_safeDelete(path)
    if self._diskSupported and type(self._fs.delfile) == "function" then
        pcall(function()
            if self._fs.isfile(path) then
                self._fs.delfile(path)
            end
        end)
    end
end

function Cache:_writeAtomic(path, content)
    if not self._diskSupported then
        return false
    end
    if type(content) ~= "string" or #content == 0 then
        return false
    end

    local tmpPath = path .. ".tmp"
    local expectedHash = self:_hash(content)

    local okTmp = pcall(self._fs.writefile, tmpPath, content)
    if not okTmp then
        return false
    end

    local okVerify, readBack = pcall(self._fs.readfile, tmpPath)
    if not okVerify or type(readBack) ~= "string" or self:_hash(readBack) ~= expectedHash then
        self:_safeDelete(tmpPath)
        return false
    end

    local okCommit = pcall(self._fs.writefile, path, content)
    self:_safeDelete(tmpPath)
    return okCommit
end

function Cache:_loadMeta()
    if not self._diskSupported then
        return
    end
    local okExists, exists = pcall(self._fs.isfile, META_FILE)
    if not okExists or not exists then
        return
    end
    local okRead, raw = pcall(self._fs.readfile, META_FILE)
    if not okRead or type(raw) ~= "string" or raw == "" then
        return
    end
    local okDec, decoded = pcall(function()
        return HttpService:JSONDecode(raw)
    end)
    if okDec and type(decoded) == "table" then
        self._meta.version = decoded.version or "2.0.0"
        self._meta.indexSha256 = decoded.indexSha256
        self._meta.etags = type(decoded.etags) == "table" and decoded.etags or {}
        self._meta.plugins = type(decoded.plugins) == "table" and decoded.plugins or {}
    else
        if self._logger then
            self._logger:Warn("cache", "Corrupt cache metadata detected; resetting cache metadata.")
        end
        self:_safeDelete(META_FILE)
        self._meta = { version = "2.0.0", indexSha256 = nil, etags = {}, plugins = {} }
    end
end

function Cache:_saveMeta()
    if not self._diskSupported then
        return true
    end
    local okEnc, encoded = pcall(function()
        return HttpService:JSONEncode(self._meta)
    end)
    if not okEnc or type(encoded) ~= "string" then
        return false
    end
    return self:_writeAtomic(META_FILE, encoded)
end

function Cache:GetETag(key)
    return self._meta.etags[tostring(key or "default")]
end

function Cache:SetETag(key, etag)
    local k = tostring(key or "default")
    if type(etag) == "string" and etag ~= "" then
        self._meta.etags[k] = etag
        self:_saveMeta()
    end
end

function Cache:SetIndex(indexTable, etag, version)
    if type(indexTable) ~= "table" then
        return false
    end
    local okEnc, encoded = pcall(function()
        return HttpService:JSONEncode(indexTable)
    end)
    if not okEnc or type(encoded) ~= "string" or encoded == "" then
        return false
    end

    local sha = self:_hash(encoded)
    self._memIndex = indexTable
    self._meta.indexSha256 = sha
    if version then
        self._meta.version = tostring(version)
    end
    if type(etag) == "string" and etag ~= "" then
        self._meta.etags.index = etag
    end

    if self._diskSupported then
        local okW = self:_writeAtomic(INDEX_FILE, encoded)
        if not okW then
            return false
        end
        self:_saveMeta()
    end
    return true
end

function Cache:GetIndex()
    if type(self._memIndex) == "table" then
        return self._memIndex
    end
    if not self._diskSupported then
        return nil
    end

    local okExists, exists = pcall(self._fs.isfile, INDEX_FILE)
    if not okExists or not exists then
        return nil
    end

    local okRead, raw = pcall(self._fs.readfile, INDEX_FILE)
    if not okRead or type(raw) ~= "string" or raw == "" then
        self:_safeDelete(INDEX_FILE)
        return nil
    end

    if self._meta.indexSha256 and self:_hash(raw) ~= self._meta.indexSha256 then
        if self._logger then
            self._logger:Warn("cache", "Corrupt cached index hash mismatch; evicting.")
        end
        self:_safeDelete(INDEX_FILE)
        self._meta.indexSha256 = nil
        self:_saveMeta()
        return nil
    end

    local okDec, decoded = pcall(function()
        return HttpService:JSONDecode(raw)
    end)
    if not okDec or type(decoded) ~= "table" then
        if self._logger then
            self._logger:Warn("cache", "Corrupt cached index JSON; evicting.")
        end
        self:_safeDelete(INDEX_FILE)
        self._meta.indexSha256 = nil
        self:_saveMeta()
        return nil
    end

    self._memIndex = decoded
    return decoded
end

function Cache:SetPlugin(pluginId, source, expectedSha256, version)
    if type(source) ~= "string" or #source == 0 then
        return false
    end
    local key = sanitizeId(pluginId)
    local actualSha = self:_hash(source)
    if type(expectedSha256) == "string" and #expectedSha256 == 64 then
        if string.lower(expectedSha256) ~= actualSha then
            if self._logger then
                self._logger:Warn("cache", "Refused to cache '" .. key .. "': hash mismatch.")
            end
            return false
        end
    end

    self._memPlugins[key] = {
        source = source,
        sha256 = actualSha,
        version = tostring(version or "1.0.0"),
        updatedAt = os.time(),
    }

    self._meta.plugins[key] = {
        sha256 = actualSha,
        version = tostring(version or "1.0.0"),
        updatedAt = os.time(),
    }

    if self._diskSupported then
        local filePath = PLUGINS_DIR .. "/" .. key .. ".cache"
        if not self:_writeAtomic(filePath, source) then
            return false
        end
        self:_saveMeta()
    end

    self:Prune(nil, self._maxPlugins)
    return true
end

function Cache:GetPlugin(pluginId, expectedSha256)
    local key = sanitizeId(pluginId)
    local wantSha = (type(expectedSha256) == "string" and #expectedSha256 == 64) and string.lower(expectedSha256) or nil

    local mem = self._memPlugins[key]
    if mem and type(mem.source) == "string" then
        if (not wantSha) or mem.sha256 == wantSha then
            return mem.source, mem.sha256
        end

        self._memPlugins[key] = nil
    end

    if not self._diskSupported then
        return nil, nil
    end

    local filePath = PLUGINS_DIR .. "/" .. key .. ".cache"
    local okExists, exists = pcall(self._fs.isfile, filePath)
    if not okExists or not exists then
        return nil, nil
    end

    local okRead, raw = pcall(self._fs.readfile, filePath)
    if not okRead or type(raw) ~= "string" or raw == "" then
        self:_safeDelete(filePath)
        self._meta.plugins[key] = nil
        self:_saveMeta()
        return nil, nil
    end

    local actualSha = self:_hash(raw)
    local metaRec = self._meta.plugins[key]

    if metaRec and metaRec.sha256 and metaRec.sha256 ~= actualSha then
        if self._logger then
            self._logger:Warn("cache", "Corrupt cached plugin '" .. key .. "'; evicting.")
        end
        self:_safeDelete(filePath)
        self._meta.plugins[key] = nil
        self:_saveMeta()
        return nil, nil
    end

    if wantSha and actualSha ~= wantSha then

        self:_safeDelete(filePath)
        self._meta.plugins[key] = nil
        self:_saveMeta()
        return nil, nil
    end

    self._memPlugins[key] = {
        source = raw,
        sha256 = actualSha,
        version = (metaRec and metaRec.version) or "1.0.0",
        updatedAt = (metaRec and metaRec.updatedAt) or os.time(),
    }
    return raw, actualSha
end

function Cache:Prune(activeIds, maxEntries)
    local limit = tonumber(maxEntries) or self._maxPlugins
    local removed = 0

    if type(activeIds) == "table" then
        local keep = {}
        for _, id in ipairs(activeIds) do
            keep[sanitizeId(id)] = true
        end
        for key in pairs(self._meta.plugins) do
            if not keep[key] then
                self._memPlugins[key] = nil
                self._meta.plugins[key] = nil
                self:_safeDelete(PLUGINS_DIR .. "/" .. key .. ".cache")
                removed = removed + 1
            end
        end
    end

    local entries = {}
    for key, rec in pairs(self._meta.plugins) do
        table.insert(entries, { key = key, at = tonumber(rec.updatedAt) or 0 })
    end
    if #entries > limit then
        table.sort(entries, function(a, b)
            return a.at < b.at
        end)
        local excess = #entries - limit
        for i = 1, excess do
            local key = entries[i].key
            self._memPlugins[key] = nil
            self._meta.plugins[key] = nil
            self:_safeDelete(PLUGINS_DIR .. "/" .. key .. ".cache")
            removed = removed + 1
        end
    end

    if removed > 0 then
        self:_saveMeta()
    end
    return removed
end

function Cache:ClearAll()
    for key in pairs(self._meta.plugins) do
        self:_safeDelete(PLUGINS_DIR .. "/" .. key .. ".cache")
    end
    self:_safeDelete(INDEX_FILE)
    self:_safeDelete(META_FILE)
    self._memIndex = nil
    self._memPlugins = {}
    self._meta = {
        version = "2.0.0",
        indexSha256 = nil,
        etags = {},
        plugins = {},
    }
end

function Cache:GetStats()
    local pluginCount = 0
    for _ in pairs(self._meta.plugins) do
        pluginCount = pluginCount + 1
    end
    return {
        diskSupported = self._diskSupported,
        cachedPlugins = pluginCount,
        hasIndex = self._memIndex ~= nil or self._meta.indexSha256 ~= nil,
        version = self._meta.version,
    }
end

return Cache
]=]
    BUNDLE_MODULES["core/analyzer.lua"] = [=[
local Analyzer = {}
Analyzer.__index = Analyzer

local CATEGORIES = {
    "Admin",
    "Farming",
    "Combat",
    "Utility",
    "Movement",
    "Teleport",
    "Interface",
    "Performance",
    "Universal",
    "Other",
}

local CATEGORY_ALIASES = {
    admin = "Admin",
    farming = "Farming",
    farm = "Farming",
    combat = "Combat",
    utility = "Utility",
    hubs = "Utility",
    hub = "Utility",
    misc = "Utility",
    scripts = "Utility",
    movement = "Movement",
    move = "Movement",
    speed = "Movement",
    teleport = "Teleport",
    tp = "Teleport",
    interface = "Interface",
    visuals = "Interface",
    visual = "Interface",
    performance = "Performance",
    fps = "Performance",
    universal = "Universal",
    other = "Other",
}

local CATEGORY_RULES = {
    { category = "Admin", keywords = { "admin", "infinite_yield", "nameless", "cmd", "command" } },
    { category = "Farming", keywords = { "farm", "autofarm", "grind", "quest", "harvest", "chest", "collect", "fish" } },
    { category = "Combat", keywords = { "combat", "aim", "kill", "parry", "pvp", "hitbox", "weapon", "esp" } },
    { category = "Movement", keywords = { "speed", "walk", "jump", "noclip", "fly", "sprint", "dash", "move" } },
    { category = "Teleport", keywords = { "teleport", "tp", "waypoint", "warp", "goto" } },
    { category = "Interface", keywords = { "day", "night", "light", "fog", "bright", "sky", "visual", "hud", "ui" } },
    { category = "Performance", keywords = { "fps", "boost", "perf", "antilag", "optimizer" } },
    { category = "Utility", keywords = { "utility", "afk", "hub", "tool", "helper", "talentless" } },
}

local KNOWN_GAMES = {
    [2753915549] = "Blox Fruits",
    [4442272183] = "Blox Fruits",
    [7449423635] = "Blox Fruits",
    [994732206] = "Blox Fruits",
    [4924922222] = "Brookhaven RP",
    [6516141723] = "DOORS",
    [6839171747] = "DOORS",
    [8737899170] = "Pet Simulator 99",
    [155615604] = "Prison Life",
    [142823291] = "Murder Mystery 2",
    [286090429] = "Arsenal",
    [189707] = "Natural Disaster Survival",
}

local function trim(str)
    return (tostring(str or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function normalizeLf(str)
    return (tostring(str or ""):gsub("\r\n", "\n"):gsub("\r", "\n"))
end

local function slugify(text)
    local s = string.lower(tostring(text or "")):gsub("[^a-z0-9]+", "_"):gsub("^_+", ""):gsub("_+$", "")
    return s ~= "" and s or "plugin"
end

local function prettifyName(rawName)
    local clean = tostring(rawName or "Plugin")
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
    local low = string.lower(lastSeg)
    if low == "source" or low == "main.lua" or low == "raw" then
        local prevSeg = clean:match("/([^/]+)/[^/]+$")
        if prevSeg and prevSeg ~= "" then
            lastSeg = prevSeg
        end
    end
    return prettifyName(lastSeg)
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
    table.sort(ids)
    return ids
end

local function parseCsvList(rawText)
    local out = {}
    local seen = {}
    for part in tostring(rawText or ""):gmatch("[^,;]+") do
        local t = trim(part)
        if t ~= "" and not seen[t] then
            seen[t] = true
            table.insert(out, t)
        end
    end
    return out
end

local function mergeIdLists(listA, listB)
    local seen = {}
    local out = {}
    local function add(list)
        if type(list) ~= "table" then
            return
        end
        for _, v in ipairs(list) do
            local num = tonumber(v)
            if num and not seen[num] then
                seen[num] = true
                table.insert(out, num)
            end
        end
    end
    add(listA)
    add(listB)
    table.sort(out)
    return out
end

local function normalizeCategory(raw)
    if type(raw) ~= "string" then
        return nil
    end
    return CATEGORY_ALIASES[string.lower(trim(raw))]
end

local function isLineMetaTag(line)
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

function Analyzer.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _logger = deps.Logger,
    }, Analyzer)
end

function Analyzer.GetCategories()
    return CATEGORIES
end

function Analyzer.Slugify(text)
    return slugify(text)
end

function Analyzer.PrettifyName(name)
    return prettifyName(name)
end

function Analyzer.MergeIdLists(a, b)
    return mergeIdLists(a, b)
end

function Analyzer.ParseMetadata(source)
    local text = normalizeLf(source)
    local meta = {
        name = nil,
        title = nil,
        version = nil,
        category = nil,
        group = nil,
        tab = nil,
        icon = nil,
        order = nil,
        game = nil,
        author = nil,
        description = nil,
        desc = nil,
        type = nil,
        entry = nil,
        enabled = nil,
        ids = {},
        placeIds = {},
        gameIds = {},
        dependencies = {},
        permissions = {},
        tags = {},
        hasSupfBlock = false,
    }
    local warnings = {}

    local function applyTag(tag, val)
        if not tag or not val or val == "" then
            return
        end
        tag = string.lower(tag)
        if tag == "name" and not meta.name then
            meta.name = val
        elseif tag == "title" and not meta.title then
            meta.title = val
        elseif tag == "version" and not meta.version then
            meta.version = val
        elseif tag == "category" and not meta.category then
            local norm = normalizeCategory(val)
            if norm then
                meta.category = norm
            else
                table.insert(warnings, "Unknown category: " .. val)
            end
        elseif (tag == "group" or tag == "section") and not meta.group then
            meta.group = val
        elseif tag == "tab" and not meta.tab then
            meta.tab = val
        elseif tag == "icon" and not meta.icon then
            meta.icon = val
        elseif tag == "order" and meta.order == nil then
            local num = tonumber(val)
            if num then
                meta.order = num
            else
                table.insert(warnings, "Invalid @order: " .. val)
            end
        elseif tag == "game" and not meta.game then
            meta.game = val
        elseif tag == "author" and not meta.author then
            meta.author = val
        elseif (tag == "description" or tag == "desc") and not meta.description then
            meta.description = val
            meta.desc = val
        elseif tag == "type" and not meta.type then
            meta.type = string.lower(val)
        elseif tag == "entry" and meta.entry == nil then
            local low = string.lower(val)
            if low == "true" or low == "1" or low == "yes" then
                meta.entry = true
            elseif low == "false" or low == "0" or low == "no" then
                meta.entry = false
            else
                table.insert(warnings, "Invalid @entry: " .. val)
            end
        elseif tag == "enabled" and meta.enabled == nil then
            local low = string.lower(val)
            meta.enabled = (low == "true" or low == "1" or low == "yes")
        elseif tag == "placeid" or tag == "placeids" or tag == "ids" then
            local nums = parseIdNumbers(val)
            meta.placeIds = mergeIdLists(meta.placeIds, nums)
            meta.ids = mergeIdLists(meta.ids, nums)
        elseif tag == "gameid" or tag == "gameids" then
            local nums = parseIdNumbers(val)
            meta.gameIds = mergeIdLists(meta.gameIds, nums)
            meta.ids = mergeIdLists(meta.ids, nums)
        elseif tag == "dependencies" or tag == "deps" then
            for _, d in ipairs(parseCsvList(val)) do
                table.insert(meta.dependencies, d)
            end
        elseif tag == "permissions" or tag == "perms" then
            for _, p in ipairs(parseCsvList(val)) do
                table.insert(meta.permissions, p)
            end
        elseif tag == "tags" then
            for _, t in ipairs(parseCsvList(val)) do
                table.insert(meta.tags, t)
            end
        end
    end

    local body = text
    local blockStart, eqs, afterOpen = text:match("^%s*()%-%-%[(=*)%[()")
    if blockStart and eqs and afterOpen then
        local closeTok = "]" .. eqs .. "]"
        local closeIdx = text:find(closeTok, afterOpen, true)
        if closeIdx then
            local blockContent = text:sub(afterOpen, closeIdx - 1)
            local foundAnyTag = false
            for line in (blockContent .. "\n"):gmatch("(.-)\n") do
                local t = trim(line)
                local tag, val = t:match("^@([%w_%-]+)%s*:%s*(.*)$")
                if tag then
                    foundAnyTag = true
                    applyTag(tag, trim(val))
                end
            end
            if foundAnyTag then
                meta.hasSupfBlock = true
                body = text:sub(closeIdx + #closeTok):gsub("^\n+", "")
            end
        end
    end

    local lines = {}
    for line in (body .. "\n"):gmatch("(.-)\n") do
        table.insert(lines, line)
    end

    local maxScan = math.min(#lines, 25)
    for i = 1, maxScan do
        local _, tag, val = isLineMetaTag(lines[i])
        if tag then
            applyTag(tag, val)
        end
    end

    local startIdx = 1
    while startIdx <= #lines do
        local isHeader = isLineMetaTag(lines[startIdx])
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

    if not meta.title and meta.name then
        meta.title = meta.name
    elseif not meta.name and meta.title then
        meta.name = meta.title
    end

    return meta, cleanBody, warnings
end

function Analyzer.StripHeaders(source)
    local _, cleanBody = Analyzer.ParseMetadata(source)
    return cleanBody
end

function Analyzer.ExtractSingleUrl(source)
    local cleanBody = Analyzer.StripHeaders(source)
    if cleanBody == "" then
        return nil
    end
    if not cleanBody:find("\n") and cleanBody:match("^https?://%S+$") then
        return cleanBody
    end
    local nonComment = {}
    for line in (cleanBody .. "\n"):gmatch("(.-)\n") do
        local t = trim(line)
        if t ~= "" and t:sub(1, 2) ~= "--" and t:sub(1, 1) ~= "#" and t:sub(1, 2) ~= "//" then
            table.insert(nonComment, t)
        end
    end
    if #nonComment == 1 and nonComment[1]:match("^https?://%S+$") then
        return nonComment[1]
    end
    return nil
end

function Analyzer.LooksLikeModuleContract(source)
    local stripped = tostring(source or ""):gsub("%-%-%[%[.-%]%]", ""):gsub("%-%-[^\n]*", "")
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

function Analyzer.ParseQuickList(source, defaultGroup)
    local normalized = normalizeLf(source)
    local currentGroup = tostring(defaultGroup or "Utility")
    local sectionIds = {}
    local items = {}

    for rawLine in (normalized .. "\n"):gmatch("(.-)\n") do
        local line = trim(rawLine)
        if line ~= "" and line:sub(1, 1) ~= "#" and line:sub(1, 2) ~= "--" and line:sub(1, 2) ~= "//" then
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
                        group = currentGroup ~= "" and currentGroup or "Utility",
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

function Analyzer.InferCategory(name, group, path, body, meta)
    local evidence = {}
    if meta and meta.category then
        table.insert(evidence, "metadata:@category=" .. tostring(meta.category))
        return meta.category, 1.0, evidence
    end
    local groupCat = normalizeCategory(group)
    if groupCat then
        table.insert(evidence, "group=" .. tostring(group))
        return groupCat, 0.9, evidence
    end

    local haystack = string.lower(tostring(path or "") .. " " .. tostring(name or "") .. " " .. tostring(group or ""))
    local bestCat = nil
    local bestCount = 0
    for _, rule in ipairs(CATEGORY_RULES) do
        local hits = 0
        for _, kw in ipairs(rule.keywords) do
            if haystack:find(kw, 1, true) then
                hits = hits + 1
            end
        end
        if hits > bestCount then
            bestCount = hits
            bestCat = rule.category
        end
    end
    if bestCat then
        table.insert(evidence, "keyword_match:" .. bestCat)
        return bestCat, math.min(0.85, 0.65 + 0.1 * bestCount), evidence
    end

    local bodyLow = string.lower(tostring(body or ""))
    if bodyLow:find("walkspeed", 1, true) or bodyLow:find("cancollide", 1, true) then
        table.insert(evidence, "code:movement")
        return "Movement", 0.75, evidence
    end
    if bodyLow:find("lighting", 1, true) and bodyLow:find("clocktime", 1, true) then
        table.insert(evidence, "code:lighting")
        return "Interface", 0.75, evidence
    end

    table.insert(evidence, "fallback:Utility")
    return "Utility", 0.5, evidence
end

function Analyzer.ClassifyType(path, bucket, cleanBody, meta, singleUrl)
    if meta and meta.type then
        return meta.type
    end
    local lowPath = string.lower(tostring(path or ""))
    if lowPath:sub(-5) == ".list" then
        return "quick_list"
    end
    if singleUrl then
        return "external_url"
    end
    if Analyzer.LooksLikeModuleContract(cleanBody) then
        if bucket == "games" then return "game" end
        if bucket == "universal" then return "universal" end
        return "module"
    end
    if string.lower(cleanBody):find("loadstring", 1, true) then
        return "loadstring"
    end
    if lowPath:sub(-4) == ".txt" then
        return "external_text"
    end
    return "raw_lua"
end

function Analyzer.ResolveGameLabel(metaGame, ids)
    if type(metaGame) == "string" and metaGame ~= "" then
        return metaGame
    end
    if type(ids) == "table" then
        for _, id in ipairs(ids) do
            if KNOWN_GAMES[tonumber(id)] then
                return KNOWN_GAMES[tonumber(id)]
            end
        end
        if #ids > 0 then
            return "Experience " .. tostring(ids[1])
        end
    end
    return "Universal"
end

function Analyzer:Analyze(path, bucket, source, entryMeta)
    local meta, cleanBody, warnings = Analyzer.ParseMetadata(source)
    local singleUrl = Analyzer.ExtractSingleUrl(source)
    local stem = tostring(path or "plugin"):match("([^/]+)$") or "plugin"
    local name = meta.name or meta.title or (entryMeta and entryMeta.title) or prettifyName(stem)
    local group = meta.group or (entryMeta and entryMeta.group) or "Utility"
    local ptype = Analyzer.ClassifyType(path, bucket, cleanBody, meta, singleUrl)
    local cat, confidence, evidence = Analyzer.InferCategory(name, group, path, cleanBody, meta)
    local combinedIds = mergeIdLists(entryMeta and entryMeta.ids or nil, meta.ids)
    local gameLabel = Analyzer.ResolveGameLabel(meta.game, combinedIds)

    local noExt = tostring(path or "plugin"):gsub("^features/", ""):gsub("%.[^%.]+$", "")
    local idParts = {}
    for seg in noExt:gmatch("[^/]+") do
        table.insert(idParts, slugify(seg))
    end
    local pluginId = (entryMeta and entryMeta.id) or table.concat(idParts, ".")

    return {
        id = pluginId,
        name = name,
        description = meta.description or "",
        version = meta.version or (entryMeta and entryMeta.version) or "1.0.0",
        author = meta.author or "Sofwan.GG",
        category = cat,
        type = ptype,
        game = gameLabel,
        placeIds = meta.placeIds,
        gameIds = meta.gameIds,
        ids = combinedIds,
        group = group,
        tab = meta.tab,
        icon = meta.icon,
        order = meta.order,
        dependencies = meta.dependencies,
        permissions = meta.permissions,
        confidence = confidence,
        evidence = evidence,
        warnings = warnings,
        cleanBody = cleanBody,
        singleUrl = singleUrl,
        meta = meta,
    }
end

return Analyzer
]=]
    BUNDLE_MODULES["core/smart_analyzer.lua"] = [=[
local SmartAnalyzer = {}
SmartAnalyzer.__index = SmartAnalyzer

local NUMERIC_PROPERTY_SPECS = {
    jumppower = { label = "Jump Power", min = 0, max = 300, step = 1, default = 50 },
    jumpheight = { label = "Jump Height", min = 0, max = 100, step = 0.5, default = 7.2 },
    walkspeed = { label = "Walk Speed", min = 0, max = 300, step = 1, default = 16 },
    fieldofview = { label = "Field of View", min = 30, max = 120, step = 1, default = 70 },
    gravity = { label = "Gravity", min = 0, max = 400, step = 1, default = 196.2 },
    clocktime = { label = "Clock Time", min = 0, max = 24, step = 0.5, default = 12 },
    brightness = { label = "Brightness", min = 0, max = 10, step = 0.1, default = 2 },
    fogend = { label = "Fog End", min = 100, max = 100000, step = 500, default = 100000 },
    fogstart = { label = "Fog Start", min = 0, max = 50000, step = 100, default = 0 },
    hipheight = { label = "Hip Height", min = 0, max = 50, step = 0.5, default = 0 },
    transparency = { label = "Transparency", min = 0, max = 1, step = 0.05, default = 0 },
    maxslopeangle = { label = "Max Slope Angle", min = 0, max = 89, step = 1, default = 89 },
}

local BOOL_PROPERTIES = {
    cancollide = true,
    anchored = true,
    globalshadows = true,
    autojumpenabled = true,
}

local CONTROL_NAME_BOUNDS = {
    { key = "jumppower", label = "Jump Power", min = 0, max = 300, step = 1 },
    { key = "jumpheight", label = "Jump Height", min = 0, max = 100, step = 0.5 },
    { key = "jump", label = "Jump Power", min = 0, max = 300, step = 1 },
    { key = "walkspeed", label = "Walk Speed", min = 0, max = 300, step = 1 },
    { key = "flyspeed", label = "Fly Speed", min = 10, max = 300, step = 1 },
    { key = "speed", label = "Speed", min = 0, max = 300, step = 1 },
    { key = "fov", label = "Field of View", min = 30, max = 120, step = 1 },
    { key = "gravity", label = "Gravity", min = 0, max = 400, step = 1 },
    { key = "delay", label = "Delay", min = 0.05, max = 10, step = 0.05 },
    { key = "interval", label = "Interval", min = 0.05, max = 10, step = 0.05 },
    { key = "range", label = "Range", min = 5, max = 500, step = 5 },
    { key = "distance", label = "Distance", min = 5, max = 500, step = 5 },
    { key = "radius", label = "Radius", min = 5, max = 300, step = 5 },
    { key = "multiplier", label = "Multiplier", min = 0.5, max = 10, step = 0.1 },
    { key = "scale", label = "Scale", min = 0.1, max = 5, step = 0.1 },
    { key = "brightness", label = "Brightness", min = 0, max = 10, step = 0.1 },
}

local INTERNAL_CONST_NAMES = {
    i = true, j = true, k = true, n = true, idx = true, index = true, count = true,
    len = true, length = true, tries = true, retries = true, maxretries = true,
    max_retries = true, attempt = true, attempts = true, version = true, ver = true,
    status = true, code = true, err = true, ok = true, res = true, result = true,
    pos = true, offset = true, size = true, cap = true, limit = true, pi = true,
    dt = true, tick = true, last = true, prev = true, curr = true, current = true,
    temp = true, tmp = true,
}

local HELPER_FN_PREFIXES = {
    "get", "find", "is", "has", "check", "calc", "compute", "format",
    "parse", "trim", "split", "clamp", "lerp", "round", "log", "warn",
    "debug", "helper", "util", "internal", "encode", "decode",
}

local ACTION_BODY_SIGNALS = {
    "Humanoid", "HumanoidRootPart", "Character", "CFrame", "Velocity",
    "AssemblyLinearVelocity", "BodyVelocity", "BodyGyro", "LinearVelocity",
    "CanCollide", "Lighting", "Workspace", "Teleport", "Camera",
    "FireServer", "InvokeServer", "ChangeState", "Jump", "VirtualUser",
    "RunService", "UserInputService", "StarterGui",
}

local EVENT_LOOP_SIGNALS = {
    "RenderStepped", "Heartbeat", "Stepped", "JumpRequest",
    "CharacterAdded", "InputBegan", "Idled", "while ", "repeat",
}

local TEXT_INPUT_KEYWORDS = {
    "target", "player", "name", "key", "text", "msg", "message",
    "query", "search", "item", "weapon", "quest",
}

local function trim(s)
    return (tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function escapePat(s)
    return (tostring(s or ""):gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1"))
end

local function slugify(raw)
    local s = string.lower(tostring(raw or "")):gsub("[^a-z0-9]+", "_"):gsub("^_+", ""):gsub("_+$", "")
    return s ~= "" and s or "ctrl"
end

local function prettifyLabel(raw)
    local s = tostring(raw or "")
    local prefixes = { "^[Ss][Ee][Tt]_?", "^[Tt][Oo][Gg][Gg][Ll][Ee]_?", "^[Uu][Pp][Dd][Aa][Tt][Ee]_?", "^[Cc][Hh][Aa][Nn][Gg][Ee]_?", "^[Aa][Pp][Pp][Ll][Yy]_?" }
    for _, pref in ipairs(prefixes) do
        local stripped = s:gsub(pref, "")
        if stripped ~= "" and stripped ~= s then
            s = stripped
            break
        end
    end
    s = s:gsub("([a-z0-9])([A-Z])", "%1 %2")
    s = s:gsub("[_%-]+", " ")
    s = trim(s)
    if s == "" then
        s = trim(tostring(raw or "Control"):gsub("[_%-]+", " "))
    end
    s = s:gsub("(%a)([%w']*)", function(a, b)
        return string.upper(a) .. b
    end)
    return s ~= "" and s or "Control"
end

local function stripCommentsPreserveStrings(src)
    local text = tostring(src or ""):gsub("\r\n", "\n"):gsub("\r", "\n")
    local out = {}
    local i = 1
    local n = #text

    while i <= n do
        local ch = text:sub(i, i)
        if ch == "-" and i + 1 <= n and text:sub(i + 1, i + 1) == "-" then
            if i + 2 <= n and text:sub(i + 2, i + 2) == "[" then
                local j = i + 3
                while j <= n and text:sub(j, j) == "=" do
                    j = j + 1
                end
                if j <= n and text:sub(j, j) == "[" then
                    local closeTok = "]" .. string.rep("=", j - i - 3) .. "]"
                    local closeStart = text:find(closeTok, j + 1, true)
                    if not closeStart then
                        break
                    end
                    local seg = text:sub(i, closeStart + #closeTok - 1)
                    local _, nlCount = seg:gsub("\n", "")
                    if nlCount > 0 then
                        table.insert(out, string.rep("\n", nlCount))
                    end
                    i = closeStart + #closeTok
                else
                    local nl = text:find("\n", i + 2, true)
                    if not nl then break end
                    i = nl
                end
            else
                local nl = text:find("\n", i + 2, true)
                if not nl then break end
                i = nl
            end
        elseif ch == '"' or ch == "'" then
            local q = ch
            local startIdx = i
            i = i + 1
            while i <= n do
                local c = text:sub(i, i)
                if c == "\\" then
                    i = i + 2
                elseif c == q then
                    i = i + 1
                    break
                else
                    i = i + 1
                end
            end
            table.insert(out, text:sub(startIdx, i - 1))
        else
            table.insert(out, ch)
            i = i + 1
        end
    end
    return table.concat(out)
end

local function parseLiteral(rawVal)
    local t = trim(rawVal)
    if t == "true" then return "boolean", true end
    if t == "false" then return "boolean", false end
    local dq = t:match('^"(.-)"$')
    if dq ~= nil then return "string", dq end
    local sq = t:match("^'(.-)'$")
    if sq ~= nil then return "string", sq end
    local num = tonumber(t)
    if num ~= nil then return "number", num end
    return nil, nil
end

local function containsAny(haystack, needles)
    for _, needle in ipairs(needles) do
        if haystack:find(needle, 1, true) then
            return true
        end
    end
    return false
end

local function countWordUses(code, ident)
    local pat = "%f[%w_]" .. escapePat(ident) .. "%f[^%w_]"
    local count = 0
    for _ in code:gmatch(pat) do
        count = count + 1
    end
    return count
end

local function hasWord(code, ident)
    return code:find("%f[%w_]" .. escapePat(ident) .. "%f[^%w_]") ~= nil
end

local function findClampBounds(code, ident)
    local pat = "math%.clamp%s*%(%s*" .. escapePat(ident) .. "%s*,%s*(%-?%d+%.?%d*)%s*,%s*(%-?%d+%.?%d*)"
    local loStr, hiStr = code:match(pat)
    if not loStr then
        pat = "math%.clamp%s*%(%s*tonumber%s*%(%s*" .. escapePat(ident) .. "%s*%)%s*,%s*(%-?%d+%.?%d*)%s*,%s*(%-?%d+%.?%d*)"
        loStr, hiStr = code:match(pat)
    end
    local lo, hi = tonumber(loStr), tonumber(hiStr)
    if lo and hi and hi > lo then
        return lo, hi
    end
    return nil, nil
end

local function extractModeOptions(code, varRef)
    local opts = {}
    local seen = {}
    local esc = escapePat(varRef)
    local patterns = {
        "%f[%w_]" .. esc .. "%s*==%s*\"([^\"\n]+)\"",
        "%f[%w_]" .. esc .. "%s*==%s*'([^'\n]+)'",
        "\"([^\"\n]+)\"%s*==%s*" .. esc .. "%f[^%w_]",
        "'([^'\n]+)'%s*==%s*" .. esc .. "%f[^%w_]",
    }
    for _, pat in ipairs(patterns) do
        for opt in code:gmatch(pat) do
            local clean = trim(opt)
            if clean ~= "" and not seen[clean] then
                seen[clean] = true
                table.insert(opts, clean)
            end
        end
    end
    return opts
end

local function detectPropertySinks(code)
    local sinks = {}
    for prop, rhs in code:gmatch("%.([%a_][%w_]*)%s*=%s*([^\n;]+)") do
        local low = string.lower(prop)
        if NUMERIC_PROPERTY_SPECS[low] or BOOL_PROPERTIES[low] then
            table.insert(sinks, {
                property = prop,
                propLow = low,
                rhs = trim(rhs),
            })
        end
    end
    return sinks
end

local function extractFunctions(code)
    local functions = {}
    local lines = {}
    local lineOffsets = {}
    local cursor = 1
    for line in (code .. "\n"):gmatch("(.-)\n") do
        table.insert(lines, line)
        table.insert(lineOffsets, cursor)
        cursor = cursor + #line + 1
    end

    local headers = {}
    for lineIdx, line in ipairs(lines) do
        local loc, fname, params = line:match("^[ \t]*(local%s+)function%s+([%a_][%w_%.:]*)%s*%(([^)]*)%)")
        if not fname then
            fname, params = line:match("^[ \t]*function%s+([%a_][%w_%.:]*)%s*%(([^)]*)%)")
            loc = nil
        end
        if not fname then
            loc, fname, params = line:match("^[ \t]*(local%s+)([%a_][%w_%.]*)%s*=%s*function%s*%(([^)]*)%)")
        end
        if not fname then
            fname, params = line:match("^[ \t]*([%a_][%w_%.]*)%s*=%s*function%s*%(([^)]*)%)")
            loc = nil
        end

        if fname then
            local headerStart = lineOffsets[lineIdx]
            local headerEnd = headerStart + #line
            table.insert(headers, {
                name = fname,
                isLocal = loc ~= nil,
                paramsRaw = params or "",
                startPos = headerStart,
                headerEnd = headerEnd,
                line = lineIdx,
            })
        end
    end

    for _, h in ipairs(headers) do
        local params = {}
        for p in h.paramsRaw:gmatch("[^,]+") do
            local cleanP = trim(p:gsub(":.*$", ""))
            if cleanP ~= "" and cleanP ~= "..." then
                table.insert(params, cleanP)
            end
        end

        local depth = 1
        local pendingLoopDo = 0
        local bodyEnd = #code
        local pos = h.headerEnd
        while pos <= #code do
            local s, e, word = code:find("([%a_][%w_]*)", pos)
            if not s then
                break
            end
            local prevChar = s > 1 and code:sub(s - 1, s - 1) or " "
            if prevChar ~= "." and prevChar ~= ":" then
                if word == "for" or word == "while" then
                    pendingLoopDo = pendingLoopDo + 1
                    depth = depth + 1
                elseif word == "do" then
                    if pendingLoopDo > 0 then
                        pendingLoopDo = pendingLoopDo - 1
                    else
                        depth = depth + 1
                    end
                elseif word == "function" or word == "repeat" then
                    depth = depth + 1
                elseif word == "if" then
                    local before = trim(code:sub(math.max(1, s - 20), s - 1))
                    local lastCh = before:sub(-1)
                    local isExprIf = lastCh == "=" or lastCh == "(" or lastCh == "," or lastCh == "{"
                        or before:match("return$") ~= nil or before:match("and$") ~= nil
                        or before:match("or$") ~= nil or before:match("not$") ~= nil
                    if not isExprIf then
                        depth = depth + 1
                    end
                elseif word == "end" or word == "until" then
                    depth = depth - 1
                    if depth == 0 then
                        bodyEnd = s - 1
                        break
                    end
                end
            end
            pos = e + 1
        end

        local body = code:sub(h.headerEnd, bodyEnd)
        table.insert(functions, {
            name = h.name,
            isLocal = h.isLocal,
            params = params,
            body = body,
            startPos = h.startPos,
            endPos = bodyEnd,
            line = h.line,
        })
    end

    return functions
end

local function extractTopLevelVars(code, functions)
    local function inFunction(pos)
        for _, f in ipairs(functions) do
            if pos >= f.startPos and pos <= f.endPos then
                return true
            end
        end
        return false
    end

    local vars = {}
    local seen = {}
    local cursor = 1
    local lineNo = 0

    for line in (code .. "\n"):gmatch("(.-)\n") do
        lineNo = lineNo + 1
        local startPos = cursor
        cursor = cursor + #line + 1

        if not inFunction(startPos) then
            local loc, vname, rawVal = line:match("^[ \t]*(local%s+)([%a_][%w_]*)%s*=%s*(.-)[ \t]*$")
            if not vname then
                vname, rawVal = line:match("^[ \t]*([%a_][%w_]*)%s*=%s*(.-)[ \t]*$")
                loc = nil
            end
            if vname and rawVal then
                local vtype, parsed = parseLiteral(rawVal)
                if vtype and not seen[vname] then
                    seen[vname] = true
                    table.insert(vars, {
                        name = vname,
                        table = nil,
                        ref = vname,
                        isLocal = loc ~= nil,
                        valueType = vtype,
                        default = parsed,
                        line = lineNo,
                    })
                end
            end
        end
    end

    local pos = 1
    while pos <= #code do
        local s, e, loc, tname, tbody = code:find("\n?[ \t]*(local%s*)([%a_][%w_]*)%s*=%s*{([^{}]*)}", pos)
        if not s then
            break
        end
        if not inFunction(s) and string.lower(tname) ~= "elements" then
            for fname, fval in tbody:gmatch("([%a_][%w_]*)%s*=%s*([^,\n}]+)") do
                local vtype, parsed = parseLiteral(fval)
                local ref = tname .. "." .. fname
                if vtype and not seen[ref] then
                    seen[ref] = true
                    table.insert(vars, {
                        name = fname,
                        table = tname,
                        ref = ref,
                        isLocal = trim(loc) == "local",
                        valueType = vtype,
                        default = parsed,
                        line = 0,
                    })
                end
            end
        end
        pos = e + 1
    end

    return vars
end

local function inferNumericBounds(varName, fnName, defaultVal, code)
    local hay = string.lower(tostring(varName or "") .. " " .. tostring(fnName or ""))
    for _, spec in ipairs(CONTROL_NAME_BOUNDS) do
        if hay:find(spec.key, 1, true) then
            local lo, hi = spec.min, spec.max
            if defaultVal > hi then hi = math.max(hi, math.floor(defaultVal * 2)) end
            if defaultVal < lo then lo = math.min(lo, defaultVal) end
            return spec.label, lo, hi, spec.step, 0.76, { "semantic:" .. spec.key }
        end
    end
    local lo, hi = findClampBounds(code, varName)
    if lo and hi then
        local step = (hi - lo) >= 10 and 1 or 0.1
        return prettifyLabel(varName), lo, hi, step, 0.78, { "clamp:" .. tostring(lo) .. ".." .. tostring(hi) }
    end
    return nil
end

local function startsWithHelperPrefix(lowName)
    for _, pref in ipairs(HELPER_FN_PREFIXES) do
        if lowName:sub(1, #pref) == pref then
            return true
        end
    end
    return false
end

local function hasTopLevelReturnStatement(code, functions)
    local function inFunction(pos)
        for _, f in ipairs(functions) do
            if pos >= f.startPos and pos <= f.endPos then
                return true
            end
        end
        return false
    end
    local pos = 1
    while pos <= #code do
        local s, e = code:find("%f[%w_]return%f[^%w_]", pos)
        if not s then break end
        if not inFunction(s) then
            return true
        end
        pos = e + 1
    end
    return false
end

function SmartAnalyzer.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _logger = deps.Logger,
    }, SmartAnalyzer)
end

function SmartAnalyzer:DetectLogic(rawSource)
    local code = stripCommentsPreserveStrings(rawSource)
    local functions = extractFunctions(code)
    local variables = extractTopLevelVars(code, functions)
    local propertySinks = detectPropertySinks(code)
    local hasTopReturn = hasTopLevelReturnStatement(code, functions)

    return {
        code = code,
        functions = functions,
        variables = variables,
        propertySinks = propertySinks,
        hasTopLevelReturn = hasTopReturn,
    }
end

function SmartAnalyzer:MapControls(logic)
    local code = logic.code
    local functions = logic.functions
    local variables = logic.variables
    local allSinks = logic.propertySinks

    local controls = {}
    local consumedVars = {}
    local consumedProps = {}

    for _, fn in ipairs(functions) do
        local fname = fn.name
        local shortName = fname:match("([^%.:]+)$") or fname
        local lowName = string.lower(shortName)
        local body = fn.body
        local params = fn.params
        local fnSinks = detectPropertySinks(body)
        local mapped = false

        if #params == 1 then
            local param = params[1]
            local matchedProp = nil
            for _, sink in ipairs(fnSinks) do
                if hasWord(sink.rhs, param) then
                    matchedProp = sink
                    break
                end
            end

            if matchedProp and NUMERIC_PROPERTY_SPECS[matchedProp.propLow] then
                local spec = NUMERIC_PROPERTY_SPECS[matchedProp.propLow]
                local lo, hi, step = spec.min, spec.max, spec.step
                local cLo, cHi = findClampBounds(body, param)
                if cLo and cHi then lo, hi = cLo, cHi end

                local defaultVal = spec.default
                local linkedVar = nil
                local evidence = { "func:" .. shortName .. "(" .. param .. ")->" .. matchedProp.property }

                for _, v in ipairs(variables) do
                    if v.valueType == "number" then
                        local vlow = string.lower(v.name)
                        local callsWithVar = code:find("%f[%w_]" .. escapePat(shortName) .. "%s*%(%s*" .. escapePat(v.name) .. "%s*%)") ~= nil
                        if matchedProp.propLow:find(vlow, 1, true)
                            or vlow:find(matchedProp.propLow, 1, true)
                            or lowName:find(vlow, 1, true)
                            or callsWithVar then
                            defaultVal = v.default
                            linkedVar = v.ref
                            consumedVars[v.ref] = true
                            table.insert(evidence, "var:" .. v.ref .. "=" .. tostring(defaultVal))
                            break
                        end
                    end
                end

                if defaultVal > hi then hi = math.max(hi, math.floor(defaultVal * 2)) end
                if defaultVal < lo then lo = math.min(lo, defaultVal) end
                consumedProps[matchedProp.propLow] = true

                table.insert(controls, {
                    id = slugify(spec.label),
                    title = spec.label,
                    type = "Slider",
                    min = lo,
                    max = hi,
                    step = step,
                    default = defaultVal,
                    confidence = 0.95,
                    uncertain = false,
                    evidence = evidence,
                    binding = {
                        kind = "function_param",
                        funcName = fname,
                        varName = linkedVar,
                        property = matchedProp.property,
                    },
                })
                mapped = true
            end

            if not mapped then

                for _, v in ipairs(variables) do
                    local assignPat = "%f[%w_]" .. escapePat(v.ref) .. "%s*=%s*" .. escapePat(param) .. "%f[^%w_]"
                    local assignNumPat = "%f[%w_]" .. escapePat(v.ref) .. "%s*=%s*tonumber%s*%(%s*" .. escapePat(param) .. "%s*%)"
                    if body:find(assignPat) or body:find(assignNumPat) then
                        if v.valueType == "number" then
                            local label, lo, hi, step, conf, ev = inferNumericBounds(v.name, shortName, v.default, code)
                            if label then
                                consumedVars[v.ref] = true
                                local fullEv = { "func:" .. shortName .. "(" .. param .. ")->" .. v.ref }
                                for _, eItem in ipairs(ev) do table.insert(fullEv, eItem) end
                                table.insert(controls, {
                                    id = slugify(label),
                                    title = label,
                                    type = "Slider",
                                    min = lo,
                                    max = hi,
                                    step = step,
                                    default = v.default,
                                    confidence = math.min(0.92, conf + 0.1),
                                    uncertain = conf < 0.70,
                                    evidence = fullEv,
                                    binding = { kind = "function_param", funcName = fname, varName = v.ref },
                                })
                                mapped = true
                            end
                        elseif v.valueType == "boolean" then
                            local label = prettifyLabel(shortName)
                            consumedVars[v.ref] = true
                            table.insert(controls, {
                                id = slugify(label),
                                title = label,
                                type = "Toggle",
                                default = v.default == true,
                                confidence = 0.90,
                                uncertain = false,
                                evidence = { "func:" .. shortName .. "(" .. param .. ")->bool:" .. v.ref },
                                binding = { kind = "function_param", funcName = fname, varName = v.ref },
                            })
                            mapped = true
                        elseif v.valueType == "string" then
                            local opts = extractModeOptions(code, v.ref)
                            if #opts >= 2 then
                                local hasDef = false
                                for _, o in ipairs(opts) do
                                    if o == v.default then hasDef = true break end
                                end
                                if v.default ~= "" and not hasDef then
                                    table.insert(opts, 1, v.default)
                                end
                                local label = prettifyLabel(shortName)
                                consumedVars[v.ref] = true
                                table.insert(controls, {
                                    id = slugify(label),
                                    title = label,
                                    type = "Dropdown",
                                    options = opts,
                                    default = v.default ~= "" and v.default or opts[1],
                                    confidence = 0.92,
                                    uncertain = false,
                                    evidence = { "func:" .. shortName .. "(" .. param .. ")->mode:" .. v.ref },
                                    binding = { kind = "function_param", funcName = fname, varName = v.ref },
                                })
                                mapped = true
                            end
                        end
                        break
                    end
                end
            end

            if not mapped then
                local hasBranchOnParam = body:find("%f[%w_]if%s+" .. escapePat(param) .. "%f[^%w_]") ~= nil
                    or body:find("%f[%w_]if%s+not%s+" .. escapePat(param) .. "%f[^%w_]") ~= nil
                if hasBranchOnParam and containsAny(body, ACTION_BODY_SIGNALS) then
                    local label = prettifyLabel(shortName)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Toggle",
                        default = false,
                        confidence = 0.80,
                        uncertain = false,
                        evidence = { "func:" .. shortName .. "(" .. param .. ")->branch+action" },
                        binding = { kind = "function_param", funcName = fname },
                    })
                end
            end
        elseif #params == 0 then
            if not startsWithHelperPrefix(lowName) then
                if containsAny(body, ACTION_BODY_SIGNALS) or #fnSinks > 0 then
                    local label = prettifyLabel(shortName)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Button",
                        confidence = 0.86,
                        uncertain = false,
                        evidence = { "func:" .. shortName .. "()->action" },
                        binding = { kind = "function_call", funcName = fname },
                    })
                end
            end
        end
    end

    for _, v in ipairs(variables) do
        local vref = v.ref
        local vlow = string.lower(v.name)
        if not consumedVars[vref] and not INTERNAL_CONST_NAMES[vlow] then
            local uses = countWordUses(code, vref) - 1
            if v.table then
                local dotUses = countWordUses(code, v.name) - 1
                if dotUses > uses then uses = dotUses end
            end

            if v.valueType == "boolean" then
                local esc = escapePat(vref)
                local gatesBranch = code:find("%f[%w_]if[^\n]*%f[%w_]" .. esc .. "%f[^%w_]") ~= nil
                    or code:find("%f[%w_]elseif[^\n]*%f[%w_]" .. esc .. "%f[^%w_]") ~= nil
                    or code:find("%f[%w_]while[^\n]*%f[%w_]" .. esc .. "%f[^%w_]") ~= nil
                    or code:find("%f[%w_]until[^\n]*%f[%w_]" .. esc .. "%f[^%w_]") ~= nil
                    or code:find("%f[%w_]not%s+" .. esc .. "%f[^%w_]") ~= nil
                local hasLoopOrEvent = containsAny(code, EVENT_LOOP_SIGNALS)
                local setsProp = false
                for _, s in ipairs(allSinks) do
                    if hasWord(s.rhs, vref) then setsProp = true break end
                end

                if gatesBranch or setsProp then
                    local conf = (hasLoopOrEvent or setsProp) and 0.90 or 0.78
                    local ev = { "var:" .. vref .. "=bool" }
                    if gatesBranch then table.insert(ev, "logic:branch_or_loop_guard") end
                    if setsProp then table.insert(ev, "logic:property_sink") end
                    if hasLoopOrEvent then table.insert(ev, "logic:event_or_loop") end
                    local label = prettifyLabel(v.name)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Toggle",
                        default = v.default == true,
                        confidence = conf,
                        uncertain = conf < 0.70,
                        evidence = ev,
                        binding = { kind = "variable", varName = vref },
                    })
                elseif uses > 0 then

                    local label = prettifyLabel(v.name)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Toggle",
                        default = v.default == true,
                        confidence = 0.40,
                        uncertain = true,
                        evidence = { "var:" .. vref .. "=bool", "uncertain:no_branch_or_loop_guard" },
                        binding = { kind = "variable", varName = vref },
                    })
                end
            elseif v.valueType == "number" then
                local linkedProp = nil
                for _, sink in ipairs(allSinks) do
                    if NUMERIC_PROPERTY_SPECS[sink.propLow] and hasWord(sink.rhs, vref) then
                        linkedProp = sink
                        break
                    end
                end
                local usedInWait = code:find("wait%s*%(%s*" .. escapePat(vref) .. "%f[^%w_]") ~= nil
                local cLo, cHi = findClampBounds(code, vref)
                local hasNameHint = false
                for _, spec in ipairs(CONTROL_NAME_BOUNDS) do
                    if vlow:find(spec.key, 1, true) then hasNameHint = true break end
                end
                local usedInRbx = uses > 0 and containsAny(code, ACTION_BODY_SIGNALS) and hasNameHint

                if linkedProp and not consumedProps[linkedProp.propLow] then
                    local spec = NUMERIC_PROPERTY_SPECS[linkedProp.propLow]
                    local lo, hi, step = spec.min, spec.max, spec.step
                    if cLo and cHi then lo, hi = cLo, cHi end
                    local val = v.default
                    if val > hi then hi = math.max(hi, math.floor(val * 2)) end
                    if val < lo then lo = math.min(lo, val) end
                    consumedProps[linkedProp.propLow] = true
                    table.insert(controls, {
                        id = slugify(spec.label),
                        title = spec.label,
                        type = "Slider",
                        min = lo,
                        max = hi,
                        step = step,
                        default = val,
                        confidence = 0.93,
                        uncertain = false,
                        evidence = { "var:" .. vref .. "=" .. tostring(val), "logic:assigns->" .. linkedProp.property },
                        binding = { kind = "variable", varName = vref, property = linkedProp.property },
                    })
                elseif usedInWait then
                    local val = v.default
                    local lo = cLo or 0.05
                    local hi = cHi or math.max(5, val * 3)
                    local label = prettifyLabel(v.name)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Slider",
                        min = lo,
                        max = hi,
                        step = 0.05,
                        default = val,
                        confidence = 0.85,
                        uncertain = false,
                        evidence = { "var:" .. vref .. "=" .. tostring(val), "logic:wait_delay" },
                        binding = { kind = "variable", varName = vref },
                    })
                elseif (cLo and cHi) or usedInRbx then
                    local label, lo, hi, step, conf, ev = inferNumericBounds(v.name, v.name, v.default, code)
                    if label then
                        if cLo and cHi then
                            lo, hi = cLo, cHi
                            conf = math.max(conf, 0.85)
                            table.insert(ev, "logic:clamp")
                        end
                        table.insert(ev, 1, "var:" .. vref .. "=" .. tostring(v.default))
                        table.insert(controls, {
                            id = slugify(label),
                            title = label,
                            type = "Slider",
                            min = lo,
                            max = hi,
                            step = step,
                            default = v.default,
                            confidence = conf,
                            uncertain = conf < 0.70,
                            evidence = ev,
                            binding = { kind = "variable", varName = vref },
                        })
                    end
                end
            elseif v.valueType == "string" then
                local opts = extractModeOptions(code, vref)
                if #opts >= 2 then
                    local hasDef = false
                    for _, o in ipairs(opts) do
                        if o == v.default then hasDef = true break end
                    end
                    if v.default ~= "" and not hasDef then
                        table.insert(opts, 1, v.default)
                    end
                    local label = prettifyLabel(v.name)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Dropdown",
                        options = opts,
                        default = v.default ~= "" and v.default or opts[1],
                        confidence = 0.92,
                        uncertain = false,
                        evidence = { "var:" .. vref .. "='" .. tostring(v.default) .. "'", "logic:mode_comparisons" },
                        binding = { kind = "variable", varName = vref },
                    })
                elseif uses > 0 and containsAny(vlow, TEXT_INPUT_KEYWORDS) then
                    local label = prettifyLabel(v.name)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Input",
                        default = tostring(v.default),
                        placeholder = "Enter " .. string.lower(label) .. "...",
                        confidence = 0.74,
                        uncertain = false,
                        evidence = { "var:" .. vref .. "=string", "logic:text_param" },
                        binding = { kind = "variable", varName = vref },
                    })
                end
            end
        end
    end

    for _, sink in ipairs(allSinks) do
        if not consumedProps[sink.propLow] and NUMERIC_PROPERTY_SPECS[sink.propLow] then
            local numVal = tonumber(sink.rhs)
            if numVal then
                local spec = NUMERIC_PROPERTY_SPECS[sink.propLow]
                local lo, hi = spec.min, spec.max
                if numVal > hi then hi = math.max(hi, math.floor(numVal * 2)) end
                if numVal < lo then lo = math.min(lo, numVal) end
                consumedProps[sink.propLow] = true
                table.insert(controls, {
                    id = slugify(spec.label),
                    title = spec.label,
                    type = "Slider",
                    min = lo,
                    max = hi,
                    step = spec.step,
                    default = numVal,
                    confidence = 0.82,
                    uncertain = false,
                    evidence = { "logic:direct_property->" .. sink.property .. "=" .. tostring(numVal) },
                    binding = { kind = "property", property = sink.property },
                })
            end
        end
    end

    local seenIds = {}
    for _, ctrl in ipairs(controls) do
        local cid = ctrl.id
        if seenIds[cid] then
            local idx = 2
            while seenIds[cid .. "_" .. tostring(idx)] do
                idx = idx + 1
            end
            ctrl.id = cid .. "_" .. tostring(idx)
        end
        seenIds[ctrl.id] = true
    end

    return controls
end

function SmartAnalyzer:Analyze(rawSource)
    local logic = self:DetectLogic(rawSource)
    local controls = self:MapControls(logic)

    local hasUncertain = false
    local sumConf = 0
    for _, c in ipairs(controls) do
        if c.uncertain then hasUncertain = true end
        sumConf = sumConf + (tonumber(c.confidence) or 0)
    end
    local avgConf = #controls > 0 and (math.floor((sumConf / #controls) * 100 + 0.5) / 100) or 0

    local topLocals = {}
    local seenLoc = {}
    local configTables = {}
    local seenTbl = {}
    for _, v in ipairs(logic.variables) do
        if v.isLocal and not v.table and not seenLoc[v.name] then
            seenLoc[v.name] = true
            table.insert(topLocals, v.name)
        elseif v.table and not seenTbl[v.table] then
            seenTbl[v.table] = true
            table.insert(configTables, v.table)
        end
    end
    local fnNames = {}
    local seenFn = {}
    for _, f in ipairs(logic.functions) do
        if not f.name:find(".", 1, true) and not f.name:find(":", 1, true) and not seenFn[f.name] then
            seenFn[f.name] = true
            table.insert(fnNames, f.name)
        end
    end

    return {
        controls = controls,
        hasUncertain = hasUncertain,
        confidence = avgConf,
        hasTopLevelReturn = logic.hasTopLevelReturn,
        summary = {
            variables = #logic.variables,
            functions = #logic.functions,
            propertySinks = #logic.propertySinks,
        },
        bindings = {
            topLevelLocals = topLocals,
            configTables = configTables,
            functions = fnNames,
        },
    }
end

return SmartAnalyzer
]=]
    BUNDLE_MODULES["core/discovery.lua"] = [=[
local Discovery = {}
Discovery.__index = Discovery

local VALID_EXTS = {
    [".lua"] = true,
    [".luau"] = true,
    [".txt"] = true,
    [".list"] = true,
}

local function splitPathParts(relPath)
    local parts = {}
    for part in tostring(relPath):gmatch("[^/]+") do
        table.insert(parts, part)
    end
    return parts
end

local function getExtAndStem(filename)
    local ext = filename:match("(%.[^%.]+)$")
    if not ext then
        return "", filename
    end
    return string.lower(ext), filename:sub(1, #filename - #ext)
end

local function hasIgnoredSegment(parts)
    for _, part in ipairs(parts) do
        local first = part:sub(1, 1)
        if first == "_" or first == "." then
            return true
        end
    end
    return false
end

local function slugify(text)
    local s = string.lower(tostring(text or "")):gsub("[^a-z0-9]+", "_"):gsub("^_+", ""):gsub("_+$", "")
    return s ~= "" and s or "plugin"
end

local function makeStableId(path)
    local trimmed = tostring(path or "plugin"):gsub("^features/", ""):gsub("%.[^%.]+$", "")
    local parts = {}
    for seg in trimmed:gmatch("[^/]+") do
        table.insert(parts, slugify(seg))
    end
    return table.concat(parts, ".")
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

local function buildIndexLookup(baseIndex)
    local byPath = {}
    local bySha = {}
    if type(baseIndex) ~= "table" then
        return byPath, bySha
    end

    local function register(entry)
        if type(entry) == "table" and type(entry.path) == "string" then
            if not byPath[entry.path] then
                byPath[entry.path] = entry
            end
            local blob = entry.blobSha or (type(baseIndex.blobs) == "table" and baseIndex.blobs[entry.path])
            if type(blob) == "string" and blob ~= "" then
                bySha[blob] = entry
            end
        end
    end

    if type(baseIndex.plugins) == "table" then
        for _, entry in ipairs(baseIndex.plugins) do
            register(entry)
        end
    end
    for _, bucket in ipairs({ "universal", "games", "external" }) do
        if type(baseIndex[bucket]) == "table" then
            for _, entry in ipairs(baseIndex[bucket]) do
                register(entry)
            end
        end
    end
    return byPath, bySha
end

function Discovery.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _logger = deps.Logger,
        _cache = deps.Cache,
        _analyzer = deps.Analyzer,
        _fetchLiveTree = deps.FetchLiveTree,
        _fetchBaseIndex = deps.FetchBaseIndex,
        _lastDelta = nil,
    }, Discovery)
end

function Discovery:GetLastDelta()
    return self._lastDelta
end

function Discovery:MergeLiveTree(treePayload, baseIndex, corePaths)
    if type(treePayload) ~= "table" or type(treePayload.tree) ~= "table" then
        return nil, false, nil
    end

    local coreSet = {}
    for _, p in ipairs(corePaths or {}) do
        coreSet[p] = true
    end

    local byPath, bySha = buildIndexLookup(baseIndex)
    local baseBlobs = (type(baseIndex) == "table" and type(baseIndex.blobs) == "table") and baseIndex.blobs or nil

    local liveBlobs = {}
    local liveFeaturePaths = {}
    local seenIds = {}
    local collisions = {}
    local coreChanged = false
    local featuresChanged = false

    local added = {}
    local modified = {}
    local deleted = {}
    local renamed = {}

    local universal = {}
    local games = {}
    local external = {}
    local plugins = {}

    for _, item in ipairs(treePayload.tree) do
        if type(item) == "table" and item.type == "blob" and type(item.path) == "string" then
            local path = item.path
            local blobSha = type(item.sha) == "string" and item.sha or nil

            if coreSet[path] then
                liveBlobs[path] = blobSha
                if baseBlobs and blobSha and baseBlobs[path] ~= blobSha then
                    coreChanged = true
                end
            elseif path:sub(1, 9) == "features/" then
                local subPath = path:sub(10)
                local parts = splitPathParts(subPath)
                if #parts >= 1 and not hasIgnoredSegment(parts) then
                    local filename = parts[#parts]
                    local ext, stem = getExtAndStem(filename)
                    if VALID_EXTS[ext] then
                        liveFeaturePaths[path] = true
                        liveBlobs[path] = blobSha

                        local existing = byPath[path]
                        local isNew = (existing == nil)
                        local isModified = false
                        local renamedFrom = nil

                        if isNew then
                            featuresChanged = true
                            if blobSha and bySha[blobSha] and bySha[blobSha].path ~= path then
                                renamedFrom = bySha[blobSha].path
                                table.insert(renamed, { fromPath = renamedFrom, toPath = path, sha = blobSha })
                            else
                                table.insert(added, { path = path })
                            end
                        elseif baseBlobs and blobSha and baseBlobs[path] ~= blobSha then
                            isModified = true
                            featuresChanged = true
                            table.insert(modified, { path = path })
                        end

                        local bucket = parts[1]
                        local targetBucket = nil
                        local folderGroup = nil
                        local folderIds = nil

                        if bucket == "universal" and #parts >= 2 then
                            targetBucket = "universal"
                            if #parts > 2 then
                                local g = {}
                                for i = 2, #parts - 1 do table.insert(g, parts[i]) end
                                folderGroup = table.concat(g, " / ")
                            end
                        elseif bucket == "games" and #parts >= 2 then
                            targetBucket = "games"
                            folderIds = extractDigitsFromParts(parts, #parts - 1)
                            if #parts > 3 then
                                local g = {}
                                for i = 3, #parts - 1 do table.insert(g, parts[i]) end
                                folderGroup = table.concat(g, " / ")
                            end
                        elseif bucket == "external" and #parts >= 2 then
                            targetBucket = "external"
                            if #parts > 2 then
                                local g = {}
                                for i = 2, #parts - 1 do table.insert(g, parts[i]) end
                                folderGroup = table.concat(g, " / ")
                            end
                        elseif #parts == 1 then
                            targetBucket = (ext == ".txt" or ext == ".list") and "external" or "universal"
                        end

                        if targetBucket then
                            local pluginId = (existing and existing.id) or makeStableId(path)
                            if seenIds[pluginId] then
                                table.insert(collisions, { id = pluginId, first = seenIds[pluginId], second = path })
                            else
                                seenIds[pluginId] = path
                                local status = "published"
                                if isNew or isModified or (existing and existing.validationStatus == "unvalidated") then
                                    status = "unvalidated"
                                elseif existing and existing.validationStatus then
                                    status = existing.validationStatus
                                end

                                local entry = {
                                    id = pluginId,
                                    path = path,
                                    name = stem,
                                    title = (existing and (existing.title or existing.name)) or nil,
                                    version = (existing and existing.version) or "1.0.0",
                                    category = (existing and existing.category) or nil,
                                    type = (existing and existing.type) or nil,
                                    group = (existing and (existing.group or existing.section)) or folderGroup,
                                    ids = (existing and existing.ids) or (folderIds and #folderIds > 0 and folderIds or nil),
                                    dependencies = existing and existing.dependencies or nil,
                                    permissions = existing and existing.permissions or nil,
                                    pinned = existing and existing.pinned,
                                    sha256 = (not isNew and not isModified and existing) and existing.sha256 or nil,
                                    blobSha = blobSha,
                                    sourceBucket = targetBucket,
                                    validationStatus = status,
                                }

                                if targetBucket == "universal" then
                                    table.insert(universal, entry)
                                elseif targetBucket == "games" then
                                    table.insert(games, entry)
                                else
                                    table.insert(external, entry)
                                end
                                table.insert(plugins, entry)
                            end
                        end
                    end
                end
            end
        end
    end

    local renamedOldPaths = {}
    for _, r in ipairs(renamed) do
        renamedOldPaths[r.fromPath] = true
    end
    for oldPath in pairs(byPath) do
        if not liveFeaturePaths[oldPath] and not renamedOldPaths[oldPath] then
            featuresChanged = true
            table.insert(deleted, { path = oldPath })
        end
    end

    local function byPathSort(a, b)
        return a.path < b.path
    end
    table.sort(universal, byPathSort)
    table.sort(games, byPathSort)
    table.sort(external, byPathSort)
    table.sort(plugins, byPathSort)

    local treeShort = type(treePayload.sha) == "string" and treePayload.sha:sub(1, 7) or "live"
    local isDirty = coreChanged or featuresChanged or (type(baseIndex) ~= "table")
    local baseBuild = (type(baseIndex) == "table" and type(baseIndex.build_id) == "string") and baseIndex.build_id or nil

    local delta = {
        added = added,
        modified = modified,
        deleted = deleted,
        renamed = renamed,
        collisions = collisions,
        coreChanged = coreChanged,
        featuresChanged = featuresChanged,
    }
    self._lastDelta = delta

    local merged = {
        schemaVersion = (type(baseIndex) == "table" and baseIndex.schemaVersion) or "2.0.0",
        version = (type(baseIndex) == "table" and baseIndex.version) or "2.0.0",
        build_id = isDirty and ("live-" .. treeShort) or (baseBuild or ("live-" .. treeShort)),
        commit = (not isDirty and type(baseIndex) == "table") and baseIndex.commit or nil,
        channel = (type(baseIndex) == "table" and baseIndex.channel) or "stable",
        source_mode = isDirty and "Live" or "Synced",
        core = (type(baseIndex) == "table" and baseIndex.core) or {},
        plugins = plugins,
        quarantined = (type(baseIndex) == "table" and baseIndex.quarantined) or {},
        universal = universal,
        games = games,
        external = external,
        blobs = liveBlobs,
    }

    return merged, isDirty, delta
end

function Discovery:Discover(opts)
    opts = type(opts) == "table" and opts or {}
    local corePaths = opts.CorePaths or {}
    local baseIndex = opts.BaseIndex

    if not baseIndex and type(self._fetchBaseIndex) == "function" then
        local okBase, fetched = pcall(self._fetchBaseIndex)
        if okBase and type(fetched) == "table" then
            baseIndex = fetched
            if self._cache then
                self._cache:SetIndex(baseIndex, nil, baseIndex.version)
            end
        end
    end

    if opts.EnableLive ~= false and type(self._fetchLiveTree) == "function" then
        local cachedEtag = self._cache and self._cache:GetETag("live_tree") or nil
        local okLive, treePayload, newEtag, notModified = pcall(self._fetchLiveTree, cachedEtag)
        if okLive then
            if notModified == true and type(baseIndex) == "table" then
                baseIndex.source_mode = "Synced"
                return baseIndex, false, { notModified = true }
            end
            if type(treePayload) == "table" and type(treePayload.tree) == "table" then
                if self._cache and type(newEtag) == "string" and newEtag ~= "" then
                    self._cache:SetETag("live_tree", newEtag)
                end
                local merged, isDirty, delta = self:MergeLiveTree(treePayload, baseIndex, corePaths)
                if merged then
                    if self._cache then
                        self._cache:SetIndex(merged, newEtag, merged.version)
                    end
                    return merged, isDirty, delta
                end
            end
        elseif self._logger then
            self._logger:Info("discovery", "Live discovery unavailable; using index fallback.")
        end
    end

    if type(baseIndex) == "table" then
        baseIndex.source_mode = baseIndex.source_mode or "Index"
        return baseIndex, false, nil
    end

    if self._cache then
        local offlineIndex = self._cache:GetIndex()
        if type(offlineIndex) == "table" then
            offlineIndex.source_mode = "Cached"
            if self._logger then
                self._logger:Warn("discovery", "Using cached offline registry index.")
            end
            return offlineIndex, false, nil
        end
    end

    return nil, false, nil
end

return Discovery
]=]
    BUNDLE_MODULES["core/dependency.lua"] = [=[
local Dependency = {}
Dependency.__index = Dependency

local CORE_PROVIDERS = {
    ["Core.Maid"] = "2.0.0",
    ["Core.Logger"] = "2.0.0",
    ["Core.State"] = "2.0.0",
    ["Core.Config"] = "2.0.0",
    ["Core.Security"] = "2.0.0",
    ["Core.Cache"] = "2.0.0",
    ["Core.Analyzer"] = "2.0.0",
    ["Core.SmartAnalyzer"] = "2.0.0",
    ["Core.Discovery"] = "2.0.0",
    ["Core.Dependency"] = "2.0.0",
    ["Core.Updater"] = "2.0.0",
    ["Core.UI"] = "2.0.0",
    ["Core.AutoUI"] = "2.0.0",
    ["Core.Loader"] = "2.0.0",
}

local function parseSemver(ver)
    local maj, min, pat = tostring(ver or ""):match("^(%d+)%.(%d+)%.(%d+)")
    if not maj then
        return nil
    end
    return tonumber(maj), tonumber(min), tonumber(pat)
end

function Dependency.CompareSemver(v1, v2)
    local a1, a2, a3 = parseSemver(v1)
    local b1, b2, b3 = parseSemver(v2)
    if not a1 or not b1 then
        return 0
    end
    if a1 ~= b1 then return a1 < b1 and -1 or 1 end
    if a2 ~= b2 then return a2 < b2 and -1 or 1 end
    if a3 ~= b3 then return a3 < b3 and -1 or 1 end
    return 0
end

function Dependency.Satisfies(actual, op, required)
    if not op or not required or required == "" then
        return true
    end
    local a1, a2, a3 = parseSemver(actual)
    local r1, r2, r3 = parseSemver(required)
    if not a1 or not r1 then
        return false
    end
    local cmp = Dependency.CompareSemver(actual, required)
    if op == ">=" then return cmp >= 0 end
    if op == "<=" then return cmp <= 0 end
    if op == ">" then return cmp > 0 end
    if op == "<" then return cmp < 0 end
    if op == "=" then return cmp == 0 end
    if op == "^" then return cmp >= 0 and a1 == r1 end
    if op == "~" then return cmp >= 0 and a1 == r1 and a2 == r2 end
    return false
end

local function matchRangeOp(str)
    local op, ver = str:match("^([><]=)%s*(%d+%.%d+%.%d+)$")
    if op then
        return op, ver
    end
    op, ver = str:match("^([><=%^~])%s*(%d+%.%d+%.%d+)$")
    if op then
        return op, ver
    end
    return nil, nil
end

function Dependency.ParseSpec(raw)
    if type(raw) == "table" then
        local id = tostring(raw.id or raw.Id or "")
        local rangeStr = tostring(raw.version or raw.Version or ""):gsub("^%s+", ""):gsub("%s+$", "")
        local op, ver = matchRangeOp(rangeStr)
        if not op and rangeStr:match("^%d+%.%d+%.%d+$") then
            op, ver = ">=", rangeStr
        end
        return {
            id = id,
            op = op,
            version = ver,
            optional = raw.optional == true or raw.Optional == true,
        }
    end
    if type(raw) ~= "string" then
        return nil
    end
    local trimmed = raw:gsub("^%s+", ""):gsub("%s+$", "")
    local id, rest = trimmed:match("^([%w_%.%-]+)%s*(.*)$")
    if id then
        if rest == "" then
            return { id = id, op = nil, version = nil, optional = false }
        end
        local op, ver = matchRangeOp(rest)
        if op and ver then
            return { id = id, op = op, version = ver, optional = false }
        end
    end
    return nil
end

function Dependency.new(deps)
    deps = type(deps) == "table" and deps or {}
    local providers = {}
    for k, v in pairs(CORE_PROVIDERS) do
        providers[k] = v
    end
    if type(deps.Providers) == "table" then
        for k, v in pairs(deps.Providers) do
            providers[k] = tostring(v)
        end
    end
    return setmetatable({
        _logger = deps.Logger,
        _providers = providers,
    }, Dependency)
end

function Dependency:RegisterProvider(id, version)
    self._providers[tostring(id)] = tostring(version or "1.0.0")
end

function Dependency:CheckSingle(pluginRecord, allProviders)
    local providers = allProviders or self._providers
    local depsList = pluginRecord and (pluginRecord.dependencies or pluginRecord.Dependencies)
    if type(depsList) ~= "table" or #depsList == 0 then
        return true, {}
    end

    local errors = {}
    for _, rawSpec in ipairs(depsList) do
        local spec = Dependency.ParseSpec(rawSpec)
        if not spec or spec.id == "" then
            table.insert(errors, "Invalid dependency spec: " .. tostring(rawSpec))
        else
            local foundVer = providers[spec.id]
            if not foundVer then
                if not spec.optional then
                    table.insert(errors, "Missing dependency: " .. spec.id)
                end
            elseif spec.op and spec.version then
                if not Dependency.Satisfies(foundVer, spec.op, spec.version) then
                    table.insert(
                        errors,
                        string.format(
                            "Incompatible dependency %s (need %s%s, have %s)",
                            spec.id,
                            spec.op,
                            spec.version,
                            foundVer
                        )
                    )
                end
            end
        end
    end

    return #errors == 0, errors
end

function Dependency:Resolve(pluginRecords)
    local providers = {}
    for k, v in pairs(self._providers) do
        providers[k] = v
    end

    local byId = {}
    local idList = {}
    for _, rec in ipairs(pluginRecords or {}) do
        if type(rec) == "table" and type(rec.id) == "string" and rec.id ~= "" then
            byId[rec.id] = rec
            providers[rec.id] = tostring(rec.version or "1.0.0")
            table.insert(idList, rec.id)
        end
    end
    table.sort(idList)

    local errors = {}
    local missing = {}
    local graph = {}

    local function addError(pid, msg)
        errors[pid] = errors[pid] or {}
        for _, existing in ipairs(errors[pid]) do
            if existing == msg then
                return
            end
        end
        table.insert(errors[pid], msg)
    end

    for _, pid in ipairs(idList) do
        local rec = byId[pid]
        local edges = {}
        local depsList = rec.dependencies or rec.Dependencies or {}
        for _, rawSpec in ipairs(depsList) do
            local spec = Dependency.ParseSpec(rawSpec)
            if not spec or spec.id == "" then
                addError(pid, "Invalid dependency spec: " .. tostring(rawSpec))
            elseif spec.id == pid then
                addError(pid, "Self-dependency cycle: " .. pid)
            else
                local foundVer = providers[spec.id]
                if not foundVer then
                    if not spec.optional then
                        addError(pid, "Missing dependency: " .. spec.id)
                        missing[pid] = missing[pid] or {}
                        table.insert(missing[pid], spec.id)
                    end
                elseif spec.op and spec.version and not Dependency.Satisfies(foundVer, spec.op, spec.version) then
                    addError(
                        pid,
                        string.format("Incompatible dependency %s (need %s%s, have %s)", spec.id, spec.op, spec.version, foundVer)
                    )
                elseif byId[spec.id] then
                    table.insert(edges, spec.id)
                end
            end
        end
        graph[pid] = edges
    end

    local visitState = {}
    local orderedIds = {}
    local cycles = {}

    local function dfs(node, stack)
        visitState[node] = 1
        for _, depId in ipairs(graph[node] or {}) do
            if visitState[depId] == 1 then
                local startIdx = 1
                for i, s in ipairs(stack) do
                    if s == depId then
                        startIdx = i
                        break
                    end
                end
                local cycle = {}
                for i = startIdx, #stack do
                    table.insert(cycle, stack[i])
                end
                table.insert(cycle, depId)
                table.insert(cycles, cycle)
                local msg = "Circular dependency: " .. table.concat(cycle, " -> ")
                for _, member in ipairs(cycle) do
                    if byId[member] then
                        addError(member, msg)
                    end
                end
            elseif visitState[depId] == nil then
                local nextStack = {}
                for i, s in ipairs(stack) do nextStack[i] = s end
                table.insert(nextStack, depId)
                dfs(depId, nextStack)
            end
        end
        visitState[node] = 2
        table.insert(orderedIds, node)
    end

    for _, pid in ipairs(idList) do
        if visitState[pid] == nil then
            dfs(pid, { pid })
        end
    end

    local changed = true
    while changed do
        changed = false
        for _, pid in ipairs(idList) do
            if not errors[pid] then
                for _, depId in ipairs(graph[pid] or {}) do
                    if errors[depId] then
                        addError(pid, "Blocked by failed dependency: " .. depId)
                        changed = true
                    end
                end
            end
        end
    end

    local ordered = {}
    local validMap = {}
    for _, pid in ipairs(orderedIds) do
        if not errors[pid] and byId[pid] then
            table.insert(ordered, byId[pid])
            validMap[pid] = true
        end
    end

    return {
        ordered = ordered,
        validMap = validMap,
        errors = errors,
        cycles = cycles,
        missing = missing,
    }
end

return Dependency
]=]
    BUNDLE_MODULES["core/updater.lua"] = [=[
local Updater = {}
Updater.__index = Updater

local VALID_CHANNELS = {
    stable = true,
    beta = true,
    dev = true,
}

local function parseSemver(ver)
    local maj, min, pat, pre = tostring(ver or "0.0.0"):match("^(%d+)%.(%d+)%.(%d+)%-?(.*)$")
    if not maj then
        return 0, 0, 0, ""
    end
    return tonumber(maj), tonumber(min), tonumber(pat), pre or ""
end

function Updater.CompareVersion(v1, v2)
    local a1, a2, a3, ap = parseSemver(v1)
    local b1, b2, b3, bp = parseSemver(v2)
    if a1 ~= b1 then return a1 < b1 and -1 or 1 end
    if a2 ~= b2 then return a2 < b2 and -1 or 1 end
    if a3 ~= b3 then return a3 < b3 and -1 or 1 end
    if ap == bp then return 0 end
    if ap == "" then return 1 end
    if bp == "" then return -1 end
    return ap < bp and -1 or 1
end

local function indexByPath(list)
    local out = {}
    if type(list) ~= "table" then
        return out
    end
    for _, item in ipairs(list) do
        if type(item) == "table" and type(item.path) == "string" then
            out[item.path] = item
        end
    end
    return out
end

function Updater.new(deps)
    deps = type(deps) == "table" and deps or {}
    local config = deps.Config
    local savedChannel = config and config:Get("SofwanGG::ReleaseChannel", nil) or nil
    local initialChannel = (savedChannel and VALID_CHANNELS[savedChannel]) and savedChannel
        or (deps.Channel and VALID_CHANNELS[deps.Channel] and deps.Channel)
        or "stable"

    return setmetatable({
        _logger = deps.Logger,
        _config = config,
        _security = deps.Security,
        _cache = deps.Cache,
        _currentIndex = deps.CurrentIndex,
        _fetchRemoteIndex = deps.FetchRemoteIndex,
        _applyUpdateCallback = deps.ApplyUpdateCallback,
        _rollbackCallback = deps.RollbackCallback,
        _channel = initialChannel,
        _snapshots = {},
        _lastPreview = nil,
    }, Updater)
end

function Updater:GetChannel()
    return self._channel
end

function Updater:SetChannel(channel)
    local ch = string.lower(tostring(channel or "stable"))
    if not VALID_CHANNELS[ch] then
        return false, "Invalid channel"
    end
    self._channel = ch
    if self._config then
        self._config:Set("SofwanGG::ReleaseChannel", ch)
        self._config:Save()
    end
    return true, nil
end

function Updater:GetChannels()
    return { "stable", "beta", "dev" }
end

function Updater:VerifyPayload(source, expectedSha256)
    if type(source) ~= "string" or #source == 0 then
        return false, "Empty downloaded payload"
    end
    if self._security and type(self._security.VerifyHash) == "function" then
        local ok, _, err = self._security:VerifyHash(source, expectedSha256)
        if not ok then
            return false, err or "Integrity mismatch"
        end
    end
    return true, nil
end

function Updater:PreviewUpdates(remoteIndex)
    if type(remoteIndex) ~= "table" then
        return nil, "Invalid remote index"
    end

    local curr = type(self._currentIndex) == "table" and self._currentIndex or {}
    local currVer = tostring(curr.version or "2.0.0")
    local targetVer = tostring(remoteIndex.version or "2.0.0")
    local currBuild = tostring(curr.build_id or "local")
    local targetBuild = tostring(remoteIndex.build_id or "local")

    local currCore = indexByPath(curr.core)
    local nextCore = indexByPath(remoteIndex.core)
    local coreChanges = {}
    local uiChanges = {}

    for path, nextRec in pairs(nextCore) do
        local prevRec = currCore[path]
        if not prevRec or prevRec.sha256 ~= nextRec.sha256 then
            local targetList = (nextRec.scope == "ui") and uiChanges or coreChanges
            table.insert(targetList, {
                id = nextRec.id,
                path = path,
                fromSha = prevRec and prevRec.sha256 or nil,
                toSha = nextRec.sha256,
            })
        end
    end

    local currPlugins = indexByPath(curr.plugins)
    local nextPlugins = indexByPath(remoteIndex.plugins)
    local addedPlugins = {}
    local updatedPlugins = {}
    local removedPlugins = {}

    for path, nextRec in pairs(nextPlugins) do
        local prevRec = currPlugins[path]
        if not prevRec then
            table.insert(addedPlugins, { id = nextRec.id, name = nextRec.name, path = path })
        elseif prevRec.sha256 ~= nextRec.sha256 or prevRec.version ~= nextRec.version then
            table.insert(updatedPlugins, {
                id = nextRec.id,
                name = nextRec.name,
                path = path,
                fromVersion = prevRec.version,
                toVersion = nextRec.version,
            })
        end
    end
    for path, prevRec in pairs(currPlugins) do
        if not nextPlugins[path] then
            table.insert(removedPlugins, { id = prevRec.id, name = prevRec.name, path = path })
        end
    end

    local versionCmp = Updater.CompareVersion(targetVer, currVer)
    local registryChanged = (currBuild ~= targetBuild) or (versionCmp ~= 0)
    local hasUpdates = registryChanged
        or (#coreChanges > 0)
        or (#uiChanges > 0)
        or (#addedPlugins > 0)
        or (#updatedPlugins > 0)
        or (#removedPlugins > 0)

    local preview = {
        hasUpdates = hasUpdates,
        channel = self._channel,
        currentVersion = currVer,
        targetVersion = targetVer,
        versionComparison = versionCmp,
        currentBuild = currBuild,
        targetBuild = targetBuild,
        registryChanged = registryChanged,
        coreChanges = coreChanges,
        uiChanges = uiChanges,
        pluginChanges = {
            added = addedPlugins,
            updated = updatedPlugins,
            removed = removedPlugins,
        },
        remoteIndex = remoteIndex,
    }

    self._lastPreview = preview
    return preview, nil
end

function Updater:FormatPreview(preview)
    if type(preview) ~= "table" then
        return "No update data."
    end
    if not preview.hasUpdates then
        return string.format("Up to date (v%s | %s)", preview.currentVersion, preview.currentBuild)
    end
    local pc = preview.pluginChanges or { added = {}, updated = {}, removed = {} }
    return string.format(
        "Update available: v%s (%s -> %s)\nCore: %d | UI: %d | Plugins: +%d ~%d -%d",
        preview.targetVersion,
        preview.currentBuild,
        preview.targetBuild,
        #(preview.coreChanges or {}),
        #(preview.uiChanges or {}),
        #(pc.added or {}),
        #(pc.updated or {}),
        #(pc.removed or {})
    )
end

function Updater:CheckUpdates()
    if type(self._fetchRemoteIndex) ~= "function" then
        return nil, "Remote update check unavailable in offline/bundle mode"
    end
    local ok, remoteIndex, err = pcall(self._fetchRemoteIndex, self._channel)
    if not ok or type(remoteIndex) ~= "table" then
        local reason = (not ok and tostring(remoteIndex)) or tostring(err or "network unavailable")
        if self._logger then
            self._logger:Warn("updater", "Update check failed: " .. reason)
        end
        return nil, reason
    end
    return self:PreviewUpdates(remoteIndex)
end

function Updater:CreateSnapshot(snapshot)
    if type(snapshot) ~= "table" then
        return false
    end
    table.insert(self._snapshots, snapshot)
    if #self._snapshots > 3 then
        table.remove(self._snapshots, 1)
    end
    return true
end

function Updater:HasRollback()
    return #self._snapshots > 0
end

function Updater:GetLatestSnapshot()
    return self._snapshots[#self._snapshots]
end

function Updater:Rollback()
    local snap = table.remove(self._snapshots)
    if not snap then
        return false, "No rollback snapshot available"
    end
    if type(self._rollbackCallback) == "function" then
        local ok, err = pcall(self._rollbackCallback, snap)
        if not ok then
            return false, tostring(err)
        end
        return true, nil
    end
    self._currentIndex = snap.index or self._currentIndex
    return true, nil
end

return Updater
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
        local rawType = tostring(elementDef.Type)
        local low = string.lower(rawType)
        if low == "textbox" or low == "textinput" then
            return "Input"
        end
        if low == "colorpicker" or low == "color" then
            return "ColorPicker"
        end
        return rawType
    end
    if typeof(elementDef.Default) == "Color3" then
        return "ColorPicker"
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

local function httpGetFallback(url)
    local env = (type(getgenv) == "function" and getgenv()) or _G
    local ok1, res1 = pcall(function()
        return game:HttpGet(url, true)
    end)
    if ok1 and type(res1) == "string" and #res1 > 0 and res1 ~= "404: Not Found" then
        return true, res1
    end

    local ok2, res2 = pcall(function()
        return game:HttpGet(url)
    end)
    if ok2 and type(res2) == "string" and #res2 > 0 and res2 ~= "404: Not Found" then
        return true, res2
    end

    local ok3, res3 = pcall(function()
        return game:HttpGetAsync(url)
    end)
    if ok3 and type(res3) == "string" and #res3 > 0 and res3 ~= "404: Not Found" then
        return true, res3
    end

    local reqFn = (type(request) == "function" and request)
        or (type(http_request) == "function" and http_request)
        or (type(env.request) == "function" and env.request)
        or (type(env.http_request) == "function" and env.http_request)
        or (type(syn) == "table" and type(syn.request) == "function" and syn.request)
        or (type(http) == "table" and type(http.request) == "function" and http.request)
    if reqFn then
        local ok4, resp = pcall(reqFn, { Url = url, Method = "GET" })
        if ok4 and type(resp) == "table" then
            local status = tonumber(resp.StatusCode or resp.Status) or 0
            local body = resp.Body or resp.body
            if (status == 0 or (status >= 200 and status < 300)) and type(body) == "string" and #body > 0 then
                return true, body
            end
        end
    end

    return false, "network fetch failed"
end

local function loadUIEngine(logger, customHttpGet)
    local lastErr = "initialization failed"
    for _, byteList in ipairs(ENGINE_ENDPOINTS) do
        local endpoint = decodeBytes(byteList)
        for attempt = 1, 3 do
            local okFetch, body
            if type(customHttpGet) == "function" then
                okFetch, body = pcall(customHttpGet, endpoint, 1)
            else
                okFetch, body = httpGetFallback(endpoint)
            end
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
    local origLock = raw.Lock
    if type(origLock) == "function" then
        raw.Lock = function(selfHandle, lockTitle)
            if lockTitle ~= nil then
                selfHandle.LockedTitle = tostring(lockTitle)
            end
            return origLock(selfHandle, lockTitle)
        end
    else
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
    local customHttpGet = deps and deps.HttpGet

    local engine = loadUIEngine(logger, customHttpGet)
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
        _destroyed = false,
        _tabs = {},
        _sections = setmetatable({}, { __mode = "k" }),
        _mountedKeys = {},
        _dialogOpen = false,
        _dialogOpenedAt = 0,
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
            pcall(function()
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
            end)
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

function UIAdapter:IsDestroyed()
    return self._destroyed == true
end

function UIAdapter:IsReady()
    return (self._destroyed ~= true) and (self._window ~= nil)
end

function UIAdapter:CreateWindow(opts)
    opts = opts or {}
    if self._destroyed then
        return nil
    end
    if self._window then
        return self._window
    end

    local title = tostring(opts.Title or "Sofwan.gg")

    if type(self._engine) == "table" and self._engine.Window ~= nil then
        self._engine.Window = nil
    end

    local primaryConfig = {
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
    }

    local okWin, window = pcall(function()
        return self._engine:CreateWindow(primaryConfig)
    end)

    if (not okWin) or window == nil then
        if self._logger then
            self._logger:Warn("ui_adapter", "Primary CreateWindow failed; retrying safe fallback.")
        end
        if type(self._engine) == "table" then
            self._engine.Window = nil
        end
        local okFallback, fallbackWin = pcall(function()
            return self._engine:CreateWindow({
                Title = title,
                Folder = opts.Folder or "SofwanGG",
                Size = opts.Size or UDim2.fromOffset(580, 420),
                Theme = "Dark",
                Transparent = false,
                Acrylic = false,
                ToggleKey = opts.ToggleKey or Enum.KeyCode.RightControl,
            })
        end)
        if okFallback and fallbackWin ~= nil then
            window = fallbackWin
        else
            local errMsg = (not okWin and tostring(window)) or (not okFallback and tostring(fallbackWin)) or "CreateWindow returned nil"
            error("UIAdapter: Failed to create window (" .. errMsg .. ")")
        end
    end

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
        if (os.clock() - (self._dialogOpenedAt or 0)) < 15 then
            return false
        end
        self._dialogOpen = false
    end

    if not self._window or type(self._window.Dialog) ~= "function" then
        self:Notify(title, "Dialog tidak tersedia; tindakan dibatalkan.", 4)
        if type(opts.OnCancel) == "function" then
            pcall(opts.OnCancel)
        end
        return false
    end

    self._dialogOpen = true
    self._dialogOpenedAt = os.clock()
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

    local ok, dialogObj = pcall(function()
        return self._window:Dialog({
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

    if ok and type(dialogObj) == "table" and dialogObj.UIElements and typeof(dialogObj.UIElements.Main) == "Instance" then
        pcall(function()
            local conn
            conn = dialogObj.UIElements.Main.AncestryChanged:Connect(function(_, parent)
                if parent == nil then
                    if not settled then
                        settled = true
                        self._dialogOpen = false
                    end
                    if conn then
                        conn:Disconnect()
                    end
                end
            end)
        end)
    end

    if not ok then
        self._dialogOpen = false
        if self._logger then
            self._logger:Warn("ui_adapter", "Dialog error: " .. tostring(dialogObj))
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
    if self._destroyed then
        return nil
    end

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
    if self._destroyed or tabObj == nil then
        return nil
    end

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
    if sectionObj == nil or type(elementDef) ~= "table" then
        if self._logger then
            self._logger:Warn("ui_adapter", "Skipped invalid UI element definition.")
        end
        return nil
    end

    ctx = ctx or {}
    local moduleName = tostring(ctx.ModuleName or "Module")
    local elType = inferElementType(elementDef)
    local title = tostring(elementDef.Title or elType)
    local desc = elementDef.Desc
    local saveEnabled = elementDef.Save ~= false and self._config ~= nil
    local configKey = saveEnabled and self._config.MakeKey(moduleName, elementDef) or nil
    local sourceLabel = moduleName .. ":" .. title
    local isLocked, lockReason = self:_resolveLockState(elementDef)

    local explicitMountId = elementDef.Flag or elementDef.Id
    local mountKey = (explicitMountId and tostring(explicitMountId) ~= "")
        and (moduleName .. "::" .. tostring(explicitMountId))
        or nil
    if mountKey and elementDef.AllowDuplicate ~= true and self._mountedKeys[mountKey] then
        if self._logger then
            self._logger:Warn("ui_adapter", "Prevented duplicate mount for '" .. mountKey .. "'.")
        end
        return self._mountedKeys[mountKey]
    end

    local function registerMounted(handle)
        if mountKey and handle ~= nil then
            self._mountedKeys[mountKey] = handle
        end
        return handle
    end

    if isLocked and lockReason and not desc then
        desc = lockReason
    end

    if elType == "Toggle" then
        local savedVal = (not isLocked) and self:_readSavedValue(moduleName, elementDef, configKey) or nil
        local initialBool = if isLocked then false elseif savedVal ~= nil then (savedVal == true) else (elementDef.Default == true)
        local elementMaid = ctx.Maid and ctx.Maid:CreateChildMaid() or nil
        local elementCtx = self:_buildElementCtx(ctx, elementMaid)
        local mounted = false
        local firedDuringMount = false

        local function handleToggle(state)
            if not mounted then
                firedDuringMount = true
            end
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
        if (not isLocked) and initialBool and (not firedDuringMount) and elementDef.RunOnLoad ~= false then
            task.defer(function()
                handleToggle(true)
            end)
        end

        return registerMounted(wrapControlHandle(control))
    elseif elType == "Slider" then
        local minVal = tonumber(elementDef.Min) or 0
        local maxVal = tonumber(elementDef.Max) or 100
        if maxVal <= minVal then
            maxVal = minVal + 1
        end
        local stepVal = tonumber(elementDef.Step) or 1
        if stepVal <= 0 then
            stepVal = 1
        end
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

        return registerMounted(wrapControlHandle(control))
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
        return registerMounted(wrapControlHandle(control))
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

        return registerMounted(wrapControlHandle(control))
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

        return registerMounted(wrapControlHandle(control))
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
        return registerMounted(wrapControlHandle(control))
    elseif elType == "ColorPicker" then
        local savedVal = (not isLocked) and self:_readSavedValue(moduleName, elementDef, configKey) or nil
        local initialColor = (typeof(savedVal) == "Color3") and savedVal
            or (typeof(elementDef.Default) == "Color3" and elementDef.Default)
            or Color3.fromRGB(10, 132, 255)
        local elementCtx = self:_buildElementCtx(ctx, ctx.Maid)

        if type(sectionObj.Colorpicker) == "function" then
            local okCp, control = pcall(function()
                return sectionObj:Colorpicker({
                    Title = title,
                    Desc = desc,
                    Default = initialColor,
                    Transparency = elementDef.Transparency,
                    Locked = isLocked,
                    LockedTitle = lockReason,
                    Callback = function(color)
                        if isLocked then
                            return
                        end
                        if saveEnabled and typeof(color) == "Color3" then
                            self._config:Set(configKey, color)
                        end
                        self:_safeInvoke(sourceLabel, elementDef.Callback, color, elementCtx)
                    end,
                })
            end)
            if okCp and control then
                return registerMounted(wrapControlHandle(control))
            end
        end

        local fallback = sectionObj:Paragraph({
            Title = title,
            Desc = desc or "Color picker unavailable",
        })
        return registerMounted(wrapControlHandle(fallback))
    elseif elType == "Label" or elType == "Paragraph" then
        local contentText = tostring(elementDef.Content or elementDef.Desc or "")
        local para = sectionObj:Paragraph({
            Title = title,
            Desc = contentText,
        })

        return registerMounted({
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
        })
    end

    if self._logger then
        self._logger:Warn(sourceLabel, "Unsupported control type '" .. elType .. "', rendering button fallback.")
    end
    return registerMounted(wrapControlHandle(sectionObj:Button({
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
    })))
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
    self._destroyed = true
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
        for _, propName in ipairs({ "ScreenGui", "NotificationGui", "DropdownGui", "TooltipGui" }) do
            local gui = self._engine[propName]
            if typeof(gui) == "Instance" then
                pcall(function()
                    gui:Destroy()
                end)
            end
        end
    end

    self._tabs = {}
    self._sections = setmetatable({}, { __mode = "k" })
    self._mountedKeys = {}
end

return UIAdapter
]=]
    BUNDLE_MODULES["core/auto_ui.lua"] = [=[
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")

local AutoUI = {}
AutoUI.__index = AutoUI

local OVERRIDE_CONFIG_KEY = "SofwanGG::AutoUIOverrides"
local CONTROL_TYPES = { "Slider", "Toggle", "Button", "Dropdown", "Input", "Hidden" }

local function trim(s)
    return (tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function isSafeIdentifier(name)
    return type(name) == "string" and name:match("^[%a_][%w_]*$") ~= nil
end

local function splitCsv(raw)
    local out = {}
    local seen = {}
    for part in tostring(raw or ""):gmatch("[^,]+") do
        local t = trim(part)
        if t ~= "" and not seen[t] then
            seen[t] = true
            table.insert(out, t)
        end
    end
    return out
end

local function cloneControl(ctrl)
    local copy = {}
    for k, v in pairs(ctrl) do
        if type(v) == "table" then
            local sub = {}
            for sk, sv in pairs(v) do
                sub[sk] = sv
            end
            copy[k] = sub
        else
            copy[k] = v
        end
    end
    return copy
end

local function applyDirectRobloxProperty(propName, value)
    local low = string.lower(tostring(propName or ""))
    if low == "jumppower" or low == "jumpheight" or low == "walkspeed" or low == "hipheight" or low == "maxslopeangle" or low == "autojumpenabled" then
        local lp = Players.LocalPlayer
        local char = lp and lp.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            return pcall(function() hum[propName] = value end)
        end
        return false
    end
    if low == "clocktime" or low == "brightness" or low == "fogend" or low == "fogstart" or low == "globalshadows" then
        return pcall(function() Lighting[propName] = value end)
    end
    if low == "gravity" then
        return pcall(function() workspace.Gravity = value end)
    end
    if low == "fieldofview" then
        return pcall(function()
            if workspace.CurrentCamera then
                workspace.CurrentCamera.FieldOfView = value
            end
        end)
    end
    return false
end

function AutoUI.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _logger = deps.Logger,
        _config = deps.Config,
        _security = deps.Security,
        _ui = deps.UI,
        _smartAnalyzer = deps.SmartAnalyzer,
        _scripts = {},
        _scriptOrder = {},
        _runtimes = {},
        _editorState = {
            scriptId = nil,
            controlId = nil,
            draftTitle = "",
            draftType = "Slider",
            draftMin = "",
            draftMax = "",
            draftStep = "",
            draftDefault = "",
            draftOptions = "",
        },
        _editorRefs = {},
    }, AutoUI)
end

function AutoUI:_getAllOverrides()
    if not self._config then
        return {}
    end
    local saved = self._config:Get(OVERRIDE_CONFIG_KEY, {})
    return type(saved) == "table" and saved or {}
end

function AutoUI:_saveAllOverrides(allOverrides)
    if not self._config then
        return false
    end
    self._config:Set(OVERRIDE_CONFIG_KEY, allOverrides)
    return self._config:Save()
end

function AutoUI:GetScriptOverrides(pluginId)
    local all = self:_getAllOverrides()
    local ov = all[tostring(pluginId or "")]
    return type(ov) == "table" and ov or {}
end

function AutoUI:SaveControlOverride(pluginId, controlId, patch)
    if not pluginId or not controlId or type(patch) ~= "table" then
        return false
    end
    local all = self:_getAllOverrides()
    local key = tostring(pluginId)
    local cid = tostring(controlId)
    all[key] = type(all[key]) == "table" and all[key] or {}
    local cur = type(all[key][cid]) == "table" and all[key][cid] or {}
    for k, v in pairs(patch) do
        cur[k] = v
    end
    all[key][cid] = cur
    return self:_saveAllOverrides(all)
end

function AutoUI:ResetOverrides(pluginId)
    local all = self:_getAllOverrides()
    all[tostring(pluginId or "")] = nil
    return self:_saveAllOverrides(all)
end

function AutoUI:GetEffectiveControls(pluginId, includeHidden)
    local rec = self._scripts[tostring(pluginId or "")]
    if not rec or type(rec.analysis) ~= "table" then
        return {}
    end
    local overrides = self:GetScriptOverrides(pluginId)
    local out = {}
    for _, baseCtrl in ipairs(rec.analysis.controls or {}) do
        local merged = cloneControl(baseCtrl)
        local ov = overrides[merged.id]
        if type(ov) == "table" then
            if type(ov.title) == "string" and ov.title ~= "" then merged.title = ov.title end
            if type(ov.type) == "string" and ov.type ~= "" then merged.type = ov.type end
            if tonumber(ov.min) ~= nil then merged.min = tonumber(ov.min) end
            if tonumber(ov.max) ~= nil then merged.max = tonumber(ov.max) end
            if tonumber(ov.step) ~= nil and tonumber(ov.step) > 0 then merged.step = tonumber(ov.step) end
            if ov.default ~= nil then merged.default = ov.default end
            if type(ov.options) == "table" and #ov.options > 0 then merged.options = ov.options end
            merged.overridden = true
            merged.uncertain = false
        end
        if includeHidden or merged.type ~= "Hidden" then
            table.insert(out, merged)
        end
    end
    return out
end

function AutoUI:RegisterScript(spec)
    local pluginId = tostring(spec.pluginId or spec.title or "script")
    local analysis = spec.analysis
    if not analysis and self._smartAnalyzer and type(spec.source) == "string" then
        analysis = self._smartAnalyzer:Analyze(spec.source)
    end
    analysis = analysis or { controls = {}, hasUncertain = false, confidence = 0, bindings = {}, summary = {} }

    if not self._scripts[pluginId] then
        table.insert(self._scriptOrder, pluginId)
    end
    self._scripts[pluginId] = {
        pluginId = pluginId,
        title = tostring(spec.title or pluginId),
        source = tostring(spec.source or ""),
        validationStatus = tostring(spec.validationStatus or "published"),
        isPinned = spec.isPinned,
        analysis = analysis,
    }
    return analysis
end

function AutoUI:BuildExecutionBridge(cleanSource, analysis)
    if type(analysis) ~= "table" or analysis.hasTopLevelReturn == true then
        return cleanSource, false
    end

    local bindings = type(analysis.bindings) == "table" and analysis.bindings or {}
    local localsList = bindings.topLevelLocals or {}
    local tablesList = bindings.configTables or {}
    local fnsList = bindings.functions or {}

    if #localsList == 0 and #tablesList == 0 and #fnsList == 0 then
        return cleanSource, false
    end

    local lines = { cleanSource, "", "return {" }

    table.insert(lines, "    __set = function(__k, __v)")
    for _, vname in ipairs(localsList) do
        if isSafeIdentifier(vname) then
            table.insert(lines, string.format('        if __k == "%s" then %s = __v; return true end', vname, vname))
        end
    end
    table.insert(lines, "        return false")
    table.insert(lines, "    end,")

    table.insert(lines, "    __get = function(__k)")
    for _, vname in ipairs(localsList) do
        if isSafeIdentifier(vname) then
            table.insert(lines, string.format('        if __k == "%s" then return %s end', vname, vname))
        end
    end
    table.insert(lines, "        return nil")
    table.insert(lines, "    end,")

    table.insert(lines, "    __tables = {")
    for _, tname in ipairs(tablesList) do
        if isSafeIdentifier(tname) then
            table.insert(lines, string.format('        ["%s"] = %s,', tname, tname))
        end
    end
    table.insert(lines, "    },")

    table.insert(lines, "    __fns = {")
    for _, fname in ipairs(fnsList) do
        if isSafeIdentifier(fname) then
            table.insert(lines, string.format('        ["%s"] = %s,', fname, fname))
        end
    end
    table.insert(lines, "    },")
    table.insert(lines, "}")

    return table.concat(lines, "\n"), true
end

function AutoUI:ActivateScript(pluginId)
    local rec = self._scripts[tostring(pluginId or "")]
    if not rec then
        return nil, "Script not registered"
    end
    local existing = self._runtimes[rec.pluginId]
    if existing and existing.armed then
        return existing, nil
    end

    local bridgedSource, hasBridge = self:BuildExecutionBridge(rec.source, rec.analysis)
    local fn, compileErr = loadstring(bridgedSource, "@" .. rec.title)
    if not fn and hasBridge then

        hasBridge = false
        fn, compileErr = loadstring(rec.source, "@" .. rec.title)
    end
    if not fn then
        if self._logger then
            self._logger:Error(rec.title, "Compile error: " .. tostring(compileErr))
        end
        return nil, "Compile error: " .. tostring(compileErr)
    end

    local okExec, bridgeResult = xpcall(fn, debug.traceback)
    if not okExec then
        if self._logger then
            self._logger:Error(rec.title, "Runtime error: " .. tostring(bridgeResult))
        end
        return nil, "Runtime error: " .. tostring(bridgeResult)
    end

    local rt = {
        armed = true,
        bridge = (hasBridge and type(bridgeResult) == "table") and bridgeResult or nil,
        title = rec.title,
    }
    self._runtimes[rec.pluginId] = rt
    if self._logger then
        self._logger:Info(rec.title, "Activated Auto-UI script.")
    end
    return rt, nil
end

function AutoUI:DispatchControl(pluginId, ctrlDef, value)
    local rt = self._runtimes[tostring(pluginId or "")]
    if not rt or not rt.armed then
        return false, "Script not activated"
    end

    local binding = type(ctrlDef.binding) == "table" and ctrlDef.binding or {}
    local bridge = rt.bridge
    local handled = false

    if type(binding.varName) == "string" and binding.varName ~= "" then
        local tblName, fieldName = binding.varName:match("^([%a_][%w_]*)%.([%a_][%w_]*)$")
        if tblName and fieldName then
            if bridge and type(bridge.__tables) == "table" and type(bridge.__tables[tblName]) == "table" then
                bridge.__tables[tblName][fieldName] = value
                handled = true
            elseif type(_G[tblName]) == "table" then
                _G[tblName][fieldName] = value
                handled = true
            end
        else
            if bridge and type(bridge.__set) == "function" then
                local okSet, didSet = pcall(bridge.__set, binding.varName, value)
                if okSet and didSet then
                    handled = true
                end
            end
            if not handled and _G[binding.varName] ~= nil then
                _G[binding.varName] = value
                handled = true
            end
        end
    end

    if type(binding.funcName) == "string" and binding.funcName ~= "" then
        local targetFn = bridge and type(bridge.__fns) == "table" and bridge.__fns[binding.funcName] or _G[binding.funcName]
        if type(targetFn) == "function" then
            local okCall, err
            if binding.kind == "function_call" or ctrlDef.type == "Button" then
                okCall, err = xpcall(targetFn, debug.traceback)
            else
                okCall, err = xpcall(function() targetFn(value) end, debug.traceback)
            end
            if not okCall then
                if self._logger then
                    self._logger:Error(rt.title, "Control error (" .. tostring(ctrlDef.title) .. "): " .. tostring(err))
                end
                return false, tostring(err)
            end
            handled = true
        end
    end

    if (not handled) and type(binding.property) == "string" and binding.property ~= "" then
        handled = applyDirectRobloxProperty(binding.property, value)
    end

    return handled, nil
end

function AutoUI:MountScript(sectionObj, spec, ctx)
    if not self._ui or not sectionObj then
        return false
    end
    local analysis = self:RegisterScript(spec)
    local pluginId = tostring(spec.pluginId or spec.title or "script")
    local title = tostring(spec.title or pluginId)
    local controls = self:GetEffectiveControls(pluginId, false)

    if #controls == 0 then
        return false
    end

    local warnText
    if tostring(spec.validationStatus or "") == "unvalidated" then
        warnText = "Newly discovered (unvalidated) - review before running."
    elseif spec.isPinned == false then
        warnText = "Auto-UI Script (dynamic) - tidak bisa di-unload."
    else
        warnText = "Auto-UI Script - confirm before executing."
    end

    local function ensureArmedAndRun(onReady)
        local rt = self._runtimes[pluginId]
        if rt and rt.armed then
            onReady()
            return
        end
        self._ui:Confirm({
            Icon = "shield-alert",
            Title = "Run " .. title .. "?",
            Content = warnText,
            ConfirmText = "Run",
            CancelText = "Cancel",
            OnConfirm = function()
                local activated, err = self:ActivateScript(pluginId)
                if not activated then
                    self._ui:Notify("Script Error", title .. ": " .. tostring(err or "failed"), 4)
                    return
                end
                self._ui:Notify("Sofwan.gg", title .. " activated.", 2.5)
                onReady()
            end,
        })
    end

    if analysis.hasUncertain then
        self._ui:AddElement(sectionObj, {
            Type = "Paragraph",
            Id = "autoui_warn_" .. pluginId,
            Title = title .. " (Auto UI)",
            Content = "Uncertain detection - customize in UI Editor tab.",
        }, ctx)
    end

    for _, ctrl in ipairs(controls) do
        local ctrlDef = ctrl
        local elId = "autoui_" .. pluginId .. "_" .. tostring(ctrlDef.id)
        local desc = ctrlDef.uncertain and "Uncertain - edit in UI Editor" or nil

        if ctrlDef.type == "Slider" then
            self._ui:AddElement(sectionObj, {
                Type = "Slider",
                Id = elId,
                Title = ctrlDef.title,
                Desc = desc,
                Min = tonumber(ctrlDef.min) or 0,
                Max = tonumber(ctrlDef.max) or 100,
                Step = tonumber(ctrlDef.step) or 1,
                Default = tonumber(ctrlDef.default) or tonumber(ctrlDef.min) or 0,
                Save = false,
                RunOnLoad = false,
                Callback = function(val)
                    ensureArmedAndRun(function()
                        self:DispatchControl(pluginId, ctrlDef, val)
                    end)
                end,
            }, ctx)
        elseif ctrlDef.type == "Toggle" then
            self._ui:AddElement(sectionObj, {
                Type = "Toggle",
                Id = elId,
                Title = ctrlDef.title,
                Desc = desc,
                Default = false,
                Save = false,
                RunOnLoad = false,
                Callback = function(enabled)
                    if not enabled and not (self._runtimes[pluginId] and self._runtimes[pluginId].armed) then
                        return
                    end
                    ensureArmedAndRun(function()
                        self:DispatchControl(pluginId, ctrlDef, enabled == true)
                    end)
                end,
            }, ctx)
        elseif ctrlDef.type == "Dropdown" then
            local opts = (type(ctrlDef.options) == "table" and #ctrlDef.options > 0) and ctrlDef.options or { tostring(ctrlDef.default or "Default") }
            self._ui:AddElement(sectionObj, {
                Type = "Dropdown",
                Id = elId,
                Title = ctrlDef.title,
                Desc = desc,
                Options = opts,
                Default = ctrlDef.default or opts[1],
                Save = false,
                RunOnLoad = false,
                Callback = function(selected)
                    ensureArmedAndRun(function()
                        self:DispatchControl(pluginId, ctrlDef, selected)
                    end)
                end,
            }, ctx)
        elseif ctrlDef.type == "Input" then
            self._ui:AddElement(sectionObj, {
                Type = "Input",
                Id = elId,
                Title = ctrlDef.title,
                Desc = desc,
                Default = tostring(ctrlDef.default or ""),
                Placeholder = ctrlDef.placeholder or "Enter value...",
                Save = false,
                RunOnLoad = false,
                Callback = function(text)
                    ensureArmedAndRun(function()
                        self:DispatchControl(pluginId, ctrlDef, text)
                    end)
                end,
            }, ctx)
        elseif ctrlDef.type == "Button" then
            self._ui:AddElement(sectionObj, {
                Type = "Button",
                Id = elId,
                Title = ctrlDef.title,
                Desc = desc,
                Icon = "play",
                Save = false,
                Callback = function()
                    ensureArmedAndRun(function()
                        self:DispatchControl(pluginId, ctrlDef, true)
                    end)
                end,
            }, ctx)
        end
    end

    return true
end

function AutoUI:_refreshEditorSummary()
    local refs = self._editorRefs
    if not refs.summary then
        return
    end

    local sid = self._editorState.scriptId
    local rec = sid and self._scripts[sid] or nil
    if not rec then
        refs.summary:SetDesc("Drop a raw .lua script into features/ to inspect and customize Auto UI.")
        return
    end

    local controls = self:GetEffectiveControls(sid, true)
    local selCtrl = nil
    for _, c in ipairs(controls) do
        if c.id == self._editorState.controlId then
            selCtrl = c
            break
        end
    end
    if not selCtrl and #controls > 0 then
        selCtrl = controls[1]
        self._editorState.controlId = selCtrl.id
    end

    local sum = rec.analysis.summary or {}
    local header = string.format(
        "%s | Conf: %d%% | Vars: %d, Funcs: %d, Controls: %d%s",
        rec.title,
        math.floor((tonumber(rec.analysis.confidence) or 0) * 100),
        tonumber(sum.variables) or 0,
        tonumber(sum.functions) or 0,
        #controls,
        rec.analysis.hasUncertain and " [Needs Review]" or ""
    )

    if selCtrl then
        self._editorState.draftTitle = tostring(selCtrl.title or "")
        self._editorState.draftType = tostring(selCtrl.type or "Button")
        self._editorState.draftMin = selCtrl.min ~= nil and tostring(selCtrl.min) or ""
        self._editorState.draftMax = selCtrl.max ~= nil and tostring(selCtrl.max) or ""
        self._editorState.draftStep = selCtrl.step ~= nil and tostring(selCtrl.step) or ""
        self._editorState.draftDefault = selCtrl.default ~= nil and tostring(selCtrl.default) or ""
        self._editorState.draftOptions = type(selCtrl.options) == "table" and table.concat(selCtrl.options, ", ") or ""

        local evText = type(selCtrl.evidence) == "table" and table.concat(selCtrl.evidence, " | ") or ""
        local detail = string.format(
            "%s\nSelected: %s (%s) | Conf %d%%%s\nBounds: %s..%s (default %s)\nEvidence: %s",
            header,
            tostring(selCtrl.title),
            tostring(selCtrl.type),
            math.floor((tonumber(selCtrl.confidence) or 0) * 100),
            selCtrl.uncertain and " [Uncertain]" or (selCtrl.overridden and " [Custom]" or ""),
            tostring(selCtrl.min or "-"),
            tostring(selCtrl.max or "-"),
            tostring(selCtrl.default or "-"),
            evText
        )
        refs.summary:SetDesc(detail)
    else
        refs.summary:SetDesc(header .. "\nNo auto-detected controls.")
    end
end

function AutoUI:BuildManualEditorTab(ctx)
    if not self._ui then
        return
    end
    local tab = self._ui:GetOrCreateTab("UI Editor", "wrench")
    if not tab then
        return
    end

    local selSec = self._ui:GetOrCreateSection(tab, "Analyzed Scripts")
    local editSec = self._ui:GetOrCreateSection(tab, "Manual Override")

    self._editorRefs.summary = self._ui:AddElement(selSec, {
        Type = "Paragraph",
        Id = "uieditor_summary",
        Title = "Smart Analyzer",
        Content = "Drop a raw .lua script into features/ to inspect and customize Auto UI.",
    }, ctx)

    if #self._scriptOrder == 0 then
        return
    end

    local scriptLabels = {}
    local labelToId = {}
    for _, sid in ipairs(self._scriptOrder) do
        local rec = self._scripts[sid]
        local tag = rec.analysis.hasUncertain and "[?] " or ""
        local lbl = tag .. rec.title .. " (" .. sid .. ")"
        table.insert(scriptLabels, lbl)
        labelToId[lbl] = sid
    end
    self._editorState.scriptId = self._scriptOrder[1]

    local ctrlOptions = {}
    local firstControls = self:GetEffectiveControls(self._editorState.scriptId, true)
    for _, c in ipairs(firstControls) do
        table.insert(ctrlOptions, c.id)
    end
    self._editorState.controlId = ctrlOptions[1]

    self._ui:AddElement(selSec, {
        Type = "Dropdown",
        Id = "uieditor_script_select",
        Title = "Script",
        Options = scriptLabels,
        Default = scriptLabels[1],
        Save = false,
        Callback = function(selectedLabel)
            local sid = labelToId[selectedLabel] or selectedLabel
            if self._scripts[sid] then
                self._editorState.scriptId = sid
                local ctrls = self:GetEffectiveControls(sid, true)
                self._editorState.controlId = ctrls[1] and ctrls[1].id or nil
                self:_refreshEditorSummary()
            end
        end,
    }, ctx)

    if #ctrlOptions > 0 then
        self._ui:AddElement(selSec, {
            Type = "Dropdown",
            Id = "uieditor_control_select",
            Title = "Control ID",
            Options = ctrlOptions,
            Default = ctrlOptions[1],
            Save = false,
            Callback = function(cid)
                self._editorState.controlId = tostring(cid or "")
                self:_refreshEditorSummary()
            end,
        }, ctx)
    end

    self._ui:AddElement(editSec, {
        Type = "Input",
        Id = "uieditor_label",
        Title = "Control Name",
        Placeholder = "New label...",
        Save = false,
        Callback = function(val)
            self._editorState.draftTitle = trim(val)
        end,
    }, ctx)

    self._ui:AddElement(editSec, {
        Type = "Dropdown",
        Id = "uieditor_type",
        Title = "Control Type",
        Options = CONTROL_TYPES,
        Default = "Slider",
        Save = false,
        Callback = function(val)
            self._editorState.draftType = tostring(val or "Slider")
        end,
    }, ctx)

    self._ui:AddElement(editSec, {
        Type = "Input",
        Id = "uieditor_min",
        Title = "Slider Min",
        Placeholder = "0",
        Numeric = true,
        Save = false,
        Callback = function(val)
            self._editorState.draftMin = trim(val)
        end,
    }, ctx)

    self._ui:AddElement(editSec, {
        Type = "Input",
        Id = "uieditor_max",
        Title = "Slider Max",
        Placeholder = "300",
        Numeric = true,
        Save = false,
        Callback = function(val)
            self._editorState.draftMax = trim(val)
        end,
    }, ctx)

    self._ui:AddElement(editSec, {
        Type = "Input",
        Id = "uieditor_step",
        Title = "Slider Step",
        Placeholder = "1",
        Numeric = true,
        Save = false,
        Callback = function(val)
            self._editorState.draftStep = trim(val)
        end,
    }, ctx)

    self._ui:AddElement(editSec, {
        Type = "Input",
        Id = "uieditor_default",
        Title = "Default Value",
        Placeholder = "100 / true / Normal",
        Save = false,
        Callback = function(val)
            self._editorState.draftDefault = trim(val)
        end,
    }, ctx)

    self._ui:AddElement(editSec, {
        Type = "Input",
        Id = "uieditor_options",
        Title = "Dropdown Options",
        Placeholder = "Normal, Fast, Ultra",
        Save = false,
        Callback = function(val)
            self._editorState.draftOptions = trim(val)
        end,
    }, ctx)

    self._ui:AddElement(editSec, {
        Type = "Button",
        Id = "uieditor_save",
        Title = "Apply & Save Override",
        Icon = "save",
        Save = false,
        Callback = function()
            local sid = self._editorState.scriptId
            local cid = self._editorState.controlId
            if not sid or not cid then
                self._ui:Notify("UI Editor", "Select a script and control first.", 3)
                return
            end
            local patch = {}
            if self._editorState.draftTitle ~= "" then patch.title = self._editorState.draftTitle end
            if self._editorState.draftType ~= "" then patch.type = self._editorState.draftType end
            local minN = tonumber(self._editorState.draftMin)
            local maxN = tonumber(self._editorState.draftMax)
            local stepN = tonumber(self._editorState.draftStep)
            if minN ~= nil then patch.min = minN end
            if maxN ~= nil then patch.max = maxN end
            if stepN ~= nil and stepN > 0 then patch.step = stepN end

            local defStr = self._editorState.draftDefault
            if defStr ~= "" then
                if defStr == "true" then patch.default = true
                elseif defStr == "false" then patch.default = false
                elseif tonumber(defStr) ~= nil then patch.default = tonumber(defStr)
                else patch.default = defStr end
            end

            local opts = splitCsv(self._editorState.draftOptions)
            if #opts > 0 then patch.options = opts end

            self:SaveControlOverride(sid, cid, patch)
            self:_refreshEditorSummary()
            self._ui:Notify("UI Editor", "Override saved. Click Reload / Update to rebuild UI.", 3.5)
        end,
    }, ctx)

    self._ui:AddElement(editSec, {
        Type = "Button",
        Id = "uieditor_reset",
        Title = "Reset Script Overrides",
        Icon = "rotate-ccw",
        Save = false,
        Callback = function()
            local sid = self._editorState.scriptId
            if not sid then return end
            self:ResetOverrides(sid)
            self:_refreshEditorSummary()
            self._ui:Notify("UI Editor", "Overrides reset to auto-detected defaults.", 3)
        end,
    }, ctx)

    self:_refreshEditorSummary()
end

return AutoUI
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

    if self._security and expectedSha then
        local okHash, _, hashErr = self._security:VerifyHash(source, expectedSha)
        if not okHash then
            self._security:Quarantine(pluginId, hashErr or "SHA-256 mismatch")
            return false, hashErr or "SHA-256 integrity mismatch", false
        end
    end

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

    for _, q in ipairs(indexData.quarantined or {}) do
        local qid = tostring(q.id or q.name or "plugin")
        local reason = (type(q.validationErrors) == "table" and table.concat(q.validationErrors, "; "))
            or tostring(q.reason or "Validation failed")
        if self._security then
            self._security:Quarantine(qid, reason)
        end
        self._state:RecordQuarantined("registry", tostring(q.name or qid), reason)
    end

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
local function _fetch(u) local ok,r=pcall(function() return game:HttpGet(u,true) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end ok,r=pcall(function() return game:HttpGet(u) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end ok,r=pcall(function() return game:HttpGetAsync(u) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end error('fetch failed') end
local _fn, _err = loadstring(_fetch(_d({ 104, 116, 116, 112, 115, 58, 47, 47, 97, 107, 97, 100, 109, 105, 110, 46, 110, 101, 116 })))
if not _fn then error(_err) end
return _fn()
]=]
    BUNDLE_MODULES["features/external/infinite_yield.txt"] = [=[
local function _d(t) local c={} for i=1,#t do c[i]=string.char(t[i]) end return table.concat(c) end
local function _fetch(u) local ok,r=pcall(function() return game:HttpGet(u,true) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end ok,r=pcall(function() return game:HttpGet(u) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end ok,r=pcall(function() return game:HttpGetAsync(u) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end error('fetch failed') end
local _fn, _err = loadstring(_fetch(_d({ 104, 116, 116, 112, 115, 58, 47, 47, 114, 97, 119, 46, 103, 105, 116, 104, 117, 98, 117, 115, 101, 114, 99, 111, 110, 116, 101, 110, 116, 46, 99, 111, 109, 47, 69, 100, 103, 101, 73, 89, 47, 105, 110, 102, 105, 110, 105, 116, 101, 121, 105, 101, 108, 100, 47, 99, 102, 97, 49, 97, 56, 57, 51, 57, 50, 48, 102, 55, 100, 53, 53, 98, 57, 50, 48, 97, 50, 49, 99, 51, 51, 97, 56, 55, 97, 56, 50, 51, 100, 101, 57, 57, 54, 102, 55, 47, 115, 111, 117, 114, 99, 101 })))
if not _fn then error(_err) end
return _fn()
]=]
    BUNDLE_MODULES["features/external/quick_list.list"] = [=[
return { __sofwan_quick_list = true, items = {} }
]=]
    BUNDLE_MODULES["features/external/speed_hub_x.txt"] = [=[
local function _d(t) local c={} for i=1,#t do c[i]=string.char(t[i]) end return table.concat(c) end
local function _fetch(u) local ok,r=pcall(function() return game:HttpGet(u,true) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end ok,r=pcall(function() return game:HttpGet(u) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end ok,r=pcall(function() return game:HttpGetAsync(u) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end error('fetch failed') end
local _fn, _err = loadstring(_fetch(_d({ 104, 116, 116, 112, 115, 58, 47, 47, 114, 97, 119, 46, 103, 105, 116, 104, 117, 98, 117, 115, 101, 114, 99, 111, 110, 116, 101, 110, 116, 46, 99, 111, 109, 47, 65, 104, 109, 97, 100, 86, 57, 57, 47, 83, 112, 101, 101, 100, 45, 72, 117, 98, 45, 88, 47, 102, 53, 101, 97, 54, 99, 99, 97, 49, 52, 99, 98, 101, 57, 55, 48, 57, 101, 102, 55, 50, 55, 49, 56, 54, 52, 100, 49, 98, 55, 50, 97, 55, 50, 102, 57, 55, 102, 97, 49, 47, 83, 112, 101, 101, 100, 37, 50, 48, 72, 117, 98, 37, 50, 48, 88, 46, 108, 117, 97 })))
if not _fn then error(_err) end
return _fn()
]=]
    BUNDLE_MODULES["features/external/talentless.txt"] = [=[
local function _d(t) local c={} for i=1,#t do c[i]=string.char(t[i]) end return table.concat(c) end
local function _fetch(u) local ok,r=pcall(function() return game:HttpGet(u,true) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end ok,r=pcall(function() return game:HttpGet(u) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end ok,r=pcall(function() return game:HttpGetAsync(u) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end error('fetch failed') end
local _fn, _err = loadstring(_fetch(_d({ 104, 116, 116, 112, 115, 58, 47, 47, 104, 101, 108, 108, 111, 104, 101, 108, 108, 111, 104, 101, 108, 108, 48, 46, 99, 111, 109, 47, 116, 97, 108, 101, 110, 116, 108, 101, 115, 115, 45, 114, 97, 119, 47, 84, 65, 76, 69, 78, 84, 76, 69, 83, 83, 46, 108, 117, 97 })))
if not _fn then error(_err) end
return _fn()
]=]
    local env = (type(getgenv) == 'function' and getgenv()) or _G
    local CORE_PATHS = { "core/maid.lua", "core/logger.lua", "core/state.lua", "core/config.lua", "core/security.lua", "core/cache.lua", "core/analyzer.lua", "core/smart_analyzer.lua", "core/discovery.lua", "core/dependency.lua", "core/updater.lua", "core/ui_adapter.lua", "core/auto_ui.lua", "core/loader.lua" }
    local UPDATE_URL_BYTES = { 104, 116, 116, 112, 115, 58, 47, 47, 114, 97, 119, 46, 103, 105, 116, 104, 117, 98, 117, 115, 101, 114, 99, 111, 110, 116, 101, 110, 116, 46, 99, 111, 109, 47, 115, 111, 102, 119, 97, 110, 97, 108, 102, 97, 114, 105, 122, 47, 83, 111, 102, 119, 97, 110, 46, 71, 71, 47, 109, 97, 105, 110, 47, 100, 105, 115, 116, 47, 83, 111, 102, 119, 97, 110, 46, 103, 103, 46, 108, 117, 97 }
    local function decodeBytes(bytes)
        local chars = table.create(#bytes)
        for i, code in ipairs(bytes) do chars[i] = string.char(code) end
        return table.concat(chars)
    end
    local function getReqFn()
        if type(request) == 'function' then return request end
        if type(http_request) == 'function' then return http_request end
        if type(env.request) == 'function' then return env.request end
        if type(env.http_request) == 'function' then return env.http_request end
        if type(syn) == 'table' and type(syn.request) == 'function' then return syn.request end
        if type(fluxus) == 'table' and type(fluxus.request) == 'function' then return fluxus.request end
        if type(http) == 'table' and type(http.request) == 'function' then return http.request end
        return nil
    end
    local function httpGetOnce(url)
        local ok1, res1 = pcall(function() return game:HttpGet(url, true) end)
        if ok1 and type(res1) == 'string' and #res1 > 0 and res1 ~= '404: Not Found' then return true, res1 end
        local ok2, res2 = pcall(function() return game:HttpGet(url) end)
        if ok2 and type(res2) == 'string' and #res2 > 0 and res2 ~= '404: Not Found' then return true, res2 end
        local ok3, res3 = pcall(function() return game:HttpGetAsync(url) end)
        if ok3 and type(res3) == 'string' and #res3 > 0 and res3 ~= '404: Not Found' then return true, res3 end
        local reqFn = getReqFn()
        if reqFn then
            local ok4, resp = pcall(reqFn, { Url = url, Method = 'GET' })
            if ok4 and type(resp) == 'table' then
                local st = tonumber(resp.StatusCode or resp.Status) or 0
                local body = resp.Body or resp.body
                if (st == 0 or (st >= 200 and st < 300)) and type(body) == 'string' and #body > 0 then
                    return true, body
                end
            end
        end
        return false, 'network error'
    end
    local function httpGetWithRetry(url, maxRetries)
        local tries = maxRetries or 3
        local lastErr = 'network error'
        for attempt = 1, tries do
            local ok, res = httpGetOnce(url)
            if ok then return res end
            lastErr = tostring(res)
            if attempt < tries then task.wait(0.35 * attempt) end
        end
        error('fetch failed: ' .. lastErr)
    end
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
            if not compiled[path] then return nil end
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
            local Security = execCore('core/security.lua')
            local Cache = execCore('core/cache.lua')
            local Analyzer = execCore('core/analyzer.lua')
            local SmartAnalyzer = execCore('core/smart_analyzer.lua')
            local Discovery = execCore('core/discovery.lua')
            local Dependency = execCore('core/dependency.lua')
            local Updater = execCore('core/updater.lua')
            local UIAdapter = execCore('core/ui_adapter.lua')
            local AutoUI = execCore('core/auto_ui.lua')
            local Loader = execCore('core/loader.lua')
            local rootMaid = Maid.new()
            local logger = Logger.new()
            local state = State.new()
            local config = Config.new(logger)
            local security = Security and Security.new({ Logger = logger }) or nil
            local cache = Cache and Cache.new({ Logger = logger, Security = security }) or nil
            local analyzer = Analyzer and Analyzer.new({ Logger = logger }) or nil
            local smartAnalyzer = SmartAnalyzer and SmartAnalyzer.new({ Logger = logger }) or nil
            local discovery = Discovery and Discovery.new({ Logger = logger, Cache = cache, Analyzer = analyzer }) or nil
            local dependency = Dependency and Dependency.new({ Logger = logger }) or nil
            local updater = Updater and Updater.new({ Logger = logger, Config = config, Security = security, Cache = cache, CurrentIndex = BUNDLE_INDEX }) or nil
            local ui = UIAdapter.new({ Logger = logger, Config = config, HttpGet = httpGetWithRetry })
            local autoUI = AutoUI and AutoUI.new({ Logger = logger, Config = config, Security = security, UI = ui, SmartAnalyzer = smartAnalyzer }) or nil
            local instance = {}
            local isReloading = false
            local activeLoader = nil
            local function cleanupInstance()
                if activeLoader and type(activeLoader.Abort) == 'function' then pcall(function() activeLoader:Abort() end) end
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
            instance.Security = security
            instance.Cache = cache
            instance.Analyzer = analyzer
            instance.SmartAnalyzer = smartAnalyzer
            instance.Discovery = discovery
            instance.Dependency = dependency
            instance.Updater = updater
            instance.UI = ui
            instance.AutoUI = autoUI
            env.__MODULAR_UI_INSTANCE = instance
            _G.__MODULAR_UI_INSTANCE = instance
            ui:CreateWindow({ Title = 'Sofwan.gg', Folder = 'SofwanGG', Transparent = true, Acrylic = true, HideSearchBar = false, Size = UDim2.fromOffset(600, 440) })
            local loader = Loader.new({
                FetchRaw = fetchRaw,
                FetchIndex = fetchIndex,
                HttpGet = httpGetWithRetry,
                SourceMode = 'Bundle',
                Maid = rootMaid,
                Logger = logger,
                State = state,
                Config = config,
                Security = security,
                Cache = cache,
                Analyzer = analyzer,
                SmartAnalyzer = smartAnalyzer,
                Discovery = discovery,
                Dependency = dependency,
                Updater = updater,
                UI = ui,
                AutoUI = autoUI,
                UnloadCallback = cleanupInstance,
                ReloadCallback = function()
                    if isReloading then return end
                    isReloading = true
                    local updateUrl = decodeBytes(UPDATE_URL_BYTES) .. '?v=' .. tostring(os.time()) .. '-' .. tostring(math.random(1000, 9999))
                    local okNet, remoteBundle = httpGetOnce(updateUrl)
                    if okNet and type(remoteBundle) == 'string' and #remoteBundle > 500 then
                        local remoteFn = loadstring(remoteBundle, '@Sofwan.gg')
                        if remoteFn then
                            cleanupInstance()
                            task.wait(0.1)
                            local okRun, runErr = xpcall(remoteFn, debug.traceback)
                            if not okRun then notifyFatal(runErr) end
                            return
                        end
                    end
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
            activeLoader = loader
            instance.Loader = loader
            local okLoaded = loader:LoadAll()
            if not okLoaded or (type(ui.IsReady) == 'function' and not ui:IsReady()) then return true end
            local stats = state:GetStats()
            local totalLoaded = stats.universal + stats.games + stats.external
            local summary = string.format('Ready (Bundle) | %d loaded', totalLoaded)
            if stats.failed > 0 then summary = summary .. string.format(' | %d failed', stats.failed) end
            if stats.quarantined > 0 then summary = summary .. string.format(' | %d quarantined', stats.quarantined) end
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
