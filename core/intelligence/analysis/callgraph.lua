local CallGraph = {}
CallGraph.__index = CallGraph

-- AST-based Call Graph Analyzer:
-- Maps functions (local, global, table methods, closures), direct & statically resolvable
-- indirect calls, nesting, recursion cycles, shared-state relationships, start/stop pairs,
-- toggle behavior, and configuration setters.

local function memberPath(expr)
    if type(expr) ~= "table" then return nil end
    if expr.type == "Identifier" then return expr.name end
    if expr.type == "MemberExpr" then
        local l = memberPath(expr.object)
        return l and (l .. "." .. tostring(expr.property)) or nil
    end
    return nil
end

function CallGraph.new()
    return setmetatable({}, CallGraph)
end

function CallGraph:Analyze(ast, scopeResult, dataflowResult)
    local nodes = {} -- [fnNodeId] = { id, name, kind, symId, params, parentFnId, children, callees, callers, readsSyms, writesSyms, setsBoolTo, isRecursive, role }
    local fnBySymId = {}
    local fnByQualified = {}
    local edges = {} -- { fromFnId, toFnId, calleeName, kind, loc }
    local dynamicCalls = {} -- { fromFnId, calleePath, loc }

    -- Represent chunk root as fnNodeId = 0
    nodes[0] = {
        id = 0,
        name = "<chunk>",
        kind = "chunk",
        params = {},
        parentFnId = nil,
        children = {},
        callees = {},
        callers = {},
        readsSyms = {},
        writesSyms = {},
        setsBoolTo = {},
        isRecursive = false,
    }

    local function registerFn(fnNode, name, kind, symId, parentFnId)
        local paramSyms = {}
        for _, p in ipairs(fnNode.params or {}) do
            if not p.implicit then
                table.insert(paramSyms, { name = p.name, symId = p._symbolId, typeAnnotation = p.typeAnnotation })
            end
        end
        local rec = {
            id = fnNode.id,
            name = name or ("<anonymous@" .. tostring(fnNode.loc and fnNode.loc.line or 0) .. ">"),
            kind = kind,
            symId = symId,
            params = paramSyms,
            isMethod = fnNode.isMethod == true,
            parentFnId = parentFnId or 0,
            loc = fnNode.loc,
            children = {},
            callees = {},
            callers = {},
            readsSyms = {},
            writesSyms = {},
            setsBoolTo = {}, -- [symIdOrField] = { trueSeen, falseSeen, toggled }
            isRecursive = false,
            node = fnNode,
        }
        nodes[fnNode.id] = rec
        if nodes[rec.parentFnId] then
            table.insert(nodes[rec.parentFnId].children, fnNode.id)
        end
        if symId then
            fnBySymId[symId] = fnNode.id
        end
        if name and name:sub(1, 1) ~= "<" then
            fnByQualified[name] = fnNode.id
        end
        return rec
    end

    -- Pass 1: Collect all function definitions and nesting hierarchy
    local collectFns, collectInExpr

    collectInExpr = function(expr, parentFnId, assignedName, assignedSymId)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "FunctionExpr" then
            registerFn(expr, assignedName, "expr", assignedSymId, parentFnId)
            collectFns(expr.body, expr.id)
        elseif t == "Table" then
            for _, e in ipairs(expr.entries or {}) do
                local ename = (e.kind == "record" and assignedName) and (assignedName .. "." .. e.key) or nil
                collectInExpr(e.value, parentFnId, ename, nil)
            end
        elseif t == "CallExpr" then
            collectInExpr(expr.callee, parentFnId)
            for _, a in ipairs(expr.args or {}) do collectInExpr(a, parentFnId) end
        elseif t == "MethodCallExpr" then
            collectInExpr(expr.object, parentFnId)
            for _, a in ipairs(expr.args or {}) do collectInExpr(a, parentFnId) end
        elseif t == "BinaryExpr" then
            collectInExpr(expr.left, parentFnId)
            collectInExpr(expr.right, parentFnId)
        elseif t == "UnaryExpr" then
            collectInExpr(expr.operand, parentFnId)
        end
    end

    collectFns = function(block, parentFnId)
        if type(block) ~= "table" then return end
        for _, st in ipairs(block.statements or {}) do
            local t = st.type
            if t == "LocalFunction" then
                registerFn(st, st.name, "local_func", st._symbolId, parentFnId)
                collectFns(st.body, st.id)
            elseif t == "FunctionDecl" then
                registerFn(st, st.qualifiedName, "func_decl", st._symbolId, parentFnId)
                collectFns(st.body, st.id)
            elseif t == "LocalDecl" then
                for idx, nrec in ipairs(st.names or {}) do
                    local val = st.values and st.values[idx] or nil
                    if val then
                        collectInExpr(val, parentFnId, nrec.name, nrec._symbolId)
                    end
                end
            elseif t == "Assign" then
                for idx, val in ipairs(st.values or {}) do
                    local tgt = st.targets and st.targets[idx] or nil
                    local tname = tgt and memberPath(tgt) or nil
                    local tsid = (tgt and tgt.type == "Identifier") and scopeResult.nodeToSymbol[tgt.id] or nil
                    collectInExpr(val, parentFnId, tname, tsid)
                end
            elseif t == "CallStat" then
                collectInExpr(st.call, parentFnId)
            elseif t == "Return" then
                for _, v in ipairs(st.values or {}) do collectInExpr(v, parentFnId) end
            elseif t == "If" then
                collectFns(st.thenBody, parentFnId)
                for _, ei in ipairs(st.elseifs or {}) do collectFns(ei.body, parentFnId) end
                if st.elseBody then collectFns(st.elseBody, parentFnId) end
            elseif t == "While" or t == "Repeat" or t == "NumericFor" or t == "GenericFor" or t == "DoBlock" then
                collectFns(st.body, parentFnId)
            end
        end
    end
    collectFns(ast, 0)

    -- Pass 2: Build call edges + track per-function state reads/writes and boolean mutations
    local function addEdge(fromId, toId, calleeName, kind, loc)
        table.insert(edges, {
            fromFnId = fromId,
            toFnId = toId,
            calleeName = calleeName,
            kind = kind,
            loc = loc,
        })
        if nodes[fromId] then
            nodes[fromId].callees[toId] = true
        end
        if nodes[toId] then
            nodes[toId].callers[fromId] = true
        end
    end

    local function resolveCallee(calleeExpr)
        if type(calleeExpr) ~= "table" then return nil, nil, "unknown" end
        if calleeExpr.type == "Identifier" then
            local sid = scopeResult.nodeToSymbol[calleeExpr.id]
            if sid and fnBySymId[sid] then
                return fnBySymId[sid], calleeExpr.name, "direct"
            end
            -- Statically resolve simple local alias: `local alias = SetSpeed`
            if sid and dataflowResult and dataflowResult.symbolInfo[sid] then
                for _, ff in ipairs(dataflowResult.symbolInfo[sid].flowsFrom or {}) do
                    if ff.sourceSymId and fnBySymId[ff.sourceSymId] then
                        return fnBySymId[ff.sourceSymId], calleeExpr.name, "indirect"
                    end
                end
            end
            return nil, calleeExpr.name, "external"
        elseif calleeExpr.type == "MemberExpr" then
            local qp = memberPath(calleeExpr)
            if qp and fnByQualified[qp] then
                return fnByQualified[qp], qp, "member_direct"
            end
            return nil, qp, "external"
        end
        return nil, nil, "dynamic"
    end

    local function recordBoolWrite(fnId, targetExpr, rhsExpr)
        local fnRec = nodes[fnId]
        if not fnRec or not targetExpr or not rhsExpr then return end
        local key = nil
        if targetExpr.type == "Identifier" then
            key = scopeResult.nodeToSymbol[targetExpr.id]
        elseif targetExpr.type == "MemberExpr" and targetExpr.object and targetExpr.object.type == "Identifier" then
            local osid = scopeResult.nodeToSymbol[targetExpr.object.id]
            if osid then key = tostring(osid) .. "." .. tostring(targetExpr.property) end
        end
        if not key then return end
        fnRec.writesSyms[key] = true
        fnRec.setsBoolTo[key] = fnRec.setsBoolTo[key] or { trueSeen = false, falseSeen = false, toggled = false }
        if rhsExpr.type == "Boolean" then
            if rhsExpr.value == true then
                fnRec.setsBoolTo[key].trueSeen = true
            else
                fnRec.setsBoolTo[key].falseSeen = true
            end
        elseif rhsExpr.type == "UnaryExpr" and rhsExpr.operator == "not" then
            fnRec.setsBoolTo[key].toggled = true
        end
    end

    local walkBlock, walkStat, walkExpr

    walkExpr = function(expr, curFnId)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "Identifier" then
            local sid = scopeResult.nodeToSymbol[expr.id]
            if sid and nodes[curFnId] then
                nodes[curFnId].readsSyms[sid] = true
            end
        elseif t == "MemberExpr" then
            if expr.object and expr.object.type == "Identifier" then
                local osid = scopeResult.nodeToSymbol[expr.object.id]
                if osid and nodes[curFnId] then
                    nodes[curFnId].readsSyms[tostring(osid) .. "." .. tostring(expr.property)] = true
                end
            end
            walkExpr(expr.object, curFnId)
        elseif t == "CallExpr" then
            local targetId, calleeName, kind = resolveCallee(expr.callee)
            if targetId then
                addEdge(curFnId, targetId, calleeName, kind, expr.loc)
            elseif kind == "dynamic" then
                table.insert(dynamicCalls, { fromFnId = curFnId, calleePath = calleeName, loc = expr.loc })
            end
            walkExpr(expr.callee, curFnId)
            for _, a in ipairs(expr.args or {}) do walkExpr(a, curFnId) end
        elseif t == "MethodCallExpr" then
            local objP = memberPath(expr.object)
            local qm = objP and (objP .. ":" .. tostring(expr.method)) or nil
            local qd = objP and (objP .. "." .. tostring(expr.method)) or nil
            if qm and fnByQualified[qm] then
                addEdge(curFnId, fnByQualified[qm], qm, "method_direct", expr.loc)
            elseif qd and fnByQualified[qd] then
                addEdge(curFnId, fnByQualified[qd], qd, "method_direct", expr.loc)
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
        elseif t == "TypeCastExpr" then
            walkExpr(expr.expr, curFnId)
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
            walkBlock(stat.body, stat.id)
        elseif t == "LocalDecl" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v, curFnId) end
        elseif t == "Assign" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v, curFnId) end
            for idx, tgt in ipairs(stat.targets or {}) do
                local rhs = stat.values and stat.values[idx] or nil
                recordBoolWrite(curFnId, tgt, rhs)
                if tgt.type == "MemberExpr" then walkExpr(tgt.object, curFnId)
                elseif tgt.type == "IndexExpr" then walkExpr(tgt.object, curFnId); walkExpr(tgt.index, curFnId) end
            end
        elseif t == "CompoundAssign" then
            walkExpr(stat.value, curFnId)
            if stat.target and stat.target.type == "Identifier" then
                local sid = scopeResult.nodeToSymbol[stat.target.id]
                if sid and nodes[curFnId] then nodes[curFnId].writesSyms[sid] = true end
            end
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
        for _, st in ipairs(block.statements or {}) do
            walkStat(st, curFnId)
        end
    end
    walkBlock(ast, 0)

    -- Pass 3: Detect recursion (DFS cycles)
    local recursiveFunctions = {}
    local visit = {}
    local function dfs(fnId, stackMap)
        visit[fnId] = 1
        stackMap[fnId] = true
        local rec = nodes[fnId]
        if rec then
            for calleeId in pairs(rec.callees) do
                if stackMap[calleeId] then
                    nodes[calleeId].isRecursive = true
                    recursiveFunctions[calleeId] = true
                elseif visit[calleeId] == nil then
                    dfs(calleeId, stackMap)
                end
            end
        end
        stackMap[fnId] = nil
        visit[fnId] = 2
    end
    for fnId in pairs(nodes) do
        if visit[fnId] == nil then
            dfs(fnId, {})
        end
    end

    -- Pass 4: Detect start/stop pairs & toggle functions via shared boolean state!
    local stateWriters = {} -- [stateKey] = { starters = {}, stoppers = {}, togglers = {} }
    local sharedStateLinks = {}
    for fnId, rec in pairs(nodes) do
        if fnId ~= 0 then
            for stateKey, flags in pairs(rec.setsBoolTo) do
                stateWriters[stateKey] = stateWriters[stateKey] or { starters = {}, stoppers = {}, togglers = {} }
                if flags.toggled or (flags.trueSeen and flags.falseSeen) then
                    table.insert(stateWriters[stateKey].togglers, fnId)
                elseif flags.trueSeen then
                    table.insert(stateWriters[stateKey].starters, fnId)
                elseif flags.falseSeen then
                    table.insert(stateWriters[stateKey].stoppers, fnId)
                end
            end
        end
    end

    local startStopPairs = {}
    local toggleFunctions = {}
    for stateKey, sw in pairs(stateWriters) do
        if #sw.starters > 0 and #sw.stoppers > 0 then
            table.insert(startStopPairs, {
                stateKey = stateKey,
                startFnId = sw.starters[1],
                startFnName = nodes[sw.starters[1]].name,
                stopFnId = sw.stoppers[1],
                stopFnName = nodes[sw.stoppers[1]].name,
            })
        end
        for _, tid in ipairs(sw.togglers) do
            table.insert(toggleFunctions, {
                stateKey = stateKey,
                fnId = tid,
                fnName = nodes[tid].name,
            })
        end
        if (#sw.starters + #sw.stoppers + #sw.togglers) >= 2 then
            table.insert(sharedStateLinks, {
                stateKey = stateKey,
                functions = sw,
            })
        end
    end

    -- Pass 5: Identify configuration setter functions (1 param flowing directly into state or property write)
    local configSetters = {}
    for fnId, rec in pairs(nodes) do
        if fnId ~= 0 and #rec.params == 1 and rec.params[1].symId then
            local pSymId = rec.params[1].symId
            local pInfo = dataflowResult and dataflowResult.symbolInfo[pSymId] or nil
            if pInfo and #(pInfo.flowsTo or {}) > 0 then
                for _, flow in ipairs(pInfo.flowsTo) do
                    if flow.kind == "property_write" or flow.kind == "assign" or flow.kind == "table_field_write" then
                        table.insert(configSetters, {
                            fnId = fnId,
                            fnName = rec.name,
                            paramName = rec.params[1].name,
                            paramSymId = pSymId,
                            targetKind = flow.kind,
                            targetProperty = flow.property,
                            targetClass = flow.objectClass,
                            targetSymId = flow.targetSymId,
                            targetFieldKey = flow.targetFieldKey,
                        })
                        break
                    end
                end
            end
        end
    end

    return {
        nodes = nodes,
        edges = edges,
        dynamicCalls = dynamicCalls,
        recursiveFunctions = recursiveFunctions,
        startStopPairs = startStopPairs,
        toggleFunctions = toggleFunctions,
        sharedStateLinks = sharedStateLinks,
        configSetters = configSetters,
        fnBySymId = fnBySymId,
        fnByQualified = fnByQualified,
    }
end

return CallGraph
