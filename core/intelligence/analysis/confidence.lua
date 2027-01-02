local ConfidenceEngine = {}
ConfidenceEngine.__index = ConfidenceEngine

-- Evidence-Based Confidence & Decision Policy Engine (Phase 5):
-- Computes a transparent 0-100 confidence score strictly from program analysis
-- evidence and classifies mappings into the 4 initial decision tiers:
--   90-100 : auto_generate        (eligible for automatic generation)
--   70-89  : generate_with_review (generate with developer review)
--   40-69  : preview_required     (preview required before binding)
--   0-39   : no_auto_binding      (no automatic binding allowed)
--
-- Security invariant: Confidence reflects structural analysis quality only and
-- NEVER replaces security validation or user execution approval.

local SECURITY_NOTICE = "Static confidence measures structural evidence only and does not guarantee script safety."

function ConfidenceEngine.new()
    return setmetatable({}, ConfidenceEngine)
end

function ConfidenceEngine:ClassifyTier(score)
    local s = math.floor(math.max(0, math.min(100, tonumber(score) or 0)) + 0.5)
    if s >= 90 then
        return {
            score = s,
            tier = "auto_generate",
            label = "Auto-Generate",
            autoGenerate = true,
            requiresReview = false,
            previewRequired = false,
            allowAutoBind = true,
        }
    elseif s >= 70 then
        return {
            score = s,
            tier = "generate_with_review",
            label = "Generate With Review",
            autoGenerate = true,
            requiresReview = true,
            previewRequired = false,
            allowAutoBind = true,
        }
    elseif s >= 40 then
        return {
            score = s,
            tier = "preview_required",
            label = "Preview Required",
            autoGenerate = false,
            requiresReview = true,
            previewRequired = true,
            allowAutoBind = false,
        }
    else
        return {
            score = s,
            tier = "no_auto_binding",
            label = "No Auto-Binding",
            autoGenerate = false,
            requiresReview = true,
            previewRequired = true,
            allowAutoBind = false,
        }
    end
end

function ConfidenceEngine:Evaluate(behavior, controlType, opts)
    opts = type(opts) == "table" and opts or {}
    local rawScore = 0
    local breakdown = {}
    local assumptions = {}

    for _, a in ipairs(behavior.assumptions or {}) do
        table.insert(assumptions, a)
    end

    for _, ev in ipairs(behavior.evidence or {}) do
        local w = tonumber(ev.weight) or 10
        rawScore = rawScore + w
        table.insert(breakdown, {
            kind = ev.kind,
            delta = w,
            detail = ev.detail,
        })
    end

    -- Bonus when both RobloxKB API verification AND concrete dataflow/callgraph binding exist
    if behavior.targetPropMeta and behavior.targetPropMeta.canScriptWrite then
        rawScore = rawScore + 10
        table.insert(breakdown, { kind = "api_write_verified", delta = 10, detail = "Target property confirmed writable in Roblox API metadata" })
    end
    if behavior.sourceFunc and (behavior.sourceSymbol or behavior.sourceField) then
        rawScore = rawScore + 8
        table.insert(breakdown, { kind = "dual_var_func_binding", delta = 8, detail = "Both state variable and controlling function resolved" })
    end

    -- Deductions for unresolved assumptions, partial analysis, or complex/unknown controls
    if #assumptions > 0 then
        local pen = math.min(24, #assumptions * 8)
        rawScore = rawScore - pen
        table.insert(breakdown, { kind = "assumption_penalty", delta = -pen, detail = tostring(#assumptions) .. " unresolved assumption(s)" })
    end

    if opts.partialAnalysis then
        rawScore = rawScore - 20
        table.insert(breakdown, { kind = "partial_analysis_penalty", delta = -20, detail = "Analysis was partial or truncated" })
        table.insert(assumptions, "Upstream static analysis was partial; binding completeness is uncertain.")
    end

    if controlType == "Custom" then
        rawScore = math.min(rawScore, 62)
    end

    -- Hard security caps: dynamic execution or unresolved dynamic calls NEVER auto-bind!
    local hasDynamic = false
    local hasNetwork = false
    for _, fx in ipairs(behavior.sideEffects or {}) do
        if fx == "dynamic_exec" or fx == "unresolved_dynamic" then
            hasDynamic = true
        elseif fx == "network_call" then
            hasNetwork = true
        end
    end

    if hasDynamic or behavior.category == "unknown_behavior" then
        rawScore = math.min(rawScore, 35)
        table.insert(breakdown, { kind = "unknown_or_dynamic_cap", delta = 0, detail = "Capped <= 35: unknown or dynamic behavior cannot auto-bind" })
    elseif hasNetwork or behavior.requiresConfirmation then
        rawScore = math.min(rawScore, 68)
        table.insert(breakdown, { kind = "confirmation_cap", delta = 0, detail = "Capped <= 68: requires preview and confirmation" })
    end

    local decision = self:ClassifyTier(rawScore)
    local validationStatus = "valid"
    if hasDynamic or behavior.category == "unknown_behavior" then
        validationStatus = "blocked"
    elseif decision.requiresReview or #assumptions > 0 then
        validationStatus = "needs_review"
    end

    return {
        score = decision.score,
        tier = decision.tier,
        decision = decision,
        breakdown = breakdown,
        unresolvedAssumptions = assumptions,
        validationStatus = validationStatus,
        securityNotice = SECURITY_NOTICE,
    }
end

return ConfidenceEngine
