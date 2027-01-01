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
    -- Pinned to WindUI 1.6.66 commit 7b1d561cf658da1f2f49e700cf52963e7bdcb23a
    { 104, 116, 116, 112, 115, 58, 47, 47, 114, 97, 119, 46, 103, 105, 116, 104, 117, 98, 117, 115, 101, 114, 99, 111, 110, 116, 101, 110, 116, 46, 99, 111, 109, 47, 70, 111, 111, 116, 97, 103, 101, 115, 117, 115, 47, 87, 105, 110, 100, 85, 73, 47, 55, 98, 49, 100, 53, 54, 49, 99, 102, 54, 53, 56, 100, 97, 49, 102, 50, 102, 52, 57, 101, 55, 48, 48, 99, 102, 53, 50, 57, 54, 51, 101, 55, 98, 100, 99, 98, 50, 51, 97, 47, 100, 105, 115, 116, 47, 109, 97, 105, 110, 46, 108, 117, 97 },
    -- Fallback pinned to WindUI 1.6.66 release tag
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

    -- Ensure engine singleton guard never rejects a clean window creation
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
