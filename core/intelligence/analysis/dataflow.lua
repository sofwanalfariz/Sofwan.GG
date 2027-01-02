local DataFlow = {}
DataFlow.__index = DataFlow

-- AST-based Data Flow Analyzer:
-- Tracks variable origins, literal & Roblox class/service types, assignment propagation,
-- table-field propagation, inter-procedural argument->parameter propagation, return values,
-- value transformations (math.clamp, negation, arithmetic), and property sinks.

local function memberPathToString(expr)
    if type(expr) ~= "table" then return nil end
    if expr.type == "Identifier" then
        return expr.name
    elseif expr.type == "MemberExpr" then
        local left = memberPathToString(expr.object)
        if left then
            return left .. "." .. tostring(expr.property)
        end
    elseif expr.type == "MethodCallExpr" then
        local left = memberPathToString(expr.object)
        if left then
            return left .. ":" .. tostring(expr.method) .. "()"
        end
    elseif expr.type == "CallExpr" then
        local left = memberPathToString(expr.callee)
        if left then
            return left .. "()"
        end
    end
    return nil
end

local function extractColorLiteral(callExpr)
    if type(callExpr) ~= "table" or callExpr.type ~= "CallExpr" then return nil end
    local path = memberPathToString(callExpr.callee)
    if path == "Color3.fromRGB" or path == "Color3.new" or path == "Color3.fromHex" or path == "Color3.fromHSV" then
        local args = {}
        for _, a in ipairs(callExpr.args or {}) do
            if a.type == "Number" or a.type == "String" then
                table.insert(args, a.value)
            end
        end
        return { ctor = path, args = args }
    end
    return nil
end

local function extractEnumPath(expr)
    local p = memberPathToString(expr)
    if p and p:sub(1, 5) == "Enum." then
        return p
    end
    return nil
end

function DataFlow.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _robloxKB = deps.RobloxKB,
    }, DataFlow)
end

function DataFlow:Analyze(ast, scopeResult, opts)
    opts = type(opts) == "table" and opts or {}
    local rbxKB = opts.RobloxKB or self._robloxKB

    local symbolInfo = {} -- [symId] = { id, name, kind, valueType, initialValue, robloxClass, tableFields, flowsTo, flowsFrom, clampBounds, mutations }
    local tableFields = {} -- ["symId.field"] = { ownerSymId, ownerName, field, valueType, initialValue, reads, writes, flowsTo }
    local propertyWrites = {} -- { objectExpr, objectPath, objectClass, property, valueExpr, sourceSymbols, sourceField, sourceParam, fnNodeId, loc }
    local propagationChains = {} -- { { from = ..., via = ..., to = ..., kind = ... } }
    local functionReturnValues = {} -- [fnNodeId] = { { expr, valueType, robloxClass } }
    local clampConstraints = {} -- [symIdOrKey] = { min = lo, max = hi }
    local functionsBySymId = {} -- [symId] = fnNode
    local functionsByNodeId = {} -- [fnNodeId] = fnNode

    -- Initialize symbol descriptors from ScopeAnalyzer
    for _, sym in ipairs(scopeResult.symbols or {}) do
        symbolInfo[sym.id] = {
            id = sym.id,
            name = sym.name,
            kind = sym.kind,
            scopeId = sym.scopeId,
            functionScopeId = sym.functionScopeId,
            typeAnnotation = sym.typeAnnotation,
            valueType = "unknown",
            initialValue = nil,
            robloxClass = nil,
            captured = sym.captured,
            flowsTo = {},
            flowsFrom = {},
            mutations = #sym.writes,
            reads = #sym.reads,
        }
        if sym.kind == "global" and sym.name == "workspace" then
            symbolInfo[sym.id].robloxClass = "Workspace"
            symbolInfo[sym.id].valueType = "Instance"
        elseif sym.kind == "global" and sym.name == "game" then
            symbolInfo[sym.id].robloxClass = "DataModel"
            symbolInfo[sym.id].valueType = "Instance"
        end
    end

    local function ensureTableField(ownerSymId, ownerName, fieldName)
        local key = tostring(ownerSymId) .. "." .. tostring(fieldName)
        if not tableFields[key] then
            tableFields[key] = {
                key = key,
                ownerSymId = ownerSymId,
                ownerName = ownerName,
                field = fieldName,
                ref = tostring(ownerName) .. "." .. tostring(fieldName),
                valueType = "unknown",
                initialValue = nil,
                robloxClass = nil,
                reads = {},
                writes = {},
                flowsTo = {},
            }
        end
        return tableFields[key]
    end

    local function getExprSymId(expr)
        if type(expr) == "table" and expr.type == "Identifier" then
            return scopeResult.nodeToSymbol[expr.id]
        end
        return nil
    end

    local function resolveExprTypeAndClass(expr)
        if type(expr) ~= "table" then
            return "unknown", nil, nil
        end
        local t = expr.type
        if t == "Number" then return "number", expr.value, nil end
        if t == "Boolean" then return "boolean", expr.value, nil end
        if t == "String" then return "string", expr.value, nil end
        if t == "InterpolatedString" then return "string", nil, nil end
        if t == "Nil" then return "nil", nil, nil end
        if t == "Table" then return "table", nil, nil end
        if t == "FunctionExpr" then return "function", nil, nil end
        if t == "UnaryExpr" then
            if expr.operator == "not" then return "boolean", nil, nil end
            if expr.operator == "-" or expr.operator == "#" then
                local innerT, innerVal = resolveExprTypeAndClass(expr.operand)
                if expr.operator == "-" and innerT == "number" and type(innerVal) == "number" then
                    return "number", -innerVal, nil
                end
                return "number", nil, nil
            end
        elseif t == "BinaryExpr" then
            local op = expr.operator
            if op == "==" or op == "~=" or op == "<" or op == "<=" or op == ">" or op == ">=" then
                return "boolean", nil, nil
            elseif op == ".." then
                return "string", nil, nil
            elseif op == "+" or op == "-" or op == "*" or op == "/" or op == "//" or op == "%" or op == "^" then
                return "number", nil, nil
            end
        elseif t == "TypeCastExpr" then
            return resolveExprTypeAndClass(expr.expr)
        elseif t == "Identifier" then
            local sid = scopeResult.nodeToSymbol[expr.id]
            local info = sid and symbolInfo[sid] or nil
            if info then
                return info.valueType, info.initialValue, info.robloxClass
            end
            return "unknown", nil, nil
        elseif t == "MemberExpr" then
            local enumPath = extractEnumPath(expr)
            if enumPath then
                return "EnumItem", enumPath, "EnumItem"
            end
            local _, _, objClass = resolveExprTypeAndClass(expr.object)
            -- Check table field value if object is a known local table
            local objSid = getExprSymId(expr.object)
            if objSid then
                local tf = tableFields[tostring(objSid) .. "." .. tostring(expr.property)]
                if tf and tf.valueType ~= "unknown" then
                    return tf.valueType, tf.initialValue, tf.robloxClass
                end
            end
            if rbxKB and objClass then
                local propInfo = rbxKB:GetProperty(objClass, expr.property)
                if propInfo then
                    return propInfo.valueType or "unknown", nil, propInfo.valueClass
                end
                local resolvedClass = rbxKB:ResolveChildClass(objClass, expr.property)
                if resolvedClass then
                    return "Instance", nil, resolvedClass
                end
            end
            -- Direct Roblox path heuristic fallback when objClass not yet known
            if expr.property == "Humanoid" then return "Instance", nil, "Humanoid" end
            if expr.property == "Character" then return "Instance", nil, "Model" end
            if expr.property == "LocalPlayer" then return "Instance", nil, "Player" end
            if expr.property == "CurrentCamera" then return "Instance", nil, "Camera" end
            if expr.property == "Players" then return "Instance", nil, "Players" end
            if expr.property == "Lighting" then return "Instance", nil, "Lighting" end
            if expr.property == "Workspace" then return "Instance", nil, "Workspace" end
            if expr.property == "HumanoidRootPart" then return "Instance", nil, "BasePart" end
            return "unknown", nil, nil
        elseif t == "CallExpr" then
            local colorLit = extractColorLiteral(expr)
            if colorLit then
                return "Color3", colorLit, "Color3"
            end
            local cpath = memberPathToString(expr.callee)
            if cpath == "Instance.new" and expr.args and expr.args[1] and expr.args[1].type == "String" then
                return "Instance", nil, expr.args[1].value
            end
            if cpath == "Vector3.new" then return "Vector3", nil, "Vector3" end
            if cpath == "CFrame.new" then return "CFrame", nil, "CFrame" end
            if cpath == "UDim2.new" or cpath == "UDim2.fromOffset" then return "UDim2", nil, "UDim2" end
            if cpath == "tonumber" then return "number", nil, nil end
            if cpath == "tostring" then return "string", nil, nil end
            if cpath == "math.clamp" or cpath == "math.max" or cpath == "math.min" or cpath == "math.floor" then
                return "number", nil, nil
            end
            -- Return value propagation from local function calls
            local calleeSid = getExprSymId(expr.callee)
            if calleeSid and functionsBySymId[calleeSid] then
                local fnNode = functionsBySymId[calleeSid]
                local rets = functionReturnValues[fnNode.id]
                if rets and rets[1] then
                    return rets[1].valueType, rets[1].initialValue, rets[1].robloxClass
                end
            end
        elseif t == "MethodCallExpr" then
            local m = expr.method
            local arg1 = expr.args and expr.args[1] or nil
            if m == "GetService" and arg1 and arg1.type == "String" then
                return "Instance", nil, arg1.value
            elseif (m == "FindFirstChildOfClass" or m == "FindFirstChildWhichIsA") and arg1 and arg1.type == "String" then
                return "Instance", nil, arg1.value
            elseif (m == "WaitForChild" or m == "FindFirstChild") and arg1 and arg1.type == "String" then
                local childName = arg1.value
                if childName == "Humanoid" then return "Instance", nil, "Humanoid" end
                if childName == "HumanoidRootPart" then return "Instance", nil, "BasePart" end
                if rbxKB and rbxKB:HasClass(childName) then
                    return "Instance", nil, childName
                end
                return "Instance", nil, "Instance"
            end
            local _, _, objClass = resolveExprTypeAndClass(expr.object)
            if rbxKB and objClass then
                local methInfo = rbxKB:GetMethod(objClass, m)
                if methInfo then
                    return methInfo.returnType or "unknown", nil, methInfo.returnClass
                end
            end
        end
        return "unknown", nil, nil
    end

    -- Collect all Identifier symbol IDs referenced inside an expression
    local function collectReferencedSymbols(expr, outSyms, outFields)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "Identifier" then
            local sid = scopeResult.nodeToSymbol[expr.id]
            if sid then outSyms[sid] = true end
        elseif t == "MemberExpr" then
            local objSid = getExprSymId(expr.object)
            if objSid and symbolInfo[objSid] then
                local key = tostring(objSid) .. "." .. tostring(expr.property)
                outFields[key] = true
            end
            collectReferencedSymbols(expr.object, outSyms, outFields)
        elseif t == "IndexExpr" then
            collectReferencedSymbols(expr.object, outSyms, outFields)
            collectReferencedSymbols(expr.index, outSyms, outFields)
        elseif t == "UnaryExpr" then
            collectReferencedSymbols(expr.operand, outSyms, outFields)
        elseif t == "BinaryExpr" then
            collectReferencedSymbols(expr.left, outSyms, outFields)
            collectReferencedSymbols(expr.right, outSyms, outFields)
        elseif t == "TypeCastExpr" then
            collectReferencedSymbols(expr.expr, outSyms, outFields)
        elseif t == "CallExpr" then
            collectReferencedSymbols(expr.callee, outSyms, outFields)
            for _, a in ipairs(expr.args or {}) do
                collectReferencedSymbols(a, outSyms, outFields)
            end
        elseif t == "MethodCallExpr" then
            collectReferencedSymbols(expr.object, outSyms, outFields)
            for _, a in ipairs(expr.args or {}) do
                collectReferencedSymbols(a, outSyms, outFields)
            end
        elseif t == "IfExpr" then
            collectReferencedSymbols(expr.condition, outSyms, outFields)
            collectReferencedSymbols(expr.thenValue, outSyms, outFields)
            for _, ei in ipairs(expr.elseifs or {}) do
                collectReferencedSymbols(ei.condition, outSyms, outFields)
                collectReferencedSymbols(ei.value, outSyms, outFields)
            end
            collectReferencedSymbols(expr.elseValue, outSyms, outFields)
        end
    end

    local function recordClampIfPresent(expr)
        if type(expr) ~= "table" or expr.type ~= "CallExpr" then return end
        if memberPathToString(expr.callee) == "math.clamp" and expr.args and #expr.args >= 3 then
            local targetExpr = expr.args[1]
            local _, lo = resolveExprTypeAndClass(expr.args[2])
            local _, hi = resolveExprTypeAndClass(expr.args[3])
            if type(lo) == "number" and type(hi) == "number" and hi > lo then
                local sid = getExprSymId(targetExpr)
                if sid then
                    clampConstraints[sid] = { min = lo, max = hi }
                    if symbolInfo[sid] then
                        symbolInfo[sid].clampBounds = { min = lo, max = hi }
                    end
                elseif targetExpr.type == "MemberExpr" then
                    local osid = getExprSymId(targetExpr.object)
                    if osid then
                        local k = tostring(osid) .. "." .. tostring(targetExpr.property)
                        clampConstraints[k] = { min = lo, max = hi }
                    end
                end
            end
        end
    end

    -- Pass 1: Index functions and initial literal/table declarations
    local function indexDeclarations(node)
        if type(node) ~= "table" then return end
        local t = node.type
        if t == "LocalFunction" then
            functionsByNodeId[node.id] = node
            if node._symbolId then
                functionsBySymId[node._symbolId] = node
                if symbolInfo[node._symbolId] then
                    symbolInfo[node._symbolId].valueType = "function"
                end
            end
            indexDeclarations(node.body)
        elseif t == "FunctionDecl" then
            functionsByNodeId[node.id] = node
            if node._symbolId then
                functionsBySymId[node._symbolId] = node
                if symbolInfo[node._symbolId] then
                    symbolInfo[node._symbolId].valueType = "function"
                end
            end
            indexDeclarations(node.body)
        elseif t == "FunctionExpr" then
            functionsByNodeId[node.id] = node
            indexDeclarations(node.body)
        elseif t == "LocalDecl" then
            for idx, nameRec in ipairs(node.names or {}) do
                local sid = nameRec._symbolId
                local valExpr = node.values and node.values[idx] or nil
                if sid and valExpr and valExpr.type == "FunctionExpr" then
                    functionsBySymId[sid] = valExpr
                    symbolInfo[sid].valueType = "function"
                end
                if valExpr then indexDeclarations(valExpr) end
            end
        elseif t == "Block" then
            for _, st in ipairs(node.statements or {}) do indexDeclarations(st) end
        elseif t == "If" then
            indexDeclarations(node.thenBody)
            for _, ei in ipairs(node.elseifs or {}) do indexDeclarations(ei.body) end
            if node.elseBody then indexDeclarations(node.elseBody) end
        elseif t == "While" or t == "Repeat" or t == "NumericFor" or t == "GenericFor" or t == "DoBlock" then
            indexDeclarations(node.body)
        elseif t == "Table" then
            for _, e in ipairs(node.entries or {}) do indexDeclarations(e.value) end
        elseif t == "CallStat" then
            indexDeclarations(node.call)
        elseif t == "CallExpr" or t == "MethodCallExpr" then
            for _, a in ipairs(node.args or {}) do indexDeclarations(a) end
        elseif t == "Return" then
            for _, v in ipairs(node.values or {}) do indexDeclarations(v) end
        elseif t == "Assign" then
            for _, v in ipairs(node.values or {}) do indexDeclarations(v) end
        end
    end
    indexDeclarations(ast)

    -- Pass 2: Full def-use, table-field, return-value, inter-procedural argument->param, and property sink analysis
    local function walkExpr(expr, curFnId)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "CallExpr" then
            recordClampIfPresent(expr)
            walkExpr(expr.callee, curFnId)
            for _, a in ipairs(expr.args or {}) do
                walkExpr(a, curFnId)
            end
            -- Inter-procedural argument -> parameter propagation!
            local calleeSid = getExprSymId(expr.callee)
            local targetFn = calleeSid and functionsBySymId[calleeSid] or nil
            if targetFn and type(targetFn.params) == "table" then
                local calleeName = (symbolInfo[calleeSid] and symbolInfo[calleeSid].name) or "fn"
                for argIdx, argExpr in ipairs(expr.args or {}) do
                    local param = targetFn.params[argIdx]
                    if param and param._symbolId then
                        local pInfo = symbolInfo[param._symbolId]
                        local argType, argVal, argClass = resolveExprTypeAndClass(argExpr)
                        if pInfo then
                            if pInfo.valueType == "unknown" and argType ~= "unknown" then
                                pInfo.valueType = argType
                            end
                            if pInfo.initialValue == nil and argVal ~= nil then
                                pInfo.initialValue = argVal
                            end
                            if not pInfo.robloxClass and argClass then
                                pInfo.robloxClass = argClass
                            end
                            local argSid = getExprSymId(argExpr)
                            if argSid and symbolInfo[argSid] then
                                table.insert(symbolInfo[argSid].flowsTo, {
                                    kind = "param",
                                    targetSymId = param._symbolId,
                                    funcNodeId = targetFn.id,
                                    funcName = calleeName,
                                    paramName = param.name,
                                    argIndex = argIdx,
                                    loc = expr.loc,
                                })
                                table.insert(pInfo.flowsFrom, {
                                    kind = "argument",
                                    sourceSymId = argSid,
                                    sourceName = symbolInfo[argSid].name,
                                    argIndex = argIdx,
                                    loc = expr.loc,
                                })
                                table.insert(propagationChains, {
                                    kind = "arg_to_param",
                                    fromSymId = argSid,
                                    fromName = symbolInfo[argSid].name,
                                    viaFunc = calleeName,
                                    viaFuncId = targetFn.id,
                                    toSymId = param._symbolId,
                                    toName = param.name,
                                    loc = expr.loc,
                                })
                            elseif argExpr.type == "MemberExpr" then
                                local osid = getExprSymId(argExpr.object)
                                if osid and symbolInfo[osid] then
                                    local tf = ensureTableField(osid, symbolInfo[osid].name, argExpr.property)
                                    table.insert(tf.flowsTo, {
                                        kind = "param",
                                        targetSymId = param._symbolId,
                                        funcNodeId = targetFn.id,
                                        funcName = calleeName,
                                        paramName = param.name,
                                        loc = expr.loc,
                                    })
                                    table.insert(pInfo.flowsFrom, {
                                        kind = "table_field",
                                        sourceFieldKey = tf.key,
                                        sourceName = tf.ref,
                                        loc = expr.loc,
                                    })
                                    table.insert(propagationChains, {
                                        kind = "field_to_param",
                                        fromFieldKey = tf.key,
                                        fromName = tf.ref,
                                        viaFunc = calleeName,
                                        viaFuncId = targetFn.id,
                                        toSymId = param._symbolId,
                                        toName = param.name,
                                        loc = expr.loc,
                                    })
                                end
                            end
                        end
                    end
                end
            end
        elseif t == "MethodCallExpr" then
            walkExpr(expr.object, curFnId)
            for _, a in ipairs(expr.args or {}) do
                walkExpr(a, curFnId)
            end
        elseif t == "MemberExpr" then
            local objSid = getExprSymId(expr.object)
            if objSid and symbolInfo[objSid] and symbolInfo[objSid].valueType == "table" then
                local tf = ensureTableField(objSid, symbolInfo[objSid].name, expr.property)
                table.insert(tf.reads, { nodeId = expr.id, fnNodeId = curFnId, loc = expr.loc })
            end
            walkExpr(expr.object, curFnId)
        elseif t == "IndexExpr" then
            walkExpr(expr.object, curFnId)
            walkExpr(expr.index, curFnId)
        elseif t == "UnaryExpr" then
            walkExpr(expr.operand, curFnId)
        elseif t == "BinaryExpr" then
            walkExpr(expr.left, curFnId)
            walkExpr(expr.right, curFnId)
        elseif t == "TypeCastExpr" then
            walkExpr(expr.expr, curFnId)
        elseif t == "Table" then
            for _, e in ipairs(expr.entries or {}) do
                if e.kind == "computed" and e.key then walkExpr(e.key, curFnId) end
                walkExpr(e.value, curFnId)
            end
        elseif t == "FunctionExpr" then
            -- Body statements are walked via walkFunctionExprsInExpr
            return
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

    local walkStat, walkBlock

    local function recordTargetWrite(target, rhsExpr, curFnId, loc)
        if not target then return end
        local rhsType, rhsVal, rhsClass = resolveExprTypeAndClass(rhsExpr)
        local refSyms, refFields = {}, {}
        collectReferencedSymbols(rhsExpr, refSyms, refFields)

        if target.type == "Identifier" then
            local sid = scopeResult.nodeToSymbol[target.id]
            local info = sid and symbolInfo[sid] or nil
            if info then
                if info.valueType == "unknown" and rhsType ~= "unknown" then
                    info.valueType = rhsType
                end
                if info.initialValue == nil and rhsVal ~= nil then
                    info.initialValue = rhsVal
                end
                if not info.robloxClass and rhsClass then
                    info.robloxClass = rhsClass
                end
                for srcSid in pairs(refSyms) do
                    if srcSid ~= sid and symbolInfo[srcSid] then
                        table.insert(symbolInfo[srcSid].flowsTo, {
                            kind = "assign",
                            targetSymId = sid,
                            targetName = info.name,
                            fnNodeId = curFnId,
                            loc = loc,
                        })
                        table.insert(info.flowsFrom, {
                            kind = "assign",
                            sourceSymId = srcSid,
                            sourceName = symbolInfo[srcSid].name,
                            fnNodeId = curFnId,
                            loc = loc,
                        })
                    end
                end
            end
        elseif target.type == "MemberExpr" then
            local objSid = getExprSymId(target.object)
            local _, _, objClass = resolveExprTypeAndClass(target.object)
            local objPath = memberPathToString(target.object)

            -- If target object is a Lua table variable (e.g. `Config.Speed = value`), record table field mutation!
            if objSid and symbolInfo[objSid] and symbolInfo[objSid].valueType == "table" then
                local tf = ensureTableField(objSid, symbolInfo[objSid].name, target.property)
                if tf.valueType == "unknown" and rhsType ~= "unknown" then tf.valueType = rhsType end
                if tf.initialValue == nil and rhsVal ~= nil then tf.initialValue = rhsVal end
                table.insert(tf.writes, { nodeId = target.id, valueExpr = rhsExpr, fnNodeId = curFnId, loc = loc })
                for srcSid in pairs(refSyms) do
                    if symbolInfo[srcSid] then
                        table.insert(symbolInfo[srcSid].flowsTo, {
                            kind = "table_field_write",
                            targetFieldKey = tf.key,
                            targetRef = tf.ref,
                            fnNodeId = curFnId,
                            loc = loc,
                        })
                    end
                end
                return
            end

            -- Otherwise treat as an object/Roblox property write!
            local srcList = {}
            local srcParams = {}
            for srcSid in pairs(refSyms) do
                table.insert(srcList, srcSid)
                if symbolInfo[srcSid] then
                    if symbolInfo[srcSid].kind == "param" then
                        table.insert(srcParams, srcSid)
                    end
                    table.insert(symbolInfo[srcSid].flowsTo, {
                        kind = "property_write",
                        objectPath = objPath,
                        objectClass = objClass,
                        property = target.property,
                        fnNodeId = curFnId,
                        loc = loc,
                    })
                    table.insert(propagationChains, {
                        kind = "sym_to_property",
                        fromSymId = srcSid,
                        fromName = symbolInfo[srcSid].name,
                        toObject = objPath,
                        toClass = objClass,
                        toProperty = target.property,
                        fnNodeId = curFnId,
                        loc = loc,
                    })
                end
            end
            for fkey in pairs(refFields) do
                if tableFields[fkey] then
                    table.insert(tableFields[fkey].flowsTo, {
                        kind = "property_write",
                        objectPath = objPath,
                        objectClass = objClass,
                        property = target.property,
                        fnNodeId = curFnId,
                        loc = loc,
                    })
                end
            end

            table.insert(propertyWrites, {
                objectPath = objPath,
                objectClass = objClass,
                property = target.property,
                valueType = rhsType,
                literalValue = rhsVal,
                valueExpr = rhsExpr,
                sourceSymbols = srcList,
                sourceParams = srcParams,
                sourceFields = refFields,
                fnNodeId = curFnId,
                loc = loc,
            })
        end
    end

    local function walkFunctionExprsInExpr(expr, curFnId)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "FunctionExpr" then
            walkBlock(expr.body, expr.id)
        elseif t == "CallExpr" then
            walkFunctionExprsInExpr(expr.callee, curFnId)
            for _, a in ipairs(expr.args or {}) do walkFunctionExprsInExpr(a, curFnId) end
        elseif t == "MethodCallExpr" then
            walkFunctionExprsInExpr(expr.object, curFnId)
            for _, a in ipairs(expr.args or {}) do walkFunctionExprsInExpr(a, curFnId) end
        elseif t == "Table" then
            for _, e in ipairs(expr.entries or {}) do walkFunctionExprsInExpr(e.value, curFnId) end
        elseif t == "BinaryExpr" then
            walkFunctionExprsInExpr(expr.left, curFnId)
            walkFunctionExprsInExpr(expr.right, curFnId)
        elseif t == "UnaryExpr" then
            walkFunctionExprsInExpr(expr.operand, curFnId)
        end
    end

    walkStat = function(stat, curFnId)
        if type(stat) ~= "table" then return end
        local t = stat.type
        if t == "LocalDecl" then
            for idx, nameRec in ipairs(stat.names or {}) do
                local sid = nameRec._symbolId
                local valExpr = stat.values and stat.values[idx] or nil
                if valExpr then
                    walkExpr(valExpr, curFnId)
                    walkFunctionExprsInExpr(valExpr, curFnId)
                    local vt, vv, vc = resolveExprTypeAndClass(valExpr)
                    if sid and symbolInfo[sid] then
                        symbolInfo[sid].valueType = vt
                        symbolInfo[sid].initialValue = vv
                        symbolInfo[sid].robloxClass = vc
                        -- Extract initial table fields from Table constructor!
                        if valExpr.type == "Table" then
                            for _, entry in ipairs(valExpr.entries or {}) do
                                if entry.kind == "record" and type(entry.key) == "string" then
                                    local tf = ensureTableField(sid, symbolInfo[sid].name, entry.key)
                                    local ft, fv, fc = resolveExprTypeAndClass(entry.value)
                                    tf.valueType = ft
                                    tf.initialValue = fv
                                    tf.robloxClass = fc
                                    table.insert(tf.writes, {
                                        nodeId = entry.id,
                                        valueExpr = entry.value,
                                        fnNodeId = curFnId,
                                        loc = entry.loc,
                                        kind = "init",
                                    })
                                end
                            end
                        else
                            local refSyms = {}
                            collectReferencedSymbols(valExpr, refSyms, {})
                            for srcSid in pairs(refSyms) do
                                if srcSid ~= sid and symbolInfo[srcSid] then
                                    table.insert(symbolInfo[srcSid].flowsTo, {
                                        kind = "local_init",
                                        targetSymId = sid,
                                        targetName = symbolInfo[sid].name,
                                        fnNodeId = curFnId,
                                        loc = stat.loc,
                                    })
                                    table.insert(symbolInfo[sid].flowsFrom, {
                                        kind = "local_init",
                                        sourceSymId = srcSid,
                                        sourceName = symbolInfo[srcSid].name,
                                        fnNodeId = curFnId,
                                        loc = stat.loc,
                                    })
                                end
                            end
                        end
                    end
                end
            end
        elseif t == "LocalFunction" or t == "FunctionDecl" then
            walkBlock(stat.body, stat.id)
        elseif t == "Assign" then
            for _, v in ipairs(stat.values or {}) do
                walkExpr(v, curFnId)
                walkFunctionExprsInExpr(v, curFnId)
            end
            for idx, target in ipairs(stat.targets or {}) do
                local rhs = stat.values and stat.values[idx] or nil
                recordTargetWrite(target, rhs, curFnId, stat.loc)
            end
        elseif t == "CompoundAssign" then
            walkExpr(stat.value, curFnId)
            recordTargetWrite(stat.target, stat.value, curFnId, stat.loc)
        elseif t == "CallStat" then
            walkExpr(stat.call, curFnId)
            walkFunctionExprsInExpr(stat.call, curFnId)
        elseif t == "Return" then
            for _, v in ipairs(stat.values or {}) do
                walkExpr(v, curFnId)
                walkFunctionExprsInExpr(v, curFnId)
                if curFnId then
                    local vt, vv, vc = resolveExprTypeAndClass(v)
                    functionReturnValues[curFnId] = functionReturnValues[curFnId] or {}
                    table.insert(functionReturnValues[curFnId], {
                        expr = v,
                        valueType = vt,
                        initialValue = vv,
                        robloxClass = vc,
                        loc = stat.loc,
                    })
                end
            end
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

    walkBlock(ast, nil)

    -- Pass 2.5: Back-fill any propertyWrite.objectClass where object was a forward-declared call or variable
    for _, pw in ipairs(propertyWrites) do
        if not pw.objectClass and pw.objectPath then
            -- Re-evaluate if objectPath ends with a known Roblox member name or matches a resolved symbol
            local tail = pw.objectPath:match("([^%.]+)$") or pw.objectPath
            if tail == "Humanoid" then pw.objectClass = "Humanoid"
            elseif tail == "CurrentCamera" then pw.objectClass = "Camera"
            elseif tail == "Lighting" then pw.objectClass = "Lighting"
            elseif tail == "HumanoidRootPart" then pw.objectClass = "BasePart"
            end
        end
    end

    -- Pass 3: Compose transitive multi-hop chains (bounded BFS up to 5 hops):
    -- e.g., `speed -> SetSpeed(value) -> Humanoid.WalkSpeed`
    -- or `a1 -> b2 -> f1(p1) -> f2(p2) -> Humanoid.WalkSpeed`
    -- or `Config.Rate -> Apply(v) -> Humanoid.WalkSpeed`
    local resolvedChains = {}
    local seenChain = {}

    local function pushResolved(rec)
        local sig = tostring(rec.kind) .. "|" .. tostring(rec.sourceSymId or rec.sourceFieldKey) .. "|" .. tostring(rec.targetClass) .. "|" .. tostring(rec.targetProperty or rec.targetFieldKey) .. "|" .. tostring(rec.funcNodeId)
        if not seenChain[sig] then
            seenChain[sig] = true
            table.insert(resolvedChains, rec)
        end
    end

    local function traceFromSym(startSymId, startName, startFieldKey)
        local queue = {}
        local visited = {}
        if startSymId then
            visited["S:" .. tostring(startSymId)] = true
            table.insert(queue, { kind = "sym", id = startSymId, hops = { startName }, viaFunc = nil, viaFuncId = nil, allFuncIds = {}, paramSymId = nil, paramName = nil, allParamSymIds = {}, depth = 0 })
        elseif startFieldKey then
            visited["F:" .. tostring(startFieldKey)] = true
            table.insert(queue, { kind = "field", id = startFieldKey, hops = { startName }, viaFunc = nil, viaFuncId = nil, allFuncIds = {}, paramSymId = nil, paramName = nil, allParamSymIds = {}, depth = 0 })
        end

        local qi = 1
        while qi <= #queue do
            local cur = queue[qi]
            qi = qi + 1
            if cur.depth < 5 then
                local flows = (cur.kind == "sym" and symbolInfo[cur.id] and symbolInfo[cur.id].flowsTo)
                    or (cur.kind == "field" and tableFields[cur.id] and tableFields[cur.id].flowsTo)
                    or {}
                for _, flow in ipairs(flows) do
                    if flow.kind == "property_write" then
                        if cur.depth >= 1 then
                            local hopsCopy = {}
                            for _, h in ipairs(cur.hops) do table.insert(hopsCopy, h) end
                            table.insert(hopsCopy, tostring(flow.objectClass or flow.objectPath or "object") .. "." .. tostring(flow.property))
                            local fnIdsCopy = {}
                            for _, fid in ipairs(cur.allFuncIds or {}) do table.insert(fnIdsCopy, fid) end
                            if flow.fnNodeId then table.insert(fnIdsCopy, flow.fnNodeId) end
                            pushResolved({
                                kind = startFieldKey and "field_via_flow_to_property" or "var_via_func_to_property",
                                sourceSymId = startSymId,
                                sourceFieldKey = startFieldKey,
                                sourceName = startName,
                                funcName = cur.viaFunc,
                                funcNodeId = cur.viaFuncId or flow.fnNodeId,
                                allFuncNodeIds = fnIdsCopy,
                                paramSymId = cur.paramSymId,
                                allParamSymIds = cur.allParamSymIds,
                                paramName = cur.paramName,
                                targetObject = flow.objectPath,
                                targetClass = flow.objectClass,
                                targetProperty = flow.property,
                                trace = table.concat(hopsCopy, " -> "),
                            })
                        end
                    elseif flow.kind == "param" and flow.targetSymId then
                        local vk = "S:" .. tostring(flow.targetSymId)
                        if not visited[vk] then
                            visited[vk] = true
                            local nextHops = {}
                            for _, h in ipairs(cur.hops) do table.insert(nextHops, h) end
                            table.insert(nextHops, tostring(flow.funcName) .. "(" .. tostring(flow.paramName) .. ")")
                            local nextFnIds = {}
                            for _, fid in ipairs(cur.allFuncIds or {}) do table.insert(nextFnIds, fid) end
                            if flow.funcNodeId then table.insert(nextFnIds, flow.funcNodeId) end
                            local nextParams = {}
                            for _, pid in ipairs(cur.allParamSymIds or {}) do table.insert(nextParams, pid) end
                            table.insert(nextParams, flow.targetSymId)
                            table.insert(queue, {
                                kind = "sym",
                                id = flow.targetSymId,
                                hops = nextHops,
                                viaFunc = cur.viaFunc or flow.funcName,
                                viaFuncId = cur.viaFuncId or flow.funcNodeId,
                                allFuncIds = nextFnIds,
                                paramSymId = cur.paramSymId or flow.targetSymId,
                                allParamSymIds = nextParams,
                                paramName = cur.paramName or flow.paramName,
                                depth = cur.depth + 1,
                            })
                        end
                    elseif (flow.kind == "assign" or flow.kind == "local_init") and flow.targetSymId then
                        local vk = "S:" .. tostring(flow.targetSymId)
                        if not visited[vk] then
                            visited[vk] = true
                            local nextHops = {}
                            for _, h in ipairs(cur.hops) do table.insert(nextHops, h) end
                            table.insert(nextHops, tostring(flow.targetName))
                            table.insert(queue, {
                                kind = "sym",
                                id = flow.targetSymId,
                                hops = nextHops,
                                viaFunc = cur.viaFunc,
                                viaFuncId = cur.viaFuncId,
                                allFuncIds = cur.allFuncIds,
                                paramSymId = cur.paramSymId,
                                allParamSymIds = cur.allParamSymIds,
                                paramName = cur.paramName,
                                depth = cur.depth + 1,
                            })
                        end
                    elseif flow.kind == "table_field_write" and flow.targetFieldKey then
                        if cur.viaFunc then
                            local hopsCopy = {}
                            for _, h in ipairs(cur.hops) do table.insert(hopsCopy, h) end
                            table.insert(hopsCopy, tostring(flow.targetRef))
                            pushResolved({
                                kind = "var_via_func_to_field",
                                sourceSymId = startSymId,
                                sourceFieldKey = startFieldKey,
                                sourceName = startName,
                                funcName = cur.viaFunc,
                                funcNodeId = cur.viaFuncId,
                                paramSymId = cur.paramSymId,
                                paramName = cur.paramName,
                                targetFieldKey = flow.targetFieldKey,
                                targetRef = flow.targetRef,
                                trace = table.concat(hopsCopy, " -> "),
                            })
                        end
                        local vk = "F:" .. tostring(flow.targetFieldKey)
                        if not visited[vk] then
                            visited[vk] = true
                            local nextHops = {}
                            for _, h in ipairs(cur.hops) do table.insert(nextHops, h) end
                            table.insert(nextHops, tostring(flow.targetRef))
                            table.insert(queue, {
                                kind = "field",
                                id = flow.targetFieldKey,
                                hops = nextHops,
                                viaFunc = cur.viaFunc,
                                viaFuncId = cur.viaFuncId,
                                paramSymId = cur.paramSymId,
                                paramName = cur.paramName,
                                depth = cur.depth + 1,
                            })
                        end
                    end
                end
            end
        end
    end

    for sid, info in pairs(symbolInfo) do
        if info.kind ~= "param" and #(info.flowsTo or {}) > 0 then
            traceFromSym(sid, info.name, nil)
        end
    end
    for fkey, tf in pairs(tableFields) do
        if #(tf.flowsTo or {}) > 0 then
            traceFromSym(nil, tf.ref, fkey)
        end
    end

    return {
        symbolInfo = symbolInfo,
        tableFields = tableFields,
        propertyWrites = propertyWrites,
        propagationChains = propagationChains,
        resolvedChains = resolvedChains,
        functionReturnValues = functionReturnValues,
        clampConstraints = clampConstraints,
        functionsBySymId = functionsBySymId,
        functionsByNodeId = functionsByNodeId,
    }
end

return DataFlow
