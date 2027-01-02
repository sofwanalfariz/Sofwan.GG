local SmartAnalyzer = {}
SmartAnalyzer.__index = SmartAnalyzer

-- Static 3-stage script analyzer:
--   Stage 1: Logic Detection (variables, functions, property sinks, guards, mode checks)
--   Stage 2: Control Mapping (Slider, Toggle, Button, Dropdown, Input + confidence/uncertainty)
--   Stage 3: UI Descriptor Generation (bindings prepared without executing source code)

local NUMERIC_PROPERTY_SPECS = {
    jumppower = { label = "Jump Power", min = 0, max = 300, step = 1, default = 50 },
    jumpheight = { label = "Jump Height", min = 0, max = 100, step = 0.5, default = 7.2 },
    walkspeed = { label = "Walk Speed", min = 0, max = 300, step = 1, default = 16 },
    fieldofview = { label = "Field of View", min = 30, max = 120, step = 1, default = 70 },
    gravity = { label = "Gravity", min = 0, max = 400, step = 1, default = 196.2 },
    clocktime = { label = "Clock Time", min = 0, max = 24, step = 0.5, default = 12 },
    brightness = { label = "Brightness", min = 0, max = 10, step = 0.1, default = 2 },
    fogend = { label = "Fog End", min = 100, max = 100000, step = 500, default = 100000 },
    fogstart = { label = "Fog Start", min = 0, max = 50000, step = 100, default = 0 },
    hipheight = { label = "Hip Height", min = 0, max = 50, step = 0.5, default = 0 },
    transparency = { label = "Transparency", min = 0, max = 1, step = 0.05, default = 0 },
    maxslopeangle = { label = "Max Slope Angle", min = 0, max = 89, step = 1, default = 89 },
}

local BOOL_PROPERTIES = {
    cancollide = true,
    anchored = true,
    globalshadows = true,
    autojumpenabled = true,
}

local CONTROL_NAME_BOUNDS = {
    { key = "jumppower", label = "Jump Power", min = 0, max = 300, step = 1 },
    { key = "jumpheight", label = "Jump Height", min = 0, max = 100, step = 0.5 },
    { key = "jump", label = "Jump Power", min = 0, max = 300, step = 1 },
    { key = "walkspeed", label = "Walk Speed", min = 0, max = 300, step = 1 },
    { key = "flyspeed", label = "Fly Speed", min = 10, max = 300, step = 1 },
    { key = "speed", label = "Speed", min = 0, max = 300, step = 1 },
    { key = "fov", label = "Field of View", min = 30, max = 120, step = 1 },
    { key = "gravity", label = "Gravity", min = 0, max = 400, step = 1 },
    { key = "delay", label = "Delay", min = 0.05, max = 10, step = 0.05 },
    { key = "interval", label = "Interval", min = 0.05, max = 10, step = 0.05 },
    { key = "range", label = "Range", min = 5, max = 500, step = 5 },
    { key = "distance", label = "Distance", min = 5, max = 500, step = 5 },
    { key = "radius", label = "Radius", min = 5, max = 300, step = 5 },
    { key = "multiplier", label = "Multiplier", min = 0.5, max = 10, step = 0.1 },
    { key = "scale", label = "Scale", min = 0.1, max = 5, step = 0.1 },
    { key = "brightness", label = "Brightness", min = 0, max = 10, step = 0.1 },
}

local INTERNAL_CONST_NAMES = {
    i = true, j = true, k = true, n = true, idx = true, index = true, count = true,
    len = true, length = true, tries = true, retries = true, maxretries = true,
    max_retries = true, attempt = true, attempts = true, version = true, ver = true,
    status = true, code = true, err = true, ok = true, res = true, result = true,
    pos = true, offset = true, size = true, cap = true, limit = true, pi = true,
    dt = true, tick = true, last = true, prev = true, curr = true, current = true,
    temp = true, tmp = true,
}

local HELPER_FN_PREFIXES = {
    "get", "find", "is", "has", "check", "calc", "compute", "format",
    "parse", "trim", "split", "clamp", "lerp", "round", "log", "warn",
    "debug", "helper", "util", "internal", "encode", "decode",
}

local ACTION_BODY_SIGNALS = {
    "Humanoid", "HumanoidRootPart", "Character", "CFrame", "Velocity",
    "AssemblyLinearVelocity", "BodyVelocity", "BodyGyro", "LinearVelocity",
    "CanCollide", "Lighting", "Workspace", "Teleport", "Camera",
    "FireServer", "InvokeServer", "ChangeState", "Jump", "VirtualUser",
    "RunService", "UserInputService", "StarterGui",
}

local EVENT_LOOP_SIGNALS = {
    "RenderStepped", "Heartbeat", "Stepped", "JumpRequest",
    "CharacterAdded", "InputBegan", "Idled", "while ", "repeat",
}

local TEXT_INPUT_KEYWORDS = {
    "target", "player", "name", "key", "text", "msg", "message",
    "query", "search", "item", "weapon", "quest",
}

local function trim(s)
    return (tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function escapePat(s)
    return (tostring(s or ""):gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1"))
end

local function slugify(raw)
    local s = string.lower(tostring(raw or "")):gsub("[^a-z0-9]+", "_"):gsub("^_+", ""):gsub("_+$", "")
    return s ~= "" and s or "ctrl"
end

local function prettifyLabel(raw)
    local s = tostring(raw or "")
    local prefixes = { "^[Ss][Ee][Tt]_?", "^[Tt][Oo][Gg][Gg][Ll][Ee]_?", "^[Uu][Pp][Dd][Aa][Tt][Ee]_?", "^[Cc][Hh][Aa][Nn][Gg][Ee]_?", "^[Aa][Pp][Pp][Ll][Yy]_?" }
    for _, pref in ipairs(prefixes) do
        local stripped = s:gsub(pref, "")
        if stripped ~= "" and stripped ~= s then
            s = stripped
            break
        end
    end
    s = s:gsub("([a-z0-9])([A-Z])", "%1 %2")
    s = s:gsub("[_%-]+", " ")
    s = trim(s)
    if s == "" then
        s = trim(tostring(raw or "Control"):gsub("[_%-]+", " "))
    end
    s = s:gsub("(%a)([%w']*)", function(a, b)
        return string.upper(a) .. b
    end)
    return s ~= "" and s or "Control"
end

local function stripCommentsPreserveStrings(src)
    local text = tostring(src or ""):gsub("\r\n", "\n"):gsub("\r", "\n")
    local out = {}
    local i = 1
    local n = #text

    while i <= n do
        local ch = text:sub(i, i)
        if ch == "-" and i + 1 <= n and text:sub(i + 1, i + 1) == "-" then
            if i + 2 <= n and text:sub(i + 2, i + 2) == "[" then
                local j = i + 3
                while j <= n and text:sub(j, j) == "=" do
                    j = j + 1
                end
                if j <= n and text:sub(j, j) == "[" then
                    local closeTok = "]" .. string.rep("=", j - i - 3) .. "]"
                    local closeStart = text:find(closeTok, j + 1, true)
                    if not closeStart then
                        break
                    end
                    local seg = text:sub(i, closeStart + #closeTok - 1)
                    local _, nlCount = seg:gsub("\n", "")
                    if nlCount > 0 then
                        table.insert(out, string.rep("\n", nlCount))
                    end
                    i = closeStart + #closeTok
                else
                    local nl = text:find("\n", i + 2, true)
                    if not nl then break end
                    i = nl
                end
            else
                local nl = text:find("\n", i + 2, true)
                if not nl then break end
                i = nl
            end
        elseif ch == '"' or ch == "'" then
            local q = ch
            local startIdx = i
            i = i + 1
            while i <= n do
                local c = text:sub(i, i)
                if c == "\\" then
                    i = i + 2
                elseif c == q then
                    i = i + 1
                    break
                else
                    i = i + 1
                end
            end
            table.insert(out, text:sub(startIdx, i - 1))
        else
            table.insert(out, ch)
            i = i + 1
        end
    end
    return table.concat(out)
end

local function parseLiteral(rawVal)
    local t = trim(rawVal)
    if t == "true" then return "boolean", true end
    if t == "false" then return "boolean", false end
    local dq = t:match('^"(.-)"$')
    if dq ~= nil then return "string", dq end
    local sq = t:match("^'(.-)'$")
    if sq ~= nil then return "string", sq end
    local num = tonumber(t)
    if num ~= nil then return "number", num end
    return nil, nil
end

local function containsAny(haystack, needles)
    for _, needle in ipairs(needles) do
        if haystack:find(needle, 1, true) then
            return true
        end
    end
    return false
end

local function countWordUses(code, ident)
    local pat = "%f[%w_]" .. escapePat(ident) .. "%f[^%w_]"
    local count = 0
    for _ in code:gmatch(pat) do
        count = count + 1
    end
    return count
end

local function hasWord(code, ident)
    return code:find("%f[%w_]" .. escapePat(ident) .. "%f[^%w_]") ~= nil
end

local function findClampBounds(code, ident)
    local pat = "math%.clamp%s*%(%s*" .. escapePat(ident) .. "%s*,%s*(%-?%d+%.?%d*)%s*,%s*(%-?%d+%.?%d*)"
    local loStr, hiStr = code:match(pat)
    if not loStr then
        pat = "math%.clamp%s*%(%s*tonumber%s*%(%s*" .. escapePat(ident) .. "%s*%)%s*,%s*(%-?%d+%.?%d*)%s*,%s*(%-?%d+%.?%d*)"
        loStr, hiStr = code:match(pat)
    end
    local lo, hi = tonumber(loStr), tonumber(hiStr)
    if lo and hi and hi > lo then
        return lo, hi
    end
    return nil, nil
end

local function extractModeOptions(code, varRef)
    local opts = {}
    local seen = {}
    local esc = escapePat(varRef)
    local patterns = {
        "%f[%w_]" .. esc .. "%s*==%s*\"([^\"\n]+)\"",
        "%f[%w_]" .. esc .. "%s*==%s*'([^'\n]+)'",
        "\"([^\"\n]+)\"%s*==%s*" .. esc .. "%f[^%w_]",
        "'([^'\n]+)'%s*==%s*" .. esc .. "%f[^%w_]",
    }
    for _, pat in ipairs(patterns) do
        for opt in code:gmatch(pat) do
            local clean = trim(opt)
            if clean ~= "" and not seen[clean] then
                seen[clean] = true
                table.insert(opts, clean)
            end
        end
    end
    return opts
end

local function detectPropertySinks(code)
    local sinks = {}
    for prop, rhs in code:gmatch("%.([%a_][%w_]*)%s*=%s*([^\n;]+)") do
        local low = string.lower(prop)
        if NUMERIC_PROPERTY_SPECS[low] or BOOL_PROPERTIES[low] then
            table.insert(sinks, {
                property = prop,
                propLow = low,
                rhs = trim(rhs),
            })
        end
    end
    return sinks
end

local function extractFunctions(code)
    local functions = {}
    local lines = {}
    local lineOffsets = {}
    local cursor = 1
    for line in (code .. "\n"):gmatch("(.-)\n") do
        table.insert(lines, line)
        table.insert(lineOffsets, cursor)
        cursor = cursor + #line + 1
    end

    local headers = {}
    for lineIdx, line in ipairs(lines) do
        local loc, fname, params = line:match("^[ \t]*(local%s+)function%s+([%a_][%w_%.:]*)%s*%(([^)]*)%)")
        if not fname then
            fname, params = line:match("^[ \t]*function%s+([%a_][%w_%.:]*)%s*%(([^)]*)%)")
            loc = nil
        end
        if not fname then
            loc, fname, params = line:match("^[ \t]*(local%s+)([%a_][%w_%.]*)%s*=%s*function%s*%(([^)]*)%)")
        end
        if not fname then
            fname, params = line:match("^[ \t]*([%a_][%w_%.]*)%s*=%s*function%s*%(([^)]*)%)")
            loc = nil
        end

        if fname then
            local headerStart = lineOffsets[lineIdx]
            local headerEnd = headerStart + #line
            table.insert(headers, {
                name = fname,
                isLocal = loc ~= nil,
                paramsRaw = params or "",
                startPos = headerStart,
                headerEnd = headerEnd,
                line = lineIdx,
            })
        end
    end

    for _, h in ipairs(headers) do
        local params = {}
        for p in h.paramsRaw:gmatch("[^,]+") do
            local cleanP = trim(p:gsub(":.*$", ""))
            if cleanP ~= "" and cleanP ~= "..." then
                table.insert(params, cleanP)
            end
        end

        -- Balance block depth from headerEnd to find matching `end`
        local depth = 1
        local pendingLoopDo = 0
        local bodyEnd = #code
        local pos = h.headerEnd
        while pos <= #code do
            local s, e, word = code:find("([%a_][%w_]*)", pos)
            if not s then
                break
            end
            local prevChar = s > 1 and code:sub(s - 1, s - 1) or " "
            if prevChar ~= "." and prevChar ~= ":" then
                if word == "for" or word == "while" then
                    pendingLoopDo = pendingLoopDo + 1
                    depth = depth + 1
                elseif word == "do" then
                    if pendingLoopDo > 0 then
                        pendingLoopDo = pendingLoopDo - 1
                    else
                        depth = depth + 1
                    end
                elseif word == "function" or word == "repeat" then
                    depth = depth + 1
                elseif word == "if" then
                    local before = trim(code:sub(math.max(1, s - 20), s - 1))
                    local lastCh = before:sub(-1)
                    local isExprIf = lastCh == "=" or lastCh == "(" or lastCh == "," or lastCh == "{"
                        or before:match("return$") ~= nil or before:match("and$") ~= nil
                        or before:match("or$") ~= nil or before:match("not$") ~= nil
                    if not isExprIf then
                        depth = depth + 1
                    end
                elseif word == "end" or word == "until" then
                    depth = depth - 1
                    if depth == 0 then
                        bodyEnd = s - 1
                        break
                    end
                end
            end
            pos = e + 1
        end

        local body = code:sub(h.headerEnd, bodyEnd)
        table.insert(functions, {
            name = h.name,
            isLocal = h.isLocal,
            params = params,
            body = body,
            startPos = h.startPos,
            endPos = bodyEnd,
            line = h.line,
        })
    end

    return functions
end

local function extractTopLevelVars(code, functions)
    local function inFunction(pos)
        for _, f in ipairs(functions) do
            if pos >= f.startPos and pos <= f.endPos then
                return true
            end
        end
        return false
    end

    local vars = {}
    local seen = {}
    local cursor = 1
    local lineNo = 0

    for line in (code .. "\n"):gmatch("(.-)\n") do
        lineNo = lineNo + 1
        local startPos = cursor
        cursor = cursor + #line + 1

        if not inFunction(startPos) then
            local loc, vname, rawVal = line:match("^[ \t]*(local%s+)([%a_][%w_]*)%s*=%s*(.-)[ \t]*$")
            if not vname then
                vname, rawVal = line:match("^[ \t]*([%a_][%w_]*)%s*=%s*(.-)[ \t]*$")
                loc = nil
            end
            if vname and rawVal then
                local vtype, parsed = parseLiteral(rawVal)
                if vtype and not seen[vname] then
                    seen[vname] = true
                    table.insert(vars, {
                        name = vname,
                        table = nil,
                        ref = vname,
                        isLocal = loc ~= nil,
                        valueType = vtype,
                        default = parsed,
                        line = lineNo,
                    })
                end
            end
        end
    end

    -- Config-style table literals: `local Config = { Speed = 100, Enabled = false }`
    local pos = 1
    while pos <= #code do
        local s, e, loc, tname, tbody = code:find("\n?[ \t]*(local%s*)([%a_][%w_]*)%s*=%s*{([^{}]*)}", pos)
        if not s then
            break
        end
        if not inFunction(s) and string.lower(tname) ~= "elements" then
            for fname, fval in tbody:gmatch("([%a_][%w_]*)%s*=%s*([^,\n}]+)") do
                local vtype, parsed = parseLiteral(fval)
                local ref = tname .. "." .. fname
                if vtype and not seen[ref] then
                    seen[ref] = true
                    table.insert(vars, {
                        name = fname,
                        table = tname,
                        ref = ref,
                        isLocal = trim(loc) == "local",
                        valueType = vtype,
                        default = parsed,
                        line = 0,
                    })
                end
            end
        end
        pos = e + 1
    end

    return vars
end

local function inferNumericBounds(varName, fnName, defaultVal, code)
    local hay = string.lower(tostring(varName or "") .. " " .. tostring(fnName or ""))
    for _, spec in ipairs(CONTROL_NAME_BOUNDS) do
        if hay:find(spec.key, 1, true) then
            local lo, hi = spec.min, spec.max
            if defaultVal > hi then hi = math.max(hi, math.floor(defaultVal * 2)) end
            if defaultVal < lo then lo = math.min(lo, defaultVal) end
            return spec.label, lo, hi, spec.step, 0.76, { "semantic:" .. spec.key }
        end
    end
    local lo, hi = findClampBounds(code, varName)
    if lo and hi then
        local step = (hi - lo) >= 10 and 1 or 0.1
        return prettifyLabel(varName), lo, hi, step, 0.78, { "clamp:" .. tostring(lo) .. ".." .. tostring(hi) }
    end
    return nil
end

local function startsWithHelperPrefix(lowName)
    for _, pref in ipairs(HELPER_FN_PREFIXES) do
        if lowName:sub(1, #pref) == pref then
            return true
        end
    end
    return false
end

local function hasTopLevelReturnStatement(code, functions)
    local function inFunction(pos)
        for _, f in ipairs(functions) do
            if pos >= f.startPos and pos <= f.endPos then
                return true
            end
        end
        return false
    end
    local pos = 1
    while pos <= #code do
        local s, e = code:find("%f[%w_]return%f[^%w_]", pos)
        if not s then break end
        if not inFunction(s) then
            return true
        end
        pos = e + 1
    end
    return false
end

function SmartAnalyzer.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _logger = deps.Logger,
        _intelligence = deps.IntelligenceEngine,
    }, SmartAnalyzer)
end

function SmartAnalyzer:AnalyzeDeep(rawSource, opts)
    if self._intelligence and type(self._intelligence.Analyze) == "function" then
        return self._intelligence:Analyze(rawSource, opts)
    end
    return nil
end

-- Stage 1: Logic Detection (pure static, NEVER executes code)
function SmartAnalyzer:DetectLogic(rawSource)
    local code = stripCommentsPreserveStrings(rawSource)
    local functions = extractFunctions(code)
    local variables = extractTopLevelVars(code, functions)
    local propertySinks = detectPropertySinks(code)
    local hasTopReturn = hasTopLevelReturnStatement(code, functions)

    return {
        code = code,
        functions = functions,
        variables = variables,
        propertySinks = propertySinks,
        hasTopLevelReturn = hasTopReturn,
    }
end

-- Stage 2: Control Mapping (logic relationships -> Slider / Toggle / Button / Dropdown / Input)
function SmartAnalyzer:MapControls(logic)
    local code = logic.code
    local functions = logic.functions
    local variables = logic.variables
    local allSinks = logic.propertySinks

    local controls = {}
    local consumedVars = {}
    local consumedProps = {}

    -- 2A: Functions (Setters, Toggles, Action Buttons)
    for _, fn in ipairs(functions) do
        local fname = fn.name
        local shortName = fname:match("([^%.:]+)$") or fname
        local lowName = string.lower(shortName)
        local body = fn.body
        local params = fn.params
        local fnSinks = detectPropertySinks(body)
        local mapped = false

        if #params == 1 then
            local param = params[1]
            local matchedProp = nil
            for _, sink in ipairs(fnSinks) do
                if hasWord(sink.rhs, param) then
                    matchedProp = sink
                    break
                end
            end

            if matchedProp and NUMERIC_PROPERTY_SPECS[matchedProp.propLow] then
                local spec = NUMERIC_PROPERTY_SPECS[matchedProp.propLow]
                local lo, hi, step = spec.min, spec.max, spec.step
                local cLo, cHi = findClampBounds(body, param)
                if cLo and cHi then lo, hi = cLo, cHi end

                local defaultVal = spec.default
                local linkedVar = nil
                local evidence = { "func:" .. shortName .. "(" .. param .. ")->" .. matchedProp.property }

                for _, v in ipairs(variables) do
                    if v.valueType == "number" then
                        local vlow = string.lower(v.name)
                        local callsWithVar = code:find("%f[%w_]" .. escapePat(shortName) .. "%s*%(%s*" .. escapePat(v.name) .. "%s*%)") ~= nil
                        if matchedProp.propLow:find(vlow, 1, true)
                            or vlow:find(matchedProp.propLow, 1, true)
                            or lowName:find(vlow, 1, true)
                            or callsWithVar then
                            defaultVal = v.default
                            linkedVar = v.ref
                            consumedVars[v.ref] = true
                            table.insert(evidence, "var:" .. v.ref .. "=" .. tostring(defaultVal))
                            break
                        end
                    end
                end

                if defaultVal > hi then hi = math.max(hi, math.floor(defaultVal * 2)) end
                if defaultVal < lo then lo = math.min(lo, defaultVal) end
                consumedProps[matchedProp.propLow] = true

                table.insert(controls, {
                    id = slugify(spec.label),
                    title = spec.label,
                    type = "Slider",
                    min = lo,
                    max = hi,
                    step = step,
                    default = defaultVal,
                    confidence = 0.95,
                    uncertain = false,
                    evidence = evidence,
                    binding = {
                        kind = "function_param",
                        funcName = fname,
                        varName = linkedVar,
                        property = matchedProp.property,
                    },
                })
                mapped = true
            end

            if not mapped then
                -- Setter function assigning a controllable variable
                for _, v in ipairs(variables) do
                    local assignPat = "%f[%w_]" .. escapePat(v.ref) .. "%s*=%s*" .. escapePat(param) .. "%f[^%w_]"
                    local assignNumPat = "%f[%w_]" .. escapePat(v.ref) .. "%s*=%s*tonumber%s*%(%s*" .. escapePat(param) .. "%s*%)"
                    if body:find(assignPat) or body:find(assignNumPat) then
                        if v.valueType == "number" then
                            local label, lo, hi, step, conf, ev = inferNumericBounds(v.name, shortName, v.default, code)
                            if label then
                                consumedVars[v.ref] = true
                                local fullEv = { "func:" .. shortName .. "(" .. param .. ")->" .. v.ref }
                                for _, eItem in ipairs(ev) do table.insert(fullEv, eItem) end
                                table.insert(controls, {
                                    id = slugify(label),
                                    title = label,
                                    type = "Slider",
                                    min = lo,
                                    max = hi,
                                    step = step,
                                    default = v.default,
                                    confidence = math.min(0.92, conf + 0.1),
                                    uncertain = conf < 0.70,
                                    evidence = fullEv,
                                    binding = { kind = "function_param", funcName = fname, varName = v.ref },
                                })
                                mapped = true
                            end
                        elseif v.valueType == "boolean" then
                            local label = prettifyLabel(shortName)
                            consumedVars[v.ref] = true
                            table.insert(controls, {
                                id = slugify(label),
                                title = label,
                                type = "Toggle",
                                default = v.default == true,
                                confidence = 0.90,
                                uncertain = false,
                                evidence = { "func:" .. shortName .. "(" .. param .. ")->bool:" .. v.ref },
                                binding = { kind = "function_param", funcName = fname, varName = v.ref },
                            })
                            mapped = true
                        elseif v.valueType == "string" then
                            local opts = extractModeOptions(code, v.ref)
                            if #opts >= 2 then
                                local hasDef = false
                                for _, o in ipairs(opts) do
                                    if o == v.default then hasDef = true break end
                                end
                                if v.default ~= "" and not hasDef then
                                    table.insert(opts, 1, v.default)
                                end
                                local label = prettifyLabel(shortName)
                                consumedVars[v.ref] = true
                                table.insert(controls, {
                                    id = slugify(label),
                                    title = label,
                                    type = "Dropdown",
                                    options = opts,
                                    default = v.default ~= "" and v.default or opts[1],
                                    confidence = 0.92,
                                    uncertain = false,
                                    evidence = { "func:" .. shortName .. "(" .. param .. ")->mode:" .. v.ref },
                                    binding = { kind = "function_param", funcName = fname, varName = v.ref },
                                })
                                mapped = true
                            end
                        end
                        break
                    end
                end
            end

            if not mapped then
                local hasBranchOnParam = body:find("%f[%w_]if%s+" .. escapePat(param) .. "%f[^%w_]") ~= nil
                    or body:find("%f[%w_]if%s+not%s+" .. escapePat(param) .. "%f[^%w_]") ~= nil
                if hasBranchOnParam and containsAny(body, ACTION_BODY_SIGNALS) then
                    local label = prettifyLabel(shortName)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Toggle",
                        default = false,
                        confidence = 0.80,
                        uncertain = false,
                        evidence = { "func:" .. shortName .. "(" .. param .. ")->branch+action" },
                        binding = { kind = "function_param", funcName = fname },
                    })
                end
            end
        elseif #params == 0 then
            if not startsWithHelperPrefix(lowName) then
                if containsAny(body, ACTION_BODY_SIGNALS) or #fnSinks > 0 then
                    local label = prettifyLabel(shortName)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Button",
                        confidence = 0.86,
                        uncertain = false,
                        evidence = { "func:" .. shortName .. "()->action" },
                        binding = { kind = "function_call", funcName = fname },
                    })
                end
            end
        end
    end

    -- 2B: Remaining Variables validated by real logic usage
    for _, v in ipairs(variables) do
        local vref = v.ref
        local vlow = string.lower(v.name)
        if not consumedVars[vref] and not INTERNAL_CONST_NAMES[vlow] then
            local uses = countWordUses(code, vref) - 1
            if v.table then
                local dotUses = countWordUses(code, v.name) - 1
                if dotUses > uses then uses = dotUses end
            end

            if v.valueType == "boolean" then
                local esc = escapePat(vref)
                local gatesBranch = code:find("%f[%w_]if[^\n]*%f[%w_]" .. esc .. "%f[^%w_]") ~= nil
                    or code:find("%f[%w_]elseif[^\n]*%f[%w_]" .. esc .. "%f[^%w_]") ~= nil
                    or code:find("%f[%w_]while[^\n]*%f[%w_]" .. esc .. "%f[^%w_]") ~= nil
                    or code:find("%f[%w_]until[^\n]*%f[%w_]" .. esc .. "%f[^%w_]") ~= nil
                    or code:find("%f[%w_]not%s+" .. esc .. "%f[^%w_]") ~= nil
                local hasLoopOrEvent = containsAny(code, EVENT_LOOP_SIGNALS)
                local setsProp = false
                for _, s in ipairs(allSinks) do
                    if hasWord(s.rhs, vref) then setsProp = true break end
                end

                if gatesBranch or setsProp then
                    local conf = (hasLoopOrEvent or setsProp) and 0.90 or 0.78
                    local ev = { "var:" .. vref .. "=bool" }
                    if gatesBranch then table.insert(ev, "logic:branch_or_loop_guard") end
                    if setsProp then table.insert(ev, "logic:property_sink") end
                    if hasLoopOrEvent then table.insert(ev, "logic:event_or_loop") end
                    local label = prettifyLabel(v.name)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Toggle",
                        default = v.default == true,
                        confidence = conf,
                        uncertain = conf < 0.70,
                        evidence = ev,
                        binding = { kind = "variable", varName = vref },
                    })
                elseif uses > 0 then
                    -- Boolean referenced without gating any logic -> mark uncertain!
                    local label = prettifyLabel(v.name)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Toggle",
                        default = v.default == true,
                        confidence = 0.40,
                        uncertain = true,
                        evidence = { "var:" .. vref .. "=bool", "uncertain:no_branch_or_loop_guard" },
                        binding = { kind = "variable", varName = vref },
                    })
                end
            elseif v.valueType == "number" then
                local linkedProp = nil
                for _, sink in ipairs(allSinks) do
                    if NUMERIC_PROPERTY_SPECS[sink.propLow] and hasWord(sink.rhs, vref) then
                        linkedProp = sink
                        break
                    end
                end
                local usedInWait = code:find("wait%s*%(%s*" .. escapePat(vref) .. "%f[^%w_]") ~= nil
                local cLo, cHi = findClampBounds(code, vref)
                local hasNameHint = false
                for _, spec in ipairs(CONTROL_NAME_BOUNDS) do
                    if vlow:find(spec.key, 1, true) then hasNameHint = true break end
                end
                local usedInRbx = uses > 0 and containsAny(code, ACTION_BODY_SIGNALS) and hasNameHint

                if linkedProp and not consumedProps[linkedProp.propLow] then
                    local spec = NUMERIC_PROPERTY_SPECS[linkedProp.propLow]
                    local lo, hi, step = spec.min, spec.max, spec.step
                    if cLo and cHi then lo, hi = cLo, cHi end
                    local val = v.default
                    if val > hi then hi = math.max(hi, math.floor(val * 2)) end
                    if val < lo then lo = math.min(lo, val) end
                    consumedProps[linkedProp.propLow] = true
                    table.insert(controls, {
                        id = slugify(spec.label),
                        title = spec.label,
                        type = "Slider",
                        min = lo,
                        max = hi,
                        step = step,
                        default = val,
                        confidence = 0.93,
                        uncertain = false,
                        evidence = { "var:" .. vref .. "=" .. tostring(val), "logic:assigns->" .. linkedProp.property },
                        binding = { kind = "variable", varName = vref, property = linkedProp.property },
                    })
                elseif usedInWait then
                    local val = v.default
                    local lo = cLo or 0.05
                    local hi = cHi or math.max(5, val * 3)
                    local label = prettifyLabel(v.name)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Slider",
                        min = lo,
                        max = hi,
                        step = 0.05,
                        default = val,
                        confidence = 0.85,
                        uncertain = false,
                        evidence = { "var:" .. vref .. "=" .. tostring(val), "logic:wait_delay" },
                        binding = { kind = "variable", varName = vref },
                    })
                elseif (cLo and cHi) or usedInRbx then
                    local label, lo, hi, step, conf, ev = inferNumericBounds(v.name, v.name, v.default, code)
                    if label then
                        if cLo and cHi then
                            lo, hi = cLo, cHi
                            conf = math.max(conf, 0.85)
                            table.insert(ev, "logic:clamp")
                        end
                        table.insert(ev, 1, "var:" .. vref .. "=" .. tostring(v.default))
                        table.insert(controls, {
                            id = slugify(label),
                            title = label,
                            type = "Slider",
                            min = lo,
                            max = hi,
                            step = step,
                            default = v.default,
                            confidence = conf,
                            uncertain = conf < 0.70,
                            evidence = ev,
                            binding = { kind = "variable", varName = vref },
                        })
                    end
                end
            elseif v.valueType == "string" then
                local opts = extractModeOptions(code, vref)
                if #opts >= 2 then
                    local hasDef = false
                    for _, o in ipairs(opts) do
                        if o == v.default then hasDef = true break end
                    end
                    if v.default ~= "" and not hasDef then
                        table.insert(opts, 1, v.default)
                    end
                    local label = prettifyLabel(v.name)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Dropdown",
                        options = opts,
                        default = v.default ~= "" and v.default or opts[1],
                        confidence = 0.92,
                        uncertain = false,
                        evidence = { "var:" .. vref .. "='" .. tostring(v.default) .. "'", "logic:mode_comparisons" },
                        binding = { kind = "variable", varName = vref },
                    })
                elseif uses > 0 and containsAny(vlow, TEXT_INPUT_KEYWORDS) then
                    local label = prettifyLabel(v.name)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Input",
                        default = tostring(v.default),
                        placeholder = "Enter " .. string.lower(label) .. "...",
                        confidence = 0.74,
                        uncertain = false,
                        evidence = { "var:" .. vref .. "=string", "logic:text_param" },
                        binding = { kind = "variable", varName = vref },
                    })
                end
            end
        end
    end

    -- 2C: Direct literal numeric property assignments (e.g. `Humanoid.JumpPower = 100`)
    for _, sink in ipairs(allSinks) do
        if not consumedProps[sink.propLow] and NUMERIC_PROPERTY_SPECS[sink.propLow] then
            local numVal = tonumber(sink.rhs)
            if numVal then
                local spec = NUMERIC_PROPERTY_SPECS[sink.propLow]
                local lo, hi = spec.min, spec.max
                if numVal > hi then hi = math.max(hi, math.floor(numVal * 2)) end
                if numVal < lo then lo = math.min(lo, numVal) end
                consumedProps[sink.propLow] = true
                table.insert(controls, {
                    id = slugify(spec.label),
                    title = spec.label,
                    type = "Slider",
                    min = lo,
                    max = hi,
                    step = spec.step,
                    default = numVal,
                    confidence = 0.82,
                    uncertain = false,
                    evidence = { "logic:direct_property->" .. sink.property .. "=" .. tostring(numVal) },
                    binding = { kind = "property", property = sink.property },
                })
            end
        end
    end

    -- Deduplicate IDs
    local seenIds = {}
    for _, ctrl in ipairs(controls) do
        local cid = ctrl.id
        if seenIds[cid] then
            local idx = 2
            while seenIds[cid .. "_" .. tostring(idx)] do
                idx = idx + 1
            end
            ctrl.id = cid .. "_" .. tostring(idx)
        end
        seenIds[ctrl.id] = true
    end

    return controls
end

-- Stage 3: Full Analysis Package (never executes source)
-- When 2.1 IntelligenceEngine is injected, runs AST + Scope + DataFlow + ControlFlow
-- + CallGraph + SideEffects + RobloxKB and adapts mappings into the 2.0 AutoUI schema
-- while also attaching `intelligenceReport` for full 2.1 consumers.
function SmartAnalyzer:Analyze(rawSource)
    local logic = self:DetectLogic(rawSource)

    if self._intelligence and type(self._intelligence.Analyze) == "function" then
        local okDeep, report = pcall(function()
            return self._intelligence:Analyze(rawSource)
        end)
        if okDeep and type(report) == "table" and type(report.mappings) == "table" and #report.mappings > 0 then
            local adapted = {}
            local hasUncertain = false
            local sumConf = 0
            for _, m in ipairs(report.mappings) do
                if m.control ~= "Custom" and m.policyTier ~= "no_auto_binding" then
                    local cfg = type(m.config) == "table" and m.config or {}
                    local b = type(m.binding) == "table" and m.binding or {}
                    local confNorm = math.floor(((tonumber(m.confidence) or 50) / 100) * 100 + 0.5) / 100
                    local isUncertain = (m.policyTier ~= "auto_generate")
                    if isUncertain then hasUncertain = true end
                    sumConf = sumConf + confNorm

                    local evList = {}
                    for _, ev in ipairs(m.evidence or {}) do
                        table.insert(evList, tostring(ev.detail or ev.kind))
                    end

                    local compatKind = "variable"
                    if b.kind == "setter_call" then compatKind = "function_param"
                    elseif b.kind == "action_call" or b.kind == "toggle_call" then compatKind = "function_call"
                    elseif b.kind == "start_stop_pair" then compatKind = "start_stop_pair"
                    elseif b.kind == "property_target" then compatKind = "property"
                    end

                    table.insert(adapted, {
                        id = m.id,
                        title = m.title,
                        type = m.control,
                        group = m.group,
                        min = cfg.min,
                        max = cfg.max,
                        step = cfg.step,
                        options = cfg.options,
                        numeric = cfg.numeric,
                        default = cfg.default,
                        confidence = confNorm,
                        policyTier = m.policyTier,
                        uncertain = isUncertain,
                        evidence = evList,
                        explanation = m.explanation,
                        binding = {
                            kind = compatKind,
                            funcName = b.funcName,
                            stopFuncName = b.stopFuncName,
                            varName = b.fieldRef or b.varName,
                            targetClass = b.targetClass,
                            property = b.targetProperty,
                        },
                    })
                end
            end

            if #adapted > 0 then
                local avgConf = math.floor((sumConf / #adapted) * 100 + 0.5) / 100
                local topLocals, seenLoc, configTables, seenTbl, fnNames, seenFn = {}, {}, {}, {}, {}, {}
                for _, v in ipairs(logic.variables) do
                    if v.isLocal and not v.table and not seenLoc[v.name] then
                        seenLoc[v.name] = true; table.insert(topLocals, v.name)
                    elseif v.table and not seenTbl[v.table] then
                        seenTbl[v.table] = true; table.insert(configTables, v.table)
                    end
                end
                for _, f in ipairs(logic.functions) do
                    if not f.name:find(".", 1, true) and not f.name:find(":", 1, true) and not seenFn[f.name] then
                        seenFn[f.name] = true; table.insert(fnNames, f.name)
                    end
                end
                return {
                    controls = adapted,
                    hasUncertain = hasUncertain,
                    confidence = avgConf,
                    hasTopLevelReturn = logic.hasTopLevelReturn,
                    intelligenceReport = report,
                    summary = {
                        variables = #logic.variables,
                        functions = #logic.functions,
                        propertySinks = #logic.propertySinks,
                        behaviors = report.summary and report.summary.totalBehaviors or #adapted,
                    },
                    bindings = {
                        topLevelLocals = topLocals,
                        configTables = configTables,
                        functions = fnNames,
                    },
                }
            end
        end
    end

    local controls = self:MapControls(logic)

    local hasUncertain = false
    local sumConf = 0
    for _, c in ipairs(controls) do
        if c.uncertain then hasUncertain = true end
        sumConf = sumConf + (tonumber(c.confidence) or 0)
    end
    local avgConf = #controls > 0 and (math.floor((sumConf / #controls) * 100 + 0.5) / 100) or 0

    local topLocals = {}
    local seenLoc = {}
    local configTables = {}
    local seenTbl = {}
    for _, v in ipairs(logic.variables) do
        if v.isLocal and not v.table and not seenLoc[v.name] then
            seenLoc[v.name] = true
            table.insert(topLocals, v.name)
        elseif v.table and not seenTbl[v.table] then
            seenTbl[v.table] = true
            table.insert(configTables, v.table)
        end
    end
    local fnNames = {}
    local seenFn = {}
    for _, f in ipairs(logic.functions) do
        if not f.name:find(".", 1, true) and not f.name:find(":", 1, true) and not seenFn[f.name] then
            seenFn[f.name] = true
            table.insert(fnNames, f.name)
        end
    end

    return {
        controls = controls,
        hasUncertain = hasUncertain,
        confidence = avgConf,
        hasTopLevelReturn = logic.hasTopLevelReturn,
        summary = {
            variables = #logic.variables,
            functions = #logic.functions,
            propertySinks = #logic.propertySinks,
        },
        bindings = {
            topLevelLocals = topLocals,
            configTables = configTables,
            functions = fnNames,
        },
    }
end

return SmartAnalyzer
