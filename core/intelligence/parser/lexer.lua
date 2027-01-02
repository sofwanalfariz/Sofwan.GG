local Lexer = {}
Lexer.__index = Lexer

local KEYWORDS = {
    ["and"] = true, ["break"] = true, ["do"] = true, ["else"] = true,
    ["elseif"] = true, ["end"] = true, ["false"] = true, ["for"] = true,
    ["function"] = true, ["if"] = true, ["in"] = true, ["local"] = true,
    ["nil"] = true, ["not"] = true, ["or"] = true, ["repeat"] = true,
    ["return"] = true, ["then"] = true, ["true"] = true, ["until"] = true,
    ["while"] = true,
}

local THREE_CHAR_OPS = {
    ["..."] = true,
    ["..="] = true,
    ["//="] = true,
}

local TWO_CHAR_OPS = {
    ["=="] = true, ["~="] = true, ["<="] = true, [">="] = true,
    [".."] = true, ["//"] = true, ["::"] = true, ["->"] = true,
    ["+="] = true, ["-="] = true, ["*="] = true, ["/="] = true,
    ["%="] = true, ["^="] = true,
}

local SINGLE_CHAR_SYMS = {
    ["+"] = true, ["-"] = true, ["*"] = true, ["/"] = true, ["%"] = true,
    ["^"] = true, ["#"] = true, ["<"] = true, [">"] = true, ["="] = true,
    ["("] = true, [")"] = true, ["{"] = true, ["}"] = true, ["["] = true,
    ["]"] = true, [";"] = true, [":"] = true, [","] = true, ["."] = true,
    ["?"] = true, ["|"] = true, ["&"] = true,
}

local function isAlpha(ch)
    return ch ~= "" and ch:match("^[%a_]$") ~= nil
end

local function isAlnum(ch)
    return ch ~= "" and ch:match("^[%w_]$") ~= nil
end

local function isDigit(ch)
    return ch ~= "" and ch:match("^%d$") ~= nil
end

local function isHex(ch)
    return ch ~= "" and ch:match("^[0-9a-fA-F_]$") ~= nil
end

local function matchLongBracket(src, pos)
    if src:sub(pos, pos) ~= "[" then
        return nil, nil
    end
    local j = pos + 1
    local n = #src
    while j <= n and src:sub(j, j) == "=" do
        j = j + 1
    end
    if j <= n and src:sub(j, j) == "[" then
        return j - (pos + 1), j + 1
    end
    return nil, nil
end

function Lexer.Tokenize(source, opts)
    opts = type(opts) == "table" and opts or {}
    local maxTokens = tonumber(opts.MaxTokens) or 100000
    local src = tostring(source or ""):gsub("\r\n", "\n"):gsub("\r", "\n")
    local n = #src
    local pos = 1
    local line = 1
    local col = 1

    local tokens = {}
    local comments = {}
    local errors = {}

    local function pushError(errLine, errCol, msg)
        table.insert(errors, {
            line = errLine,
            col = errCol,
            message = msg,
        })
    end

    local function advance(count)
        local step = count or 1
        for _ = 1, step do
            if pos > n then
                break
            end
            if src:sub(pos, pos) == "\n" then
                line = line + 1
                col = 1
            else
                col = col + 1
            end
            pos = pos + 1
        end
    end

    local function readLongString(eqCount, contentStart, startLine, startCol, startPos)
        local closeTok = "]" .. string.rep("=", eqCount) .. "]"
        local closeStart = src:find(closeTok, contentStart, true)
        if not closeStart then
            pushError(startLine, startCol, "Unclosed long bracket literal")
            local raw = src:sub(contentStart)
            advance(n - pos + 1)
            return raw, true
        end
        local content = src:sub(contentStart, closeStart - 1)
        if content:sub(1, 1) == "\n" then
            content = content:sub(2)
        end
        local endPos = closeStart + #closeTok - 1
        advance(endPos - pos + 1)
        return content, false
    end

    local function readQuotedString(quote, startLine, startCol)
        advance(1)
        local out = {}
        local closed = false
        while pos <= n do
            local ch = src:sub(pos, pos)
            if ch == "\\" then
                advance(1)
                if pos > n then break end
                local esc = src:sub(pos, pos)
                if esc == "n" then table.insert(out, "\n")
                elseif esc == "r" then table.insert(out, "\r")
                elseif esc == "t" then table.insert(out, "\t")
                elseif esc == "\\" then table.insert(out, "\\")
                elseif esc == "'" then table.insert(out, "'")
                elseif esc == '"' then table.insert(out, '"')
                elseif esc == "\n" then table.insert(out, "\n")
                elseif esc == "z" then
                    advance(1)
                    while pos <= n and src:sub(pos, pos):match("%s") do
                        advance(1)
                    end
                    pos = pos - 1
                elseif esc == "x" and pos + 2 <= n then
                    local hex = src:sub(pos + 1, pos + 2)
                    local num = tonumber(hex, 16)
                    if num then
                        table.insert(out, string.char(num))
                        advance(2)
                    else
                        table.insert(out, "x")
                    end
                elseif isDigit(esc) then
                    local dStr = esc
                    local extra = 0
                    while extra < 2 and pos + extra + 1 <= n and isDigit(src:sub(pos + extra + 1, pos + extra + 1)) do
                        extra = extra + 1
                        dStr = dStr .. src:sub(pos + extra, pos + extra)
                    end
                    local num = tonumber(dStr)
                    if num and num <= 255 then
                        table.insert(out, string.char(num))
                    end
                    if extra > 0 then advance(extra) end
                else
                    table.insert(out, esc)
                end
                advance(1)
            elseif ch == "\n" then
                pushError(startLine, startCol, "Unclosed string literal before newline")
                break
            elseif ch == quote then
                advance(1)
                closed = true
                break
            else
                table.insert(out, ch)
                advance(1)
            end
        end
        if not closed and #errors == 0 then
            pushError(startLine, startCol, "Unclosed string literal at EOF")
        end
        return table.concat(out)
    end

    local function readInterpolatedString(startLine, startCol)
        advance(1) -- skip opening `
        local parts = {}
        local buf = {}
        local closed = false
        while pos <= n do
            local ch = src:sub(pos, pos)
            if ch == "\\" then
                advance(1)
                if pos <= n then
                    local esc = src:sub(pos, pos)
                    if esc == "n" then table.insert(buf, "\n")
                    elseif esc == "t" then table.insert(buf, "\t")
                    else table.insert(buf, esc) end
                    advance(1)
                end
            elseif ch == "`" then
                advance(1)
                closed = true
                break
            elseif ch == "\n" then
                pushError(startLine, startCol, "Unclosed interpolated string before newline")
                break
            elseif ch == "{" then
                if #buf > 0 then
                    table.insert(parts, { kind = "text", value = table.concat(buf) })
                    buf = {}
                end
                advance(1)
                local depth = 1
                local exprStart = pos
                while pos <= n and depth > 0 do
                    local ec = src:sub(pos, pos)
                    if ec == "{" then depth = depth + 1
                    elseif ec == "}" then depth = depth - 1
                    elseif ec == '"' or ec == "'" then
                        readQuotedString(ec, line, col)
                        pos = pos - 1
                    end
                    if depth > 0 then advance(1) end
                end
                local exprSrc = src:sub(exprStart, pos - 1)
                table.insert(parts, { kind = "expr", value = exprSrc })
                if pos <= n and src:sub(pos, pos) == "}" then
                    advance(1)
                else
                    pushError(startLine, startCol, "Unclosed '{' in interpolated string")
                    break
                end
            else
                table.insert(buf, ch)
                advance(1)
            end
        end
        if #buf > 0 then
            table.insert(parts, { kind = "text", value = table.concat(buf) })
        end
        if not closed then
            pushError(startLine, startCol, "Unclosed interpolated string")
        end
        return parts
    end

    local function readNumber(startLine, startCol)
        local startPos = pos
        local c1 = src:sub(pos, pos)
        local c2 = src:sub(pos + 1, pos + 1)

        if c1 == "0" and (c2 == "x" or c2 == "X") then
            advance(2)
            while pos <= n and isHex(src:sub(pos, pos)) do
                advance(1)
            end
            local raw = src:sub(startPos, pos - 1)
            local clean = raw:gsub("_", "")
            local num = tonumber(clean)
            if not num then
                pushError(startLine, startCol, "Malformed hex number: " .. raw)
                return 0, raw
            end
            return num, raw
        elseif c1 == "0" and (c2 == "b" or c2 == "B") then
            advance(2)
            while pos <= n and src:sub(pos, pos):match("^[01_]$") do
                advance(1)
            end
            local raw = src:sub(startPos, pos - 1)
            local bits = raw:sub(3):gsub("_", "")
            local num = tonumber(bits, 2)
            if not num then
                pushError(startLine, startCol, "Malformed binary number: " .. raw)
                return 0, raw
            end
            return num, raw
        end

        while pos <= n and (isDigit(src:sub(pos, pos)) or src:sub(pos, pos) == "_") do
            advance(1)
        end
        if src:sub(pos, pos) == "." and src:sub(pos + 1, pos + 1) ~= "." then
            advance(1)
            while pos <= n and (isDigit(src:sub(pos, pos)) or src:sub(pos, pos) == "_") do
                advance(1)
            end
        end
        local exp = src:sub(pos, pos)
        if exp == "e" or exp == "E" then
            advance(1)
            local sign = src:sub(pos, pos)
            if sign == "+" or sign == "-" then
                advance(1)
            end
            while pos <= n and (isDigit(src:sub(pos, pos)) or src:sub(pos, pos) == "_") do
                advance(1)
            end
        end
        local raw = src:sub(startPos, pos - 1)
        local clean = raw:gsub("_", "")
        local num = tonumber(clean)
        if not num then
            pushError(startLine, startCol, "Malformed number: " .. raw)
            return 0, raw
        end
        return num, raw
    end

    -- Skip shebang line if present
    if src:sub(1, 2) == "#!" then
        local nl = src:find("\n", 1, true)
        if nl then advance(nl) else advance(n) end
    end

    while pos <= n do
        if #tokens >= maxTokens then
            pushError(line, col, "Token budget exceeded (" .. tostring(maxTokens) .. ")")
            break
        end

        local ch = src:sub(pos, pos)

        -- Whitespace
        if ch == " " or ch == "\t" or ch == "\n" or ch == "\f" or ch == "\v" then
            advance(1)
        -- Comments
        elseif ch == "-" and src:sub(pos + 1, pos + 1) == "-" then
            local sLine, sCol, sPos = line, col, pos
            advance(2)
            local eqCount, contentStart = matchLongBracket(src, pos)
            if eqCount ~= nil then
                local content = readLongString(eqCount, contentStart, sLine, sCol, sPos)
                table.insert(comments, {
                    kind = "block",
                    value = content,
                    loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
                })
            else
                local cStart = pos
                while pos <= n and src:sub(pos, pos) ~= "\n" do
                    advance(1)
                end
                table.insert(comments, {
                    kind = "line",
                    value = src:sub(cStart, pos - 1),
                    loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
                })
            end
        -- Strings (quoted)
        elseif ch == '"' or ch == "'" then
            local sLine, sCol, sPos = line, col, pos
            local val = readQuotedString(ch, sLine, sCol)
            table.insert(tokens, {
                kind = "string",
                value = val,
                loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
            })
        -- Interpolated strings (Luau backtick)
        elseif ch == "`" then
            local sLine, sCol, sPos = line, col, pos
            local parts = readInterpolatedString(sLine, sCol)
            table.insert(tokens, {
                kind = "istring",
                value = parts,
                loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
            })
        -- Long bracket string
        elseif ch == "[" and (src:sub(pos + 1, pos + 1) == "[" or src:sub(pos + 1, pos + 1) == "=") then
            local sLine, sCol, sPos = line, col, pos
            local eqCount, contentStart = matchLongBracket(src, pos)
            if eqCount ~= nil then
                local val = readLongString(eqCount, contentStart, sLine, sCol, sPos)
                table.insert(tokens, {
                    kind = "string",
                    value = val,
                    loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
                })
            else
                advance(1)
                table.insert(tokens, {
                    kind = "symbol",
                    value = "[",
                    loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
                })
            end
        -- Numbers (including .5)
        elseif isDigit(ch) or (ch == "." and isDigit(src:sub(pos + 1, pos + 1))) then
            local sLine, sCol, sPos = line, col, pos
            local num, raw = readNumber(sLine, sCol)
            table.insert(tokens, {
                kind = "number",
                value = num,
                raw = raw,
                loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
            })
        -- Identifiers / Keywords
        elseif isAlpha(ch) then
            local sLine, sCol, sPos = line, col, pos
            while pos <= n and isAlnum(src:sub(pos, pos)) do
                advance(1)
            end
            local word = src:sub(sPos, pos - 1)
            table.insert(tokens, {
                kind = KEYWORDS[word] and "keyword" or "ident",
                value = word,
                loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
            })
        else
            local sLine, sCol, sPos = line, col, pos
            local t3 = src:sub(pos, pos + 2)
            local t2 = src:sub(pos, pos + 1)
            if THREE_CHAR_OPS[t3] then
                advance(3)
                table.insert(tokens, {
                    kind = "symbol",
                    value = t3,
                    loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
                })
            elseif TWO_CHAR_OPS[t2] then
                advance(2)
                table.insert(tokens, {
                    kind = "symbol",
                    value = t2,
                    loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
                })
            elseif SINGLE_CHAR_SYMS[ch] then
                advance(1)
                table.insert(tokens, {
                    kind = "symbol",
                    value = ch,
                    loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
                })
            else
                pushError(sLine, sCol, "Unexpected character: " .. tostring(ch))
                advance(1)
            end
        end
    end

    table.insert(tokens, {
        kind = "eof",
        value = "<eof>",
        loc = { line = line, col = col, startPos = pos, endPos = pos },
    })

    return {
        tokens = tokens,
        comments = comments,
        errors = errors,
    }
end

return Lexer
