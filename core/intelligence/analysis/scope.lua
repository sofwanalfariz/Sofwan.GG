local ScopeAnalyzer = {}
ScopeAnalyzer.__index = ScopeAnalyzer

-- Lexical scope analyzer over the normalized AST:
-- Tracks scopes, locals, globals, parameters, shadowed declarations,
-- upvalue captures across closures, and exact read/write reference records.

function ScopeAnalyzer.new()
    return setmetatable({}, ScopeAnalyzer)
end

function ScopeAnalyzer:Analyze(ast)
    local scopes = {}
    local symbols = {}
    local globals = {}
    local nodeToSymbol = {}
    local nextScopeId = 0
    local nextSymbolId = 0

    local function newScope(kind, parent, ownerNode)
        nextScopeId = nextScopeId + 1
        local sc = {
            id = nextScopeId,
            kind = kind, -- "chunk" | "function" | "block" | "loop"
            parent = parent,
            functionScope = (kind == "function" or kind == "chunk") and nil or (parent and parent.functionScope or nil),
            ownerNode = ownerNode,
            locals = {},
            children = {},
        }
        if kind == "function" or kind == "chunk" then
            sc.functionScope = sc
        end
        if parent then
            table.insert(parent.children, sc)
        end
        scopes[sc.id] = sc
        return sc
    end

    local function newSymbol(name, kind, scope, declNode, typeAnn)
        nextSymbolId = nextSymbolId + 1
        local prevShadow = nil
        -- Check whether this local shadows an outer visible local
        local walk = scope
        while walk do
            if walk.locals[name] then
                prevShadow = walk.locals[name].id
                break
            end
            walk = walk.parent
        end

        local sym = {
            id = nextSymbolId,
            name = name,
            kind = kind, -- "local" | "param" | "function" | "loop_var" | "global"
            scopeId = scope.id,
            functionScopeId = scope.functionScope and scope.functionScope.id or scope.id,
            declNode = declNode,
            typeAnnotation = typeAnn,
            shadows = prevShadow,
            captured = false,
            capturedBy = {},
            reads = {},
            writes = {},
        }
        symbols[sym.id] = sym
        if kind ~= "global" then
            scope.locals[name] = sym
        else
            globals[name] = sym
        end
        return sym
    end

    local function resolveSymbol(name, scope)
        local walk = scope
        while walk do
            local sym = walk.locals[name]
            if sym then
                -- Detect upvalue capture across function boundary
                local curFnId = scope.functionScope and scope.functionScope.id or scope.id
                if sym.functionScopeId ~= curFnId then
                    sym.captured = true
                    local already = false
                    for _, fnId in ipairs(sym.capturedBy) do
                        if fnId == curFnId then
                            already = true
                            break
                        end
                    end
                    if not already then
                        table.insert(sym.capturedBy, curFnId)
                    end
                end
                return sym
            end
            walk = walk.parent
        end

        local gSym = globals[name]
        if not gSym then
            gSym = newSymbol(name, "global", scopes[1], nil, nil)
        end
        return gSym
    end

    local function recordRead(identNode, scope)
        local sym = resolveSymbol(identNode.name, scope)
        table.insert(sym.reads, {
            nodeId = identNode.id,
            loc = identNode.loc,
            scopeId = scope.id,
            functionScopeId = scope.functionScope and scope.functionScope.id or scope.id,
        })
        nodeToSymbol[identNode.id] = sym.id
        return sym
    end

    local function recordWrite(identNode, scope, valueNode, writeKind)
        local sym = resolveSymbol(identNode.name, scope)
        table.insert(sym.writes, {
            nodeId = identNode.id,
            loc = identNode.loc,
            scopeId = scope.id,
            functionScopeId = scope.functionScope and scope.functionScope.id or scope.id,
            valueNode = valueNode,
            kind = writeKind or "assign",
        })
        nodeToSymbol[identNode.id] = sym.id
        return sym
    end

    local visitBlock, visitStat, visitExpr

    local function visitFunction(fnNode, parentScope)
        local fnScope = newScope("function", parentScope, fnNode)
        fnNode._scopeId = fnScope.id
        for _, p in ipairs(fnNode.params or {}) do
            local pSym = newSymbol(p.name, "param", fnScope, fnNode, p.typeAnnotation)
            p._symbolId = pSym.id
        end
        visitBlock(fnNode.body, fnScope, true)
    end

    visitExpr = function(expr, scope)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "Identifier" then
            recordRead(expr, scope)
        elseif t == "MemberExpr" then
            visitExpr(expr.object, scope)
        elseif t == "IndexExpr" then
            visitExpr(expr.object, scope)
            visitExpr(expr.index, scope)
        elseif t == "CallExpr" then
            visitExpr(expr.callee, scope)
            for _, arg in ipairs(expr.args or {}) do
                visitExpr(arg, scope)
            end
        elseif t == "MethodCallExpr" then
            visitExpr(expr.object, scope)
            for _, arg in ipairs(expr.args or {}) do
                visitExpr(arg, scope)
            end
        elseif t == "UnaryExpr" then
            visitExpr(expr.operand, scope)
        elseif t == "BinaryExpr" then
            visitExpr(expr.left, scope)
            visitExpr(expr.right, scope)
        elseif t == "TypeCastExpr" then
            visitExpr(expr.expr, scope)
        elseif t == "Table" then
            for _, entry in ipairs(expr.entries or {}) do
                if entry.kind == "computed" and entry.key then
                    visitExpr(entry.key, scope)
                end
                visitExpr(entry.value, scope)
            end
        elseif t == "FunctionExpr" then
            visitFunction(expr, scope)
        elseif t == "IfExpr" then
            visitExpr(expr.condition, scope)
            visitExpr(expr.thenValue, scope)
            for _, ei in ipairs(expr.elseifs or {}) do
                visitExpr(ei.condition, scope)
                visitExpr(ei.value, scope)
            end
            visitExpr(expr.elseValue, scope)
        elseif t == "InterpolatedString" then
            for _, part in ipairs(expr.parts or {}) do
                if part.kind == "expr" and part.expr then
                    visitExpr(part.expr, scope)
                end
            end
        end
    end

    visitStat = function(stat, scope)
        if type(stat) ~= "table" then return end
        local t = stat.type

        if t == "LocalDecl" then
            -- RHS is evaluated BEFORE new locals enter scope (exact Lua scoping semantics!)
            for _, val in ipairs(stat.values or {}) do
                visitExpr(val, scope)
            end
            for idx, nameRec in ipairs(stat.names or {}) do
                local sym = newSymbol(nameRec.name, "local", scope, stat, nameRec.typeAnnotation)
                nameRec._symbolId = sym.id
                local initVal = stat.values and stat.values[idx] or nil
                if initVal then
                    table.insert(sym.writes, {
                        nodeId = stat.id,
                        loc = nameRec.loc or stat.loc,
                        scopeId = scope.id,
                        functionScopeId = scope.functionScope and scope.functionScope.id or scope.id,
                        valueNode = initVal,
                        kind = "init",
                    })
                end
            end
        elseif t == "LocalFunction" then
            -- Local function symbol is visible inside its own body (supports recursion!)
            local sym = newSymbol(stat.name, "function", scope, stat, stat.returnType)
            stat._symbolId = sym.id
            table.insert(sym.writes, {
                nodeId = stat.id,
                loc = stat.nameLoc or stat.loc,
                scopeId = scope.id,
                functionScopeId = scope.functionScope and scope.functionScope.id or scope.id,
                valueNode = stat,
                kind = "func_decl",
            })
            visitFunction(stat, scope)
        elseif t == "FunctionDecl" then
            if stat.target and stat.target.type == "Identifier" then
                local sym = recordWrite(stat.target, scope, stat, "func_decl")
                stat._symbolId = sym.id
            elseif stat.target and stat.target.type == "MemberExpr" then
                visitExpr(stat.target.object, scope)
            end
            visitFunction(stat, scope)
        elseif t == "Assign" then
            for _, val in ipairs(stat.values or {}) do
                visitExpr(val, scope)
            end
            for idx, target in ipairs(stat.targets or {}) do
                local rhs = stat.values and stat.values[idx] or nil
                if target.type == "Identifier" then
                    recordWrite(target, scope, rhs, "assign")
                elseif target.type == "MemberExpr" then
                    visitExpr(target.object, scope)
                elseif target.type == "IndexExpr" then
                    visitExpr(target.object, scope)
                    visitExpr(target.index, scope)
                end
            end
        elseif t == "CompoundAssign" then
            visitExpr(stat.value, scope)
            if stat.target then
                if stat.target.type == "Identifier" then
                    recordRead(stat.target, scope)
                    recordWrite(stat.target, scope, stat.value, "compound_" .. tostring(stat.operator))
                elseif stat.target.type == "MemberExpr" then
                    visitExpr(stat.target.object, scope)
                elseif stat.target.type == "IndexExpr" then
                    visitExpr(stat.target.object, scope)
                    visitExpr(stat.target.index, scope)
                end
            end
        elseif t == "CallStat" then
            visitExpr(stat.call, scope)
        elseif t == "Return" then
            for _, val in ipairs(stat.values or {}) do
                visitExpr(val, scope)
            end
        elseif t == "If" then
            visitExpr(stat.condition, scope)
            visitBlock(stat.thenBody, scope, false)
            for _, ei in ipairs(stat.elseifs or {}) do
                visitExpr(ei.condition, scope)
                visitBlock(ei.body, scope, false)
            end
            if stat.elseBody then
                visitBlock(stat.elseBody, scope, false)
            end
        elseif t == "While" then
            visitExpr(stat.condition, scope)
            visitBlock(stat.body, scope, false)
        elseif t == "Repeat" then
            -- In Lua, `until` condition can see locals declared inside the `repeat` body!
            local repScope = newScope("loop", scope, stat)
            for _, s in ipairs((stat.body and stat.body.statements) or {}) do
                visitStat(s, repScope)
            end
            visitExpr(stat.condition, repScope)
        elseif t == "NumericFor" then
            visitExpr(stat.startExpr, scope)
            visitExpr(stat.endExpr, scope)
            if stat.stepExpr then visitExpr(stat.stepExpr, scope) end
            local loopScope = newScope("loop", scope, stat)
            local sym = newSymbol(stat.var.name, "loop_var", loopScope, stat, stat.var.typeAnnotation)
            stat.var._symbolId = sym.id
            visitBlock(stat.body, loopScope, true)
        elseif t == "GenericFor" then
            for _, it in ipairs(stat.iterators or {}) do
                visitExpr(it, scope)
            end
            local loopScope = newScope("loop", scope, stat)
            for _, v in ipairs(stat.vars or {}) do
                local sym = newSymbol(v.name, "loop_var", loopScope, stat, v.typeAnnotation)
                v._symbolId = sym.id
            end
            visitBlock(stat.body, loopScope, true)
        elseif t == "DoBlock" then
            visitBlock(stat.body, scope, false)
        end
    end

    visitBlock = function(block, parentScope, reuseScope)
        if type(block) ~= "table" then return end
        local sc = reuseScope and parentScope or newScope("block", parentScope, block)
        block._scopeId = sc.id
        for _, stat in ipairs(block.statements or {}) do
            visitStat(stat, sc)
        end
    end

    local chunkScope = newScope("chunk", nil, ast)
    visitBlock(ast, chunkScope, true)

    local capturedSymbols = {}
    local shadowedSymbols = {}
    for _, sym in ipairs(symbols) do
        if sym.captured then table.insert(capturedSymbols, sym) end
        if sym.shadows ~= nil then table.insert(shadowedSymbols, sym) end
    end

    return {
        rootScope = chunkScope,
        scopes = scopes,
        symbols = symbols,
        globals = globals,
        nodeToSymbol = nodeToSymbol,
        capturedSymbols = capturedSymbols,
        shadowedSymbols = shadowedSymbols,
    }
end

return ScopeAnalyzer
