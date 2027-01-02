local Dependency = {}
Dependency.__index = Dependency

local CORE_PROVIDERS = {
    ["Core.Maid"] = "2.1.0",
    ["Core.Logger"] = "2.1.0",
    ["Core.State"] = "2.1.0",
    ["Core.Config"] = "2.1.0",
    ["Core.Security"] = "2.1.0",
    ["Core.Cache"] = "2.1.0",
    ["Core.Analyzer"] = "2.1.0",
    ["Core.Intelligence.Lexer"] = "2.1.0",
    ["Core.Intelligence.AstParser"] = "2.1.0",
    ["Core.Intelligence.RobloxApiData"] = "2.1.0",
    ["Core.Intelligence.RobloxKB"] = "2.1.0",
    ["Core.Intelligence.Scope"] = "2.1.0",
    ["Core.Intelligence.DataFlow"] = "2.1.0",
    ["Core.Intelligence.ControlFlow"] = "2.1.0",
    ["Core.Intelligence.CallGraph"] = "2.1.0",
    ["Core.Intelligence.SideEffects"] = "2.1.0",
    ["Core.Intelligence.Behavior"] = "2.1.0",
    ["Core.Intelligence.Confidence"] = "2.1.0",
    ["Core.Intelligence.Mapper"] = "2.1.0",
    ["Core.Intelligence"] = "2.1.0",
    ["Core.Intelligence.MultiModule"] = "2.1.0",
    ["Core.SmartAnalyzer"] = "2.1.0",
    ["Core.Discovery"] = "2.1.0",
    ["Core.Dependency"] = "2.1.0",
    ["Core.Updater"] = "2.1.0",
    ["Core.UI"] = "2.1.0",
    ["Core.UIGenerator.Binding"] = "2.1.0",
    ["Core.UIGenerator.Callback"] = "2.1.0",
    ["Core.UIGenerator.Layout"] = "2.1.0",
    ["Core.UIGenerator.ControlFactory"] = "2.1.0",
    ["Core.UIGenerator.Preview"] = "2.1.0",
    ["Core.UIGenerator.Exporter"] = "2.1.0",
    ["Core.UIGenerator.Studio"] = "2.1.0",
    ["Core.AutoUI"] = "2.1.0",
    ["Core.Loader"] = "2.1.0",
}

local function parseSemver(ver)
    local maj, min, pat = tostring(ver or ""):match("^(%d+)%.(%d+)%.(%d+)")
    if not maj then
        return nil
    end
    return tonumber(maj), tonumber(min), tonumber(pat)
end

function Dependency.CompareSemver(v1, v2)
    local a1, a2, a3 = parseSemver(v1)
    local b1, b2, b3 = parseSemver(v2)
    if not a1 or not b1 then
        return 0
    end
    if a1 ~= b1 then return a1 < b1 and -1 or 1 end
    if a2 ~= b2 then return a2 < b2 and -1 or 1 end
    if a3 ~= b3 then return a3 < b3 and -1 or 1 end
    return 0
end

function Dependency.Satisfies(actual, op, required)
    if not op or not required or required == "" then
        return true
    end
    local a1, a2, a3 = parseSemver(actual)
    local r1, r2, r3 = parseSemver(required)
    if not a1 or not r1 then
        return false
    end
    local cmp = Dependency.CompareSemver(actual, required)
    if op == ">=" then return cmp >= 0 end
    if op == "<=" then return cmp <= 0 end
    if op == ">" then return cmp > 0 end
    if op == "<" then return cmp < 0 end
    if op == "=" then return cmp == 0 end
    if op == "^" then return cmp >= 0 and a1 == r1 end
    if op == "~" then return cmp >= 0 and a1 == r1 and a2 == r2 end
    return false
end

local function matchRangeOp(str)
    local op, ver = str:match("^([><]=)%s*(%d+%.%d+%.%d+)$")
    if op then
        return op, ver
    end
    op, ver = str:match("^([><=%^~])%s*(%d+%.%d+%.%d+)$")
    if op then
        return op, ver
    end
    return nil, nil
end

function Dependency.ParseSpec(raw)
    if type(raw) == "table" then
        local id = tostring(raw.id or raw.Id or "")
        local rangeStr = tostring(raw.version or raw.Version or ""):gsub("^%s+", ""):gsub("%s+$", "")
        local op, ver = matchRangeOp(rangeStr)
        if not op and rangeStr:match("^%d+%.%d+%.%d+$") then
            op, ver = ">=", rangeStr
        end
        return {
            id = id,
            op = op,
            version = ver,
            optional = raw.optional == true or raw.Optional == true,
        }
    end
    if type(raw) ~= "string" then
        return nil
    end
    local trimmed = raw:gsub("^%s+", ""):gsub("%s+$", "")
    local id, rest = trimmed:match("^([%w_%.%-]+)%s*(.*)$")
    if id then
        if rest == "" then
            return { id = id, op = nil, version = nil, optional = false }
        end
        local op, ver = matchRangeOp(rest)
        if op and ver then
            return { id = id, op = op, version = ver, optional = false }
        end
    end
    return nil
end

function Dependency.new(deps)
    deps = type(deps) == "table" and deps or {}
    local providers = {}
    for k, v in pairs(CORE_PROVIDERS) do
        providers[k] = v
    end
    if type(deps.Providers) == "table" then
        for k, v in pairs(deps.Providers) do
            providers[k] = tostring(v)
        end
    end
    return setmetatable({
        _logger = deps.Logger,
        _providers = providers,
    }, Dependency)
end

function Dependency:RegisterProvider(id, version)
    self._providers[tostring(id)] = tostring(version or "1.0.0")
end

function Dependency:CheckSingle(pluginRecord, allProviders)
    local providers = allProviders or self._providers
    local depsList = pluginRecord and (pluginRecord.dependencies or pluginRecord.Dependencies)
    if type(depsList) ~= "table" or #depsList == 0 then
        return true, {}
    end

    local errors = {}
    for _, rawSpec in ipairs(depsList) do
        local spec = Dependency.ParseSpec(rawSpec)
        if not spec or spec.id == "" then
            table.insert(errors, "Invalid dependency spec: " .. tostring(rawSpec))
        else
            local foundVer = providers[spec.id]
            if not foundVer then
                if not spec.optional then
                    table.insert(errors, "Missing dependency: " .. spec.id)
                end
            elseif spec.op and spec.version then
                if not Dependency.Satisfies(foundVer, spec.op, spec.version) then
                    table.insert(
                        errors,
                        string.format(
                            "Incompatible dependency %s (need %s%s, have %s)",
                            spec.id,
                            spec.op,
                            spec.version,
                            foundVer
                        )
                    )
                end
            end
        end
    end

    return #errors == 0, errors
end

function Dependency:Resolve(pluginRecords)
    local providers = {}
    for k, v in pairs(self._providers) do
        providers[k] = v
    end

    local byId = {}
    local idList = {}
    for _, rec in ipairs(pluginRecords or {}) do
        if type(rec) == "table" and type(rec.id) == "string" and rec.id ~= "" then
            byId[rec.id] = rec
            providers[rec.id] = tostring(rec.version or "1.0.0")
            table.insert(idList, rec.id)
        end
    end
    table.sort(idList)

    local errors = {}
    local missing = {}
    local graph = {}

    local function addError(pid, msg)
        errors[pid] = errors[pid] or {}
        for _, existing in ipairs(errors[pid]) do
            if existing == msg then
                return
            end
        end
        table.insert(errors[pid], msg)
    end

    for _, pid in ipairs(idList) do
        local rec = byId[pid]
        local edges = {}
        local depsList = rec.dependencies or rec.Dependencies or {}
        for _, rawSpec in ipairs(depsList) do
            local spec = Dependency.ParseSpec(rawSpec)
            if not spec or spec.id == "" then
                addError(pid, "Invalid dependency spec: " .. tostring(rawSpec))
            elseif spec.id == pid then
                addError(pid, "Self-dependency cycle: " .. pid)
            else
                local foundVer = providers[spec.id]
                if not foundVer then
                    if not spec.optional then
                        addError(pid, "Missing dependency: " .. spec.id)
                        missing[pid] = missing[pid] or {}
                        table.insert(missing[pid], spec.id)
                    end
                elseif spec.op and spec.version and not Dependency.Satisfies(foundVer, spec.op, spec.version) then
                    addError(
                        pid,
                        string.format("Incompatible dependency %s (need %s%s, have %s)", spec.id, spec.op, spec.version, foundVer)
                    )
                elseif byId[spec.id] then
                    table.insert(edges, spec.id)
                end
            end
        end
        graph[pid] = edges
    end

    -- DFS cycle detection and topological ordering
    local visitState = {} -- 0/nil = unvisited, 1 = visiting, 2 = done
    local orderedIds = {}
    local cycles = {}

    local function dfs(node, stack)
        visitState[node] = 1
        for _, depId in ipairs(graph[node] or {}) do
            if visitState[depId] == 1 then
                local startIdx = 1
                for i, s in ipairs(stack) do
                    if s == depId then
                        startIdx = i
                        break
                    end
                end
                local cycle = {}
                for i = startIdx, #stack do
                    table.insert(cycle, stack[i])
                end
                table.insert(cycle, depId)
                table.insert(cycles, cycle)
                local msg = "Circular dependency: " .. table.concat(cycle, " -> ")
                for _, member in ipairs(cycle) do
                    if byId[member] then
                        addError(member, msg)
                    end
                end
            elseif visitState[depId] == nil then
                local nextStack = {}
                for i, s in ipairs(stack) do nextStack[i] = s end
                table.insert(nextStack, depId)
                dfs(depId, nextStack)
            end
        end
        visitState[node] = 2
        table.insert(orderedIds, node)
    end

    for _, pid in ipairs(idList) do
        if visitState[pid] == nil then
            dfs(pid, { pid })
        end
    end

    -- Propagate failures: if a required plugin dependency errored, block its dependent too
    local changed = true
    while changed do
        changed = false
        for _, pid in ipairs(idList) do
            if not errors[pid] then
                for _, depId in ipairs(graph[pid] or {}) do
                    if errors[depId] then
                        addError(pid, "Blocked by failed dependency: " .. depId)
                        changed = true
                    end
                end
            end
        end
    end

    local ordered = {}
    local validMap = {}
    for _, pid in ipairs(orderedIds) do
        if not errors[pid] and byId[pid] then
            table.insert(ordered, byId[pid])
            validMap[pid] = true
        end
    end

    return {
        ordered = ordered,
        validMap = validMap,
        errors = errors,
        cycles = cycles,
        missing = missing,
    }
end

return Dependency
