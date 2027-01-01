local State = {}
State.__index = State

function State.new()
    return setmetatable({
        _values = {},
        _buildId = "2.0.0",
        _version = "2.0.0",
        _channel = "stable",
        _catalog = {},
        Loaded = {
            universal = {},
            games = {},
            external = {},
        },
        Failed = {},
        Skipped = {},
        Quarantined = {},
    }, State)
end

function State:Get(key, defaultValue)
    local val = self._values[key]
    if val == nil then
        return defaultValue
    end
    return val
end

function State:Set(key, value)
    self._values[key] = value
    return value
end

function State:SetBuildId(buildId)
    self._buildId = tostring(buildId or "2.0.0")
end

function State:GetBuildId()
    return self._buildId
end

function State:SetVersion(ver)
    self._version = tostring(ver or "2.0.0")
end

function State:GetVersion()
    return self._version
end

function State:SetChannel(ch)
    self._channel = tostring(ch or "stable")
end

function State:GetChannel()
    return self._channel
end

function State:SetCatalog(items)
    self._catalog = type(items) == "table" and items or {}
end

function State:GetCatalog()
    return self._catalog
end

function State:RecordLoaded(category, entry)
    local bucket = self.Loaded[category]
    if not bucket then
        bucket = {}
        self.Loaded[category] = bucket
    end
    table.insert(bucket, entry)
end

function State:RecordFailed(category, source, errMessage)
    table.insert(self.Failed, {
        category = tostring(category or "unknown"),
        source = tostring(source or "module"),
        error = tostring(errMessage or "unknown error"),
    })
end

function State:RecordSkipped(category, source, reason)
    table.insert(self.Skipped, {
        category = tostring(category or "unknown"),
        source = tostring(source or "module"),
        reason = tostring(reason or ""),
    })
end

function State:RecordQuarantined(category, source, reason)
    table.insert(self.Quarantined, {
        category = tostring(category or "unknown"),
        source = tostring(source or "module"),
        reason = tostring(reason or "quarantined"),
    })
end

function State:GetStats()
    return {
        universal = #(self.Loaded.universal or {}),
        games = #(self.Loaded.games or {}),
        external = #(self.Loaded.external or {}),
        failed = #self.Failed,
        skipped = #self.Skipped,
        quarantined = #self.Quarantined,
    }
end

function State:ResetRuntime()
    self._values = {}
    self._catalog = {}
    self.Loaded = {
        universal = {},
        games = {},
        external = {},
    }
    self.Failed = {}
    self.Skipped = {}
    self.Quarantined = {}
end

return State
