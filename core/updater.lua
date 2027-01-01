local Updater = {}
Updater.__index = Updater

local VALID_CHANNELS = {
    stable = true,
    beta = true,
    dev = true,
}

local function parseSemver(ver)
    local maj, min, pat, pre = tostring(ver or "0.0.0"):match("^(%d+)%.(%d+)%.(%d+)%-?(.*)$")
    if not maj then
        return 0, 0, 0, ""
    end
    return tonumber(maj), tonumber(min), tonumber(pat), pre or ""
end

function Updater.CompareVersion(v1, v2)
    local a1, a2, a3, ap = parseSemver(v1)
    local b1, b2, b3, bp = parseSemver(v2)
    if a1 ~= b1 then return a1 < b1 and -1 or 1 end
    if a2 ~= b2 then return a2 < b2 and -1 or 1 end
    if a3 ~= b3 then return a3 < b3 and -1 or 1 end
    if ap == bp then return 0 end
    if ap == "" then return 1 end
    if bp == "" then return -1 end
    return ap < bp and -1 or 1
end

local function indexByPath(list)
    local out = {}
    if type(list) ~= "table" then
        return out
    end
    for _, item in ipairs(list) do
        if type(item) == "table" and type(item.path) == "string" then
            out[item.path] = item
        end
    end
    return out
end

function Updater.new(deps)
    deps = type(deps) == "table" and deps or {}
    local config = deps.Config
    local savedChannel = config and config:Get("SofwanGG::ReleaseChannel", nil) or nil
    local initialChannel = (savedChannel and VALID_CHANNELS[savedChannel]) and savedChannel
        or (deps.Channel and VALID_CHANNELS[deps.Channel] and deps.Channel)
        or "stable"

    return setmetatable({
        _logger = deps.Logger,
        _config = config,
        _security = deps.Security,
        _cache = deps.Cache,
        _currentIndex = deps.CurrentIndex,
        _fetchRemoteIndex = deps.FetchRemoteIndex,
        _applyUpdateCallback = deps.ApplyUpdateCallback,
        _rollbackCallback = deps.RollbackCallback,
        _channel = initialChannel,
        _snapshots = {},
        _lastPreview = nil,
    }, Updater)
end

function Updater:GetChannel()
    return self._channel
end

function Updater:SetChannel(channel)
    local ch = string.lower(tostring(channel or "stable"))
    if not VALID_CHANNELS[ch] then
        return false, "Invalid channel"
    end
    self._channel = ch
    if self._config then
        self._config:Set("SofwanGG::ReleaseChannel", ch)
        self._config:Save()
    end
    return true, nil
end

function Updater:GetChannels()
    return { "stable", "beta", "dev" }
end

function Updater:VerifyPayload(source, expectedSha256)
    if type(source) ~= "string" or #source == 0 then
        return false, "Empty downloaded payload"
    end
    if self._security and type(self._security.VerifyHash) == "function" then
        local ok, _, err = self._security:VerifyHash(source, expectedSha256)
        if not ok then
            return false, err or "Integrity mismatch"
        end
    end
    return true, nil
end

function Updater:PreviewUpdates(remoteIndex)
    if type(remoteIndex) ~= "table" then
        return nil, "Invalid remote index"
    end

    local curr = type(self._currentIndex) == "table" and self._currentIndex or {}
    local currVer = tostring(curr.version or "2.0.0")
    local targetVer = tostring(remoteIndex.version or "2.0.0")
    local currBuild = tostring(curr.build_id or "local")
    local targetBuild = tostring(remoteIndex.build_id or "local")

    local currCore = indexByPath(curr.core)
    local nextCore = indexByPath(remoteIndex.core)
    local coreChanges = {}
    local uiChanges = {}

    for path, nextRec in pairs(nextCore) do
        local prevRec = currCore[path]
        if not prevRec or prevRec.sha256 ~= nextRec.sha256 then
            local targetList = (nextRec.scope == "ui") and uiChanges or coreChanges
            table.insert(targetList, {
                id = nextRec.id,
                path = path,
                fromSha = prevRec and prevRec.sha256 or nil,
                toSha = nextRec.sha256,
            })
        end
    end

    local currPlugins = indexByPath(curr.plugins)
    local nextPlugins = indexByPath(remoteIndex.plugins)
    local addedPlugins = {}
    local updatedPlugins = {}
    local removedPlugins = {}

    for path, nextRec in pairs(nextPlugins) do
        local prevRec = currPlugins[path]
        if not prevRec then
            table.insert(addedPlugins, { id = nextRec.id, name = nextRec.name, path = path })
        elseif prevRec.sha256 ~= nextRec.sha256 or prevRec.version ~= nextRec.version then
            table.insert(updatedPlugins, {
                id = nextRec.id,
                name = nextRec.name,
                path = path,
                fromVersion = prevRec.version,
                toVersion = nextRec.version,
            })
        end
    end
    for path, prevRec in pairs(currPlugins) do
        if not nextPlugins[path] then
            table.insert(removedPlugins, { id = prevRec.id, name = prevRec.name, path = path })
        end
    end

    local versionCmp = Updater.CompareVersion(targetVer, currVer)
    local registryChanged = (currBuild ~= targetBuild) or (versionCmp ~= 0)
    local hasUpdates = registryChanged
        or (#coreChanges > 0)
        or (#uiChanges > 0)
        or (#addedPlugins > 0)
        or (#updatedPlugins > 0)
        or (#removedPlugins > 0)

    local preview = {
        hasUpdates = hasUpdates,
        channel = self._channel,
        currentVersion = currVer,
        targetVersion = targetVer,
        versionComparison = versionCmp,
        currentBuild = currBuild,
        targetBuild = targetBuild,
        registryChanged = registryChanged,
        coreChanges = coreChanges,
        uiChanges = uiChanges,
        pluginChanges = {
            added = addedPlugins,
            updated = updatedPlugins,
            removed = removedPlugins,
        },
        remoteIndex = remoteIndex,
    }

    self._lastPreview = preview
    return preview, nil
end

function Updater:FormatPreview(preview)
    if type(preview) ~= "table" then
        return "No update data."
    end
    if not preview.hasUpdates then
        return string.format("Up to date (v%s | %s)", preview.currentVersion, preview.currentBuild)
    end
    local pc = preview.pluginChanges or { added = {}, updated = {}, removed = {} }
    return string.format(
        "Update available: v%s (%s -> %s)\nCore: %d | UI: %d | Plugins: +%d ~%d -%d",
        preview.targetVersion,
        preview.currentBuild,
        preview.targetBuild,
        #(preview.coreChanges or {}),
        #(preview.uiChanges or {}),
        #(pc.added or {}),
        #(pc.updated or {}),
        #(pc.removed or {})
    )
end

function Updater:CheckUpdates()
    if type(self._fetchRemoteIndex) ~= "function" then
        return nil, "Remote update check unavailable in offline/bundle mode"
    end
    local ok, remoteIndex, err = pcall(self._fetchRemoteIndex, self._channel)
    if not ok or type(remoteIndex) ~= "table" then
        local reason = (not ok and tostring(remoteIndex)) or tostring(err or "network unavailable")
        if self._logger then
            self._logger:Warn("updater", "Update check failed: " .. reason)
        end
        return nil, reason
    end
    return self:PreviewUpdates(remoteIndex)
end

function Updater:CreateSnapshot(snapshot)
    if type(snapshot) ~= "table" then
        return false
    end
    table.insert(self._snapshots, snapshot)
    if #self._snapshots > 3 then
        table.remove(self._snapshots, 1)
    end
    return true
end

function Updater:HasRollback()
    return #self._snapshots > 0
end

function Updater:GetLatestSnapshot()
    return self._snapshots[#self._snapshots]
end

function Updater:Rollback()
    local snap = table.remove(self._snapshots)
    if not snap then
        return false, "No rollback snapshot available"
    end
    if type(self._rollbackCallback) == "function" then
        local ok, err = pcall(self._rollbackCallback, snap)
        if not ok then
            return false, tostring(err)
        end
        return true, nil
    end
    self._currentIndex = snap.index or self._currentIndex
    return true, nil
end

return Updater
