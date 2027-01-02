local BehaviorDetector = {}
BehaviorDetector.__index = BehaviorDetector

-- Universal Behavior Detector (Phase 4):
-- Fuses AST, Scope, DataFlow, ControlFlow, CallGraph, SideEffects, and RobloxKB
-- into 11 domain-independent behavior categories backed by concrete program evidence:
--   1. persistent_boolean_state
--   2. numeric_config
--   3. string_config
--   4. finite_option_selection
--   5. one_shot_action
--   6. event_driven
--   7. read_only_status
--   8. resource_monitoring
--   9. multi_param_config
--  10. custom_state_machine
--  11. unknown_behavior

-- Authoritative domain range hints for well-known Roblox numeric properties
-- (used only as soft bounds when explicit math.clamp is absent; always marked as an assumption)
local ROBLOX_PROP_BOUNDS = {
    ["Humanoid.WalkSpeed"] = { min = 0, max = 300, step = 1, default = 16 },
    ["Humanoid.JumpPower"] = { min = 0, max = 300, step = 1, default = 50 },
    ["Humanoid.JumpHeight"] = { min = 0, max = 100, step = 0.5, default = 7.2 },
    ["Humanoid.HipHeight"] = { min = -5, max = 20, step = 0.5, default = 2 },
    ["Humanoid.MaxSlopeAngle"] = { min = 0, max = 89, step = 1, default = 89 },
    ["Camera.FieldOfView"] = { min = 1, max = 120, step = 1, default = 70 },
    ["Workspace.Gravity"] = { min = 0, max = 500, step = 1, default = 196.2 },
    ["Lighting.Brightness"] = { min = 0, max = 10, step = 0.1, default = 2 },
    ["Lighting.ClockTime"] = { min = 0, max = 24, step = 0.25, default = 14 },
    ["Lighting.ExposureCompensation"] = { min = -3, max = 3, step = 0.1, default = 0 },
    ["Lighting.FogEnd"] = { min = 0, max = 100000, step = 100, default = 100000 },
    ["Lighting.FogStart"] = { min = 0, max = 100000, step = 50, default = 0 },
    ["BasePart.Transparency"] = { min = 0, max = 1, step = 0.05, default = 0 },
    ["BasePart.Reflectance"] = { min = 0, max = 1, step = 0.05, default = 0 },
    ["Sound.Volume"] = { min = 0, max = 10, step = 0.1, default = 0.5 },
    ["Sound.PlaybackSpeed"] = { min = 0, max = 5, step = 0.1, default = 1 },
    ["ParticleEmitter.Rate"] = { min = 0, max = 500, step = 5, default = 20 },
    ["ProximityPrompt.HoldDuration"] = { min = 0, max = 10, step = 0.1, default = 0 },
    ["ProximityPrompt.MaxActivationDistance"] = { min = 1, max = 200, step = 1, default = 10 },
}

local MONITOR_EVENTS = {
    Heartbeat = true,
    RenderStepped = true,
    Stepped = true,
    Changed = true,
    HealthChanged = true,
}

local MONITOR_PROPS = {
    Health = true,
    MaxHealth = true,
    MoveDirection = true,
    AssemblyLinearVelocity = true,
    Velocity = true,
    Position = true,
    Magnitude = true,
    Ping = true,
    FPS = true,
}

local function humanize(raw)
    if type(raw) ~= "string" or raw == "" then
        return "Behavior"
    end
    local s = raw:gsub("^.+%.", "")
    s = s:gsub("([a-z0-9])([A-Z])", "%1 %2")
    s = s:gsub("_+", " ")
    s = s:gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
    if #s == 0 then return raw end
    return (s:gsub("(%a)([%w']*)", function(a, b) return string.upper(a) .. b end))
end

local function isOpaqueIdentifier(name)
    if type(name) ~= "string" then return true end
    local clean = name:gsub("^.+%.", "")
    if #clean <= 2 then return true end
    if clean:match("^[a-zA-Z]%d+$") then return true end
    if clean:match("^_[%w]*%d+$") then return true end
    return false
end

local function slugId(prefix, raw)
    local s = tostring(raw or "item"):lower():gsub("[^a-z0-9]+", "_"):gsub("^_+", ""):gsub("_+$", "")
    if s == "" then s = "item" end
    return tostring(prefix) .. "_" .. s
end

local function collectFnFlags(se, fnId)
    local out = {}
    local fx = se and se.byFunction and se.byFunction[fnId]
    if fx and fx.flags then
        for k, v in pairs(fx.flags) do
            if v then table.insert(out, k) end
        end
        table.sort(out)
    end
    return out
end

function BehaviorDetector.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _robloxKB = deps.RobloxKB,
    }, BehaviorDetector)
end

function BehaviorDetector:Detect(bundle, opts)
    opts = type(opts) == "table" and opts or {}
    local ast = bundle.ast
    local sc = bundle.scope
    local df = bundle.dataflow
    local cf = bundle.controlflow
    local cg = bundle.callgraph
    local se = bundle.sideeffects
    local kb = opts.RobloxKB or self._robloxKB

    local behaviors = {}
    local deprecatedApis = {}
    local claimedSyms = {} -- [symId] = behaviorId
    local claimedFields = {} -- [fieldKey] = behaviorId
    local claimedFns = {} -- [fnId] = behaviorId
    local claimedPropSinks = {} -- ["Class.Prop"] = behaviorId
    local usedIds = {}

    local function uniqueId(prefix, base)
        local cand = slugId(prefix, base)
        if not usedIds[cand] then
            usedIds[cand] = true
            return cand
        end
        local n = 2
        while usedIds[cand .. "_" .. tostring(n)] do
            n = n + 1
        end
        cand = cand .. "_" .. tostring(n)
        usedIds[cand] = true
        return cand
    end

    local function addBehavior(rec)
        rec.id = rec.id or uniqueId(rec.category or "beh", rec.label or "item")
        rec.evidence = rec.evidence or {}
        rec.assumptions = rec.assumptions or {}
        rec.relatedVars = rec.relatedVars or {}
        rec.relatedFuncs = rec.relatedFuncs or {}
        rec.sideEffects = rec.sideEffects or {}
        table.insert(behaviors, rec)
        return rec
    end

    local function lookupRobloxProp(cls, prop)
        if kb and cls and prop then
            return kb:GetProperty(cls, prop)
        end
        return nil
    end

    local function getBoundsFor(symOrFieldKey, cls, prop, defaultVal)
        local clamp = df.clampConstraints and df.clampConstraints[symOrFieldKey]
        if clamp then
            return { min = clamp.min, max = clamp.max, step = nil, source = "math.clamp" }, false
        end
        if cls and prop then
            local key = cls .. "." .. prop
            local known = ROBLOX_PROP_BOUNDS[key]
            if known then
                local lo = known.min
                local hi = known.max
                if type(defaultVal) == "number" then
                    if defaultVal > hi then hi = math.ceil(defaultVal * 2) end
                    if defaultVal < lo then lo = math.floor(defaultVal) end
                end
                return { min = lo, max = hi, step = known.step, source = "roblox_domain" }, true
            end
        end
        return nil, true
    end

    -- Helper: collect string literal values assigned to a symbol/field across the AST (for state machines!)
    local stringWritesByKey = {}
    local function recordStringWrite(key, lit)
        if key == nil or type(lit) ~= "string" then return end
        stringWritesByKey[key] = stringWritesByKey[key] or { values = {}, seen = {} }
        if not stringWritesByKey[key].seen[lit] then
            stringWritesByKey[key].seen[lit] = true
            table.insert(stringWritesByKey[key].values, lit)
        end
    end

    local function scanAstExtras(node, curFnId)
        if type(node) ~= "table" then return end
        local t = node.type
        if t == "LocalDecl" then
            for idx, nrec in ipairs(node.names or {}) do
                local v = node.values and node.values[idx]
                if nrec._symbolId and v and v.type == "String" then
                    recordStringWrite(nrec._symbolId, v.value)
                end
                if v then scanAstExtras(v, curFnId) end
            end
        elseif t == "Assign" then
            for idx, tgt in ipairs(node.targets or {}) do
                local v = node.values and node.values[idx]
                if v and v.type == "String" then
                    if tgt.type == "Identifier" then
                        local sid = sc.nodeToSymbol[tgt.id]
                        if sid then recordStringWrite(sid, v.value) end
                    elseif tgt.type == "MemberExpr" and tgt.object and tgt.object.type == "Identifier" then
                        local osid = sc.nodeToSymbol[tgt.object.id]
                        if osid then recordStringWrite(tostring(osid) .. "." .. tostring(tgt.property), v.value) end
                    end
                end
                if v then scanAstExtras(v, curFnId) end
            end
        elseif t == "CallExpr" then
            -- Check deprecated Instance.new("BodyVelocity") etc.
            if kb and node.callee and node.callee.type == "MemberExpr"
                and node.callee.object and node.callee.object.name == "Instance"
                and node.callee.property == "new"
                and node.args and node.args[1] and node.args[1].type == "String"
            then
                local clsName = node.args[1].value
                local cinfo = kb:GetClass(clsName)
                if cinfo and cinfo.deprecated then
                    table.insert(deprecatedApis, {
                        kind = "class",
                        target = clsName,
                        loc = node.loc,
                        message = "Roblox class '" .. clsName .. "' is deprecated.",
                    })
                end
            end
            for _, a in ipairs(node.args or {}) do scanAstExtras(a, curFnId) end
        elseif t == "MethodCallExpr" then
            if kb and node.object and node.object.type == "Identifier" then
                local osid = sc.nodeToSymbol[node.object.id]
                local cls = osid and df.symbolInfo[osid] and df.symbolInfo[osid].robloxClass
                if cls then
                    local minfo = kb:GetMethod(cls, node.method)
                    if minfo and minfo.deprecated then
                        table.insert(deprecatedApis, {
                            kind = "method",
                            target = cls .. ":" .. node.method,
                            loc = node.loc,
                            message = "Roblox method '" .. cls .. ":" .. node.method .. "' is deprecated.",
                        })
                    end
                end
            end
            scanAstExtras(node.object, curFnId)
            for _, a in ipairs(node.args or {}) do scanAstExtras(a, curFnId) end
        elseif t == "Block" then
            for _, st in ipairs(node.statements or {}) do scanAstExtras(st, curFnId) end
        elseif t == "LocalFunction" or t == "FunctionDecl" or t == "FunctionExpr" then
            scanAstExtras(node.body, node.id)
        elseif t == "If" then
            scanAstExtras(node.thenBody, curFnId)
            for _, ei in ipairs(node.elseifs or {}) do scanAstExtras(ei.body, curFnId) end
            if node.elseBody then scanAstExtras(node.elseBody, curFnId) end
        elseif t == "While" or t == "Repeat" or t == "NumericFor" or t == "GenericFor" or t == "DoBlock" then
            scanAstExtras(node.body, curFnId)
        elseif t == "CallStat" then
            scanAstExtras(node.call, curFnId)
        elseif t == "Return" then
            for _, v in ipairs(node.values or {}) do scanAstExtras(v, curFnId) end
        elseif t == "Table" then
            for _, e in ipairs(node.entries or {}) do scanAstExtras(e.value, curFnId) end
        end
    end
    scanAstExtras(ast, 0)

    -- Also flag deprecated Roblox properties written in DataFlow
    for _, pw in ipairs(df.propertyWrites or {}) do
        if kb and pw.objectClass and pw.property then
            local pinfo = kb:GetProperty(pw.objectClass, pw.property)
            if pinfo and pinfo.deprecated then
                table.insert(deprecatedApis, {
                    kind = "property",
                    target = pw.objectClass .. "." .. pw.property,
                    loc = pw.loc,
                    message = "Roblox property '" .. pw.objectClass .. "." .. pw.property .. "' is deprecated.",
                })
            end
        end
    end

    -- Build quick lookup indexes from CallGraph & ControlFlow
    local startStopByState = {}
    for _, pair in ipairs(cg.startStopPairs or {}) do
        startStopByState[pair.stateKey] = pair
    end
    local togglerByState = {}
    for _, tog in ipairs(cg.toggleFunctions or {}) do
        togglerByState[tog.stateKey] = togglerByState[tog.stateKey] or {}
        table.insert(togglerByState[tog.stateKey], tog)
    end
    local setterByTargetSym = {}
    local setterByTargetField = {}
    local setterByFnId = {}
    for _, cs in ipairs(cg.configSetters or {}) do
        setterByFnId[cs.fnId] = cs
        if cs.targetSymId then setterByTargetSym[cs.targetSymId] = cs end
        if cs.targetFieldKey then setterByTargetField[cs.targetFieldKey] = cs end
    end

    -- Map resolvedChains by source symbol/field
    local chainsBySym = {}
    local chainsByField = {}
    for _, ch in ipairs(df.resolvedChains or {}) do
        if ch.sourceSymId then
            chainsBySym[ch.sourceSymId] = chainsBySym[ch.sourceSymId] or {}
            table.insert(chainsBySym[ch.sourceSymId], ch)
        elseif ch.sourceFieldKey then
            chainsByField[ch.sourceFieldKey] = chainsByField[ch.sourceFieldKey] or {}
            table.insert(chainsByField[ch.sourceFieldKey], ch)
        end
    end

    -- =========================================================================
    -- 1. CUSTOM STATE MACHINES & FINITE OPTION SELECTIONS (ControlFlow stringOptionSets)
    -- =========================================================================
    for key, optSet in pairs(cf.stringOptionSets or {}) do
        local isField = type(key) == "string" and key:find("%.", 1) ~= nil
        local info = (not isField) and df.symbolInfo[key] or nil
        local tf = isField and df.tableFields[key] or nil
        local initVal = (info and info.initialValue) or (tf and tf.initialValue)
        local optsList = {}
        local seen = {}
        if type(initVal) == "string" and initVal ~= "" then
            table.insert(optsList, initVal)
            seen[initVal] = true
        end
        for _, o in ipairs(optSet.options or {}) do
            if not seen[o] then
                table.insert(optsList, o)
                seen[o] = true
            end
        end

        if #optsList >= 2 then
            local sw = stringWritesByKey[key]
            local transitionCount = sw and #sw.values or 0
            local setter = (not isField and setterByTargetSym[key]) or (isField and setterByTargetField[key]) or nil
            -- Distinguish custom_state_machine (internal transitions across >=2 states + guarded branches)
            -- vs finite_option_selection (configurable mode/preset selector)
            local isStateMachine = (transitionCount >= 2) and (not setter) and (#(cf.branchMutations or {}) > 0)
            local cat = isStateMachine and "custom_state_machine" or "finite_option_selection"
            local labelName = optSet.name or (info and info.name) or (tf and tf.ref) or "Mode"

            local ev = {
                { kind = "controlflow_string_options", detail = "Compared against " .. tostring(#optsList) .. " distinct string literals (" .. table.concat(optsList, ", ") .. ")", weight = 35 },
            }
            if type(initVal) == "string" then
                table.insert(ev, { kind = "initial_string_value", detail = "Initialized to '" .. initVal .. "'", weight = 15 })
            end
            if transitionCount >= 2 then
                table.insert(ev, { kind = "state_transitions", detail = "Assigned " .. tostring(transitionCount) .. " distinct state literals across code", weight = 25 })
            end
            if setter then
                table.insert(ev, { kind = "setter_function", detail = "Mutated via setter " .. tostring(setter.fnName) .. "(" .. tostring(setter.paramName) .. ")", weight = 25 })
            end

            local b = addBehavior({
                category = cat,
                subtype = isStateMachine and "state_machine" or "option_selector",
                label = humanize(labelName),
                sourceSymbol = (not isField) and key or nil,
                sourceField = isField and key or nil,
                sourceName = labelName,
                sourceFunc = setter and setter.fnId or nil,
                relatedVars = { labelName },
                relatedFuncs = setter and { setter.fnName } or {},
                valueType = "string",
                defaultValue = type(initVal) == "string" and initVal or optsList[1],
                options = optsList,
                evidence = ev,
                assumptions = isStateMachine and { "Transitions between states appear internally managed; manual override may conflict with state transitions." } or {},
                requiresConfirmation = isStateMachine,
            })
            if not isField then claimedSyms[key] = b.id else claimedFields[key] = b.id end
            if setter then claimedFns[setter.fnId] = b.id end
        end
    end

    -- =========================================================================
    -- 2. KEYBIND CONFIGURATIONS (ControlFlow keyCodeChecks -> event_driven / keybind_config)
    -- =========================================================================
    local seenKeySyms = {}
    for _, kc in ipairs(cf.keyCodeChecks or {}) do
        if kc.dynamicKeySym and not seenKeySyms[kc.dynamicKeySym] then
            seenKeySyms[kc.dynamicKeySym] = true
            local isField = type(kc.dynamicKeySym) == "string" and kc.dynamicKeySym:find("%.", 1) ~= nil
            local info = (not isField) and df.symbolInfo[kc.dynamicKeySym] or nil
            local tf = isField and df.tableFields[kc.dynamicKeySym] or nil
            local initEnum = (info and info.initialValue) or (tf and tf.initialValue)
            local keyName = (type(initEnum) == "string" and initEnum:match("Enum%.KeyCode%.([%w_]+)$")) or nil
            local varName = kc.dynamicKeyName or (info and info.name) or (tf and tf.ref) or "Keybind"

            local ev = {
                { kind = "keycode_comparison", detail = "Compared against input.KeyCode in input event handler", weight = 45 },
            }
            if keyName then
                table.insert(ev, { kind = "enum_keycode_init", detail = "Initialized to Enum.KeyCode." .. keyName, weight = 35 })
            end

            local b = addBehavior({
                category = "event_driven",
                subtype = "keybind_config",
                label = humanize(varName),
                sourceSymbol = (not isField) and kc.dynamicKeySym or nil,
                sourceField = isField and kc.dynamicKeySym or nil,
                sourceName = varName,
                relatedVars = { varName },
                valueType = "EnumItem",
                defaultValue = keyName or "F",
                loc = kc.loc,
                evidence = ev,
                assumptions = keyName and {} or { "Default Enum.KeyCode value was not statically literal; defaulted to F." },
                requiresConfirmation = false,
            })
            if not isField then claimedSyms[kc.dynamicKeySym] = b.id else claimedFields[kc.dynamicKeySym] = b.id end
        end
    end

    -- =========================================================================
    -- 3. PERSISTENT BOOLEAN STATE (Boolean guards + Start/Stop pairs + Togglers + Writable bool properties)
    --    STRICT ANTI-FALSE-POSITIVE: Never fires purely from variable name!
    -- =========================================================================
    local function inspectBooleanCandidate(key, isField, name, initVal, flowsTo, readsCount, writesCount, loc)
        if (not isField and claimedSyms[key]) or (isField and claimedFields[key]) then return end
        local guards = cf.booleanGuards and cf.booleanGuards[key] or {}
        local pair = startStopByState[key]
        local togglers = togglerByState[key] or {}
        local setter = (not isField and setterByTargetSym[key]) or (isField and setterByTargetField[key]) or nil

        -- Check if it flows into a writable Roblox boolean property
        local targetClass, targetProp, propMeta
        for _, fl in ipairs(flowsTo or {}) do
            if fl.kind == "property_write" then
                local pm = lookupRobloxProp(fl.objectClass, fl.property)
                if pm and pm.valueType == "boolean" and pm.canScriptWrite then
                    targetClass, targetProp, propMeta = fl.objectClass, fl.property, pm
                    break
                end
            end
        end

        local hasBehavioralEvidence = (#guards > 0) or (pair ~= nil) or (#togglers > 0) or (setter ~= nil) or (targetProp ~= nil)
        if not hasBehavioralEvidence then
            -- ANTI-FALSE-POSITIVE: unused/dead boolean declaration (even if named `enabled = true`!)
            return
        end

        local ev = {}
        local relatedFuncs = {}
        local sideFx = {}
        if #guards > 0 then
            local hasLoop = false
            local hasEarly = false
            for _, g in ipairs(guards) do
                if g.inLoop then hasLoop = true end
                if g.earlyReturn then hasEarly = true end
            end
            table.insert(ev, {
                kind = "boolean_guard",
                detail = string.format("Controls %d conditional branch(es)%s%s", #guards, hasEarly and " (early-return gate)" or "", hasLoop and " (loop condition)" or ""),
                weight = hasLoop and 40 or 32,
            })
        end
        if pair then
            table.insert(ev, { kind = "start_stop_pair", detail = "Paired lifecycle functions: " .. pair.startFnName .. "() / " .. pair.stopFnName .. "()", weight = 45 })
            table.insert(relatedFuncs, pair.startFnName)
            table.insert(relatedFuncs, pair.stopFnName)
            claimedFns[pair.startFnId] = true
            claimedFns[pair.stopFnId] = true
            for _, fx in ipairs(collectFnFlags(se, pair.startFnId)) do table.insert(sideFx, fx) end
        end
        if #togglers > 0 then
            for _, tog in ipairs(togglers) do
                table.insert(ev, { kind = "toggle_function", detail = "Inverted by function " .. tog.fnName .. "()", weight = 35 })
                table.insert(relatedFuncs, tog.fnName)
                claimedFns[tog.fnId] = true
            end
        end
        if setter then
            table.insert(ev, { kind = "boolean_setter", detail = "Configured via " .. setter.fnName .. "(" .. setter.paramName .. ")", weight = 35 })
            table.insert(relatedFuncs, setter.fnName)
            claimedFns[setter.fnId] = true
        end
        if targetProp then
            table.insert(ev, { kind = "roblox_bool_property", detail = "Flows into writable Roblox boolean property " .. tostring(targetClass) .. "." .. tostring(targetProp), weight = 40 })
        end
        if initVal ~= nil then
            table.insert(ev, { kind = "boolean_init", detail = "Initialized to " .. tostring(initVal), weight = 10 })
        end

        local displayLabel = (isOpaqueIdentifier(name) and targetProp)
            and (humanize(targetClass) .. " " .. humanize(targetProp))
            or humanize(name)

        local b = addBehavior({
            category = "persistent_boolean_state",
            subtype = pair and "start_stop_pair" or (#togglers > 0 and "toggle_fn" or (setter and "setter" or "flag_state")),
            label = displayLabel,
            sourceSymbol = (not isField) and key or nil,
            sourceField = isField and key or nil,
            sourceName = name,
            sourceFunc = pair and pair.startFnId or (setter and setter.fnId) or (#togglers > 0 and togglers[1].fnId) or nil,
            stopFunc = pair and pair.stopFnId or nil,
            relatedVars = { name },
            relatedFuncs = relatedFuncs,
            targetClass = targetClass,
            targetProperty = targetProp,
            targetPropMeta = propMeta,
            valueType = "boolean",
            defaultValue = initVal == true,
            sideEffects = sideFx,
            loc = loc,
            evidence = ev,
            assumptions = (not pair and not setter and #togglers == 0 and not targetProp)
                and { "Boolean variable is guarded by logic, but no explicit setter/start-stop function was found; toggling requires direct state binding." }
                or {},
            requiresConfirmation = false,
        })
        if not isField then claimedSyms[key] = b.id else claimedFields[key] = b.id end
    end

    for sid, info in pairs(df.symbolInfo or {}) do
        if info.kind == "local" or info.kind == "global" then
            if info.valueType == "boolean" or startStopByState[sid] or togglerByState[sid] then
                inspectBooleanCandidate(sid, false, info.name, info.initialValue, info.flowsTo, info.reads, info.mutations, nil)
            end
        end
    end
    for fkey, tf in pairs(df.tableFields or {}) do
        if tf.valueType == "boolean" or startStopByState[fkey] or togglerByState[fkey] then
            inspectBooleanCandidate(fkey, true, tf.ref, tf.initialValue, tf.flowsTo, #tf.reads, #tf.writes, nil)
        end
    end

    -- =========================================================================
    -- 4. COLOR CONFIGURATIONS (Color3 variables / fields / setters -> multi_param_config subtype="color_config")
    -- =========================================================================
    local function inspectColorCandidate(key, isField, name, initVal, flowsTo, readsCount, writesCount)
        if (not isField and claimedSyms[key]) or (isField and claimedFields[key]) then return end
        local targetClass, targetProp, propMeta
        for _, fl in ipairs(flowsTo or {}) do
            if fl.kind == "property_write" then
                local pm = lookupRobloxProp(fl.objectClass, fl.property)
                if (pm and pm.valueType == "Color3" and pm.canScriptWrite) or fl.property == "Color" or fl.property == "Ambient" or fl.property == "FillColor" then
                    targetClass, targetProp, propMeta = fl.objectClass, fl.property, pm
                    break
                end
            end
        end
        local setter = (not isField and setterByTargetSym[key]) or (isField and setterByTargetField[key]) or nil
        if not targetProp and not setter and (readsCount or 0) == 0 then return end

        local ev = {
            { kind = "color3_type", detail = "Constructed as Color3 value (" .. tostring(type(initVal) == "table" and initVal.ctor or "Color3") .. ")", weight = 40 },
        }
        if targetProp then
            table.insert(ev, { kind = "roblox_color_property", detail = "Flows into Roblox Color3 property " .. tostring(targetClass) .. "." .. tostring(targetProp), weight = 45 })
        end
        if setter then
            table.insert(ev, { kind = "setter_function", detail = "Configured via " .. setter.fnName .. "(" .. setter.paramName .. ")", weight = 30 })
            claimedFns[setter.fnId] = true
        end

        local b = addBehavior({
            category = "multi_param_config",
            subtype = "color_config",
            label = (isOpaqueIdentifier(name) and targetProp) and (humanize(targetClass) .. " " .. humanize(targetProp)) or humanize(name),
            sourceSymbol = (not isField) and key or nil,
            sourceField = isField and key or nil,
            sourceName = name,
            sourceFunc = setter and setter.fnId or nil,
            relatedVars = { name },
            relatedFuncs = setter and { setter.fnName } or {},
            targetClass = targetClass,
            targetProperty = targetProp,
            targetPropMeta = propMeta,
            valueType = "Color3",
            defaultValue = initVal,
            evidence = ev,
            assumptions = targetProp and {} or { "Color3 value is read in script logic without a direct Roblox Color3 property write." },
            requiresConfirmation = false,
        })
        if not isField then claimedSyms[key] = b.id else claimedFields[key] = b.id end
    end

    for sid, info in pairs(df.symbolInfo or {}) do
        if info.valueType == "Color3" and (info.kind == "local" or info.kind == "global") then
            inspectColorCandidate(sid, false, info.name, info.initialValue, info.flowsTo, info.reads, info.mutations)
        end
    end
    for fkey, tf in pairs(df.tableFields or {}) do
        if tf.valueType == "Color3" then
            inspectColorCandidate(fkey, true, tf.ref, tf.initialValue, tf.flowsTo, #tf.reads, #tf.writes)
        end
    end

    -- =========================================================================
    -- 5. NUMERIC CONFIGURATIONS (Multi-hop chains, direct writable Roblox numeric props, clamps, setters)
    --    STRICT ANTI-FALSE-POSITIVE: Never fires on unused/read-only constants like `PI = 3.14`!
    -- =========================================================================
    local function inspectNumericCandidate(key, isField, name, initVal, flowsTo, chains, readsCount, writesCount)
        if (not isField and claimedSyms[key]) or (isField and claimedFields[key]) then return end
        local targetClass, targetProp, propMeta, chainTrace, viaFunc, viaFuncId, matchedChain

        -- Priority 1: Inter-procedural resolved multi-hop chains (e.g. `a1 -> b2 -> f1(p1) -> f2(p2) -> Humanoid.WalkSpeed`)
        for _, ch in ipairs(chains or {}) do
            if ch.targetProperty then
                local pm = lookupRobloxProp(ch.targetClass, ch.targetProperty)
                if (pm and pm.valueType == "number" and pm.canScriptWrite) or (not pm and type(initVal) == "number") then
                    targetClass = ch.targetClass
                    targetProp = ch.targetProperty
                    propMeta = pm
                    chainTrace = ch.trace
                    viaFunc = ch.funcName
                    viaFuncId = ch.funcNodeId
                    matchedChain = ch
                    break
                end
            end
        end

        -- Priority 2: Direct property write from this symbol/field
        if not targetProp then
            for _, fl in ipairs(flowsTo or {}) do
                if fl.kind == "property_write" then
                    local pm = lookupRobloxProp(fl.objectClass, fl.property)
                    if (pm and pm.valueType == "number" and pm.canScriptWrite) or (not pm and type(initVal) == "number") then
                        targetClass, targetProp, propMeta = fl.objectClass, fl.property, pm
                        break
                    end
                end
            end
        end

        -- Deduplicate alias variables writing to the exact same Roblox numeric property sink
        local propSinkKey = (targetClass and targetProp) and (tostring(targetClass) .. "." .. tostring(targetProp)) or nil
        if propSinkKey and claimedPropSinks[propSinkKey] then
            if not isField then claimedSyms[key] = claimedPropSinks[propSinkKey] else claimedFields[key] = claimedPropSinks[propSinkKey] end
            return
        end

        local setter = (not isField and setterByTargetSym[key]) or (isField and setterByTargetField[key]) or nil
        local clamp = df.clampConstraints and df.clampConstraints[key]
        -- Also check clamp on ANY parameter traversed along the resolved chain!
        if not clamp and matchedChain then
            if matchedChain.paramSymId and df.clampConstraints[matchedChain.paramSymId] then
                clamp = df.clampConstraints[matchedChain.paramSymId]
            end
            for _, pid in ipairs(matchedChain.allParamSymIds or {}) do
                if not clamp and df.clampConstraints[pid] then
                    clamp = df.clampConstraints[pid]
                end
            end
        end

        local isMutableTableConfig = isField and ((#((df.tableFields[key] and df.tableFields[key].reads) or {}) > 0) or (#((df.tableFields[key] and df.tableFields[key].writes) or {}) >= 2))
        local hasStrongEvidence = (targetProp ~= nil) or (setter ~= nil) or (clamp ~= nil) or isMutableTableConfig
        if not hasStrongEvidence then
            -- ANTI-FALSE-POSITIVE: Skip pure constants (`local PI = 3.14159`, `local MAX_RETRY = 3`)!
            return
        end

        local bounds, boundsAssumed
        if clamp then
            bounds = { min = clamp.min, max = clamp.max, source = "math.clamp" }
            boundsAssumed = false
        else
            bounds, boundsAssumed = getBoundsFor(key, targetClass, targetProp, initVal)
        end

        local ev = {}
        local assumptions = {}
        local relatedFuncs = {}
        if chainTrace then
            table.insert(ev, { kind = "dataflow_chain", detail = "Data flow trace: " .. chainTrace, weight = 45 })
        elseif targetProp then
            table.insert(ev, { kind = "direct_property_write", detail = "Writes directly to " .. tostring(targetClass or "object") .. "." .. tostring(targetProp), weight = 38 })
        end
        if propMeta then
            table.insert(ev, { kind = "roblox_api_verified", detail = "Verified writable Roblox numeric property (" .. propMeta.owner .. "." .. propMeta.name .. " : " .. propMeta.rawType .. ")", weight = 25 })
        end
        if clamp then
            table.insert(ev, { kind = "explicit_clamp_bounds", detail = string.format("Clamped by math.clamp to [%s, %s]", tostring(clamp.min), tostring(clamp.max)), weight = 25 })
        elseif bounds and boundsAssumed then
            table.insert(assumptions, string.format("Numeric range [%s, %s] inferred from Roblox property domain (no explicit clamp in source).", tostring(bounds.min), tostring(bounds.max)))
        elseif not bounds then
            table.insert(assumptions, "No explicit min/max bounds found in source; numeric Input preferred over bounded Slider unless range is specified.")
        end
        if setter then
            table.insert(ev, { kind = "setter_function", detail = "Mutated via setter " .. setter.fnName .. "(" .. setter.paramName .. ")", weight = 28 })
            table.insert(relatedFuncs, setter.fnName)
            claimedFns[setter.fnId] = true
        end
        if viaFunc then
            table.insert(relatedFuncs, viaFunc)
            if viaFuncId then claimedFns[viaFuncId] = true end
        end
        if matchedChain and matchedChain.allFuncNodeIds then
            for _, fid in ipairs(matchedChain.allFuncNodeIds) do
                claimedFns[fid] = true
            end
        end
        if isMutableTableConfig and not targetProp and not setter then
            table.insert(ev, { kind = "config_table_field", detail = "Numeric field inside configuration table '" .. tostring(name) .. "' read by script logic", weight = 28 })
        end
        if type(initVal) == "number" then
            table.insert(ev, { kind = "numeric_default", detail = "Initial value = " .. tostring(initVal), weight = 10 })
        end

        -- Smart domain-independent label: if variable name is opaque (`a1`, `v0`), derive label from target property!
        local displayLabel
        if isOpaqueIdentifier(name) and targetProp then
            displayLabel = humanize(targetProp)
        elseif targetProp and isOpaqueIdentifier(name:gsub("^.+%.", "")) then
            displayLabel = humanize(targetProp)
        else
            displayLabel = humanize(name)
        end

        local b = addBehavior({
            category = "numeric_config",
            subtype = bounds and "bounded_numeric" or "unbounded_numeric",
            label = displayLabel,
            sourceSymbol = (not isField) and key or nil,
            sourceField = isField and key or nil,
            sourceName = name,
            sourceFunc = viaFuncId or (setter and setter.fnId) or nil,
            relatedVars = { name },
            relatedFuncs = relatedFuncs,
            targetClass = targetClass,
            targetProperty = targetProp,
            targetPropMeta = propMeta,
            valueType = "number",
            defaultValue = type(initVal) == "number" and initVal or (bounds and bounds.min or 0),
            bounds = bounds,
            evidence = ev,
            assumptions = assumptions,
            requiresConfirmation = false,
        })
        if not isField then claimedSyms[key] = b.id else claimedFields[key] = b.id end
        if propSinkKey then claimedPropSinks[propSinkKey] = b.id end
    end

    for sid = 1, #(sc.symbols or {}) do
        local info = df.symbolInfo and df.symbolInfo[sid]
        if info and info.valueType == "number" and (info.kind == "local" or info.kind == "global") then
            inspectNumericCandidate(sid, false, info.name, info.initialValue, info.flowsTo, chainsBySym[sid], info.reads, info.mutations)
        end
    end
    for fkey, tf in pairs(df.tableFields or {}) do
        if tf.valueType == "number" then
            inspectNumericCandidate(fkey, true, tf.ref, tf.initialValue, tf.flowsTo, chainsByField[fkey], #tf.reads, #tf.writes)
        end
    end

    -- Also check standalone numeric/boolean/string 1-parameter setter functions whose target wasn't already claimed!
    for _, cs in ipairs(cg.configSetters or {}) do
        local csPropKey = (cs.targetClass and cs.targetProperty) and (tostring(cs.targetClass) .. "." .. tostring(cs.targetProperty)) or nil
        if not claimedFns[cs.fnId] and not (csPropKey and claimedPropSinks[csPropKey]) then
            local pInfo = df.symbolInfo[cs.paramSymId]
            local propMeta = lookupRobloxProp(cs.targetClass, cs.targetProperty)
            local pType = (propMeta and propMeta.valueType) or (pInfo and pInfo.valueType) or "unknown"
            local clamp = df.clampConstraints and df.clampConstraints[cs.paramSymId]

            if pType == "number" or clamp then
                local bounds, boundsAssumed = getBoundsFor(cs.paramSymId, cs.targetClass, cs.targetProperty, nil)
                if not bounds and clamp then bounds = { min = clamp.min, max = clamp.max, source = "math.clamp" }; boundsAssumed = false end
                local ev = {
                    { kind = "setter_function", detail = "1-parameter setter " .. cs.fnName .. "(" .. cs.paramName .. ") writes to " .. tostring(cs.targetClass or "state") .. "." .. tostring(cs.targetProperty or cs.targetFieldKey or "target"), weight = 45 },
                }
                if propMeta then
                    table.insert(ev, { kind = "roblox_api_verified", detail = "Verified writable Roblox numeric property (" .. propMeta.owner .. "." .. propMeta.name .. ")", weight = 30 })
                end
                if clamp then
                    table.insert(ev, { kind = "explicit_clamp_bounds", detail = string.format("Clamped to [%s, %s]", tostring(clamp.min), tostring(clamp.max)), weight = 25 })
                end
                local lbl = (propMeta and cs.targetProperty) and humanize(cs.targetProperty)
                    or ((isOpaqueIdentifier(cs.fnName) and cs.targetProperty) and humanize(cs.targetProperty))
                    or humanize(cs.fnName:gsub("^[Ss]et_?", ""))

                -- Recover developer's top-level default variable if one matches the setter/property
                local linkedDefault = nil
                local linkedVarName = nil
                local fnLow = string.lower(cs.fnName or "")
                local propLow = string.lower(cs.targetProperty or "")
                for sid, sinfo in pairs(df.symbolInfo or {}) do
                    if not claimedSyms[sid] and sinfo.kind == "local" and sinfo.valueType == "number" and type(sinfo.initialValue) == "number" then
                        local vlow = string.lower(sinfo.name or "")
                        if #vlow >= 3 and (fnLow:find(vlow, 1, true) or propLow:find(vlow, 1, true)) then
                            linkedDefault = sinfo.initialValue
                            linkedVarName = sinfo.name
                            claimedSyms[sid] = true
                            table.insert(ev, { kind = "linked_default_var", detail = "Matched initial default variable " .. sinfo.name .. " = " .. tostring(sinfo.initialValue), weight = 10 })
                            break
                        end
                    end
                end

                local resolvedDefault = linkedDefault
                    or (propMeta and ROBLOX_PROP_BOUNDS[cs.targetClass .. "." .. cs.targetProperty] and ROBLOX_PROP_BOUNDS[cs.targetClass .. "." .. cs.targetProperty].default)
                    or (bounds and bounds.min)
                    or 0
                local relVars = { cs.paramName }
                if linkedVarName then table.insert(relVars, linkedVarName) end

                local b = addBehavior({
                    category = "numeric_config",
                    subtype = bounds and "bounded_setter" or "unbounded_setter",
                    label = lbl,
                    sourceFunc = cs.fnId,
                    sourceName = linkedVarName or cs.fnName,
                    relatedVars = relVars,
                    relatedFuncs = { cs.fnName },
                    targetClass = cs.targetClass,
                    targetProperty = cs.targetProperty,
                    targetPropMeta = propMeta,
                    valueType = "number",
                    defaultValue = resolvedDefault,
                    bounds = bounds,
                    evidence = ev,
                    assumptions = boundsAssumed and { "Setter parameter default/bounds inferred from Roblox property domain." } or {},
                    requiresConfirmation = false,
                })
                claimedFns[cs.fnId] = b.id
            elseif pType == "boolean" then
                local b = addBehavior({
                    category = "persistent_boolean_state",
                    subtype = "boolean_setter",
                    label = (isOpaqueIdentifier(cs.fnName) and cs.targetProperty) and humanize(cs.targetProperty) or humanize(cs.fnName:gsub("^[Ss]et_?", "")),
                    sourceFunc = cs.fnId,
                    sourceName = cs.fnName,
                    relatedVars = { cs.paramName },
                    relatedFuncs = { cs.fnName },
                    targetClass = cs.targetClass,
                    targetProperty = cs.targetProperty,
                    targetPropMeta = propMeta,
                    valueType = "boolean",
                    defaultValue = false,
                    evidence = {
                        { kind = "boolean_setter", detail = "1-parameter boolean setter " .. cs.fnName .. "(" .. cs.paramName .. ")", weight = 50 },
                        propMeta and { kind = "roblox_api_verified", detail = "Verified writable Roblox boolean property", weight = 30 } or { kind = "state_target", detail = "Mutates internal boolean state", weight = 20 },
                    },
                    assumptions = {},
                    requiresConfirmation = false,
                })
                claimedFns[cs.fnId] = b.id
            elseif pType == "string" then
                local b = addBehavior({
                    category = "string_config",
                    subtype = "string_setter",
                    label = (isOpaqueIdentifier(cs.fnName) and cs.targetProperty) and humanize(cs.targetProperty) or humanize(cs.fnName:gsub("^[Ss]et_?", "")),
                    sourceFunc = cs.fnId,
                    sourceName = cs.fnName,
                    relatedVars = { cs.paramName },
                    relatedFuncs = { cs.fnName },
                    targetClass = cs.targetClass,
                    targetProperty = cs.targetProperty,
                    targetPropMeta = propMeta,
                    valueType = "string",
                    defaultValue = "",
                    evidence = {
                        { kind = "string_setter", detail = "1-parameter string setter " .. cs.fnName .. "(" .. cs.paramName .. ")", weight = 50 },
                    },
                    assumptions = {},
                    requiresConfirmation = false,
                })
                claimedFns[cs.fnId] = b.id
            end
        end
    end

    -- =========================================================================
    -- 6. STRING CONFIGURATIONS (Unclaimed mutable/target-writing string variables & fields)
    -- =========================================================================
    local function inspectStringCandidate(key, isField, name, initVal, flowsTo, readsCount)
        if (not isField and claimedSyms[key]) or (isField and claimedFields[key]) then return end
        local targetClass, targetProp, propMeta
        for _, fl in ipairs(flowsTo or {}) do
            if fl.kind == "property_write" then
                local pm = lookupRobloxProp(fl.objectClass, fl.property)
                if pm and pm.valueType == "string" and pm.canScriptWrite then
                    targetClass, targetProp, propMeta = fl.objectClass, fl.property, pm
                    break
                end
            end
        end
        local setter = (not isField and setterByTargetSym[key]) or (isField and setterByTargetField[key]) or nil
        local isTableConfig = isField and (readsCount or 0) > 0
        if not targetProp and not setter and not isTableConfig then return end

        local ev = {}
        if targetProp then
            table.insert(ev, { kind = "roblox_string_property", detail = "Flows into writable Roblox string property " .. tostring(targetClass) .. "." .. tostring(targetProp), weight = 45 })
        end
        if setter then
            table.insert(ev, { kind = "setter_function", detail = "Configured via " .. setter.fnName .. "(" .. setter.paramName .. ")", weight = 35 })
            claimedFns[setter.fnId] = true
        end
        if isTableConfig and not targetProp then
            table.insert(ev, { kind = "config_table_field", detail = "String field in config table read by script logic", weight = 30 })
        end
        local b = addBehavior({
            category = "string_config",
            subtype = targetProp and "property_string" or "config_string",
            label = (isOpaqueIdentifier(name) and targetProp) and humanize(targetProp) or humanize(name),
            sourceSymbol = (not isField) and key or nil,
            sourceField = isField and key or nil,
            sourceName = name,
            sourceFunc = setter and setter.fnId or nil,
            relatedVars = { name },
            relatedFuncs = setter and { setter.fnName } or {},
            targetClass = targetClass,
            targetProperty = targetProp,
            targetPropMeta = propMeta,
            valueType = "string",
            defaultValue = type(initVal) == "string" and initVal or "",
            evidence = ev,
            assumptions = {},
            requiresConfirmation = false,
        })
        if not isField then claimedSyms[key] = b.id else claimedFields[key] = b.id end
    end

    for sid, info in pairs(df.symbolInfo or {}) do
        if info.valueType == "string" and (info.kind == "local" or info.kind == "global") then
            inspectStringCandidate(sid, false, info.name, info.initialValue, info.flowsTo, info.reads)
        end
    end
    for fkey, tf in pairs(df.tableFields or {}) do
        if tf.valueType == "string" then
            inspectStringCandidate(fkey, true, tf.ref, tf.initialValue, tf.flowsTo, #tf.reads)
        end
    end

    -- =========================================================================
    -- 7. MULTI-PARAM CONFIGS, ONE-SHOT ACTIONS & READ-ONLY STATUS GETTERS (from CallGraph functions)
    -- =========================================================================
    for fnId, fnRec in pairs(cg.nodes or {}) do
        if fnId ~= 0 and not claimedFns[fnId] and fnRec.kind ~= "expr" and fnRec.name:sub(1, 1) ~= "<" then
            local fx = se.byFunction and se.byFunction[fnId]
            local flags = fx and fx.flags or {}
            local flagList = collectFnFlags(se, fnId)
            local hasSideEffects = (#flagList > 0)
            local rets = df.functionReturnValues and df.functionReturnValues[fnId] or {}
            local paramCount = #(fnRec.params or {})

            if paramCount >= 2 and (flags.property_write or flags.state_mutation or flags.action or flags.instance_create) then
                -- Multi-parameter configuration function!
                local pnames = {}
                for _, p in ipairs(fnRec.params) do table.insert(pnames, p.name) end
                local b = addBehavior({
                    category = "multi_param_config",
                    subtype = "multi_param_function",
                    label = humanize(fnRec.name),
                    sourceFunc = fnId,
                    sourceName = fnRec.name,
                    relatedVars = pnames,
                    relatedFuncs = { fnRec.name },
                    params = fnRec.params,
                    sideEffects = flagList,
                    loc = fnRec.loc,
                    evidence = {
                        { kind = "multi_param_signature", detail = "Accepts " .. tostring(paramCount) .. " parameters (" .. table.concat(pnames, ", ") .. ") with side effects: " .. table.concat(flagList, ", "), weight = 55 },
                    },
                    assumptions = { "Multi-parameter function requires composite input or custom control." },
                    requiresConfirmation = true,
                })
                claimedFns[fnId] = b.id
            elseif paramCount == 0 and hasSideEffects and not flags.dynamic_exec and not flags.unresolved_dynamic then
                -- Verified one-shot action (not a toggle/start-stop/setter, 0 params, concrete side effects!)
                local ev = {
                    { kind = "zero_arg_side_effects", detail = "Zero-parameter function executing side effects: " .. table.concat(flagList, ", "), weight = 55 },
                }
                if flags.network_call then
                    table.insert(ev, { kind = "network_action", detail = "Invokes remote/network operation", weight = 15 })
                end
                if flags.property_write or flags.instance_create or flags.instance_destroy or flags.action then
                    table.insert(ev, { kind = "world_or_instance_effect", detail = "Directly alters Roblox instances or properties", weight = 25 })
                end
                local b = addBehavior({
                    category = "one_shot_action",
                    subtype = flags.network_call and "network_action" or "action",
                    label = humanize(fnRec.name),
                    sourceFunc = fnId,
                    sourceName = fnRec.name,
                    relatedFuncs = { fnRec.name },
                    sideEffects = flagList,
                    loc = fnRec.loc,
                    evidence = ev,
                    assumptions = flags.network_call and { "Action triggers a network call; explicit user confirmation recommended." } or {},
                    requiresConfirmation = flags.network_call == true,
                })
                claimedFns[fnId] = b.id
            elseif paramCount == 0 and (not hasSideEffects) and #rets > 0 then
                -- Pure read-only status / getter function!
                local retType = rets[1].valueType or "unknown"
                local retClass = rets[1].robloxClass
                -- Skip internal instance locator helpers like `getHumanoid()` returning an Instance
                if retType ~= "Instance" and retType ~= "function" then
                    local b = addBehavior({
                        category = "read_only_status",
                        subtype = "status_getter",
                        label = humanize(fnRec.name:gsub("^[Gg]et_?", "")),
                        sourceFunc = fnId,
                        sourceName = fnRec.name,
                        relatedFuncs = { fnRec.name },
                        valueType = retType,
                        targetClass = retClass,
                        loc = fnRec.loc,
                        evidence = {
                            { kind = "pure_getter", detail = "Side-effect-free getter returning runtime " .. tostring(retType) .. " value", weight = 65 },
                        },
                        assumptions = {},
                        requiresConfirmation = false,
                    })
                    claimedFns[fnId] = b.id
                end
            end
        end
    end

    -- =========================================================================
    -- 8. RESOURCE MONITORING & EVENT-DRIVEN BEHAVIORS
    -- =========================================================================
    for fnId, fx in pairs(se.byFunction or {}) do
        for _, evTarget in ipairs(fx.eventsConnected or {}) do
            local evShort = evTarget:match("([^%.]+)$") or evTarget
            local isMonitorEvent = MONITOR_EVENTS[evShort] == true
            local fnNode = cg.nodes and cg.nodes[fnId]
            -- Check if connected callback mainly monitors state (no property writes, no instance mutations)
            local isReadOnlyMonitor = isMonitorEvent
                and (not fx.flags.property_write)
                and (not fx.flags.instance_create)
                and (not fx.flags.instance_destroy)
                and (not fx.flags.network_call)

            -- Look for monitored properties inside callback or script
            if isReadOnlyMonitor then
                addBehavior({
                    category = "resource_monitoring",
                    subtype = "event_monitor",
                    label = humanize(evShort) .. " Monitor",
                    sourceFunc = fnId ~= 0 and fnId or nil,
                    sourceName = evTarget,
                    relatedFuncs = (fnNode and fnId ~= 0) and { fnNode.name } or {},
                    sideEffects = { "event_connect" },
                    evidence = {
                        { kind = "monitoring_event_loop", detail = "Connects observer callback to " .. evTarget .. " without mutating Roblox world properties", weight = 65 },
                    },
                    assumptions = { "Read-only observer detected; suitable for live status display rather than mutating control." },
                    requiresConfirmation = false,
                })
            elseif evShort ~= "InputBegan" and evShort ~= "InputEnded" then
                addBehavior({
                    category = "event_driven",
                    subtype = "event_listener",
                    label = humanize(evShort) .. " Listener",
                    sourceFunc = fnId ~= 0 and fnId or nil,
                    sourceName = evTarget,
                    relatedFuncs = (fnNode and fnId ~= 0) and { fnNode.name } or {},
                    sideEffects = collectFnFlags(se, fnId),
                    evidence = {
                        { kind = "event_connection", detail = "Registers event handler on " .. evTarget, weight = 60 },
                    },
                    assumptions = { "Event-driven behavior runs automatically when " .. evTarget .. " fires." },
                    requiresConfirmation = false,
                })
            end
        end
    end

    -- =========================================================================
    -- 9. UNKNOWN PATTERN INTELLIGENCE (Section 11: Dynamic / Unresolved / Custom)
    -- =========================================================================
    for _, dm in ipairs(se.dynamicMarkers or {}) do
        addBehavior({
            category = "unknown_behavior",
            subtype = dm.kind,
            label = "Unresolved Dynamic (" .. tostring(dm.detail or dm.kind) .. ")",
            sourceFunc = dm.fnId ~= 0 and dm.fnId or nil,
            sourceName = tostring(dm.detail or dm.kind),
            sideEffects = { dm.kind },
            loc = dm.loc,
            evidence = {
                { kind = dm.kind, detail = "Static analysis detected dynamic/unresolved behavior: " .. tostring(dm.detail), weight = 20 },
            },
            assumptions = {
                "Dynamic execution or computed call cannot be statically verified.",
                "Developer review and explicit confirmation required before any binding.",
            },
            requiresConfirmation = true,
        })
    end

    -- Unclaimed functions with external calls or complex mutations -> unknown_behavior (never silently dropped!)
    for fnId, fnRec in pairs(cg.nodes or {}) do
        if fnId ~= 0 and not claimedFns[fnId] and fnRec.kind ~= "expr" and fnRec.name:sub(1, 1) ~= "<" then
            local flagList = collectFnFlags(se, fnId)
            if #flagList > 0 then
                addBehavior({
                    category = "unknown_behavior",
                    subtype = "unclassified_function",
                    label = humanize(fnRec.name),
                    sourceFunc = fnId,
                    sourceName = fnRec.name,
                    relatedFuncs = { fnRec.name },
                    params = fnRec.params,
                    sideEffects = flagList,
                    loc = fnRec.loc,
                    evidence = {
                        { kind = "observed_mutations", detail = "Custom function '" .. fnRec.name .. "' performs: " .. table.concat(flagList, ", "), weight = 25 },
                    },
                    assumptions = { "Unfamiliar custom pattern; behavior semantics could not be conclusively mapped without developer confirmation." },
                    requiresConfirmation = true,
                })
                claimedFns[fnId] = true
            end
        end
    end

    -- Build category counts summary
    local categoryCounts = {}
    for _, b in ipairs(behaviors) do
        categoryCounts[b.category] = (categoryCounts[b.category] or 0) + 1
    end

    return {
        behaviors = behaviors,
        categoryCounts = categoryCounts,
        deprecatedApis = deprecatedApis,
        totalDetected = #behaviors,
    }
end

return BehaviorDetector
