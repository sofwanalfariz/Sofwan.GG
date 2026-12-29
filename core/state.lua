local State = {}
State.__index = State

function State.new()
    return setmetatable({
        _values = {},
        _buildId = "1.0.0",
        Loaded = {
            universal = {},
            games = {},
            external = {},
        },
        Failed = {},
        Skipped = {},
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
    self._buildId = tostring(buildId or "1.0.0")
end

function State:GetBuildId()
    return self._buildId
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

function State:GetStats()
    return {
        universal = #(self.Loaded.universal or {}),
        games = #(self.Loaded.games or {}),
        external = #(self.Loaded.external or {}),
        failed = #self.Failed,
        skipped = #self.Skipped,
    }
end

function State:ResetRuntime()
    self._values = {}
    self.Loaded = {
        universal = {},
        games = {},
        external = {},
    }
    self.Failed = {}
    self.Skipped = {}
end

return State
