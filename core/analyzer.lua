local Analyzer = {}
Analyzer.__index = Analyzer

local CATEGORIES = {
    "Admin",
    "Farming",
    "Combat",
    "Utility",
    "Movement",
    "Teleport",
    "Interface",
    "Performance",
    "Universal",
    "Other",
}

local CATEGORY_ALIASES = {
    admin = "Admin",
    farming = "Farming",
    farm = "Farming",
    combat = "Combat",
    utility = "Utility",
    hubs = "Utility",
    hub = "Utility",
    misc = "Utility",
    scripts = "Utility",
    movement = "Movement",
    move = "Movement",
    speed = "Movement",
    teleport = "Teleport",
    tp = "Teleport",
    interface = "Interface",
    visuals = "Interface",
    visual = "Interface",
    performance = "Performance",
    fps = "Performance",
    universal = "Universal",
    other = "Other",
}

local CATEGORY_RULES = {
    { category = "Admin", keywords = { "admin", "infinite_yield", "nameless", "cmd", "command" } },
    { category = "Farming", keywords = { "farm", "autofarm", "grind", "quest", "harvest", "chest", "collect", "fish" } },
    { category = "Combat", keywords = { "combat", "aim", "kill", "parry", "pvp", "hitbox", "weapon", "esp" } },
    { category = "Movement", keywords = { "speed", "walk", "jump", "noclip", "fly", "sprint", "dash", "move" } },
    { category = "Teleport", keywords = { "teleport", "tp", "waypoint", "warp", "goto" } },
    { category = "Interface", keywords = { "day", "night", "light", "fog", "bright", "sky", "visual", "hud", "ui" } },
    { category = "Performance", keywords = { "fps", "boost", "perf", "antilag", "optimizer" } },
    { category = "Utility", keywords = { "utility", "afk", "hub", "tool", "helper", "talentless" } },
}

local KNOWN_GAMES = {
    [2753915549] = "Blox Fruits",
    [4442272183] = "Blox Fruits",
    [7449423635] = "Blox Fruits",
    [994732206] = "Blox Fruits",
    [4924922222] = "Brookhaven RP",
    [6516141723] = "DOORS",
    [6839171747] = "DOORS",
    [8737899170] = "Pet Simulator 99",
    [155615604] = "Prison Life",
    [142823291] = "Murder Mystery 2",
    [286090429] = "Arsenal",
    [189707] = "Natural Disaster Survival",
}

local function trim(str)
    return (tostring(str or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function normalizeLf(str)
    return (tostring(str or ""):gsub("\r\n", "\n"):gsub("\r", "\n"))
end

local function slugify(text)
    local s = string.lower(tostring(text or "")):gsub("[^a-z0-9]+", "_"):gsub("^_+", ""):gsub("_+$", "")
    return s ~= "" and s or "plugin"
end

local function prettifyName(rawName)
    local clean = tostring(rawName or "Plugin")
    clean = clean:gsub("%.lua[u]?$", ""):gsub("%.txt$", ""):gsub("%.list$", "")
    clean = clean:gsub("[_%-]+", " ")
    clean = clean:gsub("(%a)([%w']*)", function(first, rest)
        return string.upper(first) .. rest
    end)
    return trim(clean)
end

local function deriveTitleFromUrl(url)
    local clean = tostring(url or ""):gsub("%?.*$", ""):gsub("/+$", "")
    local lastSeg = clean:match("/([^/]+)$") or clean:match("://([^/]+)") or "Script"
    lastSeg = lastSeg:gsub("%%20", " ")
    local low = string.lower(lastSeg)
    if low == "source" or low == "main.lua" or low == "raw" then
        local prevSeg = clean:match("/([^/]+)/[^/]+$")
        if prevSeg and prevSeg ~= "" then
            lastSeg = prevSeg
        end
    end
    return prettifyName(lastSeg)
end

local function parseIdNumbers(rawText)
    local seen = {}
    local ids = {}
    for digits in tostring(rawText or ""):gmatch("%d+") do
        local num = tonumber(digits)
        if num and not seen[num] then
            seen[num] = true
            table.insert(ids, num)
        end
    end
    table.sort(ids)
    return ids
end

local function parseCsvList(rawText)
    local out = {}
    local seen = {}
    for part in tostring(rawText or ""):gmatch("[^,;]+") do
        local t = trim(part)
        if t ~= "" and not seen[t] then
            seen[t] = true
            table.insert(out, t)
        end
    end
    return out
end

local function mergeIdLists(listA, listB)
    local seen = {}
    local out = {}
    local function add(list)
        if type(list) ~= "table" then
            return
        end
        for _, v in ipairs(list) do
            local num = tonumber(v)
            if num and not seen[num] then
                seen[num] = true
                table.insert(out, num)
            end
        end
    end
    add(listA)
    add(listB)
    table.sort(out)
    return out
end

local function normalizeCategory(raw)
    if type(raw) ~= "string" then
        return nil
    end
    return CATEGORY_ALIASES[string.lower(trim(raw))]
end

local function isLineMetaTag(line)
    local trimmed = trim(line)
    if trimmed == "" then
        return true, nil, nil
    end
    local body = trimmed:match("^%-%-%s*(.*)$")
        or trimmed:match("^#%s*(.*)$")
        or trimmed:match("^//%s*(.*)$")
    if not body then
        return false, nil, nil
    end
    local tag, val = body:match("^@([%w_%-]+)%s*:%s*(.*)$")
    if tag then
        return true, string.lower(tag), trim(val)
    end
    return false, nil, nil
end

function Analyzer.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _logger = deps.Logger,
    }, Analyzer)
end

function Analyzer.GetCategories()
    return CATEGORIES
end

function Analyzer.Slugify(text)
    return slugify(text)
end

function Analyzer.PrettifyName(name)
    return prettifyName(name)
end

function Analyzer.MergeIdLists(a, b)
    return mergeIdLists(a, b)
end

function Analyzer.ParseMetadata(source)
    local text = normalizeLf(source)
    local meta = {
        name = nil,
        title = nil,
        version = nil,
        category = nil,
        group = nil,
        tab = nil,
        icon = nil,
        order = nil,
        game = nil,
        author = nil,
        description = nil,
        desc = nil,
        type = nil,
        entry = nil,
        enabled = nil,
        ids = {},
        placeIds = {},
        gameIds = {},
        dependencies = {},
        permissions = {},
        tags = {},
        hasSupfBlock = false,
    }
    local warnings = {}

    local function applyTag(tag, val)
        if not tag or not val or val == "" then
            return
        end
        tag = string.lower(tag)
        if tag == "name" and not meta.name then
            meta.name = val
        elseif tag == "title" and not meta.title then
            meta.title = val
        elseif tag == "version" and not meta.version then
            meta.version = val
        elseif tag == "category" and not meta.category then
            local norm = normalizeCategory(val)
            if norm then
                meta.category = norm
            else
                table.insert(warnings, "Unknown category: " .. val)
            end
        elseif (tag == "group" or tag == "section") and not meta.group then
            meta.group = val
        elseif tag == "tab" and not meta.tab then
            meta.tab = val
        elseif tag == "icon" and not meta.icon then
            meta.icon = val
        elseif tag == "order" and meta.order == nil then
            local num = tonumber(val)
            if num then
                meta.order = num
            else
                table.insert(warnings, "Invalid @order: " .. val)
            end
        elseif tag == "game" and not meta.game then
            meta.game = val
        elseif tag == "author" and not meta.author then
            meta.author = val
        elseif (tag == "description" or tag == "desc") and not meta.description then
            meta.description = val
            meta.desc = val
        elseif tag == "type" and not meta.type then
            meta.type = string.lower(val)
        elseif tag == "entry" and meta.entry == nil then
            local low = string.lower(val)
            if low == "true" or low == "1" or low == "yes" then
                meta.entry = true
            elseif low == "false" or low == "0" or low == "no" then
                meta.entry = false
            else
                table.insert(warnings, "Invalid @entry: " .. val)
            end
        elseif tag == "enabled" and meta.enabled == nil then
            local low = string.lower(val)
            meta.enabled = (low == "true" or low == "1" or low == "yes")
        elseif tag == "placeid" or tag == "placeids" or tag == "ids" then
            local nums = parseIdNumbers(val)
            meta.placeIds = mergeIdLists(meta.placeIds, nums)
            meta.ids = mergeIdLists(meta.ids, nums)
        elseif tag == "gameid" or tag == "gameids" then
            local nums = parseIdNumbers(val)
            meta.gameIds = mergeIdLists(meta.gameIds, nums)
            meta.ids = mergeIdLists(meta.ids, nums)
        elseif tag == "dependencies" or tag == "deps" then
            for _, d in ipairs(parseCsvList(val)) do
                table.insert(meta.dependencies, d)
            end
        elseif tag == "permissions" or tag == "perms" then
            for _, p in ipairs(parseCsvList(val)) do
                table.insert(meta.permissions, p)
            end
        elseif tag == "tags" then
            for _, t in ipairs(parseCsvList(val)) do
                table.insert(meta.tags, t)
            end
        end
    end

    -- Check SUPF block header: --[[ ... ]] or --[=[ ... ]=]
    local body = text
    local blockStart, eqs, afterOpen = text:match("^%s*()%-%-%[(=*)%[()")
    if blockStart and eqs and afterOpen then
        local closeTok = "]" .. eqs .. "]"
        local closeIdx = text:find(closeTok, afterOpen, true)
        if closeIdx then
            local blockContent = text:sub(afterOpen, closeIdx - 1)
            local foundAnyTag = false
            for line in (blockContent .. "\n"):gmatch("(.-)\n") do
                local t = trim(line)
                local tag, val = t:match("^@([%w_%-]+)%s*:%s*(.*)$")
                if tag then
                    foundAnyTag = true
                    applyTag(tag, trim(val))
                end
            end
            if foundAnyTag then
                meta.hasSupfBlock = true
                body = text:sub(closeIdx + #closeTok):gsub("^\n+", "")
            end
        end
    end

    local lines = {}
    for line in (body .. "\n"):gmatch("(.-)\n") do
        table.insert(lines, line)
    end

    local maxScan = math.min(#lines, 25)
    for i = 1, maxScan do
        local _, tag, val = isLineMetaTag(lines[i])
        if tag then
            applyTag(tag, val)
        end
    end

    local startIdx = 1
    while startIdx <= #lines do
        local isHeader = isLineMetaTag(lines[startIdx])
        local trimmed = trim(lines[startIdx])
        if isHeader or trimmed:sub(1, 1) == "#" then
            startIdx = startIdx + 1
        else
            break
        end
    end

    local bodyLines = {}
    for i = startIdx, #lines do
        table.insert(bodyLines, lines[i])
    end
    local cleanBody = trim(table.concat(bodyLines, "\n"))

    if not meta.title and meta.name then
        meta.title = meta.name
    elseif not meta.name and meta.title then
        meta.name = meta.title
    end

    return meta, cleanBody, warnings
end

function Analyzer.StripHeaders(source)
    local _, cleanBody = Analyzer.ParseMetadata(source)
    return cleanBody
end

function Analyzer.ExtractSingleUrl(source)
    local cleanBody = Analyzer.StripHeaders(source)
    if cleanBody == "" then
        return nil
    end
    if not cleanBody:find("\n") and cleanBody:match("^https?://%S+$") then
        return cleanBody
    end
    local nonComment = {}
    for line in (cleanBody .. "\n"):gmatch("(.-)\n") do
        local t = trim(line)
        if t ~= "" and t:sub(1, 2) ~= "--" and t:sub(1, 1) ~= "#" and t:sub(1, 2) ~= "//" then
            table.insert(nonComment, t)
        end
    end
    if #nonComment == 1 and nonComment[1]:match("^https?://%S+$") then
        return nonComment[1]
    end
    return nil
end

function Analyzer.LooksLikeModuleContract(source)
    local stripped = tostring(source or ""):gsub("%-%-%[%[.-%]%]", ""):gsub("%-%-[^\n]*", "")
    if stripped:match("return%s+function%s*%(") ~= nil then
        return true
    end
    if stripped:match("return%s*{") ~= nil then
        return stripped:match("Elements%s*=") ~= nil
            or stripped:match("Name%s*=") ~= nil
            or stripped:match("Tab%s*=") ~= nil
            or stripped:match("Init%s*=") ~= nil
            or stripped:match("__sofwan_quick_list%s*=") ~= nil
    end
    if stripped:match("return%s+[%a_][%w_]*%s*$") ~= nil then
        return stripped:match("Elements%s*=") ~= nil
            or stripped:match("__sofwan_quick_list%s*=") ~= nil
    end
    return false
end

function Analyzer.ParseQuickList(source, defaultGroup)
    local normalized = normalizeLf(source)
    local currentGroup = tostring(defaultGroup or "Utility")
    local sectionIds = {}
    local items = {}

    for rawLine in (normalized .. "\n"):gmatch("(.-)\n") do
        local line = trim(rawLine)
        if line ~= "" and line:sub(1, 1) ~= "#" and line:sub(1, 2) ~= "--" and line:sub(1, 2) ~= "//" then
            local secHeader = line:match("^%[(.-)%]$")
            if secHeader then
                local secName, secIdPart = secHeader:match("^(.-)%s*|%s*(.+)$")
                if secName then
                    currentGroup = trim(secName)
                    sectionIds = parseIdNumbers(secIdPart)
                else
                    currentGroup = trim(secHeader)
                    sectionIds = {}
                end
            else
                local titlePart = nil
                local payloadRaw = line
                local lhs, maybeRhs = line:match("^(.-)%s*=%s*(.+)$")
                if lhs and maybeRhs then
                    local lhsClean = trim(lhs)
                    local lhsLow = string.lower(lhsClean)
                    if not lhsLow:match("^https?://")
                        and not lhsLow:match("^loadstring%s*%(")
                        and not lhsLow:match("^local%s+") then
                        titlePart = lhsClean
                        payloadRaw = trim(maybeRhs)
                    end
                end
                local payloadBody, idSuffix = payloadRaw:match("^(.-)%s*|%s*([%d,%s]+)$")
                local entryIds = mergeIdLists(sectionIds, idSuffix and parseIdNumbers(idSuffix) or nil)
                local payload = trim(payloadBody or payloadRaw)

                if payload ~= "" then
                    local isUrl = payload:match("^https?://%S+$") ~= nil
                    local title = titlePart and trim(titlePart) or nil
                    if not title or title == "" then
                        local quotedUrl = payload:match("[\"'](https?://[^\"'%s]+)[\"']")
                        if isUrl then
                            title = deriveTitleFromUrl(payload)
                        elseif quotedUrl then
                            title = deriveTitleFromUrl(quotedUrl)
                        else
                            title = "Script " .. tostring(#items + 1)
                        end
                    end

                    table.insert(items, {
                        title = title,
                        group = currentGroup ~= "" and currentGroup or "Utility",
                        ids = entryIds,
                        isUrl = isUrl,
                        payload = payload,
                    })
                end
            end
        end
    end

    return items
end

function Analyzer.InferCategory(name, group, path, body, meta)
    local evidence = {}
    if meta and meta.category then
        table.insert(evidence, "metadata:@category=" .. tostring(meta.category))
        return meta.category, 1.0, evidence
    end
    local groupCat = normalizeCategory(group)
    if groupCat then
        table.insert(evidence, "group=" .. tostring(group))
        return groupCat, 0.9, evidence
    end

    local haystack = string.lower(tostring(path or "") .. " " .. tostring(name or "") .. " " .. tostring(group or ""))
    local bestCat = nil
    local bestCount = 0
    for _, rule in ipairs(CATEGORY_RULES) do
        local hits = 0
        for _, kw in ipairs(rule.keywords) do
            if haystack:find(kw, 1, true) then
                hits = hits + 1
            end
        end
        if hits > bestCount then
            bestCount = hits
            bestCat = rule.category
        end
    end
    if bestCat then
        table.insert(evidence, "keyword_match:" .. bestCat)
        return bestCat, math.min(0.85, 0.65 + 0.1 * bestCount), evidence
    end

    local bodyLow = string.lower(tostring(body or ""))
    if bodyLow:find("walkspeed", 1, true) or bodyLow:find("cancollide", 1, true) then
        table.insert(evidence, "code:movement")
        return "Movement", 0.75, evidence
    end
    if bodyLow:find("lighting", 1, true) and bodyLow:find("clocktime", 1, true) then
        table.insert(evidence, "code:lighting")
        return "Interface", 0.75, evidence
    end

    table.insert(evidence, "fallback:Utility")
    return "Utility", 0.5, evidence
end

function Analyzer.ClassifyType(path, bucket, cleanBody, meta, singleUrl)
    if meta and meta.type then
        return meta.type
    end
    local lowPath = string.lower(tostring(path or ""))
    if lowPath:sub(-5) == ".list" then
        return "quick_list"
    end
    if singleUrl then
        return "external_url"
    end
    if Analyzer.LooksLikeModuleContract(cleanBody) then
        if bucket == "games" then return "game" end
        if bucket == "universal" then return "universal" end
        return "module"
    end
    if string.lower(cleanBody):find("loadstring", 1, true) then
        return "loadstring"
    end
    if lowPath:sub(-4) == ".txt" then
        return "external_text"
    end
    return "raw_lua"
end

function Analyzer.ResolveGameLabel(metaGame, ids)
    if type(metaGame) == "string" and metaGame ~= "" then
        return metaGame
    end
    if type(ids) == "table" then
        for _, id in ipairs(ids) do
            if KNOWN_GAMES[tonumber(id)] then
                return KNOWN_GAMES[tonumber(id)]
            end
        end
        if #ids > 0 then
            return "Experience " .. tostring(ids[1])
        end
    end
    return "Universal"
end

function Analyzer:Analyze(path, bucket, source, entryMeta)
    local meta, cleanBody, warnings = Analyzer.ParseMetadata(source)
    local singleUrl = Analyzer.ExtractSingleUrl(source)
    local stem = tostring(path or "plugin"):match("([^/]+)$") or "plugin"
    local name = meta.name or meta.title or (entryMeta and entryMeta.title) or prettifyName(stem)
    local group = meta.group or (entryMeta and entryMeta.group) or "Utility"
    local ptype = Analyzer.ClassifyType(path, bucket, cleanBody, meta, singleUrl)
    local cat, confidence, evidence = Analyzer.InferCategory(name, group, path, cleanBody, meta)
    local combinedIds = mergeIdLists(entryMeta and entryMeta.ids or nil, meta.ids)
    local gameLabel = Analyzer.ResolveGameLabel(meta.game, combinedIds)

    local noExt = tostring(path or "plugin"):gsub("^features/", ""):gsub("%.[^%.]+$", "")
    local idParts = {}
    for seg in noExt:gmatch("[^/]+") do
        table.insert(idParts, slugify(seg))
    end
    local pluginId = (entryMeta and entryMeta.id) or table.concat(idParts, ".")

    return {
        id = pluginId,
        name = name,
        description = meta.description or "",
        version = meta.version or (entryMeta and entryMeta.version) or "1.0.0",
        author = meta.author or "Sofwan.GG",
        category = cat,
        type = ptype,
        game = gameLabel,
        placeIds = meta.placeIds,
        gameIds = meta.gameIds,
        ids = combinedIds,
        group = group,
        tab = meta.tab,
        icon = meta.icon,
        order = meta.order,
        dependencies = meta.dependencies,
        permissions = meta.permissions,
        confidence = confidence,
        evidence = evidence,
        warnings = warnings,
        cleanBody = cleanBody,
        singleUrl = singleUrl,
        meta = meta,
    }
end

return Analyzer
