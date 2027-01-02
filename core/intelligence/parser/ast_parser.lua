local Parser = {}
Parser.__index = Parser

-- Pure-Luau recursive-descent AST Parser supporting Lua 5.1 + Luau syntax:
--   - Local & global declarations, assignments, compound assignments (+=, -=, *=, /=, //=, %=, ^=, ..=)
--   - Named, local, method, and anonymous functions + closures + varargs
--   - Tables, nested tables, record/array/computed entries
--   - Conditionals (if/elseif/else statements + Luau if-then-else expressions)
--   - Loops (while, repeat..until, numeric for, generic for, break, continue)
--   - Member access (a.b), indexing (a[b]), function calls, method calls (a:m())
--   - Luau type annotations (x: number, fn(): string?, type Foo = ..., export type ..., :: casts)
--   - Interpolated strings (`hello {x}`)
--   - Structured syntax errors ({ line, col, message }) + node/step budget guards

local COMPOUND_OPS = {
    ["+="] = "+", ["-="] = "-", ["*="] = "*", ["/="] = "/",
    ["//="] = "//", ["%="] = "%", ["^="] = "^", ["..="] = "..",
}

local BINARY_PRECEDENCE = {
    ["or"]  = { left = 1, right = 1 },
    ["and"] = { left = 2, right = 2 },
    ["=="]  = { left = 3, right = 3 }, ["~="] = { left = 3, right = 3 },
    ["<"]   = { left = 3, right = 3 }, ["<="] = { left = 3, right = 3 },
    [">"]   = { left = 3, right = 3 }, [">="] = { left = 3, right = 3 },
    [".."]  = { left = 5, right = 4 },
    ["+"]   = { left = 6, right = 6 }, ["-"]  = { left = 6, right = 6 },
    ["*"]   = { left = 7, right = 7 }, ["/"]  = { left = 7, right = 7 },
    ["//"]  = { left = 7, right = 7 }, ["%"]  = { left = 7, right = 7 },
    ["^"]   = { left = 10, right = 9 },
}

local UNARY_OPS = {
    ["not"] = true,
    ["-"] = true,
    ["#"] = true,
}

local BLOCK_END_KEYWORDS = {
    ["end"] = true,
    ["else"] = true,
    ["elseif"] = true,
    ["until"] = true,
}

function Parser.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _lexer = deps.Lexer,
    }, Parser)
end

function Parser:Parse(source, opts)
    opts = type(opts) == "table" and opts or {}
    local lexer = opts.Lexer or self._lexer
    assert(lexer and type(lexer.Tokenize) == "function", "Parser requires Lexer")

    local maxNodes = tonumber(opts.MaxNodes) or 25000
    local maxDepth = tonumber(opts.MaxDepth) or 120
    local lexRes = lexer.Tokenize(source, opts)
    local tokens = lexRes.tokens
    local errors = {}
    for _, e in ipairs(lexRes.errors or {}) do
        table.insert(errors, e)
    end

    local pos = 1
    local nodeCount = 0
    local depth = 0
    local aborted = false

    local function peek(offset)
        local idx = pos + (offset or 0)
        if idx > #tokens then
            return tokens[#tokens]
        end
        return tokens[idx]
    end

    local function advance()
        local tok = peek(0)
        if pos < #tokens then
            pos = pos + 1
        end
        return tok
    end

    local function check(kind, value)
        local tok = peek(0)
        if tok.kind ~= kind then
            return false
        end
        if value ~= nil and tok.value ~= value then
            return false
        end
        return true
    end

    local function match(kind, value)
        if check(kind, value) then
            return advance()
        end
        return nil
    end

    local function addError(tok, msg)
        local t = tok or peek(0)
        table.insert(errors, {
            line = t and t.loc and t.loc.line or 1,
            col = t and t.loc and t.loc.col or 1,
            message = tostring(msg),
        })
    end

    local function expect(kind, value, errMsg)
        local tok = match(kind, value)
        if tok then
            return tok
        end
        local got = peek(0)
        addError(got, errMsg or string.format("Expected '%s', got '%s'", tostring(value or kind), tostring(got.value)))
        return got
    end

    local function makeNode(nodeType, startTok, fields)
        nodeCount = nodeCount + 1
        if nodeCount > maxNodes then
            if not aborted then
                aborted = true
                addError(startTok, "AST node budget exceeded (" .. tostring(maxNodes) .. ")")
            end
        end
        local endTok = tokens[math.max(1, pos - 1)]
        local node = fields or {}
        node.type = nodeType
        node.id = nodeCount
        node.loc = {
            line = startTok and startTok.loc and startTok.loc.line or 1,
            col = startTok and startTok.loc and startTok.loc.col or 1,
            endLine = endTok and endTok.loc and endTok.loc.line or 1,
            endCol = endTok and endTok.loc and endTok.loc.col or 1,
        }
        return node
    end

    -- Forward declarations
    local parseBlock, parseStatement, parseExpression, parseTypeAnnotation, parseFunctionBody

    -- Parse Luau type annotation cleanly (supports unions, intersections, optionals, tables, function types, generics)
    local function parseSingleType()
        local tok = peek(0)
        if check("symbol", "(") then
            local parts = { "(" }
            advance()
            local parenDepth = 1
            while not check("eof") and parenDepth > 0 do
                local t = advance()
                if t.kind == "symbol" and t.value == "(" then parenDepth = parenDepth + 1
                elseif t.kind == "symbol" and t.value == ")" then parenDepth = parenDepth - 1 end
                table.insert(parts, tostring(t.value))
            end
            if match("symbol", "->") then
                table.insert(parts, "->")
                table.insert(parts, parseTypeAnnotation())
            end
            return table.concat(parts, " ")
        elseif check("symbol", "{") then
            local parts = { "{" }
            advance()
            local braceDepth = 1
            while not check("eof") and braceDepth > 0 do
                local t = advance()
                if t.kind == "symbol" and t.value == "{" then braceDepth = braceDepth + 1
                elseif t.kind == "symbol" and t.value == "}" then braceDepth = braceDepth - 1 end
                table.insert(parts, tostring(t.value))
            end
            return table.concat(parts, " ")
        elseif check("keyword", "nil") or check("keyword", "true") or check("keyword", "false") or check("string") or check("ident") then
            local base = tostring(advance().value)
            -- typeof(expr)
            if base == "typeof" and check("symbol", "(") then
                advance()
                local parenDepth = 1
                local inner = {}
                while not check("eof") and parenDepth > 0 do
                    local t = advance()
                    if t.kind == "symbol" and t.value == "(" then parenDepth = parenDepth + 1
                    elseif t.kind == "symbol" and t.value == ")" then parenDepth = parenDepth - 1
                    else table.insert(inner, tostring(t.value)) end
                end
                base = "typeof(" .. table.concat(inner, "") .. ")"
            else
                while match("symbol", ".") do
                    local seg = advance()
                    base = base .. "." .. tostring(seg.value)
                end
                -- Generic arguments: Array<number>
                if check("symbol", "<") then
                    advance()
                    local angleDepth = 1
                    local args = {}
                    while not check("eof") and angleDepth > 0 do
                        local t = advance()
                        if t.kind == "symbol" and t.value == "<" then angleDepth = angleDepth + 1
                        elseif t.kind == "symbol" and t.value == ">" then angleDepth = angleDepth - 1
                        else table.insert(args, tostring(t.value)) end
                    end
                    base = base .. "<" .. table.concat(args, "") .. ">"
                end
            end
            return base
        elseif check("symbol", "...") then
            advance()
            return "..." .. parseSingleType()
        end
        return "any"
    end

    parseTypeAnnotation = function()
        -- Skip optional leading | or &
        if check("symbol", "|") or check("symbol", "&") then
            advance()
        end
        local result = parseSingleType()
        if match("symbol", "?") then
            result = result .. "?"
        end
        while check("symbol", "|") or check("symbol", "&") do
            local op = advance().value
            local rhs = parseSingleType()
            if match("symbol", "?") then
                rhs = rhs .. "?"
            end
            result = result .. " " .. op .. " " .. rhs
        end
        if match("symbol", "->") then
            result = result .. " -> " .. parseTypeAnnotation()
        end
        return result
    end

    local function skipGenericParamList()
        if not check("symbol", "<") then
            return nil
        end
        advance()
        local generics = {}
        local angleDepth = 1
        while not check("eof") and angleDepth > 0 do
            local t = advance()
            if t.kind == "symbol" and t.value == "<" then
                angleDepth = angleDepth + 1
            elseif t.kind == "symbol" and t.value == ">" then
                angleDepth = angleDepth - 1
            elseif t.kind == "ident" then
                table.insert(generics, t.value)
            end
        end
        return generics
    end

    local function parseExprList()
        local list = { parseExpression(0) }
        while match("symbol", ",") do
            table.insert(list, parseExpression(0))
        end
        return list
    end

    local function parseTableConstructor()
        local startTok = expect("symbol", "{")
        local entries = {}
        while not check("eof") and not check("symbol", "}") and not aborted do
            local entryStart = peek(0)
            if match("symbol", "[") then
                local keyExpr = parseExpression(0)
                expect("symbol", "]")
                expect("symbol", "=")
                local valExpr = parseExpression(0)
                table.insert(entries, makeNode("TableEntry", entryStart, {
                    kind = "computed",
                    key = keyExpr,
                    value = valExpr,
                }))
            elseif check("ident") and peek(1).kind == "symbol" and peek(1).value == "=" then
                local keyTok = advance()
                advance() -- '='
                local valExpr = parseExpression(0)
                table.insert(entries, makeNode("TableEntry", entryStart, {
                    kind = "record",
                    key = keyTok.value,
                    value = valExpr,
                }))
            else
                local valExpr = parseExpression(0)
                table.insert(entries, makeNode("TableEntry", entryStart, {
                    kind = "array",
                    value = valExpr,
                }))
            end
            if not (match("symbol", ",") or match("symbol", ";")) then
                break
            end
        end
        expect("symbol", "}", "Expected '}' to close table constructor")
        return makeNode("Table", startTok, { entries = entries })
    end

    parseFunctionBody = function(startTok, isMethod)
        local generics = skipGenericParamList()
        expect("symbol", "(", "Expected '(' in function parameter list")
        local params = {}
        local isVararg = false
        if isMethod then
            table.insert(params, { name = "self", implicit = true, loc = startTok.loc })
        end
        if not check("symbol", ")") then
            while not check("eof") and not aborted do
                if match("symbol", "...") then
                    isVararg = true
                    if match("symbol", ":") then
                        parseTypeAnnotation()
                    end
                    break
                end
                local pTok = expect("ident", nil, "Expected parameter name")
                local pType = nil
                if match("symbol", ":") then
                    pType = parseTypeAnnotation()
                end
                table.insert(params, {
                    name = pTok.value,
                    typeAnnotation = pType,
                    loc = pTok.loc,
                })
                if not match("symbol", ",") then
                    break
                end
            end
        end
        expect("symbol", ")", "Expected ')' after parameter list")

        local returnType = nil
        if match("symbol", ":") then
            returnType = parseTypeAnnotation()
        end

        depth = depth + 1
        local body
        if depth > maxDepth then
            addError(startTok, "Maximum nesting depth exceeded")
            body = makeNode("Block", startTok, { statements = {} })
        else
            body = parseBlock()
        end
        depth = depth - 1
        expect("keyword", "end", "Expected 'end' to close function body")

        return {
            params = params,
            isVararg = isVararg,
            generics = generics,
            returnType = returnType,
            body = body,
        }
    end

    local function parseCallArgs()
        if match("symbol", "(") then
            local args = {}
            if not check("symbol", ")") then
                args = parseExprList()
            end
            expect("symbol", ")", "Expected ')' after function arguments")
            return args
        elseif check("symbol", "{") then
            return { parseTableConstructor() }
        elseif check("string") then
            local sTok = advance()
            return { makeNode("String", sTok, { value = sTok.value }) }
        end
        return nil
    end

    local function parseIfExpression()
        local startTok = expect("keyword", "if")
        local cond = parseExpression(0)
        expect("keyword", "then", "Expected 'then' in if-expression")
        local thenExpr = parseExpression(0)
        local elseifs = {}
        while match("keyword", "elseif") do
            local eiCond = parseExpression(0)
            expect("keyword", "then", "Expected 'then' in elseif-expression")
            local eiThen = parseExpression(0)
            table.insert(elseifs, { condition = eiCond, value = eiThen })
        end
        expect("keyword", "else", "Expected 'else' in if-expression")
        local elseExpr = parseExpression(0)
        return makeNode("IfExpr", startTok, {
            condition = cond,
            thenValue = thenExpr,
            elseifs = elseifs,
            elseValue = elseExpr,
        })
    end

    local function parsePrimaryExpr()
        local tok = peek(0)
        if check("ident") then
            advance()
            return makeNode("Identifier", tok, { name = tok.value })
        elseif match("symbol", "(") then
            local inner = parseExpression(0)
            expect("symbol", ")", "Expected ')' after parenthesized expression")
            return inner
        elseif check("number") then
            advance()
            return makeNode("Number", tok, { value = tok.value, raw = tok.raw })
        elseif check("string") then
            advance()
            return makeNode("String", tok, { value = tok.value })
        elseif check("istring") then
            advance()
            local interpParts = {}
            for _, part in ipairs(tok.value or {}) do
                if part.kind == "text" then
                    table.insert(interpParts, { kind = "text", value = part.value })
                else
                    local subRes = self:Parse("return " .. tostring(part.value), {
                        Lexer = lexer,
                        MaxNodes = 500,
                        MaxDepth = 20,
                    })
                    local subExpr = nil
                    if subRes.ast and subRes.ast.statements and subRes.ast.statements[1] then
                        local retStat = subRes.ast.statements[1]
                        subExpr = retStat.values and retStat.values[1] or nil
                    end
                    table.insert(interpParts, { kind = "expr", expr = subExpr, raw = part.value })
                end
            end
            return makeNode("InterpolatedString", tok, { parts = interpParts })
        elseif check("keyword", "true") or check("keyword", "false") then
            advance()
            return makeNode("Boolean", tok, { value = tok.value == "true" })
        elseif check("keyword", "nil") then
            advance()
            return makeNode("Nil", tok, {})
        elseif check("symbol", "...") then
            advance()
            return makeNode("Vararg", tok, {})
        elseif check("symbol", "{") then
            return parseTableConstructor()
        elseif check("keyword", "function") then
            advance()
            local fnData = parseFunctionBody(tok, false)
            return makeNode("FunctionExpr", tok, fnData)
        elseif check("keyword", "if") then
            return parseIfExpression()
        end

        addError(tok, "Unexpected token in expression: '" .. tostring(tok.value) .. "'")
        if not check("eof") then
            advance()
        end
        return makeNode("ErrorExpr", tok, { raw = tostring(tok.value) })
    end

    local function parseSuffixedExpr()
        local expr = parsePrimaryExpr()
        while not check("eof") and not aborted do
            local tok = peek(0)
            if match("symbol", ".") then
                local fieldTok = expect("ident", nil, "Expected property identifier after '.'")
                expr = makeNode("MemberExpr", tok, {
                    object = expr,
                    property = fieldTok.value,
                })
            elseif match("symbol", "[") then
                local idxExpr = parseExpression(0)
                expect("symbol", "]", "Expected ']' after index expression")
                expr = makeNode("IndexExpr", tok, {
                    object = expr,
                    index = idxExpr,
                })
            elseif match("symbol", ":") then
                local methodTok = expect("ident", nil, "Expected method identifier after ':'")
                local args = parseCallArgs()
                if not args then
                    addError(peek(0), "Expected call arguments after method ':" .. tostring(methodTok.value) .. "'")
                    args = {}
                end
                expr = makeNode("MethodCallExpr", tok, {
                    object = expr,
                    method = methodTok.value,
                    args = args,
                })
            elseif check("symbol", "(") or check("symbol", "{") or check("string") then
                -- Prevent calling across newline ambiguity only if preceded by non-callable literal
                if expr.type == "Number" or expr.type == "Boolean" or expr.type == "Nil" then
                    break
                end
                local args = parseCallArgs()
                expr = makeNode("CallExpr", tok, {
                    callee = expr,
                    args = args or {},
                })
            else
                break
            end
        end
        return expr
    end

    parseExpression = function(minPrec)
        local prec = minPrec or 0
        local left
        local tok = peek(0)

        if (tok.kind == "keyword" or tok.kind == "symbol") and UNARY_OPS[tok.value] then
            advance()
            local operand = parseExpression(8)
            left = makeNode("UnaryExpr", tok, {
                operator = tok.value,
                operand = operand,
            })
        else
            left = parseSuffixedExpr()
        end

        while not check("eof") and not aborted do
            local opTok = peek(0)
            if opTok.kind == "symbol" and opTok.value == "::" then
                advance()
                local targetType = parseTypeAnnotation()
                left = makeNode("TypeCastExpr", opTok, {
                    expr = left,
                    targetType = targetType,
                })
            else
                local opInfo = (opTok.kind == "symbol" or opTok.kind == "keyword") and BINARY_PRECEDENCE[opTok.value] or nil
                if not opInfo or opInfo.left < prec then
                    break
                end
                advance()
                local right = parseExpression(opInfo.right + 1)
                left = makeNode("BinaryExpr", opTok, {
                    operator = opTok.value,
                    left = left,
                    right = right,
                })
            end
        end

        return left
    end

    local function parseLocalStatement(startTok)
        if match("keyword", "function") then
            local nameTok = expect("ident", nil, "Expected function name after 'local function'")
            local fnData = parseFunctionBody(startTok, false)
            return makeNode("LocalFunction", startTok, {
                name = nameTok.value,
                nameLoc = nameTok.loc,
                params = fnData.params,
                isVararg = fnData.isVararg,
                generics = fnData.generics,
                returnType = fnData.returnType,
                body = fnData.body,
            })
        end

        local names = {}
        while not check("eof") and not aborted do
            local nTok = expect("ident", nil, "Expected local variable name")
            local tAnn = nil
            if match("symbol", ":") then
                tAnn = parseTypeAnnotation()
            end
            table.insert(names, {
                name = nTok.value,
                typeAnnotation = tAnn,
                loc = nTok.loc,
            })
            if not match("symbol", ",") then
                break
            end
        end

        local values = {}
        if match("symbol", "=") then
            values = parseExprList()
        end
        return makeNode("LocalDecl", startTok, {
            names = names,
            values = values,
        })
    end

    local function parseFunctionDecl(startTok)
        local baseTok = expect("ident", nil, "Expected function name")
        local target = makeNode("Identifier", baseTok, { name = baseTok.value })
        local parts = { baseTok.value }
        local isMethod = false

        while match("symbol", ".") do
            local segTok = expect("ident", nil, "Expected property name in function declaration")
            table.insert(parts, segTok.value)
            target = makeNode("MemberExpr", segTok, {
                object = target,
                property = segTok.value,
            })
        end
        if match("symbol", ":") then
            local methTok = expect("ident", nil, "Expected method name after ':'")
            table.insert(parts, ":" .. methTok.value)
            target = makeNode("MemberExpr", methTok, {
                object = target,
                property = methTok.value,
                isMethod = true,
            })
            isMethod = true
        end

        local fnData = parseFunctionBody(startTok, isMethod)
        return makeNode("FunctionDecl", startTok, {
            target = target,
            qualifiedName = table.concat(parts, "."):gsub("%.:", ":"),
            isMethod = isMethod,
            params = fnData.params,
            isVararg = fnData.isVararg,
            generics = fnData.generics,
            returnType = fnData.returnType,
            body = fnData.body,
        })
    end

    local function parseIfStatement(startTok)
        local cond = parseExpression(0)
        expect("keyword", "then", "Expected 'then' after 'if' condition")
        local thenBlock = parseBlock()
        local elseifs = {}
        while match("keyword", "elseif") do
            local eiTok = tokens[pos - 1]
            local eiCond = parseExpression(0)
            expect("keyword", "then", "Expected 'then' after 'elseif' condition")
            local eiBlock = parseBlock()
            table.insert(elseifs, makeNode("ElseIfClause", eiTok, {
                condition = eiCond,
                body = eiBlock,
            }))
        end
        local elseBlock = nil
        if match("keyword", "else") then
            elseBlock = parseBlock()
        end
        expect("keyword", "end", "Expected 'end' to close 'if' statement")
        return makeNode("If", startTok, {
            condition = cond,
            thenBody = thenBlock,
            elseifs = elseifs,
            elseBody = elseBlock,
        })
    end

    local function parseForStatement(startTok)
        local firstTok = expect("ident", nil, "Expected loop variable after 'for'")
        local firstType = nil
        if match("symbol", ":") then
            firstType = parseTypeAnnotation()
        end

        if match("symbol", "=") then
            local startExpr = parseExpression(0)
            expect("symbol", ",", "Expected ',' in numeric for loop")
            local endExpr = parseExpression(0)
            local stepExpr = nil
            if match("symbol", ",") then
                stepExpr = parseExpression(0)
            end
            expect("keyword", "do", "Expected 'do' in numeric for loop")
            local body = parseBlock()
            expect("keyword", "end", "Expected 'end' to close numeric for loop")
            return makeNode("NumericFor", startTok, {
                var = { name = firstTok.value, typeAnnotation = firstType, loc = firstTok.loc },
                startExpr = startExpr,
                endExpr = endExpr,
                stepExpr = stepExpr,
                body = body,
            })
        end

        local vars = { { name = firstTok.value, typeAnnotation = firstType, loc = firstTok.loc } }
        while match("symbol", ",") do
            local vTok = expect("ident", nil, "Expected loop variable name")
            local vType = nil
            if match("symbol", ":") then
                vType = parseTypeAnnotation()
            end
            table.insert(vars, { name = vTok.value, typeAnnotation = vType, loc = vTok.loc })
        end
        expect("keyword", "in", "Expected 'in' in generic for loop")
        local iterators = parseExprList()
        expect("keyword", "do", "Expected 'do' in generic for loop")
        local body = parseBlock()
        expect("keyword", "end", "Expected 'end' to close generic for loop")
        return makeNode("GenericFor", startTok, {
            vars = vars,
            iterators = iterators,
            body = body,
        })
    end

    local function parseTypeAlias(startTok, isExported)
        local nameTok = expect("ident", nil, "Expected type alias name")
        local generics = skipGenericParamList()
        expect("symbol", "=", "Expected '=' in type alias")
        local def = parseTypeAnnotation()
        return makeNode(isExported and "ExportTypeAlias" or "TypeAlias", startTok, {
            name = nameTok.value,
            generics = generics,
            definition = def,
        })
    end

    local function isAssignableTarget(expr)
        return expr and (expr.type == "Identifier" or expr.type == "MemberExpr" or expr.type == "IndexExpr")
    end

    parseStatement = function()
        while match("symbol", ";") do end
        if check("eof") or aborted then
            return nil
        end

        local tok = peek(0)

        -- Contextual Luau keywords: continue, type, export type
        if tok.kind == "ident" and tok.value == "continue" then
            local nxt = peek(1)
            if nxt.kind ~= "symbol" or (nxt.value ~= "=" and nxt.value ~= "(" and nxt.value ~= "." and nxt.value ~= ":" and nxt.value ~= "[") then
                advance()
                return makeNode("Continue", tok, {})
            end
        elseif tok.kind == "ident" and tok.value == "type" and peek(1).kind == "ident" then
            advance()
            return parseTypeAlias(tok, false)
        elseif tok.kind == "ident" and tok.value == "export" and peek(1).kind == "ident" and peek(1).value == "type" then
            advance()
            advance()
            return parseTypeAlias(tok, true)
        end

        if match("keyword", "local") then
            return parseLocalStatement(tok)
        elseif match("keyword", "function") then
            return parseFunctionDecl(tok)
        elseif match("keyword", "if") then
            return parseIfStatement(tok)
        elseif match("keyword", "while") then
            local cond = parseExpression(0)
            expect("keyword", "do", "Expected 'do' after 'while' condition")
            local body = parseBlock()
            expect("keyword", "end", "Expected 'end' to close 'while' loop")
            return makeNode("While", tok, { condition = cond, body = body })
        elseif match("keyword", "repeat") then
            local body = parseBlock()
            expect("keyword", "until", "Expected 'until' to close 'repeat' loop")
            local cond = parseExpression(0)
            return makeNode("Repeat", tok, { body = body, condition = cond })
        elseif match("keyword", "for") then
            return parseForStatement(tok)
        elseif match("keyword", "do") then
            local body = parseBlock()
            expect("keyword", "end", "Expected 'end' to close 'do' block")
            return makeNode("DoBlock", tok, { body = body })
        elseif match("keyword", "break") then
            return makeNode("Break", tok, {})
        elseif match("keyword", "return") then
            local values = {}
            local nxt = peek(0)
            if nxt.kind ~= "eof"
                and not (nxt.kind == "symbol" and nxt.value == ";")
                and not (nxt.kind == "keyword" and BLOCK_END_KEYWORDS[nxt.value]) then
                values = parseExprList()
            end
            match("symbol", ";")
            return makeNode("Return", tok, { values = values })
        end

        -- Expression statement: assignment, compound assignment, or call
        local expr = parseSuffixedExpr()

        if check("symbol") and COMPOUND_OPS[peek(0).value] then
            local opTok = advance()
            if not isAssignableTarget(expr) then
                addError(opTok, "Invalid target for compound assignment '" .. opTok.value .. "'")
            end
            local rhs = parseExpression(0)
            return makeNode("CompoundAssign", tok, {
                target = expr,
                operator = COMPOUND_OPS[opTok.value],
                rawOperator = opTok.value,
                value = rhs,
            })
        end

        if check("symbol", ",") or check("symbol", "=") then
            local targets = { expr }
            while match("symbol", ",") do
                table.insert(targets, parseSuffixedExpr())
            end
            for _, t in ipairs(targets) do
                if not isAssignableTarget(t) then
                    addError(tok, "Invalid assignment target")
                end
            end
            expect("symbol", "=", "Expected '=' in assignment")
            local values = parseExprList()
            return makeNode("Assign", tok, {
                targets = targets,
                values = values,
            })
        end

        if expr.type == "CallExpr" or expr.type == "MethodCallExpr" then
            return makeNode("CallStat", tok, { call = expr })
        end

        addError(tok, "Incomplete statement: expected assignment or function call near '" .. tostring(tok.value) .. "'")
        return makeNode("ErrorStat", tok, { expr = expr })
    end

    parseBlock = function()
        local startTok = peek(0)
        local stmts = {}
        while not check("eof") and not aborted do
            if check("keyword") and BLOCK_END_KEYWORDS[peek(0).value] then
                break
            end
            local beforePos = pos
            local st = parseStatement()
            if st then
                table.insert(stmts, st)
            end
            if pos == beforePos then
                -- Prevent infinite loop on malformed tokens
                if not check("eof") then
                    addError(peek(0), "Skipping unexpected token '" .. tostring(peek(0).value) .. "'")
                    advance()
                else
                    break
                end
            end
        end
        return makeNode("Block", startTok, { statements = stmts })
    end

    local rootBlock = parseBlock()
    if not check("eof") and not aborted then
        addError(peek(0), "Unexpected trailing token '" .. tostring(peek(0).value) .. "'")
    end

    return {
        ok = (#errors == 0) and (not aborted),
        partial = aborted,
        ast = rootBlock,
        comments = lexRes.comments,
        errors = errors,
        stats = {
            tokens = #tokens,
            nodes = nodeCount,
        },
    }
end

return Parser
