local ControlMapper = {}
ControlMapper.__index = ControlMapper

-- Smart Control Mapper (Phase 5):
-- Maps verified behaviors into the 9 standardized UI control types:
--   Toggle, Slider, Dropdown, Button, Input, Paragraph (Display),
--   Keybind, ColorPicker, Custom
--
-- Every mapping carries: suggested control, semantic explanation, source refs,
-- related vars/funcs/target properties, confidence score & tier, assumptions,
-- binding descriptor, validation status, and security notice.

local CLASS_TO_GROUP = {
    Humanoid = "Character",
    Player = "Character",
    Model = "Character",
    BasePart = "World",
    Part = "World",
    MeshPart = "World",
    Workspace = "World",
    Camera = "Camera",
    Lighting = "Lighting",
    Sound = "Audio",
    SoundService = "Audio",
    ParticleEmitter = "Visuals",
    Highlight = "Visuals",
    BillboardGui = "Visuals",
    ScreenGui = "Interface",
    Frame = "Interface",
    TextLabel = "Interface",
    TextButton = "Interface",
    TextBox = "Interface",
    UserInputService = "Input",
    ContextActionService = "Input",
    RemoteEvent = "Network",
    RemoteFunction = "Network",
    ProximityPrompt = "Interaction",
    ClickDetector = "Interaction",
    VehicleSeat = "Vehicle",
}

local CATEGORY_TO_GROUP = {
    persistent_boolean_state = "Controls",
    numeric_config = "Tuning",
    string_config = "Configuration",
    finite_option_selection = "Modes",
    one_shot_action = "Actions",
    event_driven = "Input",
    read_only_status = "Status",
    resource_monitoring = "Monitoring",
    multi_param_config = "Advanced",
    custom_state_machine = "State Machine",
    unknown_behavior = "Review Required",
}

local function resolveGroup(behavior)
    if behavior.targetClass and CLASS_TO_GROUP[behavior.targetClass] then
        return CLASS_TO_GROUP[behavior.targetClass]
    end
    if behavior.subtype == "color_config" then
        return "Visuals"
    end
    if behavior.subtype == "keybind_config" then
        return "Input"
    end
    return CATEGORY_TO_GROUP[behavior.category] or "General"
end

local function buildExplanation(behavior, controlType)
    local parts = {}
    for _, ev in ipairs(behavior.evidence or {}) do
        if ev.detail and ev.detail ~= "" then
            table.insert(parts, ev.detail)
        end
    end
    local reason = (#parts > 0) and table.concat(parts, "; ") or ("Detected " .. tostring(behavior.category))
    return string.format("Mapped to %s (%s): %s.", tostring(controlType), tostring(behavior.category), reason)
end

function ControlMapper.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _confidence = deps.Confidence,
    }, ControlMapper)
end

function ControlMapper:SelectControl(behavior)
    local cat = behavior.category
    local sub = behavior.subtype

    if cat == "persistent_boolean_state" then
        return "Toggle", {
            default = behavior.defaultValue == true,
        }
    elseif cat == "numeric_config" then
        if behavior.bounds and type(behavior.bounds.min) == "number" and type(behavior.bounds.max) == "number" and behavior.bounds.max > behavior.bounds.min then
            local lo = behavior.bounds.min
            local hi = behavior.bounds.max
            local def = type(behavior.defaultValue) == "number" and behavior.defaultValue or lo
            if def < lo then lo = def end
            if def > hi then hi = def end
            local step = behavior.bounds.step
            if not step then
                local span = hi - lo
                if span <= 2 then step = 0.05
                elseif span <= 20 then step = 0.5
                elseif span <= 500 then step = 1
                else step = 10 end
            end
            return "Slider", {
                min = lo,
                max = hi,
                step = step,
                default = def,
                boundsSource = behavior.bounds.source,
            }
        else
            -- Numeric config without valid bounds -> Numeric Input (NOT an arbitrary Slider!)
            return "Input", {
                numeric = true,
                default = tostring(behavior.defaultValue or 0),
                placeholder = "Enter number",
            }
        end
    elseif cat == "finite_option_selection" then
        local opts = behavior.options or {}
        return "Dropdown", {
            options = opts,
            default = behavior.defaultValue or opts[1] or "",
            multi = false,
        }
    elseif cat == "string_config" then
        return "Input", {
            numeric = false,
            default = tostring(behavior.defaultValue or ""),
            placeholder = "Enter text",
        }
    elseif cat == "one_shot_action" then
        return "Button", {
            action = true,
        }
    elseif cat == "read_only_status" or cat == "resource_monitoring" then
        return "Paragraph", {
            readOnly = true,
            content = "Monitors " .. tostring(behavior.sourceName or behavior.label or "runtime state"),
        }
    elseif cat == "event_driven" then
        if sub == "keybind_config" then
            return "Keybind", {
                default = tostring(behavior.defaultValue or "F"),
            }
        end
        return "Paragraph", {
            readOnly = true,
            content = "Event listener on " .. tostring(behavior.sourceName or "event"),
        }
    elseif cat == "multi_param_config" then
        if sub == "color_config" then
            return "ColorPicker", {
                default = behavior.defaultValue or { ctor = "Color3.fromRGB", args = { 255, 255, 255 } },
            }
        end
        return "Custom", {
            params = behavior.params or {},
            requiresCustomEditor = true,
        }
    elseif cat == "custom_state_machine" then
        return "Custom", {
            states = behavior.options or {},
            default = behavior.defaultValue,
            requiresCustomEditor = true,
        }
    else
        return "Custom", {
            requiresCustomEditor = true,
            unknown = true,
        }
    end
end

function ControlMapper:BuildBinding(behavior, controlType, cg)
    local fnName = nil
    local stopFnName = nil
    if behavior.sourceFunc and cg and cg.nodes and cg.nodes[behavior.sourceFunc] then
        fnName = cg.nodes[behavior.sourceFunc].name
    end
    if behavior.stopFunc and cg and cg.nodes and cg.nodes[behavior.stopFunc] then
        stopFnName = cg.nodes[behavior.stopFunc].name
    end

    local kind = "state_var"
    if controlType == "Paragraph" then
        kind = "read_only"
    elseif controlType == "Custom" then
        kind = "manual_custom"
    elseif fnName and stopFnName then
        kind = "start_stop_pair"
    elseif fnName and controlType == "Button" then
        kind = "action_call"
    elseif fnName and behavior.subtype == "toggle_fn" then
        kind = "toggle_call"
    elseif fnName then
        kind = "setter_call"
    elseif behavior.sourceField then
        kind = "table_field"
    elseif behavior.targetClass and behavior.targetProperty then
        kind = "property_target"
    end

    return {
        kind = kind,
        varName = behavior.sourceSymbol and behavior.sourceName or nil,
        fieldRef = behavior.sourceField and behavior.sourceName or nil,
        funcName = fnName,
        stopFuncName = stopFnName,
        targetClass = behavior.targetClass,
        targetProperty = behavior.targetProperty,
        readOnly = (controlType == "Paragraph"),
    }
end

function ControlMapper:MapAll(behaviorResult, callgraphResult, opts)
    opts = type(opts) == "table" and opts or {}
    local confEngine = self._confidence
    local mappings = {}
    local controlCounts = {}
    local tierCounts = {
        auto_generate = 0,
        generate_with_review = 0,
        preview_required = 0,
        no_auto_binding = 0,
    }

    for idx, beh in ipairs((behaviorResult and behaviorResult.behaviors) or {}) do
        local controlType, cfg = self:SelectControl(beh)
        local eval = confEngine and confEngine:Evaluate(beh, controlType, opts) or {
            score = 50,
            tier = "preview_required",
            decision = { score = 50, tier = "preview_required", autoGenerate = false, requiresReview = true, previewRequired = true, allowAutoBind = false },
            breakdown = {},
            unresolvedAssumptions = beh.assumptions or {},
            validationStatus = "needs_review",
            securityNotice = "Static confidence measures structural evidence only and does not guarantee script safety.",
        }

        local binding = self:BuildBinding(beh, controlType, callgraphResult)
        local srcRefs = {}
        if beh.loc then
            table.insert(srcRefs, { line = beh.loc.line, col = beh.loc.col })
        end

        local mapping = {
            id = "ctl_" .. tostring(idx) .. "_" .. tostring(beh.id),
            behaviorId = beh.id,
            behaviorCategory = beh.category,
            control = controlType,
            title = beh.label or ("Control " .. tostring(idx)),
            group = resolveGroup(beh),
            explanation = buildExplanation(beh, controlType),
            sourceRefs = srcRefs,
            relatedVars = beh.relatedVars or {},
            relatedFuncs = beh.relatedFuncs or {},
            targetClass = beh.targetClass,
            targetProperty = beh.targetProperty,
            config = cfg,
            binding = binding,
            confidence = eval.score,
            policyTier = eval.tier,
            decision = eval.decision,
            confidenceBreakdown = eval.breakdown,
            evidence = beh.evidence or {},
            unresolvedAssumptions = eval.unresolvedAssumptions or {},
            validationStatus = eval.validationStatus,
            securityNotice = eval.securityNotice,
            order = idx * 10,
            enabled = eval.decision.allowAutoBind == true,
            manualOverride = false,
        }

        table.insert(mappings, mapping)
        controlCounts[controlType] = (controlCounts[controlType] or 0) + 1
        tierCounts[eval.tier] = (tierCounts[eval.tier] or 0) + 1
    end

    return {
        mappings = mappings,
        controlCounts = controlCounts,
        tierCounts = tierCounts,
        totalMapped = #mappings,
    }
end

return ControlMapper
