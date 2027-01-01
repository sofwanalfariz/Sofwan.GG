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

    -- Safe setter closure for detected top-level locals
    table.insert(lines, "    __set = function(__k, __v)")
    for _, vname in ipairs(localsList) do
        if isSafeIdentifier(vname) then
            table.insert(lines, string.format('        if __k == "%s" then %s = __v; return true end', vname, vname))
        end
    end
    table.insert(lines, "        return false")
    table.insert(lines, "    end,")

    -- Safe getter closure for detected top-level locals
    table.insert(lines, "    __get = function(__k)")
    for _, vname in ipairs(localsList) do
        if isSafeIdentifier(vname) then
            table.insert(lines, string.format('        if __k == "%s" then return %s end', vname, vname))
        end
    end
    table.insert(lines, "        return nil")
    table.insert(lines, "    end,")

    -- Expose detected config tables
    table.insert(lines, "    __tables = {")
    for _, tname in ipairs(tablesList) do
        if isSafeIdentifier(tname) then
            table.insert(lines, string.format('        ["%s"] = %s,', tname, tname))
        end
    end
    table.insert(lines, "    },")

    -- Expose detected functions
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
        -- Fallback to raw unbridged compilation if bridge syntax was incompatible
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

    -- 1) Update bound variable if present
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

    -- 2) Call bound function if present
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

    -- 3) Direct Roblox property fallback (for direct assignments like `Humanoid.JumpPower = 100`)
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
                Default = false, -- Always start OFF for safety; never auto-execute on mount!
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
