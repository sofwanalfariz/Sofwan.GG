local LayoutEngine = {}
LayoutEngine.__index = LayoutEngine

-- Semantic Layout & Grouping Engine (Phase 6):
-- Groups related controls into clean sections, orders controls ergonomically,
-- eliminates duplicate controls, and generates concise descriptions from
-- semantic evidence while preserving Zero-Leak UI hygiene.

local GROUP_ORDER = {
    Controls = 10,
    Character = 20,
    Camera = 30,
    Lighting = 40,
    World = 50,
    Visuals = 60,
    Audio = 70,
    Modes = 80,
    Tuning = 90,
    Configuration = 100,
    Input = 110,
    Actions = 120,
    Interaction = 130,
    Vehicle = 140,
    Interface = 150,
    Network = 160,
    Status = 170,
    Monitoring = 180,
    ["State Machine"] = 190,
    Advanced = 200,
    ["Review Required"] = 210,
    General = 250,
}

local CONTROL_PRIORITY = {
    Toggle = 10,
    Slider = 20,
    Dropdown = 30,
    ColorPicker = 40,
    Input = 50,
    Keybind = 60,
    Button = 70,
    Paragraph = 80,
    Custom = 90,
}

local function buildCompactDesc(mapping)
    local b = type(mapping.binding) == "table" and mapping.binding or {}
    if mapping.desc and type(mapping.desc) == "string" and mapping.desc ~= "" then
        return mapping.desc
    end
    if b.targetClass and b.targetProperty then
        return tostring(b.targetClass) .. "." .. tostring(b.targetProperty)
    end
    if b.funcName and b.stopFuncName then
        return b.funcName .. " / " .. b.stopFuncName
    end
    if b.funcName then
        return b.funcName .. "()"
    end
    if mapping.control == "Paragraph" then
        return (mapping.config and mapping.config.content) or "Read-only status"
    end
    if mapping.control == "Custom" then
        return "Manual review required"
    end
    return nil
end

local function makeDedupSignature(mapping)
    local b = type(mapping.binding) == "table" and mapping.binding or {}
    if b.targetClass and b.targetProperty then
        return "PROP|" .. tostring(mapping.control) .. "|" .. tostring(b.targetClass) .. "." .. tostring(b.targetProperty)
    end
    if b.funcName and b.funcName ~= "" then
        return "FN|" .. tostring(mapping.control) .. "|" .. tostring(b.funcName)
    end
    if b.fieldRef and b.fieldRef ~= "" then
        return "FLD|" .. tostring(mapping.control) .. "|" .. tostring(b.fieldRef)
    end
    if b.varName and b.varName ~= "" then
        return "VAR|" .. tostring(mapping.control) .. "|" .. tostring(b.varName)
    end
    return "ID|" .. tostring(mapping.id or mapping.title)
end

function LayoutEngine.new()
    return setmetatable({}, LayoutEngine)
end

function LayoutEngine:BuildLayout(mappings, opts)
    opts = type(opts) == "table" and opts or {}
    local includeDisabled = opts.includeDisabled == true
    local includeBlocked = opts.includeBlocked == true

    local groupsMap = {}
    local duplicatesRemoved = {}
    local skipped = {}
    local seenSigs = {}
    local activeCount = 0

    for idx, m in ipairs(mappings or {}) do
        if type(m) == "table" then
            local isEnabled = (m.enabled ~= false)
            local isBlocked = (m.policyTier == "no_auto_binding" and m.manualOverride ~= true)

            if (not includeDisabled and not isEnabled) or (not includeBlocked and isBlocked) then
                table.insert(skipped, {
                    id = m.id,
                    title = m.title,
                    reason = isBlocked and "no_auto_binding" or "disabled",
                })
            else
                local sig = makeDedupSignature(m)
                if seenSigs[sig] then
                    table.insert(duplicatesRemoved, {
                        id = m.id,
                        title = m.title,
                        duplicateOf = seenSigs[sig],
                        signature = sig,
                    })
                else
                    seenSigs[sig] = m.id or m.title
                    local groupName = tostring(m.group or "General")
                    if not groupsMap[groupName] then
                        groupsMap[groupName] = {
                            name = groupName,
                            order = GROUP_ORDER[groupName] or 220,
                            items = {},
                        }
                    end
                    local item = {
                        mapping = m,
                        id = m.id or ("item_" .. tostring(idx)),
                        control = m.control,
                        title = tostring(m.title or "Control"),
                        desc = buildCompactDesc(m),
                        order = tonumber(m.order) or (idx * 10),
                        priority = CONTROL_PRIORITY[m.control] or 95,
                        confidence = tonumber(m.confidence) or 0,
                        policyTier = m.policyTier,
                    }
                    table.insert(groupsMap[groupName].items, item)
                    activeCount = activeCount + 1
                end
            end
        end
    end

    local sections = {}
    for _, grp in pairs(groupsMap) do
        table.sort(grp.items, function(a, b)
            if a.order ~= b.order then
                return a.order < b.order
            end
            if a.priority ~= b.priority then
                return a.priority < b.priority
            end
            return tostring(a.title) < tostring(b.title)
        end)
        table.insert(sections, grp)
    end

    table.sort(sections, function(a, b)
        if a.order ~= b.order then
            return a.order < b.order
        end
        return tostring(a.name) < tostring(b.name)
    end)

    return {
        sections = sections,
        totalControls = activeCount,
        sectionCount = #sections,
        duplicatesRemoved = duplicatesRemoved,
        skipped = skipped,
    }
end

return LayoutEngine
