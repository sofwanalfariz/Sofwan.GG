local Discovery = {}
Discovery.__index = Discovery

local VALID_EXTS = {
    [".lua"] = true,
    [".luau"] = true,
    [".txt"] = true,
    [".list"] = true,
}

local function splitPathParts(relPath)
    local parts = {}
    for part in tostring(relPath):gmatch("[^/]+") do
        table.insert(parts, part)
    end
    return parts
end

local function getExtAndStem(filename)
    local ext = filename:match("(%.[^%.]+)$")
    if not ext then
        return "", filename
    end
    return string.lower(ext), filename:sub(1, #filename - #ext)
end

local function hasIgnoredSegment(parts)
    for _, part in ipairs(parts) do
        local first = part:sub(1, 1)
        if first == "_" or first == "." then
            return true
        end
    end
    return false
end

local function slugify(text)
    local s = string.lower(tostring(text or "")):gsub("[^a-z0-9]+", "_"):gsub("^_+", ""):gsub("_+$", "")
    return s ~= "" and s or "plugin"
end

local function makeStableId(path)
    local trimmed = tostring(path or "plugin"):gsub("^features/", ""):gsub("%.[^%.]+$", "")
    local parts = {}
    for seg in trimmed:gmatch("[^/]+") do
        table.insert(parts, slugify(seg))
    end
    return table.concat(parts, ".")
end

local function extractDigitsFromParts(parts, lastIndex)
    local seen = {}
    local ids = {}
    for i = 1, lastIndex do
        for digits in tostring(parts[i]):gmatch("%d+") do
            local num = tonumber(digits)
            if num and not seen[num] then
                seen[num] = true
                table.insert(ids, num)
            end
        end
    end
    table.sort(ids)
    return ids
end

local function buildIndexLookup(baseIndex)
    local byPath = {}
    local bySha = {}
    if type(baseIndex) ~= "table" then
        return byPath, bySha
    end

    local function register(entry)
        if type(entry) == "table" and type(entry.path) == "string" then
            if not byPath[entry.path] then
                byPath[entry.path] = entry
            end
            local blob = entry.blobSha or (type(baseIndex.blobs) == "table" and baseIndex.blobs[entry.path])
            if type(blob) == "string" and blob ~= "" then
                bySha[blob] = entry
            end
        end
    end

    if type(baseIndex.plugins) == "table" then
        for _, entry in ipairs(baseIndex.plugins) do
            register(entry)
        end
    end
    for _, bucket in ipairs({ "universal", "games", "external" }) do
        if type(baseIndex[bucket]) == "table" then
            for _, entry in ipairs(baseIndex[bucket]) do
                register(entry)
            end
        end
    end
    return byPath, bySha
end

function Discovery.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _logger = deps.Logger,
        _cache = deps.Cache,
        _analyzer = deps.Analyzer,
        _fetchLiveTree = deps.FetchLiveTree,
        _fetchBaseIndex = deps.FetchBaseIndex,
        _lastDelta = nil,
    }, Discovery)
end

function Discovery:GetLastDelta()
    return self._lastDelta
end

function Discovery:MergeLiveTree(treePayload, baseIndex, corePaths)
    if type(treePayload) ~= "table" or type(treePayload.tree) ~= "table" then
        return nil, false, nil
    end

    local coreSet = {}
    for _, p in ipairs(corePaths or {}) do
        coreSet[p] = true
    end

    local byPath, bySha = buildIndexLookup(baseIndex)
    local baseBlobs = (type(baseIndex) == "table" and type(baseIndex.blobs) == "table") and baseIndex.blobs or nil

    local liveBlobs = {}
    local liveFeaturePaths = {}
    local seenIds = {}
    local collisions = {}
    local coreChanged = false
    local featuresChanged = false

    local added = {}
    local modified = {}
    local deleted = {}
    local renamed = {}

    local universal = {}
    local games = {}
    local external = {}
    local plugins = {}

    for _, item in ipairs(treePayload.tree) do
        if type(item) == "table" and item.type == "blob" and type(item.path) == "string" then
            local path = item.path
            local blobSha = type(item.sha) == "string" and item.sha or nil

            if coreSet[path] then
                liveBlobs[path] = blobSha
                if baseBlobs and blobSha and baseBlobs[path] ~= blobSha then
                    coreChanged = true
                end
            elseif path:sub(1, 9) == "features/" then
                local subPath = path:sub(10)
                local parts = splitPathParts(subPath)
                if #parts >= 1 and not hasIgnoredSegment(parts) then
                    local filename = parts[#parts]
                    local ext, stem = getExtAndStem(filename)
                    if VALID_EXTS[ext] then
                        liveFeaturePaths[path] = true
                        liveBlobs[path] = blobSha

                        local existing = byPath[path]
                        local isNew = (existing == nil)
                        local isModified = false
                        local renamedFrom = nil

                        if isNew then
                            featuresChanged = true
                            if blobSha and bySha[blobSha] and bySha[blobSha].path ~= path then
                                renamedFrom = bySha[blobSha].path
                                table.insert(renamed, { fromPath = renamedFrom, toPath = path, sha = blobSha })
                            else
                                table.insert(added, { path = path })
                            end
                        elseif baseBlobs and blobSha and baseBlobs[path] ~= blobSha then
                            isModified = true
                            featuresChanged = true
                            table.insert(modified, { path = path })
                        end

                        local bucket = parts[1]
                        local targetBucket = nil
                        local folderGroup = nil
                        local folderIds = nil

                        if bucket == "universal" and #parts >= 2 then
                            targetBucket = "universal"
                            if #parts > 2 then
                                local g = {}
                                for i = 2, #parts - 1 do table.insert(g, parts[i]) end
                                folderGroup = table.concat(g, " / ")
                            end
                        elseif bucket == "games" and #parts >= 2 then
                            targetBucket = "games"
                            folderIds = extractDigitsFromParts(parts, #parts - 1)
                            if #parts > 3 then
                                local g = {}
                                for i = 3, #parts - 1 do table.insert(g, parts[i]) end
                                folderGroup = table.concat(g, " / ")
                            end
                        elseif bucket == "external" and #parts >= 2 then
                            targetBucket = "external"
                            if #parts > 2 then
                                local g = {}
                                for i = 2, #parts - 1 do table.insert(g, parts[i]) end
                                folderGroup = table.concat(g, " / ")
                            end
                        elseif #parts == 1 then
                            targetBucket = (ext == ".txt" or ext == ".list") and "external" or "universal"
                        end

                        if targetBucket then
                            local pluginId = (existing and existing.id) or makeStableId(path)
                            if seenIds[pluginId] then
                                table.insert(collisions, { id = pluginId, first = seenIds[pluginId], second = path })
                            else
                                seenIds[pluginId] = path
                                local status = "published"
                                if isNew or isModified or (existing and existing.validationStatus == "unvalidated") then
                                    status = "unvalidated"
                                elseif existing and existing.validationStatus then
                                    status = existing.validationStatus
                                end

                                local entry = {
                                    id = pluginId,
                                    path = path,
                                    name = stem,
                                    title = (existing and (existing.title or existing.name)) or nil,
                                    version = (existing and existing.version) or "1.0.0",
                                    category = (existing and existing.category) or nil,
                                    type = (existing and existing.type) or nil,
                                    group = (existing and (existing.group or existing.section)) or folderGroup,
                                    ids = (existing and existing.ids) or (folderIds and #folderIds > 0 and folderIds or nil),
                                    dependencies = existing and existing.dependencies or nil,
                                    permissions = existing and existing.permissions or nil,
                                    pinned = existing and existing.pinned,
                                    sha256 = (not isNew and not isModified and existing) and existing.sha256 or nil,
                                    blobSha = blobSha,
                                    sourceBucket = targetBucket,
                                    validationStatus = status,
                                }

                                if targetBucket == "universal" then
                                    table.insert(universal, entry)
                                elseif targetBucket == "games" then
                                    table.insert(games, entry)
                                else
                                    table.insert(external, entry)
                                end
                                table.insert(plugins, entry)
                            end
                        end
                    end
                end
            end
        end
    end

    local renamedOldPaths = {}
    for _, r in ipairs(renamed) do
        renamedOldPaths[r.fromPath] = true
    end
    for oldPath in pairs(byPath) do
        if not liveFeaturePaths[oldPath] and not renamedOldPaths[oldPath] then
            featuresChanged = true
            table.insert(deleted, { path = oldPath })
        end
    end

    local function byPathSort(a, b)
        return a.path < b.path
    end
    table.sort(universal, byPathSort)
    table.sort(games, byPathSort)
    table.sort(external, byPathSort)
    table.sort(plugins, byPathSort)

    local treeShort = type(treePayload.sha) == "string" and treePayload.sha:sub(1, 7) or "live"
    local isDirty = coreChanged or featuresChanged or (type(baseIndex) ~= "table")
    local baseBuild = (type(baseIndex) == "table" and type(baseIndex.build_id) == "string") and baseIndex.build_id or nil

    local delta = {
        added = added,
        modified = modified,
        deleted = deleted,
        renamed = renamed,
        collisions = collisions,
        coreChanged = coreChanged,
        featuresChanged = featuresChanged,
    }
    self._lastDelta = delta

    local merged = {
        schemaVersion = (type(baseIndex) == "table" and baseIndex.schemaVersion) or "2.0.0",
        version = (type(baseIndex) == "table" and baseIndex.version) or "2.0.0",
        build_id = isDirty and ("live-" .. treeShort) or (baseBuild or ("live-" .. treeShort)),
        commit = (not isDirty and type(baseIndex) == "table") and baseIndex.commit or nil,
        channel = (type(baseIndex) == "table" and baseIndex.channel) or "stable",
        source_mode = isDirty and "Live" or "Synced",
        core = (type(baseIndex) == "table" and baseIndex.core) or {},
        plugins = plugins,
        quarantined = (type(baseIndex) == "table" and baseIndex.quarantined) or {},
        universal = universal,
        games = games,
        external = external,
        blobs = liveBlobs,
    }

    return merged, isDirty, delta
end

function Discovery:Discover(opts)
    opts = type(opts) == "table" and opts or {}
    local corePaths = opts.CorePaths or {}
    local baseIndex = opts.BaseIndex

    if not baseIndex and type(self._fetchBaseIndex) == "function" then
        local okBase, fetched = pcall(self._fetchBaseIndex)
        if okBase and type(fetched) == "table" then
            baseIndex = fetched
            if self._cache then
                self._cache:SetIndex(baseIndex, nil, baseIndex.version)
            end
        end
    end

    -- Mode A: Live Discovery with ETag conditional caching
    if opts.EnableLive ~= false and type(self._fetchLiveTree) == "function" then
        local cachedEtag = self._cache and self._cache:GetETag("live_tree") or nil
        local okLive, treePayload, newEtag, notModified = pcall(self._fetchLiveTree, cachedEtag)
        if okLive then
            if notModified == true and type(baseIndex) == "table" then
                baseIndex.source_mode = "Synced"
                return baseIndex, false, { notModified = true }
            end
            if type(treePayload) == "table" and type(treePayload.tree) == "table" then
                if self._cache and type(newEtag) == "string" and newEtag ~= "" then
                    self._cache:SetETag("live_tree", newEtag)
                end
                local merged, isDirty, delta = self:MergeLiveTree(treePayload, baseIndex, corePaths)
                if merged then
                    if self._cache then
                        self._cache:SetIndex(merged, newEtag, merged.version)
                    end
                    return merged, isDirty, delta
                end
            end
        elseif self._logger then
            self._logger:Info("discovery", "Live discovery unavailable; using index fallback.")
        end
    end

    -- Mode B: Registry index fallback
    if type(baseIndex) == "table" then
        baseIndex.source_mode = baseIndex.source_mode or "Index"
        return baseIndex, false, nil
    end

    -- Mode C: Cached offline index fallback
    if self._cache then
        local offlineIndex = self._cache:GetIndex()
        if type(offlineIndex) == "table" then
            offlineIndex.source_mode = "Cached"
            if self._logger then
                self._logger:Warn("discovery", "Using cached offline registry index.")
            end
            return offlineIndex, false, nil
        end
    end

    return nil, false, nil
end

return Discovery
