--[[
    core/logger.lua
    Centralized error sandboxing & diagnostics log collector for Sofwan.gg.
]]

local Players = game:GetService("Players")

local Logger = {}
Logger.__index = Logger

local MAX_ENTRIES = 400

function Logger.new()
    return setmetatable({
        _entries = {},
    }, Logger)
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
        source = tostring(source or "core"),
        message = tostring(message or ""),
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

function Logger:Clear()
    self._entries = {}
end

function Logger:FormatReport()
    local lines = {
        "=== Sofwan.gg Diagnostics Report ===",
        string.format("PlaceId: %s | GameId: %s", tostring(game.PlaceId), tostring(game.GameId)),
    }

    local counts = self:GetCounts()
    table.insert(
        lines,
        string.format("Summary: %d INFO | %d WARN | %d ERROR", counts.INFO, counts.WARN, counts.ERROR)
    )
    table.insert(lines, "------------------------------------")

    if #self._entries == 0 then
        table.insert(lines, "(no log entries recorded)")
    else
        for _, entry in ipairs(self._entries) do
            table.insert(
                lines,
                string.format("[%s][%s][%s] %s", entry.time, entry.level, entry.source, entry.message)
            )
        end
    end

    return table.concat(lines, "\n")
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

function Logger:CopyReport(uiAdapter)
    local report = self:FormatReport()
    local clipboardFn = (typeof(setclipboard) == "function" and setclipboard)
        or (typeof(toclipboard) == "function" and toclipboard)

    if clipboardFn then
        local ok, err = pcall(clipboardFn, report)
        if ok then
            if uiAdapter then
                uiAdapter:Notify("Diagnostics", "Error log copied to clipboard.", 3)
            end
            return true, "clipboard"
        end
        self:Warn("logger", "Clipboard call failed: " .. tostring(err))
    end

    local shown = showFallbackTextBox(report)
    if shown then
        if uiAdapter then
            uiAdapter:Notify("Diagnostics", "Clipboard unavailable; opened copyable log window.", 4)
        end
        return true, "textbox"
    end

    print(report)
    if uiAdapter then
        uiAdapter:Notify("Diagnostics", "Report printed to console output.", 3)
    end
    return false, "console"
end

return Logger
