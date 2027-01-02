local ControlFlow = {}
ControlFlow.__index = ControlFlow

-- AST-based Control Flow Analyzer:
-- Tracks conditionals (if/elseif/else), boolean guards, early-return guards,
-- loop conditions (while/repeat/for), finite option comparisons (x == "A" / "B"),
-- Enum.KeyCode input checks, and branch-dependent state mutations.

local function memberPath(expr)
    if type(expr) ~= "table" then return nil end
    if expr.type == "Identifier" then return expr.name end
    if expr.type == "MemberExpr" then
        local l = memberPath(expr.object)
        return l and (l .. "." .. tostring(expr.property)) or nil
    end
    return nil
end

local function isEarlyReturnBlock(block)
    if type(block) ~= "table" or type(block.statements) ~= "table" then
        return false
    end
    if #block.statements == 0 then
        return false
    end
    local last = block.statements[#block.statements]
    return last and last.type == "Return"
end

function ControlFlow.new()
    return setmetatable({}, ControlFlow)
end

function ControlFlow:Analyze(ast, scopeResult, dataflowResult)
    local booleanGuards = {} -- [symIdOrFieldKey] = { { kind, negated, earlyReturn, inLoop, fnNodeId, loc } }
    local stringOptionSets = {} -- [symIdOrFieldKey] = { options = { ... }, seen = {}, targetName = ... }
    local keyCodeChecks = {} -- { { keyCode, symId, fieldKey, fnNodeId, loc } }
    local loopGuards = {} -- { { loopType, conditionSyms, conditionFields, fnNodeId, loc } }
    local branchMutations = {} -- { { conditionSymId, conditionField, thenMutates, elseMutates, fnNodeId, loc } }
    local earlyReturns = {} -- { { conditionSyms, conditionFields, fnNodeId, loc } }

    local function symKey(expr)
        if type(expr) ~= "table" then return nil, nil end
        if expr.type == "Identifier" then
            local sid = scopeResult.nodeToSymbol[expr.id]
            return sid, expr.name
        elseif expr.type == "MemberExpr" and expr.object and expr.object.type == "Identifier" then
            local osid = scopeResult.nodeToSymbol[expr.object.id]
            if osid then
                return tostring(osid) .. "." .. tostring(expr.property), expr.object.name .. "." .. tostring(expr.property)
            end
        end
        return nil, memberPath(expr)
    end

    local function addGuard(key, rec)
        if key == nil then return end
        booleanGuards[key] = booleanGuards[key] or {}
        table.insert(booleanGuards[key], rec)
    end

    local function addStringOption(key, name, literal)
        if key == nil or type(literal) ~= "string" or literal == "" then return end
        if not stringOptionSets[key] then
            stringOptionSets[key] = { key = key, name = name, options = {}, seen = {} }
        end
        if not stringOptionSets[key].seen[literal] then
            stringOptionSets[key].seen[literal] = true
            table.insert(stringOptionSets[key].options, literal)
        end
    end

    local function decomposeCondition(cond, meta)
        if type(cond) ~= "table" then return end
        local t = cond.type
        if t == "Identifier" or t == "MemberExpr" then
            local k = symKey(cond)
            if k then
                addGuard(k, {
                    kind = meta.kind,
                    negated = meta.negated == true,
                    earlyReturn = meta.earlyReturn == true,
                    inLoop = meta.inLoop == true,
                    fnNodeId = meta.fnNodeId,
                    loc = cond.loc,
                })
                table.insert(meta.syms, k)
            end
        elseif t == "UnaryExpr" and cond.operator == "not" then
            decomposeCondition(cond.operand, {
                kind = meta.kind,
                negated = not (meta.negated == true),
                earlyReturn = meta.earlyReturn,
                inLoop = meta.inLoop,
                fnNodeId = meta.fnNodeId,
                syms = meta.syms,
            })
        elseif t == "BinaryExpr" then
            local op = cond.operator
            if op == "and" or op == "or" then
                decomposeCondition(cond.left, meta)
                decomposeCondition(cond.right, meta)
            elseif op == "==" or op == "~=" then
                -- Check string option comparison: `mode == "Normal"` or `"Normal" == mode`
                if cond.right and cond.right.type == "String" then
                    local k, nm = symKey(cond.left)
                    addStringOption(k, nm, cond.right.value)
                    if k then table.insert(meta.syms, k) end
                elseif cond.left and cond.left.type == "String" then
                    local k, nm = symKey(cond.right)
                    addStringOption(k, nm, cond.left.value)
                    if k then table.insert(meta.syms, k) end
                end

                -- Check boolean explicit comparison: `enabled == true` / `true == enabled`
                if cond.right and cond.right.type == "Boolean" then
                    local k = symKey(cond.left)
                    if k then
                        local neg = (op == "==" and cond.right.value == false) or (op == "~=" and cond.right.value == true)
                        addGuard(k, {
                            kind = meta.kind,
                            negated = neg,
                            earlyReturn = meta.earlyReturn == true,
                            inLoop = meta.inLoop == true,
                            fnNodeId = meta.fnNodeId,
                            loc = cond.loc,
                        })
                        table.insert(meta.syms, k)
                    end
                elseif cond.left and cond.left.type == "Boolean" then
                    local k = symKey(cond.right)
                    if k then
                        local neg = (op == "==" and cond.left.value == false) or (op == "~=" and cond.left.value == true)
                        addGuard(k, {
                            kind = meta.kind,
                            negated = neg,
                            earlyReturn = meta.earlyReturn == true,
                            inLoop = meta.inLoop == true,
                            fnNodeId = meta.fnNodeId,
                            loc = cond.loc,
                        })
                        table.insert(meta.syms, k)
                    end
                end

                -- Check Enum.KeyCode comparison: `input.KeyCode == Enum.KeyCode.F` or `input.KeyCode == bindKey`
                local lp = memberPath(cond.left)
                local rp = memberPath(cond.right)
                if rp and rp:sub(1, 13) == "Enum.KeyCode." then
                    local k = symKey(cond.left)
                    table.insert(keyCodeChecks, {
                        keyCode = rp:sub(14),
                        enumPath = rp,
                        comparedPath = lp,
                        comparedKey = k,
                        fnNodeId = meta.fnNodeId,
                        loc = cond.loc,
                    })
                elseif lp and lp:sub(1, 13) == "Enum.KeyCode." then
                    local k = symKey(cond.right)
                    table.insert(keyCodeChecks, {
                        keyCode = lp:sub(14),
                        enumPath = lp,
                        comparedPath = rp,
                        comparedKey = k,
                        fnNodeId = meta.fnNodeId,
                        loc = cond.loc,
                    })
                elseif lp and lp:match("%.KeyCode$") then
                    local rk, rname = symKey(cond.right)
                    if rk then
                        table.insert(keyCodeChecks, {
                            dynamicKeySym = rk,
                            dynamicKeyName = rname,
                            comparedPath = lp,
                            fnNodeId = meta.fnNodeId,
                            loc = cond.loc,
                        })
                        table.insert(meta.syms, rk)
                    end
                end
            end
        end
    end

    local function collectMutatedTargets(block, out)
        if type(block) ~= "table" then return end
        for _, st in ipairs(block.statements or {}) do
            if st.type == "Assign" then
                for _, tgt in ipairs(st.targets or {}) do
                    local k, nm = symKey(tgt)
                    table.insert(out, { key = k, name = nm or memberPath(tgt), loc = st.loc })
                end
            elseif st.type == "CompoundAssign" then
                local k, nm = symKey(st.target)
                table.insert(out, { key = k, name = nm or memberPath(st.target), loc = st.loc })
            elseif st.type == "If" then
                collectMutatedTargets(st.thenBody, out)
                for _, ei in ipairs(st.elseifs or {}) do collectMutatedTargets(ei.body, out) end
                if st.elseBody then collectMutatedTargets(st.elseBody, out) end
            elseif st.type == "While" or st.type == "Repeat" or st.type == "NumericFor" or st.type == "GenericFor" or st.type == "DoBlock" then
                collectMutatedTargets(st.body, out)
            end
        end
    end

    local walkBlock, walkStat, walkExpr

    walkExpr = function(expr, curFnId, inLoop)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "FunctionExpr" then
            walkBlock(expr.body, expr.id, false)
        elseif t == "CallExpr" then
            walkExpr(expr.callee, curFnId, inLoop)
            for _, a in ipairs(expr.args or {}) do walkExpr(a, curFnId, inLoop) end
        elseif t == "MethodCallExpr" then
            walkExpr(expr.object, curFnId, inLoop)
            for _, a in ipairs(expr.args or {}) do walkExpr(a, curFnId, inLoop) end
        elseif t == "Table" then
            for _, e in ipairs(expr.entries or {}) do walkExpr(e.value, curFnId, inLoop) end
        elseif t == "BinaryExpr" then
            walkExpr(expr.left, curFnId, inLoop)
            walkExpr(expr.right, curFnId, inLoop)
        elseif t == "UnaryExpr" then
            walkExpr(expr.operand, curFnId, inLoop)
        elseif t == "IfExpr" then
            local syms = {}
            decomposeCondition(expr.condition, { kind = "if_expr", fnNodeId = curFnId, inLoop = inLoop, syms = syms })
            walkExpr(expr.thenValue, curFnId, inLoop)
            for _, ei in ipairs(expr.elseifs or {}) do
                decomposeCondition(ei.condition, { kind = "elseif_expr", fnNodeId = curFnId, inLoop = inLoop, syms = {} })
                walkExpr(ei.value, curFnId, inLoop)
            end
            walkExpr(expr.elseValue, curFnId, inLoop)
        end
    end

    walkStat = function(stat, curFnId, inLoop)
        if type(stat) ~= "table" then return end
        local t = stat.type
        if t == "If" then
            local isEarly = isEarlyReturnBlock(stat.thenBody) and (#(stat.elseifs or {}) == 0) and (stat.elseBody == nil)
            local syms = {}
            decomposeCondition(stat.condition, {
                kind = "if",
                earlyReturn = isEarly,
                inLoop = inLoop,
                fnNodeId = curFnId,
                syms = syms,
            })
            if isEarly and #syms > 0 then
                table.insert(earlyReturns, { conditionKeys = syms, fnNodeId = curFnId, loc = stat.loc })
            end

            local thenMuts, elseMuts = {}, {}
            collectMutatedTargets(stat.thenBody, thenMuts)
            if stat.elseBody then collectMutatedTargets(stat.elseBody, elseMuts) end
            if #syms > 0 and (#thenMuts > 0 or #elseMuts > 0) then
                table.insert(branchMutations, {
                    conditionKey = syms[1],
                    thenMutates = thenMuts,
                    elseMutates = elseMuts,
                    fnNodeId = curFnId,
                    loc = stat.loc,
                })
            end

            walkBlock(stat.thenBody, curFnId, inLoop)
            for _, ei in ipairs(stat.elseifs or {}) do
                decomposeCondition(ei.condition, { kind = "elseif", inLoop = inLoop, fnNodeId = curFnId, syms = {} })
                walkBlock(ei.body, curFnId, inLoop)
            end
            if stat.elseBody then
                walkBlock(stat.elseBody, curFnId, inLoop)
            end
        elseif t == "While" or t == "Repeat" then
            local syms = {}
            decomposeCondition(stat.condition, {
                kind = string.lower(t),
                inLoop = true,
                fnNodeId = curFnId,
                syms = syms,
            })
            table.insert(loopGuards, {
                loopType = t,
                conditionKeys = syms,
                fnNodeId = curFnId,
                loc = stat.loc,
            })
            walkBlock(stat.body, curFnId, true)
        elseif t == "NumericFor" or t == "GenericFor" then
            walkBlock(stat.body, curFnId, true)
        elseif t == "DoBlock" then
            walkBlock(stat.body, curFnId, inLoop)
        elseif t == "LocalFunction" or t == "FunctionDecl" then
            walkBlock(stat.body, stat.id, false)
        elseif t == "LocalDecl" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v, curFnId, inLoop) end
        elseif t == "Assign" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v, curFnId, inLoop) end
        elseif t == "CallStat" then
            walkExpr(stat.call, curFnId, inLoop)
        elseif t == "Return" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v, curFnId, inLoop) end
        end
    end

    walkBlock = function(block, curFnId, inLoop)
        if type(block) ~= "table" then return end
        for _, st in ipairs(block.statements or {}) do
            walkStat(st, curFnId, inLoop)
        end
    end

    walkBlock(ast, nil, false)

    return {
        booleanGuards = booleanGuards,
        stringOptionSets = stringOptionSets,
        keyCodeChecks = keyCodeChecks,
        loopGuards = loopGuards,
        branchMutations = branchMutations,
        earlyReturns = earlyReturns,
    }
end

return ControlFlow
