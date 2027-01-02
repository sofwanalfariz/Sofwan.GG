local SideEffects = {}
SideEffects.__index = SideEffects

-- AST-based Side Effect Analyzer:
-- Classifies per-function and top-level effects:
--   state_mutation, property_write, instance_create, instance_destroy,
--   event_connect, event_disconnect, network_call, ui_mutation,
--   dynamic_exec, external_call, unresolved_dynamic
-- Also propagates transitive side effects across the call graph.

local DYNAMIC_EXEC_NAMES = {
    loadstring = true,
    load = true,
    getfenv = true,
    setfenv = true,
    hookmetamethod = true,
    hookfunction = true,
    replaceclosure = true,
}

local NETWORK_CALL_NAMES = {
    HttpGet = true,
    HttpGetAsync = true,
    HttpPost = true,
    HttpPostAsync = true,
    RequestAsync = true,
    request = true,
    http_request = true,
    FireServer = true,
    InvokeServer = true,
    FireAllClients = true,
    FireClient = true,
}

local UI_CLASSES = {
    ScreenGui = true,
    Frame = true,
    TextButton = true,
    TextLabel = true,
    TextBox = true,
    ScrollingFrame = true,
    ImageLabel = true,
    ImageButton = true,
    UIListLayout = true,
    UIGridLayout = true,
    StarterGui = true,
}

local function memberPath(expr)
    if type(expr) ~= "table" then return nil end
    if expr.type == "Identifier" then return expr.name end
    if expr.type == "MemberExpr" then
        local l = memberPath(expr.object)
        return l and (l .. "." .. tostring(expr.property)) or nil
    end
    return nil
end

function SideEffects.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _robloxKB = deps.RobloxKB,
    }, SideEffects)
end

function SideEffects:Analyze(ast, scopeResult, dataflowResult, callgraphResult, opts)
    opts = type(opts) == "table" and opts or {}
    local rbxKB = opts.RobloxKB or self._robloxKB

    local byFunction = {} -- [fnNodeId] = { effects = {}, flags = {}, eventsConnected = {}, instancesCreated = {}, dynamicMarkers = {} }
    local allEffects = {}
    local dynamicMarkers = {}

    local function ensureFn(fnId)
        if not byFunction[fnId] then
            byFunction[fnId] = {
                fnId = fnId,
                effects = {},
                flags = {},
                eventsConnected = {},
                instancesCreated = {},
                dynamicMarkers = {},
            }
        end
        return byFunction[fnId]
    end

    local function addEffect(fnId, kind, detail, loc)
        local bucket = ensureFn(fnId)
        local entry = {
            fnId = fnId,
            kind = kind,
            detail = detail,
            loc = loc,
        }
        table.insert(bucket.effects, entry)
        bucket.flags[kind] = true
        table.insert(allEffects, entry)
        if kind == "dynamic_exec" or kind == "unresolved_dynamic" then
            table.insert(bucket.dynamicMarkers, entry)
            table.insert(dynamicMarkers, entry)
        end
    end

    -- Register property writes from DataFlow
    for _, pw in ipairs((dataflowResult and dataflowResult.propertyWrites) or {}) do
        local fnId = pw.fnNodeId or 0
        local targetDesc = tostring(pw.objectClass or pw.objectPath or "object") .. "." .. tostring(pw.property)
        if pw.objectClass and UI_CLASSES[pw.objectClass] then
            addEffect(fnId, "ui_mutation", targetDesc, pw.loc)
        else
            addEffect(fnId, "property_write", targetDesc, pw.loc)
        end
    end

    -- Walk AST for calls, state mutations, instance lifecycle, event connections, network, dynamic exec
    local walkBlock, walkStat, walkExpr

    walkExpr = function(expr, curFnId)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "CallExpr" then
            local cpath = memberPath(expr.callee)
            local shortName = cpath and (cpath:match("([^%.]+)$") or cpath) or nil
            if cpath == "Instance.new" then
                local cls = (expr.args and expr.args[1] and expr.args[1].type == "String") and expr.args[1].value or "Instance"
                table.insert(ensureFn(curFnId).instancesCreated, cls)
                if UI_CLASSES[cls] then
                    addEffect(curFnId, "ui_mutation", "Instance.new(" .. cls .. ")", expr.loc)
                end
                addEffect(curFnId, "instance_create", cls, expr.loc)
            elseif shortName and DYNAMIC_EXEC_NAMES[shortName] then
                addEffect(curFnId, "dynamic_exec", cpath, expr.loc)
            elseif shortName and NETWORK_CALL_NAMES[shortName] then
                addEffect(curFnId, "network_call", cpath, expr.loc)
            elseif expr.callee and expr.callee.type == "IndexExpr" then
                addEffect(curFnId, "unresolved_dynamic", "computed_call", expr.loc)
            elseif expr.callee and expr.callee.type == "Identifier" then
                local sid = scopeResult.nodeToSymbol[expr.callee.id]
                local sym = sid and scopeResult.symbols[sid] or nil
                if sym and sym.kind == "global" and not (
                    sym.name == "pcall" or sym.name == "xpcall" or sym.name == "pairs" or sym.name == "ipairs"
                    or sym.name == "next" or sym.name == "type" or sym.name == "typeof" or sym.name == "tostring"
                    or sym.name == "tonumber" or sym.name == "print" or sym.name == "warn" or sym.name == "error"
                    or sym.name == "assert" or sym.name == "select" or sym.name == "unpack" or sym.name == "tick"
                    or sym.name == "setmetatable" or sym.name == "getmetatable"
                ) then
                    addEffect(curFnId, "external_call", sym.name, expr.loc)
                end
            end
            walkExpr(expr.callee, curFnId)
            for _, a in ipairs(expr.args or {}) do walkExpr(a, curFnId) end
        elseif t == "MethodCallExpr" then
            local m = expr.method
            local objPath = memberPath(expr.object) or "object"
            if m == "Connect" or m == "Once" or m == "ConnectParallel" then
                table.insert(ensureFn(curFnId).eventsConnected, objPath)
                addEffect(curFnId, "event_connect", objPath .. ":" .. m, expr.loc)
            elseif m == "Disconnect" or m == "DoCleaning" then
                addEffect(curFnId, "event_disconnect", objPath .. ":" .. m, expr.loc)
            elseif m == "Destroy" or m == "Remove" then
                addEffect(curFnId, "instance_destroy", objPath .. ":" .. m, expr.loc)
            elseif NETWORK_CALL_NAMES[m] then
                addEffect(curFnId, "network_call", objPath .. ":" .. m, expr.loc)
            elseif m == "SetCore" or m == "SetCoreGuiEnabled" then
                addEffect(curFnId, "ui_mutation", objPath .. ":" .. m, expr.loc)
            elseif rbxKB then
                local objSid = (expr.object and expr.object.type == "Identifier") and scopeResult.nodeToSymbol[expr.object.id] or nil
                local cls = objSid and dataflowResult and dataflowResult.symbolInfo[objSid] and dataflowResult.symbolInfo[objSid].robloxClass or nil
                if cls then
                    local methInfo = rbxKB:GetMethod(cls, m)
                    if methInfo and methInfo.sideEffect then
                        addEffect(curFnId, methInfo.sideEffect, cls .. ":" .. m, expr.loc)
                    end
                end
            end
            walkExpr(expr.object, curFnId)
            for _, a in ipairs(expr.args or {}) do walkExpr(a, curFnId) end
        elseif t == "FunctionExpr" then
            walkBlock(expr.body, expr.id)
        elseif t == "Table" then
            for _, e in ipairs(expr.entries or {}) do
                if e.kind == "computed" and e.key then walkExpr(e.key, curFnId) end
                walkExpr(e.value, curFnId)
            end
        elseif t == "BinaryExpr" then
            walkExpr(expr.left, curFnId)
            walkExpr(expr.right, curFnId)
        elseif t == "UnaryExpr" then
            walkExpr(expr.operand, curFnId)
        elseif t == "IndexExpr" then
            walkExpr(expr.object, curFnId)
            walkExpr(expr.index, curFnId)
        elseif t == "MemberExpr" then
            walkExpr(expr.object, curFnId)
        elseif t == "IfExpr" then
            walkExpr(expr.condition, curFnId)
            walkExpr(expr.thenValue, curFnId)
            for _, ei in ipairs(expr.elseifs or {}) do
                walkExpr(ei.condition, curFnId)
                walkExpr(ei.value, curFnId)
            end
            walkExpr(expr.elseValue, curFnId)
        end
    end

    walkStat = function(stat, curFnId)
        if type(stat) ~= "table" then return end
        local t = stat.type
        if t == "LocalFunction" or t == "FunctionDecl" then
            ensureFn(stat.id)
            walkBlock(stat.body, stat.id)
        elseif t == "Assign" or t == "CompoundAssign" then
            local targets = (t == "Assign") and (stat.targets or {}) or { stat.target }
            local values = (t == "Assign") and (stat.values or {}) or { stat.value }
            for _, v in ipairs(values) do walkExpr(v, curFnId) end
            for _, tgt in ipairs(targets) do
                if tgt and tgt.type == "Identifier" then
                    local sid = scopeResult.nodeToSymbol[tgt.id]
                    local sym = sid and scopeResult.symbols[sid] or nil
                    if sym and (sym.kind == "global" or sym.captured or curFnId ~= 0) then
                        addEffect(curFnId, "state_mutation", sym.name, stat.loc)
                    end
                elseif tgt and tgt.type == "MemberExpr" then
                    local osid = (tgt.object and tgt.object.type == "Identifier") and scopeResult.nodeToSymbol[tgt.object.id] or nil
                    if osid and dataflowResult and dataflowResult.symbolInfo[osid] and dataflowResult.symbolInfo[osid].valueType == "table" then
                        addEffect(curFnId, "state_mutation", dataflowResult.symbolInfo[osid].name .. "." .. tostring(tgt.property), stat.loc)
                    end
                    walkExpr(tgt.object, curFnId)
                elseif tgt and tgt.type == "IndexExpr" then
                    addEffect(curFnId, "state_mutation", "indexed_mutation", stat.loc)
                    walkExpr(tgt.object, curFnId)
                    walkExpr(tgt.index, curFnId)
                end
            end
        elseif t == "LocalDecl" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v, curFnId) end
        elseif t == "CallStat" then
            walkExpr(stat.call, curFnId)
        elseif t == "Return" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v, curFnId) end
        elseif t == "If" then
            walkExpr(stat.condition, curFnId)
            walkBlock(stat.thenBody, curFnId)
            for _, ei in ipairs(stat.elseifs or {}) do
                walkExpr(ei.condition, curFnId)
                walkBlock(ei.body, curFnId)
            end
            if stat.elseBody then walkBlock(stat.elseBody, curFnId) end
        elseif t == "While" or t == "Repeat" then
            walkExpr(stat.condition, curFnId)
            walkBlock(stat.body, curFnId)
        elseif t == "NumericFor" then
            walkExpr(stat.startExpr, curFnId)
            walkExpr(stat.endExpr, curFnId)
            if stat.stepExpr then walkExpr(stat.stepExpr, curFnId) end
            walkBlock(stat.body, curFnId)
        elseif t == "GenericFor" then
            for _, it in ipairs(stat.iterators or {}) do walkExpr(it, curFnId) end
            walkBlock(stat.body, curFnId)
        elseif t == "DoBlock" then
            walkBlock(stat.body, curFnId)
        end
    end

    walkBlock = function(block, curFnId)
        if type(block) ~= "table" then return end
        ensureFn(curFnId)
        for _, st in ipairs(block.statements or {}) do
            walkStat(st, curFnId)
        end
    end
    walkBlock(ast, 0)

    -- Propagate transitive side-effect flags along CallGraph (bounded fixed-point)
    if callgraphResult and type(callgraphResult.nodes) == "table" then
        for _ = 1, 8 do
            local changed = false
            for fnId, cgNode in pairs(callgraphResult.nodes) do
                local callerFx = ensureFn(fnId)
                for calleeId in pairs(cgNode.callees or {}) do
                    local calleeFx = byFunction[calleeId]
                    if calleeFx then
                        for flag in pairs(calleeFx.flags) do
                            if not callerFx.flags[flag] then
                                callerFx.flags[flag] = true
                                changed = true
                            end
                        end
                    end
                end
            end
            if not changed then break end
        end
    end

    local summaryFlags = {}
    for _, eff in ipairs(allEffects) do
        summaryFlags[eff.kind] = (summaryFlags[eff.kind] or 0) + 1
    end

    return {
        byFunction = byFunction,
        allEffects = allEffects,
        dynamicMarkers = dynamicMarkers,
        summaryFlags = summaryFlags,
        hasDynamicExecution = (summaryFlags.dynamic_exec or 0) > 0,
        hasNetworkCalls = (summaryFlags.network_call or 0) > 0,
        hasUnresolvedDynamic = (summaryFlags.unresolved_dynamic or 0) > 0,
    }
end

return SideEffects
