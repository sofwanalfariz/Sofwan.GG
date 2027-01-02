local SmartUIStudio = {}
SmartUIStudio.__index = SmartUIStudio

-- Smart UI Studio — Interactive Developer Environment (Phase 7):
-- Provides complete session management and WindUI Studio tab rendering for:
--   - Script input & static analysis (never executes untrusted source!)
--   - Analysis summary & detected behavior categories
--   - Function & Variable relationship graph inspection
--   - Suggested controls with confidence indicators & evidence viewer
--   - Full manual override editor (title, type, group, bounds, options, enable)
--   - Manual control creation, control reordering, & duplicate/conflict checks
--   - Non-executing live UI preview
--   - Export to reusable SUPF 2.1 plugin module

local VALID_TYPES = {
    "Toggle", "Slider", "Dropdown", "Button", "Input", "Paragraph", "Keybind", "ColorPicker", "Custom",
}

local function deepCopy(val)
    if type(val) ~= "table" then return val end
    local out = {}
    for k, v in pairs(val) do
        out[k] = deepCopy(v)
    end
    return out
end

function SmartUIStudio.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _engine = deps.IntelligenceEngine,
        _bindingEngine = deps.BindingEngine,
        _layoutEngine = deps.LayoutEngine,
        _preview = deps.Preview,
        _exporter = deps.Exporter,
        _ui = deps.UI,
        _logger = deps.Logger,
    }, SmartUIStudio)
end

function SmartUIStudio:CreateSession(opts)
    opts = type(opts) == "table" and opts or {}
    local engine = self._engine
    local bindEng = self._bindingEngine
    local previewEng = self._preview
    local exporter = self._exporter

    local session = {
        name = tostring(opts.name or "Untitled Script"),
        source = "",
        report = nil,
        mappings = {},
        selectedIndex = 1,
        manualCounter = 0,
        lastExport = nil,
        lastPreview = nil,
    }

    function session:AnalyzeSource(sourceCode, analyzeOpts)
        analyzeOpts = type(analyzeOpts) == "table" and analyzeOpts or {}
        self.source = tostring(sourceCode or "")
        if analyzeOpts.name then
            self.name = tostring(analyzeOpts.name)
        end
        if not engine then
            return nil, "IntelligenceEngine unavailable"
        end
        local rep = engine:Analyze(self.source, {
            name = self.name,
            bypassCache = analyzeOpts.bypassCache,
            isCancelled = analyzeOpts.isCancelled,
            timeoutSeconds = analyzeOpts.timeoutSeconds,
        })
        self.report = rep
        self.mappings = deepCopy(rep.mappings or {})
        self.selectedIndex = (#self.mappings > 0) and 1 or 0
        self.lastPreview = nil
        self.lastExport = nil
        return rep, nil
    end

    function session:GetMappings()
        return self.mappings
    end

    function session:GetSelected()
        if self.selectedIndex >= 1 and self.selectedIndex <= #self.mappings then
            return self.mappings[self.selectedIndex], self.selectedIndex
        end
        return nil, 0
    end

    function session:SelectControl(indexOrId)
        if type(indexOrId) == "number" then
            if indexOrId >= 1 and indexOrId <= #self.mappings then
                self.selectedIndex = indexOrId
                return self.mappings[indexOrId]
            end
        elseif type(indexOrId) == "string" then
            for i, m in ipairs(self.mappings) do
                if m.id == indexOrId or m.title == indexOrId then
                    self.selectedIndex = i
                    return m
                end
            end
        end
        return nil
    end

    function session:UpdateMapping(index, patch)
        local m = self.mappings[index]
        if not m or type(patch) ~= "table" then
            return false, "Invalid mapping index or patch"
        end

        if patch.title ~= nil and tostring(patch.title) ~= "" then
            m.title = tostring(patch.title)
        end
        if patch.desc ~= nil then
            m.desc = tostring(patch.desc)
        end
        if patch.group ~= nil and tostring(patch.group) ~= "" then
            m.group = tostring(patch.group)
        end
        if patch.enabled ~= nil then
            m.enabled = (patch.enabled == true)
        end
        if patch.control ~= nil then
            if bindEng and not bindEng:IsSupportedControl(patch.control) then
                return false, "Unsupported control type: " .. tostring(patch.control)
            end
            m.control = patch.control
            m.config = type(m.config) == "table" and m.config or {}
            if patch.control == "Slider" then
                m.config.min = tonumber(m.config.min) or 0
                m.config.max = tonumber(m.config.max) or 100
                if m.config.max <= m.config.min then m.config.max = m.config.min + 100 end
                m.config.step = tonumber(m.config.step) or 1
                m.config.default = tonumber(m.config.default) or m.config.min
            elseif patch.control == "Dropdown" then
                if type(m.config.options) ~= "table" or #m.config.options == 0 then
                    m.config.options = { "Option A", "Option B" }
                end
                m.config.default = m.config.default or m.config.options[1]
            end
        end
        if patch.min ~= nil or patch.max ~= nil or patch.step ~= nil or patch.default ~= nil then
            m.config = type(m.config) == "table" and m.config or {}
            if patch.min ~= nil then m.config.min = tonumber(patch.min) end
            if patch.max ~= nil then m.config.max = tonumber(patch.max) end
            if patch.step ~= nil then m.config.step = tonumber(patch.step) end
            if patch.default ~= nil then m.config.default = patch.default end
        end
        if type(patch.options) == "table" and #patch.options > 0 then
            m.config = type(m.config) == "table" and m.config or {}
            m.config.options = deepCopy(patch.options)
            m.config.default = m.config.options[1]
        end

        m.manualOverride = true
        m.validationStatus = "valid"
        return true, nil
    end

    function session:AddManualControl(spec)
        if type(spec) ~= "table" then
            return nil, "Control specification required"
        end
        local ctl = tostring(spec.control or "Button")
        if bindEng and not bindEng:IsSupportedControl(ctl) then
            return nil, "Unsupported control type: " .. ctl
        end
        self.manualCounter = self.manualCounter + 1
        local id = spec.id or ("manual_" .. tostring(self.manualCounter))
        local cfg = deepCopy(spec.config or {})
        if ctl == "Slider" then
            cfg.min = tonumber(cfg.min or spec.min) or 0
            cfg.max = tonumber(cfg.max or spec.max) or 100
            cfg.step = tonumber(cfg.step or spec.step) or 1
            cfg.default = tonumber(cfg.default or spec.default) or cfg.min
        elseif ctl == "Dropdown" then
            cfg.options = (type(cfg.options or spec.options) == "table" and #(cfg.options or spec.options) > 0)
                and deepCopy(cfg.options or spec.options) or { "Default" }
            cfg.default = cfg.default or cfg.options[1]
        elseif ctl == "Toggle" then
            cfg.default = (cfg.default == true) or (spec.default == true)
        elseif ctl == "Input" then
            cfg.numeric = (cfg.numeric == true) or (spec.numeric == true)
            cfg.default = tostring(cfg.default or spec.default or "")
        end

        local rec = {
            id = id,
            behaviorId = "manual_" .. tostring(self.manualCounter),
            behaviorCategory = "manual_override",
            control = ctl,
            title = tostring(spec.title or ("Custom " .. ctl)),
            desc = spec.desc,
            group = tostring(spec.group or "Custom"),
            explanation = "Manually created control in Smart UI Studio.",
            sourceRefs = {},
            relatedVars = {},
            relatedFuncs = {},
            targetClass = spec.targetClass,
            targetProperty = spec.targetProperty,
            config = cfg,
            binding = {
                kind = (spec.targetClass and spec.targetProperty) and "property_target" or "manual_custom",
                targetClass = spec.targetClass,
                targetProperty = spec.targetProperty,
                funcName = spec.funcName,
                varName = spec.varName,
                readOnly = (ctl == "Paragraph"),
            },
            confidence = 100,
            policyTier = "auto_generate",
            evidence = { { kind = "manual_definition", detail = "Defined explicitly by developer in Studio", weight = 100 } },
            unresolvedAssumptions = {},
            validationStatus = "valid",
            securityNotice = "Manual control bindings require user approval before executing external source.",
            order = (#self.mappings + 1) * 10,
            enabled = true,
            manualOverride = true,
        }
        table.insert(self.mappings, rec)
        self.selectedIndex = #self.mappings
        return rec, nil
    end

    function session:RemoveControl(index)
        if index < 1 or index > #self.mappings then
            return false
        end
        table.remove(self.mappings, index)
        if self.selectedIndex > #self.mappings then
            self.selectedIndex = #self.mappings
        end
        return true
    end

    function session:MoveControl(index, direction)
        local targetIdx = (direction == "up") and (index - 1) or (index + 1)
        if index < 1 or index > #self.mappings or targetIdx < 1 or targetIdx > #self.mappings then
            return false
        end
        local tmp = self.mappings[index]
        self.mappings[index] = self.mappings[targetIdx]
        self.mappings[targetIdx] = tmp
        for i, m in ipairs(self.mappings) do
            m.order = i * 10
        end
        self.selectedIndex = targetIdx
        return true
    end

    function session:GetConflicts()
        if not bindEng then return {} end
        return bindEng:DetectConflicts(self.mappings)
    end

    function session:BuildPreview(previewOpts)
        if not previewEng then
            return nil, "PreviewEngine unavailable"
        end
        local model = previewEng:BuildModel(self.report, self.mappings, previewOpts)
        self.lastPreview = model
        return model, nil
    end

    function session:ExportPlugin(exportOpts)
        if not exporter then
            return nil, "PluginExporter unavailable"
        end
        exportOpts = type(exportOpts) == "table" and exportOpts or {}
        if not exportOpts.name then exportOpts.name = self.name end
        local res = exporter:Export(self.report, self.mappings, exportOpts)
        self.lastExport = res
        return res, nil
    end

    function session:GetSummaryText()
        if not self.report then
            return "No script analyzed yet. Paste or select a script to begin."
        end
        local s = self.report.summary or {}
        local conflicts = self:GetConflicts()
        local cats = {}
        for k, v in pairs(self.report.behaviorCategories or {}) do
            table.insert(cats, tostring(k) .. "=" .. tostring(v))
        end
        table.sort(cats)
        local lines = {
            string.format("Script: %s | Status: %s | Time: %sms", self.name, self.report.ok and "OK" or (self.report.partial and "Partial" or "Error"), tostring(self.report.elapsedMs or 0)),
            string.format("Behaviors: %d | Controls: %d | Conflicts: %d | Deprecated APIs: %d", s.totalBehaviors or 0, #self.mappings, #conflicts, s.deprecatedApiCount or 0),
            string.format("Tiers: Auto=%d, Review=%d, Preview=%d, Blocked=%d", s.autoGenerateCount or 0, s.reviewCount or 0, s.previewCount or 0, s.blockedCount or 0),
            "Categories: " .. (#cats > 0 and table.concat(cats, ", ") or "None"),
            "Security: " .. ((self.report.security and self.report.security.hasDynamicExecution) and "Dynamic exec flagged! " or "") .. "Static only (source not executed).",
        }
        return table.concat(lines, "\n")
    end

    function session:GetFunctionGraphText()
        local fg = self.report and self.report.graphs and self.report.graphs.functionGraph
        if not fg or (#fg.nodes == 0 and #fg.edges == 0) then
            return "No function relationships detected."
        end
        local lines = { string.format("Functions (%d), Call Edges (%d):", #fg.nodes, #fg.edges) }
        for _, n in ipairs(fg.nodes) do
            table.insert(lines, string.format("  fn %s(%d args)%s @L%d", n.name, n.paramCount or 0, n.isRecursive and " [recursive]" or "", n.line or 0))
        end
        for _, e in ipairs(fg.edges) do
            table.insert(lines, string.format("  %s -> %s (%s)", e.from, e.to, e.kind))
        end
        return table.concat(lines, "\n")
    end

    function session:GetVariableGraphText()
        local vg = self.report and self.report.graphs and self.report.graphs.variableGraph
        local chains = self.report and self.report.graphs and self.report.graphs.resolvedChains or {}
        if not vg or (#vg.nodes == 0 and #chains == 0) then
            return "No variable data-flow relationships detected."
        end
        local lines = { string.format("Variables (%d), Flow Edges (%d), Resolved Chains (%d):", #vg.nodes, #vg.edges, #chains) }
        for _, ch in ipairs(chains) do
            table.insert(lines, "  [Chain] " .. tostring(ch.trace))
        end
        local shown = 0
        for _, e in ipairs(vg.edges) do
            if shown < 15 then
                table.insert(lines, string.format("  %s -[%s]-> %s", tostring(e.from), tostring(e.kind), tostring(e.to)))
                shown = shown + 1
            end
        end
        return table.concat(lines, "\n")
    end

    function session:GetEvidenceText(index)
        local m = self.mappings[index or self.selectedIndex]
        if not m then
            return "Select a control to inspect its confidence & semantic evidence."
        end
        local lines = {
            string.format("%s [%s] — Confidence: %d%% (%s)", m.title, m.control, tonumber(m.confidence) or 0, tostring(m.policyTier)),
            m.explanation or "",
        }
        if m.targetClass and m.targetProperty then
            table.insert(lines, "Target API: " .. m.targetClass .. "." .. m.targetProperty)
        end
        if #(m.evidence or {}) > 0 then
            table.insert(lines, "Evidence:")
            for _, ev in ipairs(m.evidence) do
                table.insert(lines, "  + " .. tostring(ev.detail) .. " (+" .. tostring(ev.weight or 0) .. ")")
            end
        end
        if #(m.unresolvedAssumptions or {}) > 0 then
            table.insert(lines, "Assumptions:")
            for _, a in ipairs(m.unresolvedAssumptions) do
                table.insert(lines, "  ! " .. tostring(a))
            end
        end
        table.insert(lines, "Note: " .. tostring(m.securityNotice or "Static analysis does not guarantee safety."))
        return table.concat(lines, "\n")
    end

    return session
end

function SmartUIStudio:MountTab(ui, ctx, opts)
    opts = type(opts) == "table" and opts or {}
    local targetUI = ui or self._ui
    if not targetUI then
        return nil
    end

    local tab = targetUI:GetOrCreateTab(opts.TabName or "UI Studio", "wand-sparkles")
    local session = self:CreateSession({ name = "Studio Script" })
    local studioCtx = {
        State = ctx and ctx.State,
        Maid = ctx and ctx.Maid,
        Logger = ctx and ctx.Logger or self._logger,
        Config = ctx and ctx.Config,
        UI = targetUI,
        ModuleName = "UIStudio",
        Notify = ctx and ctx.Notify or function(t, c, d) targetUI:Notify(t, c, d) end,
    }

    -- Section 1: Script Input & Static Analysis
    local inputSec = targetUI:GetOrCreateSection(tab, "1. Script Analysis")
    local pendingSource = ""
    local summaryPara, fnGraphPara, varGraphPara, evidencePara, exportPara

    targetUI:AddElement(inputSec, {
        Type = "Input",
        Id = "studio_script_name",
        Title = "Plugin Name",
        Default = "Custom Plugin",
        Save = false,
        Callback = function(v)
            if type(v) == "string" and v ~= "" then session.name = v end
        end,
    }, studioCtx)

    targetUI:AddElement(inputSec, {
        Type = "Input",
        Id = "studio_script_source",
        Title = "Lua / Luau Source",
        Placeholder = "Paste script source (analyzed statically, never executed)",
        MultiLine = true,
        Save = false,
        Callback = function(v)
            pendingSource = tostring(v or "")
        end,
    }, studioCtx)

    local function refreshDisplays()
        if summaryPara and summaryPara.SetDesc then summaryPara:SetDesc(session:GetSummaryText()) end
        if fnGraphPara and fnGraphPara.SetDesc then fnGraphPara:SetDesc(session:GetFunctionGraphText()) end
        if varGraphPara and varGraphPara.SetDesc then varGraphPara:SetDesc(session:GetVariableGraphText()) end
        if evidencePara and evidencePara.SetDesc then evidencePara:SetDesc(session:GetEvidenceText()) end
    end

    targetUI:AddElement(inputSec, {
        Type = "Button",
        Id = "studio_run_analyze",
        Title = "Analyze Script (Static Only)",
        Desc = "Parse AST, trace logic, and suggest UI",
        Save = false,
        Callback = function()
            if pendingSource == "" then
                studioCtx.Notify("UI Studio", "Paste Lua/Luau source first.", 3)
                return
            end
            session:AnalyzeSource(pendingSource, { name = session.name, bypassCache = true })
            refreshDisplays()
            studioCtx.Notify("UI Studio", "Detected " .. tostring(#session.mappings) .. " control(s).", 3)
        end,
    }, studioCtx)

    summaryPara = targetUI:AddElement(inputSec, {
        Type = "Paragraph",
        Id = "studio_summary",
        Title = "Analysis Summary",
        Content = session:GetSummaryText(),
        Save = false,
    }, studioCtx)

    -- Section 2: Relationship Graphs & Evidence
    local graphSec = targetUI:GetOrCreateSection(tab, "2. Relationship Graphs & Evidence")
    fnGraphPara = targetUI:AddElement(graphSec, {
        Type = "Paragraph",
        Id = "studio_fn_graph",
        Title = "Function Relationship Graph",
        Content = "Run analysis to view call graph.",
        Save = false,
    }, studioCtx)

    varGraphPara = targetUI:AddElement(graphSec, {
        Type = "Paragraph",
        Id = "studio_var_graph",
        Title = "Variable Data-Flow Graph",
        Content = "Run analysis to view data-flow chains.",
        Save = false,
    }, studioCtx)

    evidencePara = targetUI:AddElement(graphSec, {
        Type = "Paragraph",
        Id = "studio_evidence",
        Title = "Selected Control Evidence",
        Content = "Select a control to inspect confidence & evidence.",
        Save = false,
    }, studioCtx)

    -- Section 3: Mapping Editor & Manual Controls
    local editSec = targetUI:GetOrCreateSection(tab, "3. Mapping Editor")
    local editTitle, editMin, editMax = "", "", ""
    local editType = "Slider"

    targetUI:AddElement(editSec, {
        Type = "Input",
        Id = "studio_sel_idx",
        Title = "Select Control #",
        Numeric = true,
        Default = "1",
        Save = false,
        Callback = function(v)
            local idx = tonumber(v)
            if idx and session:SelectControl(idx) then
                refreshDisplays()
            end
        end,
    }, studioCtx)

    targetUI:AddElement(editSec, {
        Type = "Input",
        Id = "studio_edit_title",
        Title = "Override Title",
        Placeholder = "New control title",
        Save = false,
        Callback = function(v) editTitle = tostring(v or "") end,
    }, studioCtx)

    targetUI:AddElement(editSec, {
        Type = "Dropdown",
        Id = "studio_edit_type",
        Title = "Control Type",
        Options = VALID_TYPES,
        Default = "Slider",
        Save = false,
        Callback = function(v) editType = tostring(v or "Slider") end,
    }, studioCtx)

    targetUI:AddElement(editSec, {
        Type = "Input",
        Id = "studio_edit_min",
        Title = "Slider Min",
        Numeric = true,
        Placeholder = "0",
        Save = false,
        Callback = function(v) editMin = tostring(v or "") end,
    }, studioCtx)

    targetUI:AddElement(editSec, {
        Type = "Input",
        Id = "studio_edit_max",
        Title = "Slider Max",
        Numeric = true,
        Placeholder = "100",
        Save = false,
        Callback = function(v) editMax = tostring(v or "") end,
    }, studioCtx)

    targetUI:AddElement(editSec, {
        Type = "Button",
        Id = "studio_apply_edit",
        Title = "Apply Override to Selected",
        Save = false,
        Callback = function()
            local _, idx = session:GetSelected()
            if idx <= 0 then
                studioCtx.Notify("UI Studio", "No control selected.", 3)
                return
            end
            local patch = { control = editType, enabled = true }
            if editTitle ~= "" then patch.title = editTitle end
            if tonumber(editMin) then patch.min = tonumber(editMin) end
            if tonumber(editMax) then patch.max = tonumber(editMax) end
            local ok, err = session:UpdateMapping(idx, patch)
            refreshDisplays()
            studioCtx.Notify("UI Studio", ok and "Override applied." or tostring(err), 3)
        end,
    }, studioCtx)

    targetUI:AddElement(editSec, {
        Type = "Button",
        Id = "studio_add_manual",
        Title = "Add Manual Control",
        Save = false,
        Callback = function()
            local rec = session:AddManualControl({
                title = (editTitle ~= "" and editTitle) or ("Manual " .. editType),
                control = editType,
                min = tonumber(editMin),
                max = tonumber(editMax),
            })
            refreshDisplays()
            if rec then
                studioCtx.Notify("UI Studio", "Added manual control #" .. tostring(#session.mappings), 3)
            end
        end,
    }, studioCtx)

    targetUI:AddElement(editSec, {
        Type = "Button",
        Id = "studio_move_up",
        Title = "Move Selected Up",
        Save = false,
        Callback = function()
            local _, idx = session:GetSelected()
            if session:MoveControl(idx, "up") then
                refreshDisplays()
            end
        end,
    }, studioCtx)

    -- Section 4: Non-Executing Preview & SUPF Export
    local outSec = targetUI:GetOrCreateSection(tab, "4. Preview & Export")
    targetUI:AddElement(outSec, {
        Type = "Button",
        Id = "studio_build_preview",
        Title = "Build Live Preview (Non-Executing)",
        Save = false,
        Callback = function()
            local model = session:BuildPreview()
            if model then
                if exportPara and exportPara.SetDesc then
                    exportPara:SetDesc(model:FormatSummaryText())
                end
                if self._preview then
                    self._preview:RenderToUI(targetUI, tab, model, studioCtx)
                end
                studioCtx.Notify("UI Studio", "Preview built (" .. tostring(model.totalControls) .. " controls).", 3)
            end
        end,
    }, studioCtx)

    targetUI:AddElement(outSec, {
        Type = "Button",
        Id = "studio_export_supf",
        Title = "Export Reusable Plugin",
        Save = false,
        Callback = function()
            local res = session:ExportPlugin({ name = session.name })
            if res and res.ok then
                local copied = false
                if type(setclipboard) == "function" then
                    copied = pcall(setclipboard, res.source)
                end
                if exportPara and exportPara.SetDesc then
                    exportPara:SetDesc("Exported " .. tostring(res.exportedControls) .. " control(s) -> " .. res.suggestedFilename .. (copied and " (copied to clipboard)" or ""))
                end
                studioCtx.Notify("UI Studio", "Exported " .. res.suggestedFilename .. (copied and " (copied)." or "."), 3)
            end
        end,
    }, studioCtx)

    exportPara = targetUI:AddElement(outSec, {
        Type = "Paragraph",
        Id = "studio_export_status",
        Title = "Preview / Export Output",
        Content = "Build preview or export to generate reusable module.",
        Save = false,
    }, studioCtx)

    return {
        tab = tab,
        session = session,
    }
end

return SmartUIStudio
