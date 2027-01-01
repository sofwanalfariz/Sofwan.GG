local HttpService = game:GetService("HttpService")

local Cache = {}
Cache.__index = Cache

local ROOT_DIR = "SofwanGG"
local CACHE_DIR = ROOT_DIR .. "/cache"
local PLUGINS_DIR = CACHE_DIR .. "/plugins"
local INDEX_FILE = CACHE_DIR .. "/index.json"
local META_FILE = CACHE_DIR .. "/meta.json"
local DEFAULT_MAX_PLUGINS = 80

local function detectFS(customFS)
    if type(customFS) == "table" then
        return {
            writefile = customFS.writefile,
            readfile = customFS.readfile,
            isfile = customFS.isfile,
            isfolder = customFS.isfolder,
            makefolder = customFS.makefolder,
            delfile = customFS.delfile,
            listfiles = customFS.listfiles,
        }
    end
    return {
        writefile = type(writefile) == "function" and writefile or nil,
        readfile = type(readfile) == "function" and readfile or nil,
        isfile = type(isfile) == "function" and isfile or nil,
        isfolder = type(isfolder) == "function" and isfolder or nil,
        makefolder = type(makefolder) == "function" and makefolder or nil,
        delfile = type(delfile) == "function" and delfile or nil,
        listfiles = type(listfiles) == "function" and listfiles or nil,
    }
end

local function hasCoreFS(fs)
    return type(fs.writefile) == "function"
        and type(fs.readfile) == "function"
        and type(fs.isfile) == "function"
        and type(fs.isfolder) == "function"
        and type(fs.makefolder) == "function"
end

local function sanitizeId(id)
    local clean = string.lower(tostring(id or "item")):gsub("[^%w_%-%.]+", "_")
    clean = clean:gsub("%.%.+", "_")
    if clean == "" then
        clean = "item"
    end
    return clean
end

function Cache.new(deps)
    deps = type(deps) == "table" and deps or {}
    local fs = detectFS(deps.FS)
    local diskOk = false

    if hasCoreFS(fs) then
        local okEnsure = pcall(function()
            if not fs.isfolder(ROOT_DIR) then fs.makefolder(ROOT_DIR) end
            if not fs.isfolder(CACHE_DIR) then fs.makefolder(CACHE_DIR) end
            if not fs.isfolder(PLUGINS_DIR) then fs.makefolder(PLUGINS_DIR) end
        end)
        diskOk = okEnsure
    end

    local self = setmetatable({
        _fs = fs,
        _diskSupported = diskOk,
        _logger = deps.Logger,
        _security = deps.Security,
        _maxPlugins = tonumber(deps.MaxPlugins) or DEFAULT_MAX_PLUGINS,
        _memIndex = nil,
        _memPlugins = {},
        _meta = {
            version = "2.0.0",
            indexSha256 = nil,
            etags = {},
            plugins = {},
        },
    }, Cache)

    if diskOk then
        self:_loadMeta()
    elseif self._logger then
        self._logger:Info("cache", "Filesystem cache unavailable; using memory cache.")
    end

    return self
end

function Cache:IsDiskSupported()
    return self._diskSupported
end

function Cache:_hash(text)
    if self._security and type(self._security.Sha256Normalized) == "function" then
        return self._security.Sha256Normalized(text)
    end
    return tostring(#tostring(text or ""))
end

function Cache:_safeDelete(path)
    if self._diskSupported and type(self._fs.delfile) == "function" then
        pcall(function()
            if self._fs.isfile(path) then
                self._fs.delfile(path)
            end
        end)
    end
end

function Cache:_writeAtomic(path, content)
    if not self._diskSupported then
        return false
    end
    if type(content) ~= "string" or #content == 0 then
        return false
    end

    local tmpPath = path .. ".tmp"
    local expectedHash = self:_hash(content)

    local okTmp = pcall(self._fs.writefile, tmpPath, content)
    if not okTmp then
        return false
    end

    local okVerify, readBack = pcall(self._fs.readfile, tmpPath)
    if not okVerify or type(readBack) ~= "string" or self:_hash(readBack) ~= expectedHash then
        self:_safeDelete(tmpPath)
        return false
    end

    local okCommit = pcall(self._fs.writefile, path, content)
    self:_safeDelete(tmpPath)
    return okCommit
end

function Cache:_loadMeta()
    if not self._diskSupported then
        return
    end
    local okExists, exists = pcall(self._fs.isfile, META_FILE)
    if not okExists or not exists then
        return
    end
    local okRead, raw = pcall(self._fs.readfile, META_FILE)
    if not okRead or type(raw) ~= "string" or raw == "" then
        return
    end
    local okDec, decoded = pcall(function()
        return HttpService:JSONDecode(raw)
    end)
    if okDec and type(decoded) == "table" then
        self._meta.version = decoded.version or "2.0.0"
        self._meta.indexSha256 = decoded.indexSha256
        self._meta.etags = type(decoded.etags) == "table" and decoded.etags or {}
        self._meta.plugins = type(decoded.plugins) == "table" and decoded.plugins or {}
    else
        if self._logger then
            self._logger:Warn("cache", "Corrupt cache metadata detected; resetting cache metadata.")
        end
        self:_safeDelete(META_FILE)
        self._meta = { version = "2.0.0", indexSha256 = nil, etags = {}, plugins = {} }
    end
end

function Cache:_saveMeta()
    if not self._diskSupported then
        return true
    end
    local okEnc, encoded = pcall(function()
        return HttpService:JSONEncode(self._meta)
    end)
    if not okEnc or type(encoded) ~= "string" then
        return false
    end
    return self:_writeAtomic(META_FILE, encoded)
end

function Cache:GetETag(key)
    return self._meta.etags[tostring(key or "default")]
end

function Cache:SetETag(key, etag)
    local k = tostring(key or "default")
    if type(etag) == "string" and etag ~= "" then
        self._meta.etags[k] = etag
        self:_saveMeta()
    end
end

function Cache:SetIndex(indexTable, etag, version)
    if type(indexTable) ~= "table" then
        return false
    end
    local okEnc, encoded = pcall(function()
        return HttpService:JSONEncode(indexTable)
    end)
    if not okEnc or type(encoded) ~= "string" or encoded == "" then
        return false
    end

    local sha = self:_hash(encoded)
    self._memIndex = indexTable
    self._meta.indexSha256 = sha
    if version then
        self._meta.version = tostring(version)
    end
    if type(etag) == "string" and etag ~= "" then
        self._meta.etags.index = etag
    end

    if self._diskSupported then
        local okW = self:_writeAtomic(INDEX_FILE, encoded)
        if not okW then
            return false
        end
        self:_saveMeta()
    end
    return true
end

function Cache:GetIndex()
    if type(self._memIndex) == "table" then
        return self._memIndex
    end
    if not self._diskSupported then
        return nil
    end

    local okExists, exists = pcall(self._fs.isfile, INDEX_FILE)
    if not okExists or not exists then
        return nil
    end

    local okRead, raw = pcall(self._fs.readfile, INDEX_FILE)
    if not okRead or type(raw) ~= "string" or raw == "" then
        self:_safeDelete(INDEX_FILE)
        return nil
    end

    if self._meta.indexSha256 and self:_hash(raw) ~= self._meta.indexSha256 then
        if self._logger then
            self._logger:Warn("cache", "Corrupt cached index hash mismatch; evicting.")
        end
        self:_safeDelete(INDEX_FILE)
        self._meta.indexSha256 = nil
        self:_saveMeta()
        return nil
    end

    local okDec, decoded = pcall(function()
        return HttpService:JSONDecode(raw)
    end)
    if not okDec or type(decoded) ~= "table" then
        if self._logger then
            self._logger:Warn("cache", "Corrupt cached index JSON; evicting.")
        end
        self:_safeDelete(INDEX_FILE)
        self._meta.indexSha256 = nil
        self:_saveMeta()
        return nil
    end

    self._memIndex = decoded
    return decoded
end

function Cache:SetPlugin(pluginId, source, expectedSha256, version)
    if type(source) ~= "string" or #source == 0 then
        return false
    end
    local key = sanitizeId(pluginId)
    local actualSha = self:_hash(source)
    if type(expectedSha256) == "string" and #expectedSha256 == 64 then
        if string.lower(expectedSha256) ~= actualSha then
            if self._logger then
                self._logger:Warn("cache", "Refused to cache '" .. key .. "': hash mismatch.")
            end
            return false
        end
    end

    self._memPlugins[key] = {
        source = source,
        sha256 = actualSha,
        version = tostring(version or "1.0.0"),
        updatedAt = os.time(),
    }

    self._meta.plugins[key] = {
        sha256 = actualSha,
        version = tostring(version or "1.0.0"),
        updatedAt = os.time(),
    }

    if self._diskSupported then
        local filePath = PLUGINS_DIR .. "/" .. key .. ".cache"
        if not self:_writeAtomic(filePath, source) then
            return false
        end
        self:_saveMeta()
    end

    self:Prune(nil, self._maxPlugins)
    return true
end

function Cache:GetPlugin(pluginId, expectedSha256)
    local key = sanitizeId(pluginId)
    local wantSha = (type(expectedSha256) == "string" and #expectedSha256 == 64) and string.lower(expectedSha256) or nil

    local mem = self._memPlugins[key]
    if mem and type(mem.source) == "string" then
        if (not wantSha) or mem.sha256 == wantSha then
            return mem.source, mem.sha256
        end
        -- Outdated in memory
        self._memPlugins[key] = nil
    end

    if not self._diskSupported then
        return nil, nil
    end

    local filePath = PLUGINS_DIR .. "/" .. key .. ".cache"
    local okExists, exists = pcall(self._fs.isfile, filePath)
    if not okExists or not exists then
        return nil, nil
    end

    local okRead, raw = pcall(self._fs.readfile, filePath)
    if not okRead or type(raw) ~= "string" or raw == "" then
        self:_safeDelete(filePath)
        self._meta.plugins[key] = nil
        self:_saveMeta()
        return nil, nil
    end

    local actualSha = self:_hash(raw)
    local metaRec = self._meta.plugins[key]

    if metaRec and metaRec.sha256 and metaRec.sha256 ~= actualSha then
        if self._logger then
            self._logger:Warn("cache", "Corrupt cached plugin '" .. key .. "'; evicting.")
        end
        self:_safeDelete(filePath)
        self._meta.plugins[key] = nil
        self:_saveMeta()
        return nil, nil
    end

    if wantSha and actualSha ~= wantSha then
        -- Stale cache must never override a newer validated online version
        self:_safeDelete(filePath)
        self._meta.plugins[key] = nil
        self:_saveMeta()
        return nil, nil
    end

    self._memPlugins[key] = {
        source = raw,
        sha256 = actualSha,
        version = (metaRec and metaRec.version) or "1.0.0",
        updatedAt = (metaRec and metaRec.updatedAt) or os.time(),
    }
    return raw, actualSha
end

function Cache:Prune(activeIds, maxEntries)
    local limit = tonumber(maxEntries) or self._maxPlugins
    local removed = 0

    if type(activeIds) == "table" then
        local keep = {}
        for _, id in ipairs(activeIds) do
            keep[sanitizeId(id)] = true
        end
        for key in pairs(self._meta.plugins) do
            if not keep[key] then
                self._memPlugins[key] = nil
                self._meta.plugins[key] = nil
                self:_safeDelete(PLUGINS_DIR .. "/" .. key .. ".cache")
                removed = removed + 1
            end
        end
    end

    -- Enforce bounded cache size by evicting oldest entries
    local entries = {}
    for key, rec in pairs(self._meta.plugins) do
        table.insert(entries, { key = key, at = tonumber(rec.updatedAt) or 0 })
    end
    if #entries > limit then
        table.sort(entries, function(a, b)
            return a.at < b.at
        end)
        local excess = #entries - limit
        for i = 1, excess do
            local key = entries[i].key
            self._memPlugins[key] = nil
            self._meta.plugins[key] = nil
            self:_safeDelete(PLUGINS_DIR .. "/" .. key .. ".cache")
            removed = removed + 1
        end
    end

    if removed > 0 then
        self:_saveMeta()
    end
    return removed
end

function Cache:ClearAll()
    for key in pairs(self._meta.plugins) do
        self:_safeDelete(PLUGINS_DIR .. "/" .. key .. ".cache")
    end
    self:_safeDelete(INDEX_FILE)
    self:_safeDelete(META_FILE)
    self._memIndex = nil
    self._memPlugins = {}
    self._meta = {
        version = "2.0.0",
        indexSha256 = nil,
        etags = {},
        plugins = {},
    }
end

function Cache:GetStats()
    local pluginCount = 0
    for _ in pairs(self._meta.plugins) do
        pluginCount = pluginCount + 1
    end
    return {
        diskSupported = self._diskSupported,
        cachedPlugins = pluginCount,
        hasIndex = self._memIndex ~= nil or self._meta.indexSha256 ~= nil,
        version = self._meta.version,
    }
end

return Cache
