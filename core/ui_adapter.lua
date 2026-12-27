--[[
    core/ui_adapter.lua
    Abstraction wrapper over Footagesus/WindUI styled with iOS Glassmorphism ("SofwanGlass").
    Guarantees Tab & Section reuse, per-element Maid scoping, config sync, and sandboxed callbacks.
]]

local StarterGui = game:GetService("StarterGui")

local UIAdapter = {}
UIAdapter.__index = UIAdapter

local WINDUI_URLS = {
    "https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua",
    "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua",
}

local function loadWindUI(logger)
    local lastErr = "unknown error"
    for _, url in ipairs(WINDUI_URLS) do
        local okFetch, body = pcall(function()
            return game:HttpGet(url, true)
        end)
        if okFetch and type(body) == "string" and #body > 0 then
            local fn, compileErr = loadstring(body, "@WindUI")
            if fn then
                local okExec, lib = pcall(fn)
                if okExec and type(lib) == "table" then
                    return lib
                end
                lastErr = tostring(lib)
            else
                lastErr = tostring(compileErr)
            end
        else
            lastErr = tostring(body)
        end
    end

    if logger then
        logger:Error("ui_adapter", "Failed to load WindUI: " .. lastErr)
    end
    error("Unable to load WindUI library: " .. lastErr)
end

local function registerGlassTheme(WindUI)
    if type(WindUI.AddTheme) ~= "function" then
        return "Dark"
    end

    local ok = pcall(function()
        WindUI:AddTheme({
            Name = "SofwanGlass",

            Accent = Color3.fromHex("#0F172A"),
            Dialog = Color3.fromHex("#131C2E"),
            Outline = Color3.fromHex("#FFFFFF"),
            Text = Color3.fromHex("#F8FAFC"),
            Placeholder = Color3.fromHex("#94A3B8"),
            Background = Color3.fromHex("#0B1120"),
            Button = Color3.fromHex("#38BDF8"),
            Icon = Color3.fromHex("#BAE6FD"),
            Primary = Color3.fromHex("#0A84FF"),

            Toggle = Color3.fromHex("#34C759"),
            Slider = Color3.fromHex("#0A84FF"),
            Checkbox = Color3.fromHex("#0A84FF"),
            SliderIcon = Color3.fromHex("#CBD5E1"),

            PanelBackground = Color3.fromHex("#FFFFFF"),
            PanelBackgroundTransparency = 0.92,

            LabelBackground = Color3.fromHex("#0F172A"),
            LabelBackgroundTransparency = 0.72,

            ElementBackground = Color3.fromHex("#E2E8F0"),
            ElementBackgroundTransparency = 0.86,

            SectionBoxBackground = Color3.fromHex("#FFFFFF"),
            SectionBoxBackgroundTransparency = 0.90,
            SectionBoxBorder = Color3.fromHex("#FFFFFF"),
            SectionBoxBorderTransparency = 0.76,

            TabBackground = Color3.fromHex("#FFFFFF"),
            TabBackgroundHoverTransparency = 0.94,
            TabBackgroundActiveTransparency = 0.86,
            TabBorder = Color3.fromHex("#FFFFFF"),
            TabBorderTransparencyActive = 0.72,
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

function UIAdapter.new(deps)
    local logger = deps and deps.Logger
    local config = deps and deps.Config

    local WindUI = loadWindUI(logger)
    local themeName = registerGlassTheme(WindUI)

    WindUI.TransparencyValue = 0.22

    return setmetatable({
        _windUI = WindUI,
        _themeName = themeName,
        _logger = logger,
        _config = config,
        _window = nil,
        _tabs = {},
        _sections = setmetatable({}, { __mode = "k" }),
    }, UIAdapter)
end

function UIAdapter:CreateWindow(opts)
    opts = opts or {}
    local title = tostring(opts.Title or "Sofwan.gg")
    local author = tostring(
        opts.Author or string.format("Place %s • Game %s", tostring(game.PlaceId), tostring(game.GameId))
    )

    local window = self._windUI:CreateWindow({
        Title = title,
        Author = author,
        Icon = opts.Icon or "sparkles",
        Folder = opts.Folder or "SofwanGG",
        Size = opts.Size or UDim2.fromOffset(620, 470),
        Theme = opts.Theme or self._themeName,
        Transparent = opts.Transparent ~= false,
        Acrylic = opts.Acrylic ~= false,
        NewElements = true,
        HideSearchBar = opts.HideSearchBar == true,
        ToggleKey = opts.ToggleKey or Enum.KeyCode.RightControl,
        Topbar = {
            Height = 44,
            ButtonsType = "Mac",
        },
        OpenButton = {
            Title = title,
            CornerRadius = UDim.new(1, 0),
            StrokeThickness = 1.5,
            Enabled = true,
            Draggable = true,
            OnlyMobile = false,
            Scale = 0.55,
            Color = ColorSequence.new(
                Color3.fromHex("#38BDF8"),
                Color3.fromHex("#0A84FF")
            ),
        },
    })

    if window and type(window.Tag) == "function" then
        pcall(function()
            window:Tag({
                Title = "Place: " .. tostring(game.PlaceId),
                Icon = "gamepad-2",
                Color = Color3.fromHex("#0A84FF"),
                Border = true,
            })
        end)
        pcall(function()
            window:Tag({
                Title = "Game: " .. tostring(game.GameId),
                Icon = "layers",
                Color = Color3.fromHex("#1E293B"),
                Border = true,
            })
        end)
    end

    self._window = window
    return window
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
            warn("[Sofwan.gg][" .. tostring(sourceName) .. "] " .. tostring(err))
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
    }
end

function UIAdapter:AddElement(sectionObj, elementDef, ctx)
    assert(sectionObj ~= nil, "UIAdapter:AddElement requires sectionObj")
    assert(type(elementDef) == "table", "UIAdapter:AddElement requires elementDef table")

    ctx = ctx or {}
    local moduleName = tostring(ctx.ModuleName or "Module")
    local elType = tostring(elementDef.Type or "Button")
    local title = tostring(elementDef.Title or elType)
    local desc = elementDef.Desc
    local saveEnabled = elementDef.Save ~= false and self._config ~= nil
    local configKey = saveEnabled and self._config.MakeKey(moduleName, elementDef) or nil
    local sourceLabel = moduleName .. ":" .. title

    if elType == "Toggle" then
        local savedVal = saveEnabled and self._config:Get(configKey, nil) or nil
        local initialBool = if savedVal ~= nil then (savedVal == true) else (elementDef.Default == true)
        local elementMaid = ctx.Maid and ctx.Maid:CreateChildMaid() or nil
        local elementCtx = self:_buildElementCtx(ctx, elementMaid)
        local mounted = false

        local function handleToggle(state)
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
            Callback = handleToggle,
        })

        mounted = true
        if initialBool and elementDef.RunOnLoad ~= false then
            task.defer(function()
                handleToggle(true)
            end)
        end

        return control
    elseif elType == "Slider" then
        local minVal = tonumber(elementDef.Min) or 0
        local maxVal = tonumber(elementDef.Max) or 100
        local stepVal = tonumber(elementDef.Step) or 1
        local savedVal = saveEnabled and tonumber(self._config:Get(configKey, nil)) or nil
        local defaultVal = savedVal or tonumber(elementDef.Default) or minVal
        defaultVal = math.clamp(defaultVal, minVal, maxVal)

        local sliderDesc = desc
        if elementDef.Suffix and tostring(elementDef.Suffix) ~= "" then
            local suffixText = "Unit: " .. tostring(elementDef.Suffix)
            sliderDesc = sliderDesc and (sliderDesc .. " (" .. suffixText .. ")") or suffixText
        end

        local elementCtx = self:_buildElementCtx(ctx, ctx.Maid)
        local mounted = false

        local control = sectionObj:Slider({
            Title = title,
            Desc = sliderDesc,
            Step = stepVal,
            IsTooltip = true,
            Value = {
                Min = minVal,
                Max = maxVal,
                Default = defaultVal,
            },
            Callback = function(value)
                local num = tonumber(value) or defaultVal
                if saveEnabled and mounted then
                    self._config:Set(configKey, num)
                end
                self:_safeInvoke(sourceLabel, elementDef.Callback, num, elementCtx)
            end,
        })

        mounted = true
        if savedVal ~= nil and elementDef.RunOnLoad ~= false then
            task.defer(function()
                self:_safeInvoke(sourceLabel, elementDef.Callback, defaultVal, elementCtx)
            end)
        end

        return control
    elseif elType == "Button" then
        local elementCtx = self:_buildElementCtx(ctx, ctx.Maid)
        return sectionObj:Button({
            Title = title,
            Desc = desc,
            Icon = elementDef.Icon or "play",
            Callback = function()
                self:_safeInvoke(sourceLabel, elementDef.Callback, elementCtx)
            end,
        })
    elseif elType == "Dropdown" then
        local options = cloneArray(elementDef.Options or elementDef.Values or {})
        local isMulti = elementDef.Multi == true
        local savedVal = saveEnabled and self._config:Get(configKey, nil) or nil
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
            Callback = function(selected)
                if saveEnabled and mounted then
                    self._config:Set(configKey, selected)
                end
                self:_safeInvoke(sourceLabel, elementDef.Callback, selected, elementCtx)
            end,
        })

        mounted = true
        if savedVal ~= nil and elementDef.RunOnLoad ~= false then
            task.defer(function()
                self:_safeInvoke(sourceLabel, elementDef.Callback, initialSelection, elementCtx)
            end)
        end

        return control
    elseif elType == "Input" then
        local savedVal = saveEnabled and self._config:Get(configKey, nil) or nil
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
            Callback = function(text)
                if not initialized then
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
        if savedVal ~= nil and elementDef.RunOnLoad ~= false then
            task.defer(function()
                self:_safeInvoke(sourceLabel, elementDef.Callback, initialText, elementCtx)
            end)
        end

        return control
    elseif elType == "Keybind" then
        local savedVal = saveEnabled and self._config:Get(configKey, nil) or nil
        local initialKey = savedVal or elementDef.Default or "F"
        if typeof(initialKey) == "EnumItem" then
            initialKey = initialKey.Name
        end
        local elementCtx = self:_buildElementCtx(ctx, ctx.Maid)

        return sectionObj:Keybind({
            Title = title,
            Desc = desc,
            Value = tostring(initialKey),
            Callback = function(keyName)
                if saveEnabled then
                    self._config:Set(configKey, tostring(keyName))
                end
                self:_safeInvoke(sourceLabel, elementDef.Callback, keyName, elementCtx)
            end,
        })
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
        }
    end

    if self._logger then
        self._logger:Warn(sourceLabel, "Unsupported element type '" .. elType .. "', rendering fallback button.")
    end
    return sectionObj:Button({
        Title = title,
        Desc = desc or ("Unsupported type: " .. elType),
        Callback = function()
            self:_safeInvoke(sourceLabel, elementDef.Callback, self:_buildElementCtx(ctx, ctx.Maid))
        end,
    })
end

function UIAdapter:Notify(title, content, duration)
    local t = tostring(title or "Sofwan.gg")
    local c = tostring(content or "")
    local d = tonumber(duration) or 3

    local ok = false
    if self._windUI and type(self._windUI.Notify) == "function" then
        ok = pcall(function()
            self._windUI:Notify({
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
    if self._window then
        pcall(function()
            self._window:Destroy()
        end)
        self._window = nil
    end

    if self._windUI then
        local guis = {
            self._windUI.ScreenGui,
            self._windUI.NotificationGui,
            self._windUI.DropdownGui,
            self._windUI.TooltipGui,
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
