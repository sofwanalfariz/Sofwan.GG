--[[
    core/config.lua
    Per-game configuration persistence with graceful in-memory fallback.
]]

local HttpService = game:GetService("HttpService")

local Config = {}
Config.__index = Config

local ROOT_FOLDER = "SofwanGG"
local CONFIG_FOLDER = ROOT_FOLDER .. "/configs"

local function hasDiskAPI()
    return type(writefile) == "function"
        and type(readfile) == "function"
        and type(isfile) == "function"
        and type(isfolder) == "function"
        and type(makefolder) == "function"
end

local function ensureFolders()
    if not hasDiskAPI() then
        return false
    end
    if not isfolder(ROOT_FOLDER) then
        makefolder(ROOT_FOLDER)
    end
    if not isfolder(CONFIG_FOLDER) then
        makefolder(CONFIG_FOLDER)
    end
    return true
end

local function getScopeId()
    if game.GameId and game.GameId > 0 then
        return "game_" .. tostring(game.GameId)
    end
    return "place_" .. tostring(game.PlaceId)
end

local function serializeValue(value)
    local valueType = typeof(value)
    if valueType == "EnumItem" then
        return value.Name
    end
    if valueType == "Color3" then
        return {
            __type = "Color3",
            r = value.R,
            g = value.G,
            b = value.B,
        }
    end
    if valueType == "table" then
        local out = {}
        for k, v in pairs(value) do
            if type(k) == "string" or type(k) == "number" then
                out[k] = serializeValue(v)
            end
        end
        return out
    end
    if valueType == "boolean" or valueType == "number" or valueType == "string" then
        return value
    end
    return tostring(value)
end

local function deserializeValue(value)
    if type(value) == "table" and value.__type == "Color3" then
        return Color3.new(value.r or 1, value.g or 1, value.b or 1)
    end
    return value
end

function Config.new(logger)
    local diskSupported = false
    pcall(function()
        diskSupported = ensureFolders()
    end)

    local self = setmetatable({
        _logger = logger,
        _diskSupported = diskSupported,
        _filePath = CONFIG_FOLDER .. "/" .. getScopeId() .. ".json",
        _data = {},
    }, Config)

    if not self._diskSupported and self._logger then
        self._logger:Info("config", "Filesystem API unavailable; using in-memory config fallback.")
    end

    self:Load()
    return self
end

function Config.MakeLegacyKey(moduleName, elementDef)
    local mod = tostring(moduleName or "Global")
    local title = tostring(elementDef.Title or elementDef.Type or "Control")
    return mod .. "::" .. title
end

function Config.MakeKey(moduleName, elementDef)
    if elementDef.Flag and tostring(elementDef.Flag) ~= "" then
        return tostring(elementDef.Flag)
    end
    local mod = tostring(moduleName or "Global")
    if elementDef.Id and tostring(elementDef.Id) ~= "" then
        return mod .. "::" .. tostring(elementDef.Id)
    end
    return Config.MakeLegacyKey(mod, elementDef)
end

function Config:Has(key)
    return key ~= nil and self._data[key] ~= nil
end

function Config:IsPersistent()
    return self._diskSupported
end

function Config:GetFilePath()
    return self._filePath
end

function Config:Get(key, defaultValue)
    local val = self._data[key]
    if val == nil then
        return defaultValue
    end
    return deserializeValue(val)
end

function Config:Set(key, value)
    if key == nil then
        return
    end
    self._data[key] = serializeValue(value)
end

function Config:Load()
    if not self._diskSupported then
        return true
    end

    local okExists, exists = pcall(isfile, self._filePath)
    if not okExists or not exists then
        return true
    end

    local okRead, raw = pcall(readfile, self._filePath)
    if not okRead or type(raw) ~= "string" or raw == "" then
        return false
    end

    local okDecode, decoded = pcall(function()
        return HttpService:JSONDecode(raw)
    end)

    if okDecode and type(decoded) == "table" then
        self._data = decoded
        return true
    end

    if self._logger then
        self._logger:Warn("config", "Corrupt config JSON detected; starting fresh.")
    end
    self._data = {}
    return false
end

function Config:Save()
    if not self._diskSupported then
        return true
    end

    local okEnsure = pcall(ensureFolders)
    if not okEnsure then
        return false
    end

    local okEncode, encoded = pcall(function()
        return HttpService:JSONEncode(self._data)
    end)
    if not okEncode then
        if self._logger then
            self._logger:Error("config", "Failed to encode config: " .. tostring(encoded))
        end
        return false
    end

    local okWrite, err = pcall(writefile, self._filePath, encoded)
    if not okWrite then
        if self._logger then
            self._logger:Error("config", "Failed to write config file: " .. tostring(err))
        end
        return false
    end

    return true
end

function Config:Reset()
    self._data = {}
    if self._diskSupported and type(delfile) == "function" then
        pcall(function()
            if isfile(self._filePath) then
                delfile(self._filePath)
            end
        end)
    else
        self:Save()
    end
end

return Config
