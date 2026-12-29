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
