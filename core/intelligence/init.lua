local IntelligenceEngine = {}
IntelligenceEngine.__index = IntelligenceEngine

-- Universal Script Intelligence Orchestrator (Phase 5):
-- Runs the full static analysis pipeline WITHOUT ever executing source code:
--   Source -> Hash Cache -> Lexer -> AstParser -> Scope -> DataFlow
--          -> ControlFlow -> CallGraph -> SideEffects -> RobloxKB
--          -> BehaviorDetector -> ConfidenceEngine -> ControlMapper
--
-- Features:
--   - Bounded LRU AST & report cache keyed by source hash
--   - Configurable token/node/time budgets & cancellation callback
--   - Explicit partial-analysis diagnostics (never silently drops syntax errors)
--   - Function & variable relationship graphs for Smart UI Studio

local DEFAULT_MAX_CACHE = 32
local DEFAULT_MAX_TOKENS = 40000
local DEFAULT_MAX_NODES = 25000

local function fallbackHash(str)
    -- Deterministic 64-bit split hash fallback when SHA-256 module is not injected
    local h1 = 2166136261
    local h2 = 5381
    for i = 1, #str do
        local b = string.byte(str, i)
        h1 = ((h1 * 16777619) + b) % 4294967296
        h2 = ((h2 * 33) + b) % 4294967296
    end
    return string.format("%08x%08x_%d", h1, h2, #str)
end

local function nowClock()
    if type(os) == "table" and type(os.clock) == "function" then
        return os.clock()
    end
    if type(tick) == "function" then
        return tick()
    end
    return 0
end

local function buildRelationshipGraphs(sc, df, cg)
    local fnNodes = {}
    local fnEdges = {}
    for fnId, rec in pairs((cg and cg.nodes) or {}) do
        if fnId ~= 0 then
            table.insert(fnNodes, {
                id = fnId,
                name = rec.name,
                kind = rec.kind,
                paramCount = #(rec.params or {}),
                isRecursive = rec.isRecursive == true,
                line = rec.loc and rec.loc.line or 0,
            })
        end
    end
    table.sort(fnNodes, function(a, b) return (a.line or 0) < (b.line or 0) end)

    for _, edge in ipairs((cg and cg.edges) or {}) do
        local fromNode = cg.nodes and cg.nodes[edge.fromFnId]
        local toNode = cg.nodes and cg.nodes[edge.toFnId]
        table.insert(fnEdges, {
            from = fromNode and fromNode.name or "<chunk>",
            to = toNode and toNode.name or tostring(edge.calleeName),
            kind = edge.kind,
            line = edge.loc and edge.loc.line or 0,
        })
    end

    local varNodes = {}
    local varEdges = {}
    for sid, info in pairs((df and df.symbolInfo) or {}) do
        if info.kind == "local" or info.kind == "param" then
            table.insert(varNodes, {
                id = sid,
                name = info.name,
                kind = info.kind,
                valueType = info.valueType,
                robloxClass = info.robloxClass,
                captured = info.captured == true,
                reads = info.reads or 0,
                mutations = info.mutations or 0,
            })
            for _, fl in ipairs(info.flowsTo or {}) do
                table.insert(varEdges, {
                    from = info.name,
                    to = fl.targetName or fl.paramName or fl.targetRef or (tostring(fl.objectClass or fl.objectPath or "object") .. "." .. tostring(fl.property or "?")),
                    kind = fl.kind,
                })
            end
        end
    end
    table.sort(varNodes, function(a, b) return (a.id or 0) < (b.id or 0) end)

    return {
        functionGraph = { nodes = fnNodes, edges = fnEdges },
        variableGraph = { nodes = varNodes, edges = varEdges },
        resolvedChains = (df and df.resolvedChains) or {},
    }
end

function IntelligenceEngine.new(deps)
    deps = type(deps) == "table" and deps or {}
    local kb = deps.RobloxKB
    if not kb and deps.RobloxKnowledge then
        kb = deps.RobloxKnowledge.new({ ApiData = deps.ApiData })
    end
    local conf = deps.Confidence or (deps.ConfidenceEngine and deps.ConfidenceEngine.new())
    local mapper = deps.Mapper or (deps.ControlMapper and deps.ControlMapper.new({ Confidence = conf }))

    return setmetatable({
        _lexer = deps.Lexer,
        _astParserCls = deps.AstParser,
        _scopeCls = deps.ScopeAnalyzer,
        _dataflowCls = deps.DataFlow,
        _controlflowCls = deps.ControlFlow,
        _callgraphCls = deps.CallGraph,
        _sideeffectsCls = deps.SideEffects,
        _behaviorCls = deps.BehaviorDetector,
        _confidence = conf,
        _mapper = mapper,
        _robloxKB = kb,
        _security = deps.Security,
        _maxCache = deps.MaxCacheEntries or DEFAULT_MAX_CACHE,
        _cache = {},
        _cacheOrder = {},
        _stats = {
            analyses = 0,
            cacheHits = 0,
            cacheMisses = 0,
            cancellations = 0,
        },
    }, IntelligenceEngine)
end

function IntelligenceEngine:HashSource(source)
    local s = tostring(source or "")
    if self._security then
        local fn = self._security.Sha256Normalized or self._security.Sha256
        if type(fn) == "function" then
            local ok, digest = pcall(fn, s)
            if ok and type(digest) == "string" and #digest == 64 then
                return digest
            end
        end
    end
    return fallbackHash(s)
end

function IntelligenceEngine:_cacheGet(key)
    local entry = self._cache[key]
    if not entry then return nil end
    -- Move to MRU end
    for i, k in ipairs(self._cacheOrder) do
        if k == key then
            table.remove(self._cacheOrder, i)
            break
        end
    end
    table.insert(self._cacheOrder, key)
    return entry
end

function IntelligenceEngine:_cachePut(key, value)
    if self._cache[key] == nil then
        while #self._cacheOrder >= self._maxCache do
            local oldest = table.remove(self._cacheOrder, 1)
            if oldest then self._cache[oldest] = nil end
        end
        table.insert(self._cacheOrder, key)
    end
    self._cache[key] = value
end

function IntelligenceEngine:ClearCache()
    self._cache = {}
    self._cacheOrder = {}
end

function IntelligenceEngine:GetStats()
    return {
        analyses = self._stats.analyses,
        cacheHits = self._stats.cacheHits,
        cacheMisses = self._stats.cacheMisses,
        cancellations = self._stats.cancellations,
        cachedEntries = #self._cacheOrder,
        maxCache = self._maxCache,
        kbVersion = self._robloxKB and self._robloxKB:GetVersion() or nil,
    }
end

function IntelligenceEngine:Analyze(source, opts)
    opts = type(opts) == "table" and opts or {}
    local t0 = nowClock()
    self._stats.analyses = self._stats.analyses + 1

    if type(source) ~= "string" then
        return {
            ok = false,
            partial = false,
            cacheHit = false,
            error = "Source must be a string",
            syntaxErrors = { { line = 1, col = 1, message = "Source must be a string" } },
            mappings = {},
            behaviors = {},
        }
    end

    local sourceHash = self:HashSource(source)
    if not opts.bypassCache then
        local cached = self:_cacheGet(sourceHash)
        if cached then
            self._stats.cacheHits = self._stats.cacheHits + 1
            local clone = {}
            for k, v in pairs(cached) do clone[k] = v end
            clone.cacheHit = true
            clone.elapsedMs = math.floor(((nowClock() - t0) * 1000) * 100 + 0.5) / 100
            return clone
        end
    end
    self._stats.cacheMisses = self._stats.cacheMisses + 1

    local isCancelled = type(opts.isCancelled) == "function" and opts.isCancelled or nil
    local timeoutSec = tonumber(opts.timeoutSeconds) or 5.0
    local diagnostics = {}

    local function checkAbort(stageName)
        if isCancelled and isCancelled() then
            self._stats.cancellations = self._stats.cancellations + 1
            table.insert(diagnostics, { level = "warn", stage = stageName, message = "Analysis cancelled by caller." })
            return true, "cancelled"
        end
        if timeoutSec > 0 and (nowClock() - t0) > timeoutSec then
            table.insert(diagnostics, { level = "warn", stage = stageName, message = "Analysis exceeded time budget (" .. tostring(timeoutSec) .. "s)." })
            return true, "timeout"
        end
        return false, nil
    end

    -- Stage 1: Parse Luau AST (NEVER executes source!)
    local parser = self._astParserCls.new({
        Lexer = self._lexer,
        MaxTokens = opts.maxTokens or DEFAULT_MAX_TOKENS,
        MaxNodes = opts.maxNodes or DEFAULT_MAX_NODES,
    })
    local parsed = parser:Parse(source)
    local syntaxErrors = parsed.errors or {}
    local isPartial = (parsed.partial == true) or (#syntaxErrors > 0)

    if #syntaxErrors > 0 then
        table.insert(diagnostics, {
            level = "error",
            stage = "parser",
            message = tostring(#syntaxErrors) .. " syntax error(s) detected; downstream analysis marked partial.",
        })
    end

    if not parsed.ast then
        return {
            ok = false,
            partial = true,
            cacheHit = false,
            sourceHash = sourceHash,
            elapsedMs = math.floor(((nowClock() - t0) * 1000) * 100 + 0.5) / 100,
            syntaxErrors = syntaxErrors,
            diagnostics = diagnostics,
            mappings = {},
            behaviors = {},
            security = {
                requiresExplicitApproval = true,
                staticDisclaimer = "Static analysis failed before AST completion; do not execute unverified source.",
            },
        }
    end

    local aborted, abortReason = checkAbort("parser")
    local sc, df, cf, cg, se, beh, mapped

    if not aborted then
        -- Stage 2: Scope Analysis
        sc = self._scopeCls.new():Analyze(parsed.ast)
        aborted, abortReason = checkAbort("scope")
    end

    if not aborted then
        -- Stage 3: Data Flow Analysis (with RobloxKB)
        df = self._dataflowCls.new({ RobloxKB = self._robloxKB }):Analyze(parsed.ast, sc, { RobloxKB = self._robloxKB })
        aborted, abortReason = checkAbort("dataflow")
    end

    if not aborted then
        -- Stage 4: Control Flow, Call Graph, Side Effects
        cf = self._controlflowCls.new():Analyze(parsed.ast, sc, df)
        cg = self._callgraphCls.new():Analyze(parsed.ast, sc, df)
        se = self._sideeffectsCls.new({ RobloxKB = self._robloxKB }):Analyze(parsed.ast, sc, df, cg, { RobloxKB = self._robloxKB })
        aborted, abortReason = checkAbort("semantic")
    end

    if not aborted then
        -- Stage 5: Behavior Detection & Smart Control Mapping
        beh = self._behaviorCls.new({ RobloxKB = self._robloxKB }):Detect({
            ast = parsed.ast,
            scope = sc,
            dataflow = df,
            controlflow = cf,
            callgraph = cg,
            sideeffects = se,
        }, { RobloxKB = self._robloxKB })

        mapped = self._mapper:MapAll(beh, cg, {
            partialAnalysis = isPartial,
        })
    else
        isPartial = true
        beh = { behaviors = {}, categoryCounts = {}, deprecatedApis = {}, totalDetected = 0 }
        mapped = { mappings = {}, controlCounts = {}, tierCounts = {}, totalMapped = 0 }
    end

    local graphs = buildRelationshipGraphs(sc, df, cg)
    local elapsedMs = math.floor(((nowClock() - t0) * 1000) * 100 + 0.5) / 100

    local report = {
        ok = (not aborted) and (#syntaxErrors == 0),
        partial = isPartial,
        aborted = aborted == true,
        abortReason = abortReason,
        cacheHit = false,
        sourceHash = sourceHash,
        elapsedMs = elapsedMs,
        kbVersion = self._robloxKB and self._robloxKB:GetVersion() or nil,
        parserStats = parsed.stats,
        syntaxErrors = syntaxErrors,
        diagnostics = diagnostics,
        deprecatedApis = beh.deprecatedApis or {},
        ast = opts.includeAst and parsed.ast or nil,
        scope = sc,
        dataflow = df,
        controlflow = cf,
        callgraph = cg,
        sideeffects = se,
        behaviors = beh.behaviors or {},
        behaviorCategories = beh.categoryCounts or {},
        mappings = mapped.mappings or {},
        controlCounts = mapped.controlCounts or {},
        tierCounts = mapped.tierCounts or {},
        graphs = graphs,
        summary = {
            name = opts.name or "Analyzed Script",
            totalBehaviors = beh.totalDetected or 0,
            totalControls = mapped.totalMapped or 0,
            autoGenerateCount = (mapped.tierCounts and mapped.tierCounts.auto_generate) or 0,
            reviewCount = (mapped.tierCounts and mapped.tierCounts.generate_with_review) or 0,
            previewCount = (mapped.tierCounts and mapped.tierCounts.preview_required) or 0,
            blockedCount = (mapped.tierCounts and mapped.tierCounts.no_auto_binding) or 0,
            deprecatedApiCount = #(beh.deprecatedApis or {}),
            syntaxErrorCount = #syntaxErrors,
        },
        security = {
            hasDynamicExecution = se and se.hasDynamicExecution == true or false,
            hasNetworkCalls = se and se.hasNetworkCalls == true or false,
            hasUnresolvedDynamic = se and se.hasUnresolvedDynamic == true or false,
            requiresExplicitApproval = true,
            staticDisclaimer = "Static analysis never executes source code and does not guarantee runtime safety.",
        },
    }

    if not aborted then
        self:_cachePut(sourceHash, report)
    end

    return report
end

return IntelligenceEngine
