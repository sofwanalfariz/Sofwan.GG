local Security = {}
Security.__index = Security

local band = bit32.band
local bnot = bit32.bnot
local bxor = bit32.bxor
local rrotate = bit32.rrotate
local rshift = bit32.rshift

local SHA256_K = {
    0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5,
    0xd807aa98, 0x12835b01, 0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174,
    0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc, 0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da,
    0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147, 0x06ca6351, 0x14292967,
    0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
    0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070,
    0x19a4c116, 0x1e376c08, 0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3,
    0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208, 0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
}

local VALID_CATEGORIES = {
    Admin = true,
    Farming = true,
    Combat = true,
    Utility = true,
    Movement = true,
    Teleport = true,
    Interface = true,
    Performance = true,
    Universal = true,
    Other = true,
}

local VALID_PERMISSIONS = {
    http = true,
    metahook = true,
    filesystem = true,
    clipboard = true,
    external_exec = true,
}

local function sha256Raw(message)
    local msg = tostring(message or "")
    local len = #msg
    local bitLen = len * 8

    local padZeroCount = (55 - len) % 64
    local hiBits = math.floor(bitLen / 4294967296)
    local loBits = bitLen % 4294967296

    local padded = msg
        .. "\128"
        .. string.rep("\0", padZeroCount)
        .. string.char(
            band(rshift(hiBits, 24), 0xFF),
            band(rshift(hiBits, 16), 0xFF),
            band(rshift(hiBits, 8), 0xFF),
            band(hiBits, 0xFF),
            band(rshift(loBits, 24), 0xFF),
            band(rshift(loBits, 16), 0xFF),
            band(rshift(loBits, 8), 0xFF),
            band(loBits, 0xFF)
        )

    local h0 = 0x6a09e667
    local h1 = 0xbb67ae85
    local h2 = 0x3c6ef372
    local h3 = 0xa54ff53a
    local h4 = 0x510e527f
    local h5 = 0x9b05688c
    local h6 = 0x1f83d9ab
    local h7 = 0x5be0cd19

    local w = table.create(64, 0)
    local totalLen = #padded

    for offset = 1, totalLen, 64 do
        for i = 0, 15 do
            local b1, b2, b3, b4 = string.byte(padded, offset + i * 4, offset + i * 4 + 3)
            w[i + 1] = b1 * 16777216 + b2 * 65536 + b3 * 256 + b4
        end
        for i = 17, 64 do
            local v15 = w[i - 15]
            local s0 = bxor(rrotate(v15, 7), rrotate(v15, 18), rshift(v15, 3))
            local v2 = w[i - 2]
            local s1 = bxor(rrotate(v2, 17), rrotate(v2, 19), rshift(v2, 10))
            w[i] = (w[i - 16] + s0 + w[i - 7] + s1) % 4294967296
        end

        local a, b, c, d, e, f, g, h = h0, h1, h2, h3, h4, h5, h6, h7
        for i = 1, 64 do
            local S1 = bxor(rrotate(e, 6), rrotate(e, 11), rrotate(e, 25))
            local ch = bxor(band(e, f), band(bnot(e), g))
            local temp1 = (h + S1 + ch + SHA256_K[i] + w[i]) % 4294967296
            local S0 = bxor(rrotate(a, 2), rrotate(a, 13), rrotate(a, 22))
            local maj = bxor(band(a, b), band(a, c), band(b, c))
            local temp2 = (S0 + maj) % 4294967296

            h = g
            g = f
            f = e
            e = (d + temp1) % 4294967296
            d = c
            c = b
            b = a
            a = (temp1 + temp2) % 4294967296
        end

        h0 = (h0 + a) % 4294967296
        h1 = (h1 + b) % 4294967296
        h2 = (h2 + c) % 4294967296
        h3 = (h3 + d) % 4294967296
        h4 = (h4 + e) % 4294967296
        h5 = (h5 + f) % 4294967296
        h6 = (h6 + g) % 4294967296
        h7 = (h7 + h) % 4294967296
    end

    return string.format("%08x%08x%08x%08x%08x%08x%08x%08x", h0, h1, h2, h3, h4, h5, h6, h7)
end

function Security.Sha256(message)
    return sha256Raw(message)
end

function Security.Sha256Normalized(message)
    local norm = tostring(message or ""):gsub("\r\n", "\n"):gsub("\r", "\n")
    return sha256Raw(norm)
end

function Security.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _logger = deps.Logger,
        _trustedHosts = type(deps.TrustedHosts) == "table" and deps.TrustedHosts or nil,
        _quarantined = {},
    }, Security)
end

function Security:VerifyHash(content, expectedSha256)
    if type(expectedSha256) ~= "string" or expectedSha256 == "" then
        return true, Security.Sha256Normalized(content), nil
    end
    local expected = string.lower(expectedSha256)
    if not expected:match("^[0-9a-f]+$") or #expected ~= 64 then
        return false, nil, "Invalid SHA-256 format"
    end
    local actual = Security.Sha256Normalized(content)
    if actual ~= expected then
        return false, actual, "SHA-256 integrity mismatch"
    end
    return true, actual, nil
end

function Security:ValidateUrl(url, opts)
    opts = type(opts) == "table" and opts or {}
    if type(url) ~= "string" then
        return false, "URL must be a string", nil
    end
    local trimmed = url:gsub("^%s+", ""):gsub("%s+$", "")
    if trimmed == "" then
        return false, "Empty URL", nil
    end
    if trimmed:find("[%s%c]") then
        return false, "URL contains whitespace or control characters", nil
    end

    local scheme, rest = trimmed:match("^([%a][%w%+%-%.]*)://(.+)$")
    if not scheme or not rest then
        return false, "Malformed URL scheme", nil
    end
    scheme = string.lower(scheme)
    if scheme ~= "https" and scheme ~= "http" then
        return false, "Disallowed URL scheme: " .. scheme, nil
    end
    if opts.RequireHttps and scheme ~= "https" then
        return false, "HTTPS is required", nil
    end

    local host = rest:match("^([^/%?#]+)")
    if not host or host == "" or not host:find(".", 1, true) then
        return false, "Invalid URL host", nil
    end
    host = string.lower(host:gsub(":%d+$", ""))

    local trusted = opts.TrustedHosts or self._trustedHosts
    if type(trusted) == "table" and #trusted > 0 then
        local allowed = false
        for _, h in ipairs(trusted) do
            if string.lower(tostring(h)) == host then
                allowed = true
                break
            end
        end
        if not allowed then
            return false, "Host not in trusted list", { scheme = scheme, host = host }
        end
    end

    return true, nil, {
        scheme = scheme,
        host = host,
        isSecureScheme = (scheme == "https"),
    }
end

function Security:ValidateMetadata(meta)
    local errors = {}
    if type(meta) ~= "table" then
        return false, { "Metadata must be a table" }
    end
    if meta.version ~= nil and tostring(meta.version) ~= "" then
        if not tostring(meta.version):match("^%d+%.%d+%.%d+") then
            table.insert(errors, "Invalid semver version")
        end
    end
    if meta.category ~= nil and tostring(meta.category) ~= "" then
        if not VALID_CATEGORIES[tostring(meta.category)] then
            table.insert(errors, "Unsupported category: " .. tostring(meta.category))
        end
    end
    if type(meta.permissions) == "table" then
        for _, perm in ipairs(meta.permissions) do
            local p = string.lower(tostring(perm))
            if not VALID_PERMISSIONS[p] then
                table.insert(errors, "Unknown permission: " .. tostring(perm))
            end
        end
    end
    return #errors == 0, errors
end

function Security:Quarantine(pluginId, reason, details)
    local key = tostring(pluginId or "unknown")
    local rec = {
        id = key,
        reason = tostring(reason or "Validation failed"),
        details = details,
        at = os.time(),
    }
    self._quarantined[key] = rec
    if self._logger then
        self._logger:Warn("security", "Quarantined '" .. key .. "': " .. rec.reason)
    end
    return rec
end

function Security:IsQuarantined(pluginId)
    return self._quarantined[tostring(pluginId or "")] ~= nil
end

function Security:GetQuarantined()
    local list = {}
    for _, rec in pairs(self._quarantined) do
        table.insert(list, rec)
    end
    table.sort(list, function(a, b)
        return a.id < b.id
    end)
    return list
end

function Security:ClearQuarantine(pluginId)
    if pluginId == nil then
        self._quarantined = {}
    else
        self._quarantined[tostring(pluginId)] = nil
    end
end

function Security:RequiresApproval(pluginRecord)
    if type(pluginRecord) ~= "table" then
        return true, "External script - tidak bisa di-unload."
    end
    local status = tostring(pluginRecord.validationStatus or "unvalidated")
    if status == "quarantined" then
        return true, "Blocked: plugin is quarantined."
    end
    if status == "unvalidated" then
        return true, "Newly discovered (unvalidated) - review before running."
    end
    local ptype = tostring(pluginRecord.type or "")
    if ptype == "external_url" or ptype == "loadstring" or ptype == "external_text" or ptype == "raw_lua" or ptype == "quick_list" then
        if pluginRecord.pinned == false then
            return true, "External (dynamic) - tidak bisa di-unload."
        end
        return true, "External - tidak bisa di-unload."
    end
    if type(pluginRecord.permissions) == "table" then
        for _, perm in ipairs(pluginRecord.permissions) do
            if string.lower(tostring(perm)) == "external_exec" then
                return true, "Requires external execution approval."
            end
        end
    end
    return false, nil
end

return Security
