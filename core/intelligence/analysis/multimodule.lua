local MultiModuleAnalyzer = {}
MultiModuleAnalyzer.__index = MultiModuleAnalyzer

-- Multi-Module Static Intelligence Engine (Phase 8):
-- Analyzes multi-file Lua/Luau projects purely statically (NEVER executes modules):
--   - Static require(...) resolution (string paths & Roblox Instance paths)
--   - Exported function & table-field detection
--   - Cross-module function references & shared-state tracking
--   - Module relationship graph
--   - Circular dependency detection
--   - Missing module reporting & partial project analysis
--   - Cross-module duplicate behavior detection & unified semantic grouping

local function normalizeModKey(raw)
    local s = tostring(raw or ""):gsub("\\", "/"):gsub("^%./", ""):gsub("%.luau?$", "")
    return string.lower(s)
end

local function baseName(path)
    local norm = normalizeModKey(path)
    return norm:match("([^/]+)$") or norm
end

local function memberPath(expr)
    if type(expr) ~= "table" then return nil end
    if expr.type == "Identifier" then return expr.name end
    if expr.type == "MemberExpr" then
        local l = memberPath(expr.object)
        return l and (l .. "." .. tostring(expr.property)) or nil
    elseif expr.type == "MethodCallExpr" then
        local l = memberPath(expr.object)
        if l and (expr.method == "FindFirstChild" or expr.method == "WaitForChild")
            and expr.args and expr.args[1] and expr.args[1].type == "String"
        then
            return l .. "." .. expr.args[1].value
        end
    end
    return nil
end

local function extractRequireTarget(callExpr)
    if type(callExpr) ~= "table" or callExpr.type ~= "CallExpr" then return nil end
    if not (callExpr.callee and callExpr.callee.type == "Identifier" and callExpr.callee.name == "require") then
        return nil
    end
    local arg = callExpr.args and callExpr.args[1]
    if not arg then
        return { kind = "dynamic", raw = "<empty>", loc = callExpr.loc }
    end
    if arg.type == "String" then
        return { kind = "string", raw = arg.value, candidate = arg.value, loc = callExpr.loc }
    end
    local mp = memberPath(arg)
    if mp then
        -- Extract tail segment after script.Parent / ReplicatedStorage / etc.
        local tail = mp:match("([^%.]+)$") or mp
        local rel = mp:gsub("^script%.Parent%.", ""):gsub("^script%.", ""):gsub("%.", "/")
        return { kind = "instance_path", raw = mp, candidate = rel, tail = tail, loc = callExpr.loc }
    end
    return { kind = "dynamic", raw = "<dynamic>", loc = callExpr.loc }
end

local function resolveModuleName(reqInfo, availableMap, availableByBase)
    if not reqInfo or reqInfo.kind == "dynamic" then
        return nil
    end
    local norm = normalizeModKey(reqInfo.candidate)
    if availableMap[norm] then
        return availableMap[norm]
    end
    local b = baseName(reqInfo.tail or reqInfo.candidate)
    if availableByBase[b] then
        return availableByBase[b]
    end
    return nil
end

local function extractModuleExportsAndRequires(ast, sc)
    local requires = {} -- { { localName, symId, targetInfo } }
    local exports = {
        returnKind = "none",
        returnSymId = nil,
        returnName = nil,
        functions = {}, -- [name] = { name, params, loc }
        fields = {},    -- [name] = { name, valueType, loc }
    }

    local tableMembersBySym = {} -- [symId] = { functions = {}, fields = {} }
    local function ensureTbl(sid)
        if not tableMembersBySym[sid] then
            tableMembersBySym[sid] = { functions = {}, fields = {} }
        end
        return tableMembersBySym[sid]
    end

    local walkBlock, walkStat, walkExpr

    walkExpr = function(expr, assignedName, assignedSymId)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "CallExpr" then
            local req = extractRequireTarget(expr)
            if req then
                table.insert(requires, {
                    localName = assignedName,
                    symId = assignedSymId,
                    target = req,
                })
            end
            walkExpr(expr.callee)
            for _, a in ipairs(expr.args or {}) do walkExpr(a) end
        elseif t == "MethodCallExpr" then
            walkExpr(expr.object)
            for _, a in ipairs(expr.args or {}) do walkExpr(a) end
        elseif t == "Table" then
            for _, e in ipairs(expr.entries or {}) do
                if assignedSymId and e.kind == "record" and type(e.key) == "string" then
                    local tbl = ensureTbl(assignedSymId)
                    if e.value and e.value.type == "FunctionExpr" then
                        tbl.functions[e.key] = { name = e.key, params = e.value.params or {}, loc = e.loc }
                    else
                        tbl.fields[e.key] = { name = e.key, valueType = e.value and e.value.type or "unknown", loc = e.loc }
                    end
                end
                walkExpr(e.value)
            end
        elseif t == "FunctionExpr" then
            walkBlock(expr.body)
        elseif t == "BinaryExpr" then
            walkExpr(expr.left); walkExpr(expr.right)
        elseif t == "UnaryExpr" then
            walkExpr(expr.operand)
        end
    end

    walkStat = function(stat, depth)
        if type(stat) ~= "table" then return end
        local t = stat.type
        if t == "LocalDecl" then
            for idx, nrec in ipairs(stat.names or {}) do
                local val = stat.values and stat.values[idx]
                if val then
                    walkExpr(val, nrec.name, nrec._symbolId)
                end
            end
        elseif t == "FunctionDecl" then
            if stat.target and stat.target.type == "MemberExpr" and stat.target.object and stat.target.object.type == "Identifier" then
                local osid = sc.nodeToSymbol[stat.target.object.id]
                if osid then
                    local tbl = ensureTbl(osid)
                    tbl.functions[stat.target.property] = {
                        name = stat.target.property,
                        params = stat.params or {},
                        isMethod = stat.isMethod == true,
                        loc = stat.loc,
                    }
                end
            end
            walkBlock(stat.body, depth + 1)
        elseif t == "LocalFunction" then
            walkBlock(stat.body, depth + 1)
        elseif t == "Assign" then
            for idx, tgt in ipairs(stat.targets or {}) do
                local val = stat.values and stat.values[idx]
                if tgt.type == "MemberExpr" and tgt.object and tgt.object.type == "Identifier" then
                    local osid = sc.nodeToSymbol[tgt.object.id]
                    if osid then
                        local tbl = ensureTbl(osid)
                        if val and val.type == "FunctionExpr" then
                            tbl.functions[tgt.property] = { name = tgt.property, params = val.params or {}, loc = stat.loc }
                        else
                            tbl.fields[tgt.property] = { name = tgt.property, valueType = val and val.type or "unknown", loc = stat.loc }
                        end
                    end
                end
                if val then walkExpr(val) end
            end
        elseif t == "CallStat" then
            walkExpr(stat.call)
        elseif t == "Return" and depth == 0 then
            local retVal = stat.values and stat.values[1]
            if retVal then
                if retVal.type == "Identifier" then
                    local rsid = sc.nodeToSymbol[retVal.id]
                    exports.returnKind = "symbol"
                    exports.returnSymId = rsid
                    exports.returnName = retVal.name
                    if rsid and tableMembersBySym[rsid] then
                        exports.functions = tableMembersBySym[rsid].functions
                        exports.fields = tableMembersBySym[rsid].fields
                    end
                elseif retVal.type == "Table" then
                    exports.returnKind = "inline_table"
                    for _, e in ipairs(retVal.entries or {}) do
                        if e.kind == "record" and type(e.key) == "string" then
                            if e.value and e.value.type == "FunctionExpr" then
                                exports.functions[e.key] = { name = e.key, params = e.value.params or {}, loc = e.loc }
                            else
                                exports.fields[e.key] = { name = e.key, valueType = e.value and e.value.type or "unknown", loc = e.loc }
                            end
                        end
                    end
                elseif retVal.type == "FunctionExpr" then
                    exports.returnKind = "function"
                end
            end
            for _, v in ipairs(stat.values or {}) do walkExpr(v) end
        elseif t == "If" then
            walkExpr(stat.condition)
            walkBlock(stat.thenBody, depth + 1)
            for _, ei in ipairs(stat.elseifs or {}) do
                walkExpr(ei.condition); walkBlock(ei.body, depth + 1)
            end
            if stat.elseBody then walkBlock(stat.elseBody, depth + 1) end
        elseif t == "While" or t == "Repeat" or t == "NumericFor" or t == "GenericFor" or t == "DoBlock" then
            walkBlock(stat.body, depth + 1)
        end
    end

    walkBlock = function(block, depth)
        if type(block) ~= "table" then return end
        for _, st in ipairs(block.statements or {}) do
            walkStat(st, depth or 0)
        end
    end

    walkBlock(ast, 0)
    return exports, requires
end

-- Scan cross-module member reads, writes, and calls through required local variables!
local function scanCrossModuleUsage(ast, sc, reqVarToMod)
    local crossCalls = {}
    local fieldReads = {}
    local fieldWrites = {}

    local walkBlock, walkStat, walkExpr

    walkExpr = function(expr)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "CallExpr" then
            if expr.callee and expr.callee.type == "MemberExpr"
                and expr.callee.object and expr.callee.object.type == "Identifier"
            then
                local sid = sc.nodeToSymbol[expr.callee.object.id]
                local targetMod = sid and reqVarToMod[sid]
                if targetMod then
                    table.insert(crossCalls, {
                        toModule = targetMod,
                        exportName = expr.callee.property,
                        argCount = #(expr.args or {}),
                        loc = expr.loc,
                    })
                end
            end
            walkExpr(expr.callee)
            for _, a in ipairs(expr.args or {}) do walkExpr(a) end
        elseif t == "MethodCallExpr" then
            if expr.object and expr.object.type == "Identifier" then
                local sid = sc.nodeToSymbol[expr.object.id]
                local targetMod = sid and reqVarToMod[sid]
                if targetMod then
                    table.insert(crossCalls, {
                        toModule = targetMod,
                        exportName = expr.method,
                        isMethod = true,
                        argCount = #(expr.args or {}),
                        loc = expr.loc,
                    })
                end
            end
            walkExpr(expr.object)
            for _, a in ipairs(expr.args or {}) do walkExpr(a) end
        elseif t == "MemberExpr" then
            if expr.object and expr.object.type == "Identifier" then
                local sid = sc.nodeToSymbol[expr.object.id]
                local targetMod = sid and reqVarToMod[sid]
                if targetMod then
                    table.insert(fieldReads, {
                        toModule = targetMod,
                        field = expr.property,
                        loc = expr.loc,
                    })
                end
            end
            walkExpr(expr.object)
        elseif t == "FunctionExpr" then
            walkBlock(expr.body)
        elseif t == "Table" then
            for _, e in ipairs(expr.entries or {}) do walkExpr(e.value) end
        elseif t == "BinaryExpr" then
            walkExpr(expr.left); walkExpr(expr.right)
        elseif t == "UnaryExpr" then
            walkExpr(expr.operand)
        elseif t == "IndexExpr" then
            walkExpr(expr.object); walkExpr(expr.index)
        elseif t == "IfExpr" then
            walkExpr(expr.condition); walkExpr(expr.thenValue); walkExpr(expr.elseValue)
        end
    end

    walkStat = function(stat)
        if type(stat) ~= "table" then return end
        local t = stat.type
        if t == "Assign" or t == "CompoundAssign" then
            local targets = (t == "Assign") and (stat.targets or {}) or { stat.target }
            local values = (t == "Assign") and (stat.values or {}) or { stat.value }
            for _, v in ipairs(values) do walkExpr(v) end
            for _, tgt in ipairs(targets) do
                if tgt and tgt.type == "MemberExpr" and tgt.object and tgt.object.type == "Identifier" then
                    local sid = sc.nodeToSymbol[tgt.object.id]
                    local targetMod = sid and reqVarToMod[sid]
                    if targetMod then
                        table.insert(fieldWrites, {
                            toModule = targetMod,
                            field = tgt.property,
                            loc = stat.loc,
                        })
                    end
                end
            end
        elseif t == "LocalDecl" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v) end
        elseif t == "LocalFunction" or t == "FunctionDecl" then
            walkBlock(stat.body)
        elseif t == "CallStat" then
            walkExpr(stat.call)
        elseif t == "Return" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v) end
        elseif t == "If" then
            walkExpr(stat.condition)
            walkBlock(stat.thenBody)
            for _, ei in ipairs(stat.elseifs or {}) do walkExpr(ei.condition); walkBlock(ei.body) end
            if stat.elseBody then walkBlock(stat.elseBody) end
        elseif t == "While" or t == "Repeat" or t == "NumericFor" or t == "GenericFor" or t == "DoBlock" then
            walkBlock(stat.body)
        end
    end

    walkBlock = function(block)
        if type(block) ~= "table" then return end
        for _, st in ipairs(block.statements or {}) do walkStat(st) end
    end
    walkBlock(ast)
    return crossCalls, fieldReads, fieldWrites
end

function MultiModuleAnalyzer.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _engine = deps.IntelligenceEngine,
    }, MultiModuleAnalyzer)
end

function MultiModuleAnalyzer:AnalyzeProject(modulesMap, opts)
    opts = type(opts) == "table" and opts or {}
    local engine = self._engine
    if not engine or type(modulesMap) ~= "table" then
        return {
            ok = false,
            error = "IntelligenceEngine and modules map are required",
            modules = {},
            edges = {},
            cycles = {},
            missingModules = {},
        }
    end

    -- Build deterministic lookup tables of available modules
    local moduleNames = {}
    local availableMap = {}
    local availableByBase = {}
    for modName in pairs(modulesMap) do
        table.insert(moduleNames, modName)
        local norm = normalizeModKey(modName)
        availableMap[norm] = modName
        local b = baseName(modName)
        if not availableByBase[b] then
            availableByBase[b] = modName
        end
    end
    table.sort(moduleNames)

    local moduleReports = {}
    local exportsByMod = {}
    local requiresByMod = {}
    local edges = {}
    local adj = {}
    local missingModules = {}
    local partialProject = false

    -- Pass 1: Analyze each module statically (with includeAst=true, NEVER executing!)
    for _, modName in ipairs(moduleNames) do
        adj[modName] = {}
        local src = modulesMap[modName]
        local rep = engine:Analyze(src, {
            name = modName,
            includeAst = true,
            bypassCache = true,
        })
        moduleReports[modName] = rep
        if rep.partial or not rep.ok then
            partialProject = true
        end

        if rep.ast and rep.scope then
            local exps, reqs = extractModuleExportsAndRequires(rep.ast, rep.scope)
            exportsByMod[modName] = exps
            requiresByMod[modName] = reqs

            for _, req in ipairs(reqs) do
                local resolved = resolveModuleName(req.target, availableMap, availableByBase)
                if resolved then
                    req.resolvedModule = resolved
                    table.insert(edges, {
                        from = modName,
                        to = resolved,
                        rawRequire = req.target.raw,
                        kind = req.target.kind,
                        loc = req.target.loc,
                    })
                    table.insert(adj[modName], resolved)
                else
                    partialProject = true
                    table.insert(missingModules, {
                        fromModule = modName,
                        rawRequire = req.target.raw,
                        kind = req.target.kind,
                        loc = req.target.loc,
                    })
                end
            end
        else
            exportsByMod[modName] = { returnKind = "none", functions = {}, fields = {} }
            requiresByMod[modName] = {}
        end
    end

    -- Pass 2: Detect circular dependencies via DFS
    local cycles = {}
    local color = {} -- 0/nil = white, 1 = gray, 2 = black
    local pathStack = {}
    local seenCycleSig = {}

    local function dfs(u)
        color[u] = 1
        table.insert(pathStack, u)
        for _, v in ipairs(adj[u] or {}) do
            if color[v] == 1 then
                local cyc = {}
                local start = false
                for _, node in ipairs(pathStack) do
                    if node == v then start = true end
                    if start then table.insert(cyc, node) end
                end
                table.insert(cyc, v)
                local sig = table.concat(cyc, "->")
                if not seenCycleSig[sig] then
                    seenCycleSig[sig] = true
                    table.insert(cycles, {
                        path = cyc,
                        description = table.concat(cyc, " -> "),
                    })
                end
            elseif not color[v] then
                dfs(v)
            end
        end
        table.remove(pathStack)
        color[u] = 2
    end

    for _, modName in ipairs(moduleNames) do
        if not color[modName] then
            dfs(modName)
        end
    end

    -- Pass 3: Cross-module function references & shared-state detection
    local crossModuleCalls = {}
    local sharedAccess = {} -- ["ownerMod.field"] = { ownerModule, field, readers = {}, writers = {} }

    local function ensureShared(ownerMod, field)
        local key = ownerMod .. "." .. field
        if not sharedAccess[key] then
            sharedAccess[key] = {
                key = key,
                ownerModule = ownerMod,
                field = field,
                readers = {},
                writers = {},
                _seenR = {},
                _seenW = {},
            }
        end
        return sharedAccess[key]
    end

    for _, modName in ipairs(moduleNames) do
        local rep = moduleReports[modName]
        if rep and rep.ast and rep.scope then
            local reqVarToMod = {}
            for _, req in ipairs(requiresByMod[modName] or {}) do
                if req.symId and req.resolvedModule then
                    reqVarToMod[req.symId] = req.resolvedModule
                end
            end
            local calls, reads, writes = scanCrossModuleUsage(rep.ast, rep.scope, reqVarToMod)
            for _, c in ipairs(calls) do
                local targetExp = exportsByMod[c.toModule]
                local exportedMatch = targetExp and targetExp.functions and targetExp.functions[c.exportName] ~= nil
                table.insert(crossModuleCalls, {
                    fromModule = modName,
                    toModule = c.toModule,
                    exportName = c.exportName,
                    verifiedExport = exportedMatch,
                    argCount = c.argCount,
                    loc = c.loc,
                })
            end
            for _, r in ipairs(reads) do
                local sh = ensureShared(r.toModule, r.field)
                if not sh._seenR[modName] then
                    sh._seenR[modName] = true
                    table.insert(sh.readers, modName)
                end
            end
            for _, w in ipairs(writes) do
                local sh = ensureShared(w.toModule, w.field)
                if not sh._seenW[modName] then
                    sh._seenW[modName] = true
                    table.insert(sh.writers, modName)
                end
            end
        end
    end

    local sharedState = {}
    for _, sh in pairs(sharedAccess) do
        -- Shared state = accessed by >= 2 modules OR mutated externally from another module
        local participants = {}
        local seenP = {}
        for _, m in ipairs(sh.readers) do if not seenP[m] then seenP[m] = true; table.insert(participants, m) end end
        for _, m in ipairs(sh.writers) do if not seenP[m] then seenP[m] = true; table.insert(participants, m) end end
        if #participants >= 2 or #sh.writers >= 1 then
            table.insert(sharedState, {
                ownerModule = sh.ownerModule,
                field = sh.field,
                readers = sh.readers,
                writers = sh.writers,
                participants = participants,
            })
        end
    end
    table.sort(sharedState, function(a, b) return (a.ownerModule .. "." .. a.field) < (b.ownerModule .. "." .. b.field) end)

    -- Pass 4: Duplicate behavior detection & unified semantic grouping across modules
    local duplicateBehaviors = {}
    local seenTargetProp = {}
    local groupedControls = {}

    for _, modName in ipairs(moduleNames) do
        local rep = moduleReports[modName]
        for _, m in ipairs((rep and rep.mappings) or {}) do
            local grp = m.group or "General"
            groupedControls[grp] = groupedControls[grp] or {}
            table.insert(groupedControls[grp], {
                module = modName,
                mapping = m,
            })

            if m.targetClass and m.targetProperty and m.control ~= "Paragraph" then
                local pk = m.targetClass .. "." .. m.targetProperty
                if seenTargetProp[pk] and seenTargetProp[pk].module ~= modName then
                    table.insert(duplicateBehaviors, {
                        target = pk,
                        firstModule = seenTargetProp[pk].module,
                        firstControl = seenTargetProp[pk].title,
                        secondModule = modName,
                        secondControl = m.title,
                    })
                elseif not seenTargetProp[pk] then
                    seenTargetProp[pk] = { module = modName, title = m.title }
                end
            end
        end
    end

    local moduleSummaries = {}
    for _, modName in ipairs(moduleNames) do
        local rep = moduleReports[modName]
        local exp = exportsByMod[modName] or { functions = {}, fields = {} }
        local expFns, expFields = {}, {}
        for fn in pairs(exp.functions or {}) do table.insert(expFns, fn) end
        for fl in pairs(exp.fields or {}) do table.insert(expFields, fl) end
        table.sort(expFns); table.sort(expFields)
        moduleSummaries[modName] = {
            name = modName,
            ok = rep and rep.ok == true,
            partial = rep and rep.partial == true,
            exportedFunctions = expFns,
            exportedFields = expFields,
            controls = rep and #(rep.mappings or {}) or 0,
            behaviors = rep and #(rep.behaviors or {}) or 0,
        }
    end

    return {
        ok = (#cycles == 0) and (#missingModules == 0) and (not partialProject),
        partial = partialProject or (#missingModules > 0),
        moduleCount = #moduleNames,
        modules = moduleSummaries,
        reports = moduleReports,
        edges = edges,
        cycles = cycles,
        missingModules = missingModules,
        crossModuleCalls = crossModuleCalls,
        sharedState = sharedState,
        duplicateBehaviors = duplicateBehaviors,
        semanticGroups = groupedControls,
    }
end

return MultiModuleAnalyzer
