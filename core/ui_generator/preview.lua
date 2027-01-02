local PreviewEngine = {}
PreviewEngine.__index = PreviewEngine

-- Non-Executing Live UI Preview Engine (Phase 7):
-- Builds an interactive preview model and renders safe simulated controls
-- through UIAdapter WITHOUT EVER compiling or executing untrusted source code.

local TIER_BADGES = {
    auto_generate = "Auto",
    generate_with_review = "Review",
    preview_required = "Preview",
    no_auto_binding = "Blocked",
}

function PreviewEngine.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _layoutEngine = deps.LayoutEngine,
        _bindingEngine = deps.BindingEngine,
    }, PreviewEngine)
end

function PreviewEngine:BuildModel(report, mappings, opts)
    opts = type(opts) == "table" and opts or {}
    local list = mappings or (report and report.mappings) or {}
    local layout = self._layoutEngine
        and self._layoutEngine:BuildLayout(list, {
            includeDisabled = opts.includeDisabled == true,
            includeBlocked = opts.includeBlocked == true,
        })
        or { sections = {}, totalControls = 0, duplicatesRemoved = {}, skipped = {} }

    local conflicts = self._bindingEngine and self._bindingEngine:DetectConflicts(list) or {}

    local state = {}
    local indexById = {}
    local previewSections = {}

    for _, sec in ipairs(layout.sections or {}) do
        local pItems = {}
        for _, item in ipairs(sec.items or {}) do
            local m = item.mapping
            local badge = TIER_BADGES[m.policyTier or "preview_required"] or "Preview"
            local cfg = type(m.config) == "table" and m.config or {}
            local initVal = cfg.default
            if initVal == nil then
                if m.control == "Toggle" then initVal = false
                elseif m.control == "Slider" then initVal = cfg.min or 0
                elseif m.control == "Dropdown" then initVal = (cfg.options and cfg.options[1]) or ""
                elseif m.control == "Input" then initVal = ""
                elseif m.control == "Keybind" then initVal = "F"
                end
            end
            state[item.id] = initVal

            local card = {
                id = item.id,
                title = item.title,
                control = m.control,
                group = sec.name,
                desc = item.desc,
                confidence = m.confidence or 0,
                badge = string.format("%d%% %s", tonumber(m.confidence) or 0, badge),
                policyTier = m.policyTier,
                config = cfg,
                binding = m.binding,
                manualOverride = m.manualOverride == true,
                simulatedOnly = true,
            }
            table.insert(pItems, card)
            indexById[item.id] = card
        end
        table.insert(previewSections, {
            name = sec.name,
            items = pItems,
        })
    end

    local model = {
        scriptName = (report and report.summary and report.summary.name) or opts.name or "Preview",
        executedSource = false, -- Hard invariant: Preview NEVER executes untrusted source!
        sections = previewSections,
        totalControls = layout.totalControls or 0,
        duplicatesRemoved = layout.duplicatesRemoved or {},
        skipped = layout.skipped or {},
        conflicts = conflicts,
        _state = state,
        _indexById = indexById,
        _log = {},
    }

    function model:SimulateInteraction(controlId, newValue)
        local card = self._indexById[controlId]
        if not card then
            return false, "Unknown preview control: " .. tostring(controlId)
        end
        if card.control == "Paragraph" or card.control == "Custom" then
            local msg = string.format("[Preview] %s is read-only/custom (no mutation)", card.title)
            table.insert(self._log, msg)
            return true, msg
        end
        self._state[controlId] = newValue
        local targetDesc = ""
        if card.binding then
            if card.binding.targetClass and card.binding.targetProperty then
                targetDesc = " -> " .. card.binding.targetClass .. "." .. card.binding.targetProperty
            elseif card.binding.funcName then
                targetDesc = " -> " .. card.binding.funcName .. "()"
            elseif card.binding.varName or card.binding.fieldRef then
                targetDesc = " -> " .. tostring(card.binding.fieldRef or card.binding.varName)
            end
        end
        local msg = string.format("[Preview] %s = %s%s (simulated, source not executed)", card.title, tostring(newValue), targetDesc)
        table.insert(self._log, msg)
        return true, msg
    end

    function model:GetState(controlId)
        return self._state[controlId]
    end

    function model:GetLog()
        return self._log
    end

    function model:FormatSummaryText()
        local lines = {
            string.format("Live Preview (Non-Executing) — %d control(s), %d section(s), %d conflict(s)", self.totalControls, #self.sections, #self.conflicts),
        }
        for _, sec in ipairs(self.sections) do
            table.insert(lines, "[" .. sec.name .. "]")
            for _, item in ipairs(sec.items) do
                table.insert(lines, string.format("  - [%s] %s (%s)", item.control, item.title, item.badge))
            end
        end
        return table.concat(lines, "\n")
    end

    return model
end

function PreviewEngine:RenderToUI(ui, tabObj, model, ctx, onSimulate)
    if not ui or not tabObj or not model then
        return { ok = false, mountedCount = 0 }
    end

    local mounted = 0
    local readout = nil
    local statusSec = ui:GetOrCreateSection(tabObj, "Preview Status")
    readout = ui:AddElement(statusSec, {
        Type = "Paragraph",
        Id = "studio_preview_readout",
        Title = "Simulated Preview Output",
        Content = "Preview controls do not execute script source. Interact below to verify layout.",
        Save = false,
        AllowDuplicate = true,
    }, ctx)

    local function pushSim(cardId, val)
        local _, msg = model:SimulateInteraction(cardId, val)
        if readout and type(readout.SetDesc) == "function" then
            readout:SetDesc(msg)
        end
        if type(onSimulate) == "function" then
            pcall(onSimulate, cardId, val, msg)
        end
    end

    for _, sec in ipairs(model.sections or {}) do
        local secObj = ui:GetOrCreateSection(tabObj, "Preview: " .. sec.name)
        for _, card in ipairs(sec.items or {}) do
            local elemDef = {
                Id = "preview_" .. tostring(card.id),
                Title = card.title,
                Desc = card.badge .. (card.desc and (" | " .. card.desc) or ""),
                Save = false,
                RunOnLoad = false,
                AllowDuplicate = true,
            }
            if card.control == "Toggle" then
                elemDef.Type = "Toggle"
                elemDef.Default = card.config.default == true
                elemDef.Callback = function(v) pushSim(card.id, v == true) end
            elseif card.control == "Slider" then
                elemDef.Type = "Slider"
                elemDef.Min = tonumber(card.config.min) or 0
                elemDef.Max = tonumber(card.config.max) or 100
                elemDef.Step = tonumber(card.config.step) or 1
                elemDef.Default = tonumber(card.config.default) or elemDef.Min
                elemDef.Callback = function(v) pushSim(card.id, v) end
            elseif card.control == "Dropdown" then
                elemDef.Type = "Dropdown"
                elemDef.Options = card.config.options or { "Option 1" }
                elemDef.Default = card.config.default or elemDef.Options[1]
                elemDef.Callback = function(v) pushSim(card.id, v) end
            elseif card.control == "Input" then
                elemDef.Type = "Input"
                elemDef.Numeric = card.config.numeric == true
                elemDef.Default = tostring(card.config.default or "")
                elemDef.Callback = function(v) pushSim(card.id, v) end
            elseif card.control == "Keybind" then
                elemDef.Type = "Keybind"
                elemDef.Default = tostring(card.config.default or "F")
                elemDef.Callback = function(v) pushSim(card.id, v) end
            elseif card.control == "ColorPicker" then
                elemDef.Type = "ColorPicker"
                elemDef.Callback = function(v) pushSim(card.id, tostring(v)) end
            elseif card.control == "Button" then
                elemDef.Type = "Button"
                elemDef.Callback = function() pushSim(card.id, "clicked") end
            else
                elemDef.Type = "Paragraph"
                elemDef.Content = tostring(card.config.content or card.desc or "Read-only / Custom control")
            end

            ui:AddElement(secObj, elemDef, ctx)
            mounted = mounted + 1
        end
    end

    return {
        ok = true,
        mountedCount = mounted,
        executedSource = false,
    }
end

return PreviewEngine
