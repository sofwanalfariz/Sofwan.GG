do
    local BUNDLE_INDEX = {
        schemaVersion = "2.1.0",
        version = "2.1.0",
        build_id = "3-4e9549a",
        channel = "stable",
        source_mode = "Bundle",
        core = {
            { id = "Core.Maid", path = "core/maid.lua", version = "2.0.0", sha256 = "7527f912623bad677201af227a64f19a51ce6307613f99d344d0aa00c3d6a5e3", scope = "core" },
            { id = "Core.Logger", path = "core/logger.lua", version = "2.0.0", sha256 = "cd53d00e37ee18ce03e3506476d9790a9eb3bdffba98f40a12d037e0d47bdb35", scope = "core" },
            { id = "Core.State", path = "core/state.lua", version = "2.0.0", sha256 = "de68cb619a85845f98caf7eacec420897edf1f31980d8f561f318cb0e8738974", scope = "core" },
            { id = "Core.Config", path = "core/config.lua", version = "2.0.0", sha256 = "2f4791c14bc3f9370e5112a4c6d8a012a0b6d778502c72747f45bbe13a2d84f9", scope = "core" },
            { id = "Core.Security", path = "core/security.lua", version = "2.0.0", sha256 = "e90bc2a1e226df8ed264e879f011cac7ef9faee73100df874e602cc78ee43259", scope = "core" },
            { id = "Core.Cache", path = "core/cache.lua", version = "2.0.0", sha256 = "752d4ff62073bad1b98f604e1d062e2764e552aed35f15634ef656812207b97c", scope = "core" },
            { id = "Core.Analyzer", path = "core/analyzer.lua", version = "2.0.0", sha256 = "b5f7120b90d0dafc182a7a0c4525436451d3657e395c4d5d2a659458179aaa70", scope = "core" },
            { id = "Core.Intelligence.Lexer", path = "core/intelligence/parser/lexer.lua", version = "2.0.0", sha256 = "7d233583fc9f8bd649c5e6421be0137f31ca616faf5f0f16f901bdd6b3b2e084", scope = "core" },
            { id = "Core.Intelligence.AstParser", path = "core/intelligence/parser/ast_parser.lua", version = "2.0.0", sha256 = "f4ec578b3804a4dd281401e3d7811f415345cd05679fca7e5ae5d4d3e952c5fb", scope = "core" },
            { id = "Core.Intelligence.RobloxApiData", path = "core/intelligence/roblox/api_data.lua", version = "2.0.0", sha256 = "1f3a0e91a4ade0ceaa6e1ab5c5e26eb23b96f80a6a5c617ff0d899e1414204b8", scope = "core" },
            { id = "Core.Intelligence.RobloxKB", path = "core/intelligence/roblox/knowledge.lua", version = "2.0.0", sha256 = "17f7d46f21cb4e3dce10dd116d580129a32867a6666f32aefb09d992df533092", scope = "core" },
            { id = "Core.Intelligence.Scope", path = "core/intelligence/analysis/scope.lua", version = "2.0.0", sha256 = "19ee39e947b2dd04c94951b6020e44e2a38aa56f4a64dddc2faf833c0a87eac9", scope = "core" },
            { id = "Core.Intelligence.DataFlow", path = "core/intelligence/analysis/dataflow.lua", version = "2.0.0", sha256 = "fb96588d684352e98908a8a6add63a04a5d2ed786f8544dd32a132755eae6f74", scope = "core" },
            { id = "Core.Intelligence.ControlFlow", path = "core/intelligence/analysis/controlflow.lua", version = "2.0.0", sha256 = "ea05b60e50c984aacee51c686e170a1484e3b3cb9c2099c6c673bb11c03db3a3", scope = "core" },
            { id = "Core.Intelligence.CallGraph", path = "core/intelligence/analysis/callgraph.lua", version = "2.0.0", sha256 = "5cf2e6e31b3eff8115e2587b775cf53a0baed18433936fd1350f015fa53c8320", scope = "core" },
            { id = "Core.Intelligence.SideEffects", path = "core/intelligence/analysis/sideeffects.lua", version = "2.0.0", sha256 = "f4cb7a8d340941cbea3830c7f4073d16adb62f69defe9b3384c4d14c05d6fe7e", scope = "core" },
            { id = "Core.Intelligence.Behavior", path = "core/intelligence/analysis/behavior.lua", version = "2.0.0", sha256 = "6b6ab71a431ad3f9de82ec23656a51a6793830ae6e91d8506019b8fb5ad9a22d", scope = "core" },
            { id = "Core.Intelligence.Confidence", path = "core/intelligence/analysis/confidence.lua", version = "2.0.0", sha256 = "6dcb05311c575d64789e1f75b07ef62627c22214884bb5da7453884a86823657", scope = "core" },
            { id = "Core.Intelligence.Mapper", path = "core/intelligence/analysis/mapper.lua", version = "2.0.0", sha256 = "dd9e05799020d1884745774c7550c9c4b3d6b1fe1346ab1f1580cdb5454b758b", scope = "core" },
            { id = "Core.Intelligence", path = "core/intelligence/init.lua", version = "2.0.0", sha256 = "6e3d5f660f0490653d6e823af2a709b3a97c9b09f783f452e8f17ad2301422a6", scope = "core" },
            { id = "Core.Intelligence.MultiModule", path = "core/intelligence/analysis/multimodule.lua", version = "2.0.0", sha256 = "f3ac3062e81f5c968f3fe4a61769cdcf23c326f0a4de30c14a8d72f05e8c4500", scope = "core" },
            { id = "Core.SmartAnalyzer", path = "core/smart_analyzer.lua", version = "2.0.0", sha256 = "8d6b77a51d230c7af7b00eba526ffc576b15175cf9c28b90fc0122d69a72691c", scope = "core" },
            { id = "Core.Discovery", path = "core/discovery.lua", version = "2.0.0", sha256 = "6d6c1210a480d3fae1833a430d4781b0d2b7be15eb145b672885b058624941fc", scope = "core" },
            { id = "Core.Dependency", path = "core/dependency.lua", version = "2.0.0", sha256 = "abe9b2deeb8f87b7648e8466a78bc88bbb9512f083e762320f7dcfdb168df256", scope = "core" },
            { id = "Core.Updater", path = "core/updater.lua", version = "2.0.0", sha256 = "13ec42a787a8f46382451949f8fa39504fdc222c16ebd32cef1bda16ed72faaa", scope = "core" },
            { id = "Core.UI", path = "core/ui_adapter.lua", version = "2.0.0", sha256 = "393ca77f03c737bd0dfc525b60ff997ee9c066b82786e12eee99fbcfc7d1e456", scope = "ui" },
            { id = "Core.UIGenerator.Binding", path = "core/ui_generator/binding_engine.lua", version = "2.0.0", sha256 = "9aa2d9407522c426b0b54952ea030c990f7f15ec1bfd38b493651c79c74dfce6", scope = "ui" },
            { id = "Core.UIGenerator.Callback", path = "core/ui_generator/callback_factory.lua", version = "2.0.0", sha256 = "09a2cec6e8856f09e2a6d240adefb7bd9e356c4ff911b2bdff213b9efeddbf9b", scope = "ui" },
            { id = "Core.UIGenerator.Layout", path = "core/ui_generator/layout_engine.lua", version = "2.0.0", sha256 = "eb2737ac6b0416581a66c72cd13efae8fade78b33921546f5695b99d28b6ee10", scope = "ui" },
            { id = "Core.UIGenerator.ControlFactory", path = "core/ui_generator/control_factory.lua", version = "2.0.0", sha256 = "df85691bf95a58f46f6c3737a208a2706596f5699f1e35f2345f2dbfd51a63c9", scope = "ui" },
            { id = "Core.UIGenerator.Preview", path = "core/ui_generator/preview.lua", version = "2.0.0", sha256 = "d48e4f9903bc066081afacec064e3cbc51db69b0e7cfb0c9a395fa2b0e931c90", scope = "ui" },
            { id = "Core.UIGenerator.Exporter", path = "core/ui_generator/exporter.lua", version = "2.0.0", sha256 = "136e2b3780b5098f4ab4441e8e4a6c155d08aaee8531cb62410f6ce7164a9d92", scope = "ui" },
            { id = "Core.UIGenerator.Studio", path = "core/ui_generator/editor.lua", version = "2.0.0", sha256 = "cfd3e3ca95c9268569fe02554cafad1b024fb99d727dcf8ec10c1a7b046cb15f", scope = "ui" },
            { id = "Core.AutoUI", path = "core/auto_ui.lua", version = "2.0.0", sha256 = "cd7425b719bd4ad0be00bdbd785e54eb5cbc9d7b09ce0427ac4930ef18915a4e", scope = "ui" },
            { id = "Core.Loader", path = "core/loader.lua", version = "2.0.0", sha256 = "1d68034fd174ebcb5b2e11fe8caecadec8dce8ff057439e83f30a9c5290fb644", scope = "core" },
        },
        plugins = {
            { id = "external.ak_admin", name = "AK Admin", description = "", category = "Admin", version = "1.0.0", author = "Sofwan.GG", type = "external_url", sourceBucket = "external", path = "features/external/ak_admin.txt", game = "Universal", placeIds = {  }, gameIds = {  }, dependencies = {  }, permissions = { "external_exec", "http" }, tags = { "admin", "external", "external_url" }, enabled = true, pinned = false, validationStatus = "published", sha256 = "9f881bf1889549e0bb441addddb282758215659daf3ca15e994809c49d69dd8f" },
            { id = "external.infinite_yield", name = "Infinite Yield", description = "", category = "Admin", version = "1.0.0", author = "Sofwan.GG", type = "external_url", sourceBucket = "external", path = "features/external/infinite_yield.txt", game = "Universal", placeIds = {  }, gameIds = {  }, dependencies = {  }, permissions = { "external_exec", "http" }, tags = { "admin", "external", "external_url" }, enabled = true, pinned = true, validationStatus = "published", sha256 = "5cc3256b1f17df814bf67ce118cf0229b07aa2090a4711775dc29f80ccdc37af" },
            { id = "external.quick_list", name = "Quick List", description = "", category = "Interface", version = "1.0.0", author = "Sofwan.GG", type = "quick_list", sourceBucket = "external", path = "features/external/quick_list.list", game = "Universal", placeIds = {  }, gameIds = {  }, dependencies = {  }, permissions = { "external_exec" }, tags = { "external", "interface", "quick_list" }, enabled = true, pinned = true, validationStatus = "published", sha256 = "f0a81b65577650b03cc0639cf7e4bed51fbf2bdacfc934c5c56a2e0978987ebf" },
            { id = "external.speed_hub_x", name = "Speed Hub X", description = "", category = "Utility", version = "1.0.0", author = "Sofwan.GG", type = "external_url", sourceBucket = "external", path = "features/external/speed_hub_x.txt", game = "Universal", placeIds = {  }, gameIds = {  }, dependencies = {  }, permissions = { "external_exec", "http" }, tags = { "external", "external_url", "utility" }, enabled = true, pinned = true, validationStatus = "published", sha256 = "9cada01280c8090c0296c34c6efdafe577139795ef640bec103cd1bb2555c037" },
            { id = "external.talentless", name = "Talentless", description = "", category = "Utility", version = "1.0.0", author = "Sofwan.GG", type = "external_url", sourceBucket = "external", path = "features/external/talentless.txt", game = "Universal", placeIds = {  }, gameIds = {  }, dependencies = {  }, permissions = { "external_exec", "http" }, tags = { "external", "external_url", "utility" }, enabled = true, pinned = false, validationStatus = "published", sha256 = "2303b2aad523fc65badaac20bf570f599030f4a5d2d8e34ed8dab870249131ba" },
            { id = "universal.day_lock", name = "Day & Lighting Lock", description = "", category = "Interface", version = "1.0.0", author = "Sofwan.GG", type = "universal", sourceBucket = "universal", path = "features/universal/day_lock.lua", game = "Universal", placeIds = {  }, gameIds = {  }, dependencies = { "Core.UI" }, permissions = {  }, tags = { "interface", "universal" }, enabled = false, pinned = true, validationStatus = "published", sha256 = "a48acc3652ddaa12058f80a5f35f1056a67dcb02a1b465cc874bec2955d1d0af" },
            { id = "universal.movement_hub", name = "Movement Hub", description = "", category = "Movement", version = "1.0.0", author = "Sofwan.GG", type = "universal", sourceBucket = "universal", path = "features/universal/movement_hub.lua", game = "Universal", placeIds = {  }, gameIds = {  }, dependencies = { "Core.UI" }, permissions = { "metahook" }, tags = { "movement", "universal" }, enabled = false, pinned = true, validationStatus = "published", sha256 = "807e1cc4c13b9ab3eccc0d3198681ffb587d3c89fa8061845c30ad463f79bf0e" },
            { id = "universal.noclip", name = "Noclip System", description = "", category = "Movement", version = "1.0.0", author = "Sofwan.GG", type = "universal", sourceBucket = "universal", path = "features/universal/noclip.lua", game = "Universal", placeIds = {  }, gameIds = {  }, dependencies = { "Core.UI" }, permissions = {  }, tags = { "movement", "universal" }, enabled = true, pinned = true, validationStatus = "published", sha256 = "c893a05ba2224fd1c0b3bf2f7bdf00bf7cb1878dc6d728f1af6808ec694a506b" },
        },
        quarantined = {
        },
        universal = {
            { id = "universal.day_lock", path = "features/universal/day_lock.lua", name = "day_lock", title = "Day & Lighting Lock", version = "1.0.0", category = "Interface", type = "universal", sha256 = "a48acc3652ddaa12058f80a5f35f1056a67dcb02a1b465cc874bec2955d1d0af", validationStatus = "published", group = "Day Lock", dependencies = { "Core.UI" } },
            { id = "universal.movement_hub", path = "features/universal/movement_hub.lua", name = "movement_hub", title = "Movement Hub", version = "1.0.0", category = "Movement", type = "universal", sha256 = "807e1cc4c13b9ab3eccc0d3198681ffb587d3c89fa8061845c30ad463f79bf0e", validationStatus = "published", group = "WalkSpeed", dependencies = { "Core.UI" }, permissions = { "metahook" } },
            { id = "universal.noclip", path = "features/universal/noclip.lua", name = "noclip", title = "Noclip System", version = "1.0.0", category = "Movement", type = "universal", sha256 = "c893a05ba2224fd1c0b3bf2f7bdf00bf7cb1878dc6d728f1af6808ec694a506b", validationStatus = "published", group = "Collision", dependencies = { "Core.UI" } },
        },
        games = {
        },
        external = {
            { id = "external.ak_admin", path = "features/external/ak_admin.txt", name = "ak_admin", title = "AK Admin", version = "1.0.0", category = "Admin", type = "external_url", sha256 = "9f881bf1889549e0bb441addddb282758215659daf3ca15e994809c49d69dd8f", validationStatus = "published", group = "Admin", permissions = { "external_exec", "http" }, pinned = false },
            { id = "external.infinite_yield", path = "features/external/infinite_yield.txt", name = "infinite_yield", title = "Infinite Yield", version = "1.0.0", category = "Admin", type = "external_url", sha256 = "5cc3256b1f17df814bf67ce118cf0229b07aa2090a4711775dc29f80ccdc37af", validationStatus = "published", group = "Admin", permissions = { "external_exec", "http" }, pinned = true },
            { id = "external.quick_list", path = "features/external/quick_list.list", name = "quick_list", title = "Quick List", version = "1.0.0", category = "Interface", type = "quick_list", sha256 = "f0a81b65577650b03cc0639cf7e4bed51fbf2bdacfc934c5c56a2e0978987ebf", validationStatus = "published", group = "Utility", permissions = { "external_exec" }, pinned = true },
            { id = "external.speed_hub_x", path = "features/external/speed_hub_x.txt", name = "speed_hub_x", title = "Speed Hub X", version = "1.0.0", category = "Utility", type = "external_url", sha256 = "9cada01280c8090c0296c34c6efdafe577139795ef640bec103cd1bb2555c037", validationStatus = "published", group = "Hubs", permissions = { "external_exec", "http" }, pinned = true },
            { id = "external.talentless", path = "features/external/talentless.txt", name = "talentless", title = "Talentless", version = "1.0.0", category = "Utility", type = "external_url", sha256 = "2303b2aad523fc65badaac20bf570f599030f4a5d2d8e34ed8dab870249131ba", validationStatus = "published", group = "Utility", permissions = { "external_exec", "http" }, pinned = false },
        },
    }
    local BUNDLE_MODULES = {}
    BUNDLE_MODULES["core/maid.lua"] = [=[
local Maid = {}
Maid.__index = Maid

local function cleanupTask(taskItem)
    if taskItem == nil then
        return
    end

    local taskType = typeof(taskItem)
    if taskType == "RBXScriptConnection" then
        if taskItem.Connected then
            pcall(function()
                taskItem:Disconnect()
            end)
        end
        return
    end

    if taskType == "Instance" then
        pcall(function()
            taskItem:Destroy()
        end)
        return
    end

    if taskType == "function" then
        pcall(taskItem)
        return
    end

    if taskType == "thread" then
        pcall(task.cancel, taskItem)
        return
    end

    if type(taskItem) == "table" then
        if type(taskItem.DoCleaning) == "function" then
            pcall(function()
                taskItem:DoCleaning()
            end)
        elseif type(taskItem.Destroy) == "function" then
            pcall(function()
                taskItem:Destroy()
            end)
        elseif type(taskItem.Disconnect) == "function" then
            pcall(function()
                taskItem:Disconnect()
            end)
        end
    end
end

function Maid.new()
    return setmetatable({
        _tasks = {},
        _named = {},
        _cleaned = false,
    }, Maid)
end

function Maid:GiveTask(taskItem)
    if taskItem == nil then
        return nil
    end

    if self._cleaned then
        cleanupTask(taskItem)
        return nil
    end

    table.insert(self._tasks, taskItem)
    return taskItem
end

function Maid:SetTask(key, taskItem)
    assert(key ~= nil, "Maid:SetTask requires a non-nil key")

    if self._named[key] ~= nil then
        cleanupTask(self._named[key])
        self._named[key] = nil
    end

    if taskItem == nil then
        return nil
    end

    if self._cleaned then
        cleanupTask(taskItem)
        return nil
    end

    self._named[key] = taskItem
    return taskItem
end

function Maid:CleanTask(key)
    if self._named[key] ~= nil then
        local existing = self._named[key]
        self._named[key] = nil
        cleanupTask(existing)
    end
end

function Maid:CreateChildMaid()
    local child = Maid.new()
    self:GiveTask(child)
    return child
end

function Maid:DoCleaning()
    local named = self._named
    local tasks = self._tasks
    self._named = {}
    self._tasks = {}

    for key, taskItem in pairs(named) do
        named[key] = nil
        cleanupTask(taskItem)
    end

    for i = #tasks, 1, -1 do
        local taskItem = tasks[i]
        tasks[i] = nil
        cleanupTask(taskItem)
    end
end

function Maid:Destroy()
    self._cleaned = true
    self:DoCleaning()
end

return Maid
]=]
    BUNDLE_MODULES["core/logger.lua"] = [=[
local Players = game:GetService("Players")

local Logger = {}
Logger.__index = Logger

local MAX_ENTRIES = 400
local REPORT_TAIL_LIMIT = 40

local function sanitizeText(value)
    local text = tostring(value or "")
    text = text:gsub("https?://[^%s\"'%)%]]+", "[redacted-endpoint]")
    text = text:gsub("[Ss][Oo][Ff][Ww][Aa][Nn][Aa][Ll][Ff][Aa][Rr][Ii][Zz]", "[redacted]")
    text = text:gsub("[Ss][Oo][Ff][Ww][Aa][Nn]%.[Gg][Gg]/[Mm][Aa][Ii][Nn]", "[redacted]")
    text = text:gsub("[Rr][Aa][Ww]%.[Gg][Ii][Tt][Hh][Uu][Bb][Uu][Ss][Ee][Rr][Cc][Oo][Nn][Tt][Ee][Nn][Tt]%.[Cc][Oo][Mm]", "[redacted]")
    text = text:gsub("[Gg][Ii][Tt][Hh][Uu][Bb]", "[redacted]")
    text = text:gsub("[Ff][Oo][Oo][Tt][Aa][Gg][Ee][Ss][Uu][Ss]", "[redacted]")
    text = text:gsub("[Ww][Ii][Nn][Dd][Uu][Ii]", "[redacted]")
    text = text:gsub("[Ll][Uu][Rr][Aa]%.[Pp][Hh]", "[redacted]")
    text = text:gsub("[Mm][Aa][Nn][Ii][Ff][Ee][Ss][Tt]", "index")
    text = text:gsub("%f[%a][Ii][Nn][Bb][Oo][Xx]%f[%A]", "[redacted]")
    text = text:gsub("%f[%a][Aa][Gg][Ee][Nn][Tt][Ss]?%f[%A]", "[redacted]")
    text = text:gsub("%f[%a][Aa][Ii]%f[%A]", "[redacted]")
    return text
end

local function detectExecutor()
    local env = (type(getgenv) == "function" and getgenv()) or _G
    local idFn = (type(identifyexecutor) == "function" and identifyexecutor)
        or (type(env.identifyexecutor) == "function" and env.identifyexecutor)
    if idFn then
        local ok, name, version = pcall(idFn)
        if ok and name ~= nil then
            local label = tostring(name)
            if version ~= nil and tostring(version) ~= "" then
                label = label .. " " .. tostring(version)
            end
            return sanitizeText(label)
        end
    end

    local nameFn = (type(getexecutorname) == "function" and getexecutorname)
        or (type(env.getexecutorname) == "function" and env.getexecutorname)
    if nameFn then
        local ok, name = pcall(nameFn)
        if ok and name ~= nil and tostring(name) ~= "" then
            return sanitizeText(tostring(name))
        end
    end

    return "Unknown"
end

function Logger.new()
    return setmetatable({
        _entries = {},
        _onLog = nil,
    }, Logger)
end

function Logger.Sanitize(value)
    return sanitizeText(value)
end

function Logger.GetExecutorName()
    return detectExecutor()
end

function Logger:SetOnLog(callback)
    if callback == nil or type(callback) == "function" then
        self._onLog = callback
    end
end

local function formatTimestamp()
    local ok, formatted = pcall(function()
        return os.date("%H:%M:%S")
    end)
    if ok and formatted then
        return formatted
    end
    return string.format("%.2fs", os.clock())
end

function Logger:Log(level, source, message)
    local normalizedLevel = string.upper(tostring(level or "INFO"))
    if normalizedLevel ~= "INFO" and normalizedLevel ~= "WARN" and normalizedLevel ~= "ERROR" then
        normalizedLevel = "INFO"
    end

    local entry = {
        time = formatTimestamp(),
        level = normalizedLevel,
        source = sanitizeText(source or "core"),
        message = sanitizeText(message or ""),
    }

    table.insert(self._entries, entry)
    if #self._entries > MAX_ENTRIES then
        table.remove(self._entries, 1)
    end

    if normalizedLevel == "ERROR" then
        warn(string.format("[Sofwan.gg][ERROR][%s] %s", entry.source, entry.message))
    elseif normalizedLevel == "WARN" then
        warn(string.format("[Sofwan.gg][WARN][%s] %s", entry.source, entry.message))
    end

    if self._onLog then
        pcall(self._onLog, entry)
    end

    return entry
end

function Logger:Info(source, message)
    return self:Log("INFO", source, message)
end

function Logger:Warn(source, message)
    return self:Log("WARN", source, message)
end

function Logger:Error(source, message)
    return self:Log("ERROR", source, message)
end

function Logger:GetEntries(levelFilter)
    if not levelFilter then
        local copy = {}
        for i, entry in ipairs(self._entries) do
            copy[i] = entry
        end
        return copy
    end

    local target = string.upper(tostring(levelFilter))
    local filtered = {}
    for _, entry in ipairs(self._entries) do
        if entry.level == target then
            table.insert(filtered, entry)
        end
    end
    return filtered
end

function Logger:GetCounts()
    local counts = { INFO = 0, WARN = 0, ERROR = 0, TOTAL = #self._entries }
    for _, entry in ipairs(self._entries) do
        counts[entry.level] = (counts[entry.level] or 0) + 1
    end
    return counts
end

function Logger:GetRecentErrors(limit)
    local maxCount = tonumber(limit) or 10
    local errors = self:GetEntries("ERROR")
    local startIdx = math.max(1, #errors - maxCount + 1)
    local recent = {}
    for i = startIdx, #errors do
        table.insert(recent, errors[i])
    end
    return recent
end

function Logger:GetLastError()
    for i = #self._entries, 1, -1 do
        if self._entries[i].level == "ERROR" then
            return self._entries[i]
        end
    end
    return nil
end

function Logger:Clear()
    self._entries = {}
end

function Logger:FormatReport(contextInfo)
    contextInfo = type(contextInfo) == "table" and contextInfo or {}
    local buildId = sanitizeText(contextInfo.BuildId or "unknown")
    local executorName = detectExecutor()
    local lastErr = self:GetLastError()
    local counts = self:GetCounts()

    local lines = {
        "=== Sofwan.gg Diagnostics Report ===",
        "Build: " .. buildId,
        "Executor: " .. executorName,
        string.format("PlaceId: %s | GameId: %s", tostring(game.PlaceId), tostring(game.GameId)),
        string.format("Counts: %d INFO | %d WARN | %d ERROR", counts.INFO, counts.WARN, counts.ERROR),
    }

    if type(contextInfo.Stats) == "table" then
        local s = contextInfo.Stats
        table.insert(
            lines,
            string.format(
                "Modules: %d universal | %d game | %d addons | %d skipped | %d failed",
                tonumber(s.universal) or 0,
                tonumber(s.games) or 0,
                tonumber(s.external) or 0,
                tonumber(s.skipped) or 0,
                tonumber(s.failed) or 0
            )
        )
    end

    if lastErr then
        table.insert(
            lines,
            string.format("Last Error: [%s][%s] %s", lastErr.time, lastErr.source, lastErr.message)
        )
    else
        table.insert(lines, "Last Error: (none)")
    end

    table.insert(lines, "------------------------------------")

    if #self._entries == 0 then
        table.insert(lines, "(no log entries recorded)")
    else
        local startIdx = math.max(1, #self._entries - REPORT_TAIL_LIMIT + 1)
        if startIdx > 1 then
            table.insert(lines, string.format("(showing last %d of %d entries)", REPORT_TAIL_LIMIT, #self._entries))
        end
        for i = startIdx, #self._entries do
            local entry = self._entries[i]
            table.insert(
                lines,
                string.format("[%s][%s][%s] %s", entry.time, entry.level, entry.source, entry.message)
            )
        end
    end

    return sanitizeText(table.concat(lines, "\n"))
end

local function showFallbackTextBox(reportText)
    local localPlayer = Players.LocalPlayer
    if not localPlayer then
        return false
    end

    local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
    if not playerGui then
        return false
    end

    local existing = playerGui:FindFirstChild("SofwanDiagnosticsFallback")
    if existing then
        existing:Destroy()
    end

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "SofwanDiagnosticsFallback"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromOffset(560, 360)
    frame.Position = UDim2.new(0.5, -280, 0.5, -180)
    frame.BackgroundColor3 = Color3.fromRGB(20, 24, 34)
    frame.BackgroundTransparency = 0.08
    frame.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = frame

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -90, 0, 34)
    title.Position = UDim2.new(0, 12, 0, 6)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBold
    title.TextSize = 14
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.TextColor3 = Color3.fromRGB(240, 245, 255)
    title.Text = "Diagnostics Log (Ctrl+A then Ctrl+C)"
    title.Parent = frame

    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.fromOffset(68, 26)
    closeBtn.Position = UDim2.new(1, -78, 0, 10)
    closeBtn.BackgroundColor3 = Color3.fromRGB(220, 70, 70)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 12
    closeBtn.TextColor3 = Color3.new(1, 1, 1)
    closeBtn.Text = "Close"
    closeBtn.Parent = frame

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = closeBtn

    closeBtn.MouseButton1Click:Connect(function()
        screenGui:Destroy()
    end)

    local box = Instance.new("TextBox")
    box.Size = UDim2.new(1, -24, 1, -54)
    box.Position = UDim2.new(0, 12, 0, 44)
    box.BackgroundColor3 = Color3.fromRGB(12, 15, 22)
    box.TextColor3 = Color3.fromRGB(225, 232, 245)
    box.Font = Enum.Font.Code
    box.TextSize = 13
    box.TextXAlignment = Enum.TextXAlignment.Left
    box.TextYAlignment = Enum.TextYAlignment.Top
    box.MultiLine = true
    box.TextWrapped = true
    box.ClearTextOnFocus = false
    box.TextEditable = false
    box.Text = reportText
    box.Parent = frame

    local boxCorner = Instance.new("UICorner")
    boxCorner.CornerRadius = UDim.new(0, 8)
    boxCorner.Parent = box

    return true
end

function Logger:CopyReport(uiAdapter, contextInfo)
    local report = self:FormatReport(contextInfo)
    local clipboardFn = (typeof(setclipboard) == "function" and setclipboard)
        or (typeof(toclipboard) == "function" and toclipboard)

    if clipboardFn then
        local ok, err = pcall(clipboardFn, report)
        if ok then
            if uiAdapter then
                uiAdapter:Notify("Diagnostics", "Copied.", 2)
            end
            return true, "clipboard"
        end
        self:Warn("logger", "Clipboard call failed: " .. tostring(err))
    end

    local shown = showFallbackTextBox(report)
    if shown then
        if uiAdapter then
            uiAdapter:Notify("Diagnostics", "Copy manually from window.", 3)
        end
        return true, "textbox"
    end

    print(report)
    if uiAdapter then
        uiAdapter:Notify("Diagnostics", "Printed to console.", 2.5)
    end
    return false, "console"
end

return Logger
]=]
    BUNDLE_MODULES["core/state.lua"] = [=[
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
]=]
    BUNDLE_MODULES["core/config.lua"] = [=[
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
]=]
    BUNDLE_MODULES["core/security.lua"] = [=[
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
]=]
    BUNDLE_MODULES["core/cache.lua"] = [=[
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
]=]
    BUNDLE_MODULES["core/analyzer.lua"] = [=[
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
]=]
    BUNDLE_MODULES["core/intelligence/parser/lexer.lua"] = [=[
local Lexer = {}
Lexer.__index = Lexer

local KEYWORDS = {
    ["and"] = true, ["break"] = true, ["do"] = true, ["else"] = true,
    ["elseif"] = true, ["end"] = true, ["false"] = true, ["for"] = true,
    ["function"] = true, ["if"] = true, ["in"] = true, ["local"] = true,
    ["nil"] = true, ["not"] = true, ["or"] = true, ["repeat"] = true,
    ["return"] = true, ["then"] = true, ["true"] = true, ["until"] = true,
    ["while"] = true,
}

local THREE_CHAR_OPS = {
    ["..."] = true,
    ["..="] = true,
    ["//="] = true,
}

local TWO_CHAR_OPS = {
    ["=="] = true, ["~="] = true, ["<="] = true, [">="] = true,
    [".."] = true, ["//"] = true, ["::"] = true, ["->"] = true,
    ["+="] = true, ["-="] = true, ["*="] = true, ["/="] = true,
    ["%="] = true, ["^="] = true,
}

local SINGLE_CHAR_SYMS = {
    ["+"] = true, ["-"] = true, ["*"] = true, ["/"] = true, ["%"] = true,
    ["^"] = true, ["#"] = true, ["<"] = true, [">"] = true, ["="] = true,
    ["("] = true, [")"] = true, ["{"] = true, ["}"] = true, ["["] = true,
    ["]"] = true, [";"] = true, [":"] = true, [","] = true, ["."] = true,
    ["?"] = true, ["|"] = true, ["&"] = true,
}

local function isAlpha(ch)
    return ch ~= "" and ch:match("^[%a_]$") ~= nil
end

local function isAlnum(ch)
    return ch ~= "" and ch:match("^[%w_]$") ~= nil
end

local function isDigit(ch)
    return ch ~= "" and ch:match("^%d$") ~= nil
end

local function isHex(ch)
    return ch ~= "" and ch:match("^[0-9a-fA-F_]$") ~= nil
end

local function matchLongBracket(src, pos)
    if src:sub(pos, pos) ~= "[" then
        return nil, nil
    end
    local j = pos + 1
    local n = #src
    while j <= n and src:sub(j, j) == "=" do
        j = j + 1
    end
    if j <= n and src:sub(j, j) == "[" then
        return j - (pos + 1), j + 1
    end
    return nil, nil
end

function Lexer.Tokenize(source, opts)
    opts = type(opts) == "table" and opts or {}
    local maxTokens = tonumber(opts.MaxTokens) or 100000
    local src = tostring(source or ""):gsub("\r\n", "\n"):gsub("\r", "\n")
    local n = #src
    local pos = 1
    local line = 1
    local col = 1

    local tokens = {}
    local comments = {}
    local errors = {}

    local function pushError(errLine, errCol, msg)
        table.insert(errors, {
            line = errLine,
            col = errCol,
            message = msg,
        })
    end

    local function advance(count)
        local step = count or 1
        for _ = 1, step do
            if pos > n then
                break
            end
            if src:sub(pos, pos) == "\n" then
                line = line + 1
                col = 1
            else
                col = col + 1
            end
            pos = pos + 1
        end
    end

    local function readLongString(eqCount, contentStart, startLine, startCol, startPos)
        local closeTok = "]" .. string.rep("=", eqCount) .. "]"
        local closeStart = src:find(closeTok, contentStart, true)
        if not closeStart then
            pushError(startLine, startCol, "Unclosed long bracket literal")
            local raw = src:sub(contentStart)
            advance(n - pos + 1)
            return raw, true
        end
        local content = src:sub(contentStart, closeStart - 1)
        if content:sub(1, 1) == "\n" then
            content = content:sub(2)
        end
        local endPos = closeStart + #closeTok - 1
        advance(endPos - pos + 1)
        return content, false
    end

    local function readQuotedString(quote, startLine, startCol)
        advance(1)
        local out = {}
        local closed = false
        while pos <= n do
            local ch = src:sub(pos, pos)
            if ch == "\\" then
                advance(1)
                if pos > n then break end
                local esc = src:sub(pos, pos)
                if esc == "n" then table.insert(out, "\n")
                elseif esc == "r" then table.insert(out, "\r")
                elseif esc == "t" then table.insert(out, "\t")
                elseif esc == "\\" then table.insert(out, "\\")
                elseif esc == "'" then table.insert(out, "'")
                elseif esc == '"' then table.insert(out, '"')
                elseif esc == "\n" then table.insert(out, "\n")
                elseif esc == "z" then
                    advance(1)
                    while pos <= n and src:sub(pos, pos):match("%s") do
                        advance(1)
                    end
                    pos = pos - 1
                elseif esc == "x" and pos + 2 <= n then
                    local hex = src:sub(pos + 1, pos + 2)
                    local num = tonumber(hex, 16)
                    if num then
                        table.insert(out, string.char(num))
                        advance(2)
                    else
                        table.insert(out, "x")
                    end
                elseif isDigit(esc) then
                    local dStr = esc
                    local extra = 0
                    while extra < 2 and pos + extra + 1 <= n and isDigit(src:sub(pos + extra + 1, pos + extra + 1)) do
                        extra = extra + 1
                        dStr = dStr .. src:sub(pos + extra, pos + extra)
                    end
                    local num = tonumber(dStr)
                    if num and num <= 255 then
                        table.insert(out, string.char(num))
                    end
                    if extra > 0 then advance(extra) end
                else
                    table.insert(out, esc)
                end
                advance(1)
            elseif ch == "\n" then
                pushError(startLine, startCol, "Unclosed string literal before newline")
                break
            elseif ch == quote then
                advance(1)
                closed = true
                break
            else
                table.insert(out, ch)
                advance(1)
            end
        end
        if not closed and #errors == 0 then
            pushError(startLine, startCol, "Unclosed string literal at EOF")
        end
        return table.concat(out)
    end

    local function readInterpolatedString(startLine, startCol)
        advance(1)
        local parts = {}
        local buf = {}
        local closed = false
        while pos <= n do
            local ch = src:sub(pos, pos)
            if ch == "\\" then
                advance(1)
                if pos <= n then
                    local esc = src:sub(pos, pos)
                    if esc == "n" then table.insert(buf, "\n")
                    elseif esc == "t" then table.insert(buf, "\t")
                    else table.insert(buf, esc) end
                    advance(1)
                end
            elseif ch == "`" then
                advance(1)
                closed = true
                break
            elseif ch == "\n" then
                pushError(startLine, startCol, "Unclosed interpolated string before newline")
                break
            elseif ch == "{" then
                if #buf > 0 then
                    table.insert(parts, { kind = "text", value = table.concat(buf) })
                    buf = {}
                end
                advance(1)
                local depth = 1
                local exprStart = pos
                while pos <= n and depth > 0 do
                    local ec = src:sub(pos, pos)
                    if ec == "{" then depth = depth + 1
                    elseif ec == "}" then depth = depth - 1
                    elseif ec == '"' or ec == "'" then
                        readQuotedString(ec, line, col)
                        pos = pos - 1
                    end
                    if depth > 0 then advance(1) end
                end
                local exprSrc = src:sub(exprStart, pos - 1)
                table.insert(parts, { kind = "expr", value = exprSrc })
                if pos <= n and src:sub(pos, pos) == "}" then
                    advance(1)
                else
                    pushError(startLine, startCol, "Unclosed '{' in interpolated string")
                    break
                end
            else
                table.insert(buf, ch)
                advance(1)
            end
        end
        if #buf > 0 then
            table.insert(parts, { kind = "text", value = table.concat(buf) })
        end
        if not closed then
            pushError(startLine, startCol, "Unclosed interpolated string")
        end
        return parts
    end

    local function readNumber(startLine, startCol)
        local startPos = pos
        local c1 = src:sub(pos, pos)
        local c2 = src:sub(pos + 1, pos + 1)

        if c1 == "0" and (c2 == "x" or c2 == "X") then
            advance(2)
            while pos <= n and isHex(src:sub(pos, pos)) do
                advance(1)
            end
            local raw = src:sub(startPos, pos - 1)
            local clean = raw:gsub("_", "")
            local num = tonumber(clean)
            if not num then
                pushError(startLine, startCol, "Malformed hex number: " .. raw)
                return 0, raw
            end
            return num, raw
        elseif c1 == "0" and (c2 == "b" or c2 == "B") then
            advance(2)
            while pos <= n and src:sub(pos, pos):match("^[01_]$") do
                advance(1)
            end
            local raw = src:sub(startPos, pos - 1)
            local bits = raw:sub(3):gsub("_", "")
            local num = tonumber(bits, 2)
            if not num then
                pushError(startLine, startCol, "Malformed binary number: " .. raw)
                return 0, raw
            end
            return num, raw
        end

        while pos <= n and (isDigit(src:sub(pos, pos)) or src:sub(pos, pos) == "_") do
            advance(1)
        end
        if src:sub(pos, pos) == "." and src:sub(pos + 1, pos + 1) ~= "." then
            advance(1)
            while pos <= n and (isDigit(src:sub(pos, pos)) or src:sub(pos, pos) == "_") do
                advance(1)
            end
        end
        local exp = src:sub(pos, pos)
        if exp == "e" or exp == "E" then
            advance(1)
            local sign = src:sub(pos, pos)
            if sign == "+" or sign == "-" then
                advance(1)
            end
            while pos <= n and (isDigit(src:sub(pos, pos)) or src:sub(pos, pos) == "_") do
                advance(1)
            end
        end
        local raw = src:sub(startPos, pos - 1)
        local clean = raw:gsub("_", "")
        local num = tonumber(clean)
        if not num then
            pushError(startLine, startCol, "Malformed number: " .. raw)
            return 0, raw
        end
        return num, raw
    end

    if src:sub(1, 2) == "#!" then
        local nl = src:find("\n", 1, true)
        if nl then advance(nl) else advance(n) end
    end

    while pos <= n do
        if #tokens >= maxTokens then
            pushError(line, col, "Token budget exceeded (" .. tostring(maxTokens) .. ")")
            break
        end

        local ch = src:sub(pos, pos)

        if ch == " " or ch == "\t" or ch == "\n" or ch == "\f" or ch == "\v" then
            advance(1)

        elseif ch == "-" and src:sub(pos + 1, pos + 1) == "-" then
            local sLine, sCol, sPos = line, col, pos
            advance(2)
            local eqCount, contentStart = matchLongBracket(src, pos)
            if eqCount ~= nil then
                local content = readLongString(eqCount, contentStart, sLine, sCol, sPos)
                table.insert(comments, {
                    kind = "block",
                    value = content,
                    loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
                })
            else
                local cStart = pos
                while pos <= n and src:sub(pos, pos) ~= "\n" do
                    advance(1)
                end
                table.insert(comments, {
                    kind = "line",
                    value = src:sub(cStart, pos - 1),
                    loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
                })
            end

        elseif ch == '"' or ch == "'" then
            local sLine, sCol, sPos = line, col, pos
            local val = readQuotedString(ch, sLine, sCol)
            table.insert(tokens, {
                kind = "string",
                value = val,
                loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
            })

        elseif ch == "`" then
            local sLine, sCol, sPos = line, col, pos
            local parts = readInterpolatedString(sLine, sCol)
            table.insert(tokens, {
                kind = "istring",
                value = parts,
                loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
            })

        elseif ch == "[" and (src:sub(pos + 1, pos + 1) == "[" or src:sub(pos + 1, pos + 1) == "=") then
            local sLine, sCol, sPos = line, col, pos
            local eqCount, contentStart = matchLongBracket(src, pos)
            if eqCount ~= nil then
                local val = readLongString(eqCount, contentStart, sLine, sCol, sPos)
                table.insert(tokens, {
                    kind = "string",
                    value = val,
                    loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
                })
            else
                advance(1)
                table.insert(tokens, {
                    kind = "symbol",
                    value = "[",
                    loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
                })
            end

        elseif isDigit(ch) or (ch == "." and isDigit(src:sub(pos + 1, pos + 1))) then
            local sLine, sCol, sPos = line, col, pos
            local num, raw = readNumber(sLine, sCol)
            table.insert(tokens, {
                kind = "number",
                value = num,
                raw = raw,
                loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
            })

        elseif isAlpha(ch) then
            local sLine, sCol, sPos = line, col, pos
            while pos <= n and isAlnum(src:sub(pos, pos)) do
                advance(1)
            end
            local word = src:sub(sPos, pos - 1)
            table.insert(tokens, {
                kind = KEYWORDS[word] and "keyword" or "ident",
                value = word,
                loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
            })
        else
            local sLine, sCol, sPos = line, col, pos
            local t3 = src:sub(pos, pos + 2)
            local t2 = src:sub(pos, pos + 1)
            if THREE_CHAR_OPS[t3] then
                advance(3)
                table.insert(tokens, {
                    kind = "symbol",
                    value = t3,
                    loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
                })
            elseif TWO_CHAR_OPS[t2] then
                advance(2)
                table.insert(tokens, {
                    kind = "symbol",
                    value = t2,
                    loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
                })
            elseif SINGLE_CHAR_SYMS[ch] then
                advance(1)
                table.insert(tokens, {
                    kind = "symbol",
                    value = ch,
                    loc = { line = sLine, col = sCol, startPos = sPos, endPos = pos - 1 },
                })
            else
                pushError(sLine, sCol, "Unexpected character: " .. tostring(ch))
                advance(1)
            end
        end
    end

    table.insert(tokens, {
        kind = "eof",
        value = "<eof>",
        loc = { line = line, col = col, startPos = pos, endPos = pos },
    })

    return {
        tokens = tokens,
        comments = comments,
        errors = errors,
    }
end

return Lexer
]=]
    BUNDLE_MODULES["core/intelligence/parser/ast_parser.lua"] = [=[
local Parser = {}
Parser.__index = Parser

local COMPOUND_OPS = {
    ["+="] = "+", ["-="] = "-", ["*="] = "*", ["/="] = "/",
    ["//="] = "//", ["%="] = "%", ["^="] = "^", ["..="] = "..",
}

local BINARY_PRECEDENCE = {
    ["or"]  = { left = 1, right = 1 },
    ["and"] = { left = 2, right = 2 },
    ["=="]  = { left = 3, right = 3 }, ["~="] = { left = 3, right = 3 },
    ["<"]   = { left = 3, right = 3 }, ["<="] = { left = 3, right = 3 },
    [">"]   = { left = 3, right = 3 }, [">="] = { left = 3, right = 3 },
    [".."]  = { left = 5, right = 4 },
    ["+"]   = { left = 6, right = 6 }, ["-"]  = { left = 6, right = 6 },
    ["*"]   = { left = 7, right = 7 }, ["/"]  = { left = 7, right = 7 },
    ["//"]  = { left = 7, right = 7 }, ["%"]  = { left = 7, right = 7 },
    ["^"]   = { left = 10, right = 9 },
}

local UNARY_OPS = {
    ["not"] = true,
    ["-"] = true,
    ["#"] = true,
}

local BLOCK_END_KEYWORDS = {
    ["end"] = true,
    ["else"] = true,
    ["elseif"] = true,
    ["until"] = true,
}

function Parser.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _lexer = deps.Lexer,
    }, Parser)
end

function Parser:Parse(source, opts)
    opts = type(opts) == "table" and opts or {}
    local lexer = opts.Lexer or self._lexer
    assert(lexer and type(lexer.Tokenize) == "function", "Parser requires Lexer")

    local maxNodes = tonumber(opts.MaxNodes) or 25000
    local maxDepth = tonumber(opts.MaxDepth) or 120
    local lexRes = lexer.Tokenize(source, opts)
    local tokens = lexRes.tokens
    local errors = {}
    for _, e in ipairs(lexRes.errors or {}) do
        table.insert(errors, e)
    end

    local pos = 1
    local nodeCount = 0
    local depth = 0
    local aborted = false

    local function peek(offset)
        local idx = pos + (offset or 0)
        if idx > #tokens then
            return tokens[#tokens]
        end
        return tokens[idx]
    end

    local function advance()
        local tok = peek(0)
        if pos < #tokens then
            pos = pos + 1
        end
        return tok
    end

    local function check(kind, value)
        local tok = peek(0)
        if tok.kind ~= kind then
            return false
        end
        if value ~= nil and tok.value ~= value then
            return false
        end
        return true
    end

    local function match(kind, value)
        if check(kind, value) then
            return advance()
        end
        return nil
    end

    local function addError(tok, msg)
        local t = tok or peek(0)
        table.insert(errors, {
            line = t and t.loc and t.loc.line or 1,
            col = t and t.loc and t.loc.col or 1,
            message = tostring(msg),
        })
    end

    local function expect(kind, value, errMsg)
        local tok = match(kind, value)
        if tok then
            return tok
        end
        local got = peek(0)
        addError(got, errMsg or string.format("Expected '%s', got '%s'", tostring(value or kind), tostring(got.value)))
        return got
    end

    local function makeNode(nodeType, startTok, fields)
        nodeCount = nodeCount + 1
        if nodeCount > maxNodes then
            if not aborted then
                aborted = true
                addError(startTok, "AST node budget exceeded (" .. tostring(maxNodes) .. ")")
            end
        end
        local endTok = tokens[math.max(1, pos - 1)]
        local node = fields or {}
        node.type = nodeType
        node.id = nodeCount
        node.loc = {
            line = startTok and startTok.loc and startTok.loc.line or 1,
            col = startTok and startTok.loc and startTok.loc.col or 1,
            endLine = endTok and endTok.loc and endTok.loc.line or 1,
            endCol = endTok and endTok.loc and endTok.loc.col or 1,
        }
        return node
    end

    local parseBlock, parseStatement, parseExpression, parseTypeAnnotation, parseFunctionBody

    local function parseSingleType()
        local tok = peek(0)
        if check("symbol", "(") then
            local parts = { "(" }
            advance()
            local parenDepth = 1
            while not check("eof") and parenDepth > 0 do
                local t = advance()
                if t.kind == "symbol" and t.value == "(" then parenDepth = parenDepth + 1
                elseif t.kind == "symbol" and t.value == ")" then parenDepth = parenDepth - 1 end
                table.insert(parts, tostring(t.value))
            end
            if match("symbol", "->") then
                table.insert(parts, "->")
                table.insert(parts, parseTypeAnnotation())
            end
            return table.concat(parts, " ")
        elseif check("symbol", "{") then
            local parts = { "{" }
            advance()
            local braceDepth = 1
            while not check("eof") and braceDepth > 0 do
                local t = advance()
                if t.kind == "symbol" and t.value == "{" then braceDepth = braceDepth + 1
                elseif t.kind == "symbol" and t.value == "}" then braceDepth = braceDepth - 1 end
                table.insert(parts, tostring(t.value))
            end
            return table.concat(parts, " ")
        elseif check("keyword", "nil") or check("keyword", "true") or check("keyword", "false") or check("string") or check("ident") then
            local base = tostring(advance().value)

            if base == "typeof" and check("symbol", "(") then
                advance()
                local parenDepth = 1
                local inner = {}
                while not check("eof") and parenDepth > 0 do
                    local t = advance()
                    if t.kind == "symbol" and t.value == "(" then parenDepth = parenDepth + 1
                    elseif t.kind == "symbol" and t.value == ")" then parenDepth = parenDepth - 1
                    else table.insert(inner, tostring(t.value)) end
                end
                base = "typeof(" .. table.concat(inner, "") .. ")"
            else
                while match("symbol", ".") do
                    local seg = advance()
                    base = base .. "." .. tostring(seg.value)
                end

                if check("symbol", "<") then
                    advance()
                    local angleDepth = 1
                    local args = {}
                    while not check("eof") and angleDepth > 0 do
                        local t = advance()
                        if t.kind == "symbol" and t.value == "<" then angleDepth = angleDepth + 1
                        elseif t.kind == "symbol" and t.value == ">" then angleDepth = angleDepth - 1
                        else table.insert(args, tostring(t.value)) end
                    end
                    base = base .. "<" .. table.concat(args, "") .. ">"
                end
            end
            return base
        elseif check("symbol", "...") then
            advance()
            return "..." .. parseSingleType()
        end
        return "any"
    end

    parseTypeAnnotation = function()

        if check("symbol", "|") or check("symbol", "&") then
            advance()
        end
        local result = parseSingleType()
        if match("symbol", "?") then
            result = result .. "?"
        end
        while check("symbol", "|") or check("symbol", "&") do
            local op = advance().value
            local rhs = parseSingleType()
            if match("symbol", "?") then
                rhs = rhs .. "?"
            end
            result = result .. " " .. op .. " " .. rhs
        end
        if match("symbol", "->") then
            result = result .. " -> " .. parseTypeAnnotation()
        end
        return result
    end

    local function skipGenericParamList()
        if not check("symbol", "<") then
            return nil
        end
        advance()
        local generics = {}
        local angleDepth = 1
        while not check("eof") and angleDepth > 0 do
            local t = advance()
            if t.kind == "symbol" and t.value == "<" then
                angleDepth = angleDepth + 1
            elseif t.kind == "symbol" and t.value == ">" then
                angleDepth = angleDepth - 1
            elseif t.kind == "ident" then
                table.insert(generics, t.value)
            end
        end
        return generics
    end

    local function parseExprList()
        local list = { parseExpression(0) }
        while match("symbol", ",") do
            table.insert(list, parseExpression(0))
        end
        return list
    end

    local function parseTableConstructor()
        local startTok = expect("symbol", "{")
        local entries = {}
        while not check("eof") and not check("symbol", "}") and not aborted do
            local entryStart = peek(0)
            if match("symbol", "[") then
                local keyExpr = parseExpression(0)
                expect("symbol", "]")
                expect("symbol", "=")
                local valExpr = parseExpression(0)
                table.insert(entries, makeNode("TableEntry", entryStart, {
                    kind = "computed",
                    key = keyExpr,
                    value = valExpr,
                }))
            elseif check("ident") and peek(1).kind == "symbol" and peek(1).value == "=" then
                local keyTok = advance()
                advance()
                local valExpr = parseExpression(0)
                table.insert(entries, makeNode("TableEntry", entryStart, {
                    kind = "record",
                    key = keyTok.value,
                    value = valExpr,
                }))
            else
                local valExpr = parseExpression(0)
                table.insert(entries, makeNode("TableEntry", entryStart, {
                    kind = "array",
                    value = valExpr,
                }))
            end
            if not (match("symbol", ",") or match("symbol", ";")) then
                break
            end
        end
        expect("symbol", "}", "Expected '}' to close table constructor")
        return makeNode("Table", startTok, { entries = entries })
    end

    parseFunctionBody = function(startTok, isMethod)
        local generics = skipGenericParamList()
        expect("symbol", "(", "Expected '(' in function parameter list")
        local params = {}
        local isVararg = false
        if isMethod then
            table.insert(params, { name = "self", implicit = true, loc = startTok.loc })
        end
        if not check("symbol", ")") then
            while not check("eof") and not aborted do
                if match("symbol", "...") then
                    isVararg = true
                    if match("symbol", ":") then
                        parseTypeAnnotation()
                    end
                    break
                end
                local pTok = expect("ident", nil, "Expected parameter name")
                local pType = nil
                if match("symbol", ":") then
                    pType = parseTypeAnnotation()
                end
                table.insert(params, {
                    name = pTok.value,
                    typeAnnotation = pType,
                    loc = pTok.loc,
                })
                if not match("symbol", ",") then
                    break
                end
            end
        end
        expect("symbol", ")", "Expected ')' after parameter list")

        local returnType = nil
        if match("symbol", ":") then
            returnType = parseTypeAnnotation()
        end

        depth = depth + 1
        local body
        if depth > maxDepth then
            addError(startTok, "Maximum nesting depth exceeded")
            body = makeNode("Block", startTok, { statements = {} })
        else
            body = parseBlock()
        end
        depth = depth - 1
        expect("keyword", "end", "Expected 'end' to close function body")

        return {
            params = params,
            isVararg = isVararg,
            generics = generics,
            returnType = returnType,
            body = body,
        }
    end

    local function parseCallArgs()
        if match("symbol", "(") then
            local args = {}
            if not check("symbol", ")") then
                args = parseExprList()
            end
            expect("symbol", ")", "Expected ')' after function arguments")
            return args
        elseif check("symbol", "{") then
            return { parseTableConstructor() }
        elseif check("string") then
            local sTok = advance()
            return { makeNode("String", sTok, { value = sTok.value }) }
        end
        return nil
    end

    local function parseIfExpression()
        local startTok = expect("keyword", "if")
        local cond = parseExpression(0)
        expect("keyword", "then", "Expected 'then' in if-expression")
        local thenExpr = parseExpression(0)
        local elseifs = {}
        while match("keyword", "elseif") do
            local eiCond = parseExpression(0)
            expect("keyword", "then", "Expected 'then' in elseif-expression")
            local eiThen = parseExpression(0)
            table.insert(elseifs, { condition = eiCond, value = eiThen })
        end
        expect("keyword", "else", "Expected 'else' in if-expression")
        local elseExpr = parseExpression(0)
        return makeNode("IfExpr", startTok, {
            condition = cond,
            thenValue = thenExpr,
            elseifs = elseifs,
            elseValue = elseExpr,
        })
    end

    local function parsePrimaryExpr()
        local tok = peek(0)
        if check("ident") then
            advance()
            return makeNode("Identifier", tok, { name = tok.value })
        elseif match("symbol", "(") then
            local inner = parseExpression(0)
            expect("symbol", ")", "Expected ')' after parenthesized expression")
            return inner
        elseif check("number") then
            advance()
            return makeNode("Number", tok, { value = tok.value, raw = tok.raw })
        elseif check("string") then
            advance()
            return makeNode("String", tok, { value = tok.value })
        elseif check("istring") then
            advance()
            local interpParts = {}
            for _, part in ipairs(tok.value or {}) do
                if part.kind == "text" then
                    table.insert(interpParts, { kind = "text", value = part.value })
                else
                    local subRes = self:Parse("return " .. tostring(part.value), {
                        Lexer = lexer,
                        MaxNodes = 500,
                        MaxDepth = 20,
                    })
                    local subExpr = nil
                    if subRes.ast and subRes.ast.statements and subRes.ast.statements[1] then
                        local retStat = subRes.ast.statements[1]
                        subExpr = retStat.values and retStat.values[1] or nil
                    end
                    table.insert(interpParts, { kind = "expr", expr = subExpr, raw = part.value })
                end
            end
            return makeNode("InterpolatedString", tok, { parts = interpParts })
        elseif check("keyword", "true") or check("keyword", "false") then
            advance()
            return makeNode("Boolean", tok, { value = tok.value == "true" })
        elseif check("keyword", "nil") then
            advance()
            return makeNode("Nil", tok, {})
        elseif check("symbol", "...") then
            advance()
            return makeNode("Vararg", tok, {})
        elseif check("symbol", "{") then
            return parseTableConstructor()
        elseif check("keyword", "function") then
            advance()
            local fnData = parseFunctionBody(tok, false)
            return makeNode("FunctionExpr", tok, fnData)
        elseif check("keyword", "if") then
            return parseIfExpression()
        end

        addError(tok, "Unexpected token in expression: '" .. tostring(tok.value) .. "'")
        if not check("eof") then
            advance()
        end
        return makeNode("ErrorExpr", tok, { raw = tostring(tok.value) })
    end

    local function parseSuffixedExpr()
        local expr = parsePrimaryExpr()
        while not check("eof") and not aborted do
            local tok = peek(0)
            if match("symbol", ".") then
                local fieldTok = expect("ident", nil, "Expected property identifier after '.'")
                expr = makeNode("MemberExpr", tok, {
                    object = expr,
                    property = fieldTok.value,
                })
            elseif match("symbol", "[") then
                local idxExpr = parseExpression(0)
                expect("symbol", "]", "Expected ']' after index expression")
                expr = makeNode("IndexExpr", tok, {
                    object = expr,
                    index = idxExpr,
                })
            elseif match("symbol", ":") then
                local methodTok = expect("ident", nil, "Expected method identifier after ':'")
                local args = parseCallArgs()
                if not args then
                    addError(peek(0), "Expected call arguments after method ':" .. tostring(methodTok.value) .. "'")
                    args = {}
                end
                expr = makeNode("MethodCallExpr", tok, {
                    object = expr,
                    method = methodTok.value,
                    args = args,
                })
            elseif check("symbol", "(") or check("symbol", "{") or check("string") then

                if expr.type == "Number" or expr.type == "Boolean" or expr.type == "Nil" then
                    break
                end
                local args = parseCallArgs()
                expr = makeNode("CallExpr", tok, {
                    callee = expr,
                    args = args or {},
                })
            else
                break
            end
        end
        return expr
    end

    parseExpression = function(minPrec)
        local prec = minPrec or 0
        local left
        local tok = peek(0)

        if (tok.kind == "keyword" or tok.kind == "symbol") and UNARY_OPS[tok.value] then
            advance()
            local operand = parseExpression(8)
            left = makeNode("UnaryExpr", tok, {
                operator = tok.value,
                operand = operand,
            })
        else
            left = parseSuffixedExpr()
        end

        while not check("eof") and not aborted do
            local opTok = peek(0)
            if opTok.kind == "symbol" and opTok.value == "::" then
                advance()
                local targetType = parseTypeAnnotation()
                left = makeNode("TypeCastExpr", opTok, {
                    expr = left,
                    targetType = targetType,
                })
            else
                local opInfo = (opTok.kind == "symbol" or opTok.kind == "keyword") and BINARY_PRECEDENCE[opTok.value] or nil
                if not opInfo or opInfo.left < prec then
                    break
                end
                advance()
                local right = parseExpression(opInfo.right + 1)
                left = makeNode("BinaryExpr", opTok, {
                    operator = opTok.value,
                    left = left,
                    right = right,
                })
            end
        end

        return left
    end

    local function parseLocalStatement(startTok)
        if match("keyword", "function") then
            local nameTok = expect("ident", nil, "Expected function name after 'local function'")
            local fnData = parseFunctionBody(startTok, false)
            return makeNode("LocalFunction", startTok, {
                name = nameTok.value,
                nameLoc = nameTok.loc,
                params = fnData.params,
                isVararg = fnData.isVararg,
                generics = fnData.generics,
                returnType = fnData.returnType,
                body = fnData.body,
            })
        end

        local names = {}
        while not check("eof") and not aborted do
            local nTok = expect("ident", nil, "Expected local variable name")
            local tAnn = nil
            if match("symbol", ":") then
                tAnn = parseTypeAnnotation()
            end
            table.insert(names, {
                name = nTok.value,
                typeAnnotation = tAnn,
                loc = nTok.loc,
            })
            if not match("symbol", ",") then
                break
            end
        end

        local values = {}
        if match("symbol", "=") then
            values = parseExprList()
        end
        return makeNode("LocalDecl", startTok, {
            names = names,
            values = values,
        })
    end

    local function parseFunctionDecl(startTok)
        local baseTok = expect("ident", nil, "Expected function name")
        local target = makeNode("Identifier", baseTok, { name = baseTok.value })
        local parts = { baseTok.value }
        local isMethod = false

        while match("symbol", ".") do
            local segTok = expect("ident", nil, "Expected property name in function declaration")
            table.insert(parts, segTok.value)
            target = makeNode("MemberExpr", segTok, {
                object = target,
                property = segTok.value,
            })
        end
        if match("symbol", ":") then
            local methTok = expect("ident", nil, "Expected method name after ':'")
            table.insert(parts, ":" .. methTok.value)
            target = makeNode("MemberExpr", methTok, {
                object = target,
                property = methTok.value,
                isMethod = true,
            })
            isMethod = true
        end

        local fnData = parseFunctionBody(startTok, isMethod)
        return makeNode("FunctionDecl", startTok, {
            target = target,
            qualifiedName = table.concat(parts, "."):gsub("%.:", ":"),
            isMethod = isMethod,
            params = fnData.params,
            isVararg = fnData.isVararg,
            generics = fnData.generics,
            returnType = fnData.returnType,
            body = fnData.body,
        })
    end

    local function parseIfStatement(startTok)
        local cond = parseExpression(0)
        expect("keyword", "then", "Expected 'then' after 'if' condition")
        local thenBlock = parseBlock()
        local elseifs = {}
        while match("keyword", "elseif") do
            local eiTok = tokens[pos - 1]
            local eiCond = parseExpression(0)
            expect("keyword", "then", "Expected 'then' after 'elseif' condition")
            local eiBlock = parseBlock()
            table.insert(elseifs, makeNode("ElseIfClause", eiTok, {
                condition = eiCond,
                body = eiBlock,
            }))
        end
        local elseBlock = nil
        if match("keyword", "else") then
            elseBlock = parseBlock()
        end
        expect("keyword", "end", "Expected 'end' to close 'if' statement")
        return makeNode("If", startTok, {
            condition = cond,
            thenBody = thenBlock,
            elseifs = elseifs,
            elseBody = elseBlock,
        })
    end

    local function parseForStatement(startTok)
        local firstTok = expect("ident", nil, "Expected loop variable after 'for'")
        local firstType = nil
        if match("symbol", ":") then
            firstType = parseTypeAnnotation()
        end

        if match("symbol", "=") then
            local startExpr = parseExpression(0)
            expect("symbol", ",", "Expected ',' in numeric for loop")
            local endExpr = parseExpression(0)
            local stepExpr = nil
            if match("symbol", ",") then
                stepExpr = parseExpression(0)
            end
            expect("keyword", "do", "Expected 'do' in numeric for loop")
            local body = parseBlock()
            expect("keyword", "end", "Expected 'end' to close numeric for loop")
            return makeNode("NumericFor", startTok, {
                var = { name = firstTok.value, typeAnnotation = firstType, loc = firstTok.loc },
                startExpr = startExpr,
                endExpr = endExpr,
                stepExpr = stepExpr,
                body = body,
            })
        end

        local vars = { { name = firstTok.value, typeAnnotation = firstType, loc = firstTok.loc } }
        while match("symbol", ",") do
            local vTok = expect("ident", nil, "Expected loop variable name")
            local vType = nil
            if match("symbol", ":") then
                vType = parseTypeAnnotation()
            end
            table.insert(vars, { name = vTok.value, typeAnnotation = vType, loc = vTok.loc })
        end
        expect("keyword", "in", "Expected 'in' in generic for loop")
        local iterators = parseExprList()
        expect("keyword", "do", "Expected 'do' in generic for loop")
        local body = parseBlock()
        expect("keyword", "end", "Expected 'end' to close generic for loop")
        return makeNode("GenericFor", startTok, {
            vars = vars,
            iterators = iterators,
            body = body,
        })
    end

    local function parseTypeAlias(startTok, isExported)
        local nameTok = expect("ident", nil, "Expected type alias name")
        local generics = skipGenericParamList()
        expect("symbol", "=", "Expected '=' in type alias")
        local def = parseTypeAnnotation()
        return makeNode(isExported and "ExportTypeAlias" or "TypeAlias", startTok, {
            name = nameTok.value,
            generics = generics,
            definition = def,
        })
    end

    local function isAssignableTarget(expr)
        return expr and (expr.type == "Identifier" or expr.type == "MemberExpr" or expr.type == "IndexExpr")
    end

    parseStatement = function()
        while match("symbol", ";") do end
        if check("eof") or aborted then
            return nil
        end

        local tok = peek(0)

        if tok.kind == "ident" and tok.value == "continue" then
            local nxt = peek(1)
            if nxt.kind ~= "symbol" or (nxt.value ~= "=" and nxt.value ~= "(" and nxt.value ~= "." and nxt.value ~= ":" and nxt.value ~= "[") then
                advance()
                return makeNode("Continue", tok, {})
            end
        elseif tok.kind == "ident" and tok.value == "type" and peek(1).kind == "ident" then
            advance()
            return parseTypeAlias(tok, false)
        elseif tok.kind == "ident" and tok.value == "export" and peek(1).kind == "ident" and peek(1).value == "type" then
            advance()
            advance()
            return parseTypeAlias(tok, true)
        end

        if match("keyword", "local") then
            return parseLocalStatement(tok)
        elseif match("keyword", "function") then
            return parseFunctionDecl(tok)
        elseif match("keyword", "if") then
            return parseIfStatement(tok)
        elseif match("keyword", "while") then
            local cond = parseExpression(0)
            expect("keyword", "do", "Expected 'do' after 'while' condition")
            local body = parseBlock()
            expect("keyword", "end", "Expected 'end' to close 'while' loop")
            return makeNode("While", tok, { condition = cond, body = body })
        elseif match("keyword", "repeat") then
            local body = parseBlock()
            expect("keyword", "until", "Expected 'until' to close 'repeat' loop")
            local cond = parseExpression(0)
            return makeNode("Repeat", tok, { body = body, condition = cond })
        elseif match("keyword", "for") then
            return parseForStatement(tok)
        elseif match("keyword", "do") then
            local body = parseBlock()
            expect("keyword", "end", "Expected 'end' to close 'do' block")
            return makeNode("DoBlock", tok, { body = body })
        elseif match("keyword", "break") then
            return makeNode("Break", tok, {})
        elseif match("keyword", "return") then
            local values = {}
            local nxt = peek(0)
            if nxt.kind ~= "eof"
                and not (nxt.kind == "symbol" and nxt.value == ";")
                and not (nxt.kind == "keyword" and BLOCK_END_KEYWORDS[nxt.value]) then
                values = parseExprList()
            end
            match("symbol", ";")
            return makeNode("Return", tok, { values = values })
        end

        local expr = parseSuffixedExpr()

        if check("symbol") and COMPOUND_OPS[peek(0).value] then
            local opTok = advance()
            if not isAssignableTarget(expr) then
                addError(opTok, "Invalid target for compound assignment '" .. opTok.value .. "'")
            end
            local rhs = parseExpression(0)
            return makeNode("CompoundAssign", tok, {
                target = expr,
                operator = COMPOUND_OPS[opTok.value],
                rawOperator = opTok.value,
                value = rhs,
            })
        end

        if check("symbol", ",") or check("symbol", "=") then
            local targets = { expr }
            while match("symbol", ",") do
                table.insert(targets, parseSuffixedExpr())
            end
            for _, t in ipairs(targets) do
                if not isAssignableTarget(t) then
                    addError(tok, "Invalid assignment target")
                end
            end
            expect("symbol", "=", "Expected '=' in assignment")
            local values = parseExprList()
            return makeNode("Assign", tok, {
                targets = targets,
                values = values,
            })
        end

        if expr.type == "CallExpr" or expr.type == "MethodCallExpr" then
            return makeNode("CallStat", tok, { call = expr })
        end

        addError(tok, "Incomplete statement: expected assignment or function call near '" .. tostring(tok.value) .. "'")
        return makeNode("ErrorStat", tok, { expr = expr })
    end

    parseBlock = function()
        local startTok = peek(0)
        local stmts = {}
        while not check("eof") and not aborted do
            if check("keyword") and BLOCK_END_KEYWORDS[peek(0).value] then
                break
            end
            local beforePos = pos
            local st = parseStatement()
            if st then
                table.insert(stmts, st)
            end
            if pos == beforePos then

                if not check("eof") then
                    addError(peek(0), "Skipping unexpected token '" .. tostring(peek(0).value) .. "'")
                    advance()
                else
                    break
                end
            end
        end
        return makeNode("Block", startTok, { statements = stmts })
    end

    local rootBlock = parseBlock()
    if not check("eof") and not aborted then
        addError(peek(0), "Unexpected trailing token '" .. tostring(peek(0).value) .. "'")
    end

    return {
        ok = (#errors == 0) and (not aborted),
        partial = aborted,
        ast = rootBlock,
        comments = lexRes.comments,
        errors = errors,
        stats = {
            tokens = #tokens,
            nodes = nodeCount,
        },
    }
end

return Parser
]=]
    BUNDLE_MODULES["core/intelligence/roblox/api_data.lua"] = [=[
return {
    schemaVersion = "2.1.0",
    apiVersion = "0.751.0.7511608",
    semanticPaths = {
        ["DataModel"] = { ["HttpService"] = "HttpService", ["Lighting"] = "Lighting", ["Players"] = "Players", ["ReplicatedStorage"] = "ReplicatedStorage", ["RunService"] = "RunService", ["ServerScriptService"] = "ServerScriptService", ["ServerStorage"] = "ServerStorage", ["SoundService"] = "SoundService", ["StarterGui"] = "StarterGui", ["StarterPlayer"] = "StarterPlayer", ["Teams"] = "Teams", ["TweenService"] = "TweenService", ["UserInputService"] = "UserInputService", ["Workspace"] = "Workspace" },
        ["Humanoid"] = { ["Animator"] = "Animator", ["RootPart"] = "BasePart" },
        ["Model"] = { ["Head"] = "BasePart", ["Humanoid"] = "Humanoid", ["HumanoidRootPart"] = "BasePart", ["PrimaryPart"] = "BasePart" },
        ["Player"] = { ["Backpack"] = "Instance", ["Character"] = "Model", ["PlayerGui"] = "Instance" },
        ["Players"] = { ["LocalPlayer"] = "Player" },
        ["Workspace"] = { ["CurrentCamera"] = "Camera" },
    },
    classes = {
        ["AlignOrientation"] = {
            s = "Constraint", svc = false, dep = false,
            p = { ["AlignType"]={ "AlignType","E",0 }, ["CFrame"]={ "CFrame","D",0 }, ["LookAtPosition"]={ "Vector3","D",0 }, ["MaxAngularVelocity"]={ "float","P",0 }, ["MaxTorque"]={ "float","P",0 }, ["Mode"]={ "OrientationAlignmentMode","E",0 }, ["PrimaryAxis"]={ "Vector3","D",0 }, ["PrimaryAxisOnly"]={ "bool","P",0 }, ["ReactionTorqueEnabled"]={ "bool","P",0 }, ["Responsiveness"]={ "float","P",0 }, ["RigidityEnabled"]={ "bool","P",0 }, ["SecondaryAxis"]={ "Vector3","D",0 } },
            m = {  },
            e = {  },
        },
        ["AlignPosition"] = {
            s = "Constraint", svc = false, dep = false,
            p = { ["ApplyAtCenterOfMass"]={ "bool","P",0 }, ["ForceLimitMode"]={ "ForceLimitMode","E",0 }, ["ForceRelativeTo"]={ "ActuatorRelativeTo","E",0 }, ["MaxAxesForce"]={ "Vector3","D",0 }, ["MaxForce"]={ "float","P",0 }, ["MaxVelocity"]={ "float","P",0 }, ["Mode"]={ "PositionAlignmentMode","E",0 }, ["Position"]={ "Vector3","D",0 }, ["ReactionForceEnabled"]={ "bool","P",0 }, ["Responsiveness"]={ "float","P",0 }, ["RigidityEnabled"]={ "bool","P",0 } },
            m = {  },
            e = {  },
        },
        ["Animation"] = {
            s = "Instance", svc = false, dep = false,
            p = { ["AnimationContent"]={ "Content","D",0 }, ["AnimationId"]={ "ContentId","D",0 } },
            m = {  },
            e = {  },
        },
        ["AnimationTrack"] = {
            s = "Instance", svc = false, dep = false,
            p = { ["Animation"]={ "Animation","C",1 }, ["IsPlaying"]={ "bool","P",1 }, ["Length"]={ "float","P",1 }, ["Looped"]={ "bool","P",0 }, ["Priority"]={ "AnimationPriority","E",0 }, ["Speed"]={ "float","P",1 }, ["TimePosition"]={ "float","P",0 }, ["WeightCurrent"]={ "float","P",1 }, ["WeightTarget"]={ "float","P",1 } },
            m = { ["AdjustSpeed"]={ "null","P",0,nil }, ["AdjustWeight"]={ "null","P",0,nil }, ["GetInternalDebugData"]={ "Dictionary","P",0,nil }, ["GetMarkerReachedSignal"]={ "RBXScriptSignal","D",0,nil }, ["GetParameter"]={ "Variant","P",0,nil }, ["GetParameterDefaults"]={ "Dictionary","P",0,nil }, ["GetTargetInstance"]={ "Instance","C",0,nil }, ["GetTargetNames"]={ "Array","P",0,nil }, ["GetTimeOfKeyframe"]={ "double","P",0,nil }, ["Play"]={ "null","P",0,"action" }, ["SetParameter"]={ "null","P",0,nil }, ["SetTargetInstance"]={ "null","P",0,nil }, ["Stop"]={ "null","P",0,"action" } },
            e = { ["DidLoop"]=0, ["Ended"]=0, ["KeyframeReached"]=0, ["Stopped"]=0 },
        },
        ["Animator"] = {
            s = "Instance", svc = false, dep = false,
            p = { ["EvaluationThrottled"]={ "bool","P",1 }, ["PreferLodEnabled"]={ "bool","P",0 }, ["RootMotion"]={ "CFrame","D",1 }, ["RootMotionWeight"]={ "float","P",1 } },
            m = { ["ApplyJointVelocities"]={ "null","P",0,nil }, ["GetPlayingAnimationTracks"]={ "Array","P",0,nil }, ["GetTrackByAnimationId"]={ "AnimationTrack","C",0,nil }, ["LoadAnimation"]={ "AnimationTrack","C",0,"action" }, ["RegisterEvaluationParallelCallback"]={ "null","P",0,nil }, ["StepAnimations"]={ "null","P",0,nil } },
            e = { ["AnimationPlayed"]=0 },
        },
        ["Attachment"] = {
            s = "Instance", svc = false, dep = false,
            p = { ["Axis"]={ "Vector3","D",0 }, ["CFrame"]={ "CFrame","D",0 }, ["Rotation"]={ "Vector3","D",2 }, ["SecondaryAxis"]={ "Vector3","D",0 }, ["Visible"]={ "bool","P",0 }, ["WorldAxis"]={ "Vector3","D",0 }, ["WorldCFrame"]={ "CFrame","D",0 }, ["WorldRotation"]={ "Vector3","D",3 }, ["WorldSecondaryAxis"]={ "Vector3","D",0 } },
            m = { ["GetAxis"]={ "Vector3","D",2,nil }, ["GetConstraints"]={ "Instances","D",0,nil }, ["GetSecondaryAxis"]={ "Vector3","D",2,nil }, ["SetAxis"]={ "null","P",2,nil }, ["SetSecondaryAxis"]={ "null","P",2,nil } },
            e = {  },
        },
        ["BackpackItem"] = {
            s = "Model", svc = false, dep = false,
            p = { ["TextureContent"]={ "Content","D",0 }, ["TextureId"]={ "ContentId","D",0 } },
            m = {  },
            e = {  },
        },
        ["BasePart"] = {
            s = "PVInstance", svc = false, dep = false,
            p = { ["Anchored"]={ "bool","P",0 }, ["AssemblyAngularVelocity"]={ "Vector3","D",0 }, ["AssemblyCenterOfMass"]={ "Vector3","D",1 }, ["AssemblyLinearVelocity"]={ "Vector3","D",0 }, ["AssemblyMass"]={ "float","P",1 }, ["AssemblyRootPart"]={ "BasePart","C",1 }, ["AudioCanCollide"]={ "bool","P",0 }, ["BackParamA"]={ "float","P",2 }, ["BackParamB"]={ "float","P",2 }, ["BackSurface"]={ "SurfaceType","E",0 }, ["BackSurfaceInput"]={ "InputType","E",2 }, ["BottomParamA"]={ "float","P",2 }, ["BottomParamB"]={ "float","P",2 }, ["BottomSurface"]={ "SurfaceType","E",0 }, ["BottomSurfaceInput"]={ "InputType","E",2 }, ["BrickColor"]={ "BrickColor","D",0 }, ["CFrame"]={ "CFrame","D",0 }, ["CanCollide"]={ "bool","P",0 }, ["CanQuery"]={ "bool","P",0 }, ["CanTouch"]={ "bool","P",0 }, ["CastShadow"]={ "bool","P",0 }, ["CenterOfMass"]={ "Vector3","D",1 }, ["CollisionGroup"]={ "string","P",0 }, ["CollisionGroupId"]={ "int","P",2 }, ["Color"]={ "Color3","D",0 }, ["CurrentPhysicalProperties"]={ "PhysicalProperties","D",1 }, ["CustomPhysicalProperties"]={ "PhysicalProperties","D",0 }, ["Elasticity"]={ "float","P",2 }, ["EnableFluidForces"]={ "bool","P",0 }, ["ExtentsCFrame"]={ "CFrame","D",1 }, ["ExtentsSize"]={ "Vector3","D",1 }, ["Friction"]={ "float","P",2 }, ["FrontParamA"]={ "float","P",2 }, ["FrontParamB"]={ "float","P",2 }, ["FrontSurface"]={ "SurfaceType","E",0 }, ["FrontSurfaceInput"]={ "InputType","E",2 }, ["LeftParamA"]={ "float","P",2 }, ["LeftParamB"]={ "float","P",2 }, ["LeftSurface"]={ "SurfaceType","E",0 }, ["LeftSurfaceInput"]={ "InputType","E",2 }, ["Locked"]={ "bool","P",0 }, ["Mass"]={ "float","P",1 }, ["Massless"]={ "bool","P",0 }, ["Material"]={ "Material","E",0 }, ["MaterialVariant"]={ "string","P",0 }, ["PivotOffset"]={ "CFrame","D",0 }, ["Reflectance"]={ "float","P",0 }, ["ResizeIncrement"]={ "int","P",1 }, ["ResizeableFaces"]={ "Faces","D",1 }, ["RightParamA"]={ "float","P",2 }, ["RightParamB"]={ "float","P",2 }, ["RightSurface"]={ "SurfaceType","E",0 }, ["RightSurfaceInput"]={ "InputType","E",2 }, ["RootPriority"]={ "int","P",0 }, ["RotVelocity"]={ "Vector3","D",2 }, ["Rotation"]={ "Vector3","D",0 }, ["Size"]={ "Vector3","D",0 }, ["SpecificGravity"]={ "float","P",3 }, ["TopParamA"]={ "float","P",2 }, ["TopParamB"]={ "float","P",2 }, ["TopSurface"]={ "SurfaceType","E",0 }, ["TopSurfaceInput"]={ "InputType","E",2 }, ["Transparency"]={ "float","P",0 }, ["Velocity"]={ "Vector3","D",2 }, ["brickColor"]={ "BrickColor","D",2 } },
            m = { ["AngularAccelerationToTorque"]={ "Vector3","D",0,nil }, ["ApplyAngularImpulse"]={ "null","P",0,nil }, ["ApplyImpulse"]={ "null","P",0,nil }, ["ApplyImpulseAtPosition"]={ "null","P",0,nil }, ["BindToCollisionSummaries"]={ "RBXScriptConnection","D",0,nil }, ["BreakJoints"]={ "null","P",2,nil }, ["CanCollideWith"]={ "bool","P",0,nil }, ["CanSetNetworkOwnership"]={ "Tuple","P",0,nil }, ["GetClosestPointOnSurface"]={ "Vector3","D",0,nil }, ["GetConnectedParts"]={ "Instances","D",0,nil }, ["GetJoints"]={ "Instances","D",0,nil }, ["GetMass"]={ "float","P",0,nil }, ["GetNetworkOwner"]={ "Instance","C",0,nil }, ["GetNetworkOwnershipAuto"]={ "bool","P",0,nil }, ["GetNoCollisionConstraints"]={ "Instances","D",0,nil }, ["GetRenderCFrame"]={ "CFrame","D",2,nil }, ["GetRootPart"]={ "Instance","C",2,nil }, ["GetTouchingParts"]={ "Instances","D",0,nil }, ["GetVelocityAtPosition"]={ "Vector3","D",0,nil }, ["IntersectAsync"]={ "Instance","C",0,nil }, ["IsGrounded"]={ "bool","P",0,nil }, ["MakeJoints"]={ "null","P",2,nil }, ["Resize"]={ "bool","P",0,nil }, ["SetNetworkOwner"]={ "null","P",0,nil }, ["SetNetworkOwnershipAuto"]={ "null","P",0,nil }, ["SubtractAsync"]={ "Instance","C",0,nil }, ["TorqueToAngularAcceleration"]={ "Vector3","D",0,nil }, ["UnionAsync"]={ "Instance","C",0,nil }, ["breakJoints"]={ "null","P",2,nil }, ["getMass"]={ "float","P",2,nil }, ["makeJoints"]={ "null","P",2,nil }, ["resize"]={ "bool","P",2,nil } },
            e = { ["LocalSimulationTouched"]=2, ["OutfitChanged"]=2, ["StoppedTouching"]=2, ["TouchEnded"]=0, ["Touched"]=0 },
        },
        ["BasePlayerGui"] = {
            s = "Instance", svc = false, dep = false,
            p = {  },
            m = { ["GetGuiObjectsAtPosition"]={ "Instances","D",0,nil } },
            e = {  },
        },
        ["BaseRemoteEvent"] = {
            s = "Instance", svc = false, dep = false,
            p = {  },
            m = {  },
            e = {  },
        },
        ["BillboardGui"] = {
            s = "LayerCollector", svc = false, dep = false,
            p = { ["Active"]={ "bool","P",0 }, ["Adornee"]={ "Instance","C",0 }, ["AlwaysOnTop"]={ "bool","P",0 }, ["Brightness"]={ "float","P",0 }, ["ClipsDescendants"]={ "bool","P",0 }, ["CurrentDistance"]={ "float","P",1 }, ["DistanceLowerLimit"]={ "float","P",2 }, ["DistanceStep"]={ "float","P",0 }, ["DistanceUpperLimit"]={ "float","P",2 }, ["ExtentsOffset"]={ "Vector3","D",0 }, ["ExtentsOffsetWorldSpace"]={ "Vector3","D",0 }, ["LightInfluence"]={ "float","P",0 }, ["MaxDistance"]={ "float","P",0 }, ["PlayerToHideFrom"]={ "Instance","C",0 }, ["Size"]={ "UDim2","D",0 }, ["SizeOffset"]={ "Vector2","D",0 }, ["StudsOffset"]={ "Vector3","D",0 }, ["StudsOffsetWorldSpace"]={ "Vector3","D",0 } },
            m = {  },
            e = {  },
        },
        ["BodyGyro"] = {
            s = "BodyMover", svc = false, dep = true,
            p = { ["CFrame"]={ "CFrame","D",0 }, ["D"]={ "float","P",0 }, ["MaxTorque"]={ "Vector3","D",0 }, ["P"]={ "float","P",0 }, ["cframe"]={ "CFrame","D",2 }, ["maxTorque"]={ "Vector3","D",2 } },
            m = {  },
            e = {  },
        },
        ["BodyMover"] = {
            s = "Instance", svc = false, dep = true,
            p = {  },
            m = {  },
            e = {  },
        },
        ["BodyVelocity"] = {
            s = "BodyMover", svc = false, dep = true,
            p = { ["MaxForce"]={ "Vector3","D",0 }, ["P"]={ "float","P",0 }, ["Velocity"]={ "Vector3","D",0 }, ["maxForce"]={ "Vector3","D",2 }, ["velocity"]={ "Vector3","D",2 } },
            m = { ["GetLastForce"]={ "Vector3","D",0,nil }, ["lastForce"]={ "Vector3","D",0,nil } },
            e = {  },
        },
        ["BoolValue"] = {
            s = "ValueBase", svc = false, dep = false,
            p = { ["Value"]={ "bool","P",0 } },
            m = {  },
            e = { ["Changed"]=0, ["changed"]=2 },
        },
        ["Camera"] = {
            s = "PVInstance", svc = false, dep = false,
            p = { ["CFrame"]={ "CFrame","D",0 }, ["CameraSubject"]={ "Instance","C",0 }, ["CameraType"]={ "CameraType","E",0 }, ["CoordinateFrame"]={ "CFrame","D",2 }, ["DiagonalFieldOfView"]={ "float","P",0 }, ["FieldOfView"]={ "float","P",0 }, ["FieldOfViewMode"]={ "FieldOfViewMode","E",0 }, ["Focus"]={ "CFrame","D",0 }, ["HeadLocked"]={ "bool","P",0 }, ["HeadScale"]={ "float","P",0 }, ["MaxAxisFieldOfView"]={ "float","P",0 }, ["NearPlaneZ"]={ "float","P",1 }, ["OrthographicMode"]={ "OrthographicMode","E",0 }, ["OrthographicSize"]={ "float","P",0 }, ["ProjectionType"]={ "ProjectionType","E",0 }, ["VRTiltAndRollEnabled"]={ "bool","P",0 }, ["ViewStretch"]={ "float","P",0 }, ["ViewportSize"]={ "Vector2","D",1 }, ["focus"]={ "CFrame","D",2 } },
            m = { ["GetLargestCutoffDistance"]={ "float","P",2,nil }, ["GetPanSpeed"]={ "float","P",2,nil }, ["GetPartsObscuringTarget"]={ "Instances","D",0,nil }, ["GetRenderCFrame"]={ "CFrame","D",0,nil }, ["GetRoll"]={ "float","P",0,nil }, ["GetTiltSpeed"]={ "float","P",2,nil }, ["Interpolate"]={ "null","P",2,nil }, ["PanUnits"]={ "null","P",2,nil }, ["ScreenPointToRay"]={ "Ray","D",0,nil }, ["SetCameraPanMode"]={ "null","P",2,nil }, ["SetRoll"]={ "null","P",0,nil }, ["TiltUnits"]={ "bool","P",2,nil }, ["ViewportPointToRay"]={ "Ray","D",0,nil }, ["WorldToScreenPoint"]={ "Tuple","P",0,nil }, ["WorldToViewportPoint"]={ "Tuple","P",0,nil }, ["ZoomToExtents"]={ "null","P",0,nil } },
            e = { ["InterpolationFinished"]=0 },
        },
        ["ClickDetector"] = {
            s = "Instance", svc = false, dep = false,
            p = { ["CursorIcon"]={ "ContentId","D",0 }, ["CursorIconContent"]={ "Content","D",0 }, ["MaxActivationDistance"]={ "float","P",0 } },
            m = {  },
            e = { ["MouseClick"]=0, ["MouseHoverEnter"]=0, ["MouseHoverLeave"]=0, ["RightMouseClick"]=0, ["mouseClick"]=2 },
        },
        ["CollectionService"] = {
            s = "Instance", svc = true, dep = false,
            p = {  },
            m = { ["AddTag"]={ "null","P",0,nil }, ["CreateCollection"]={ "CollectionHandle","D",0,nil }, ["GetAllTags"]={ "Array","P",0,nil }, ["GetCollection"]={ "Instances","D",2,nil }, ["GetCollections"]={ "Array","P",0,nil }, ["GetInstanceAddedSignal"]={ "RBXScriptSignal","D",0,nil }, ["GetInstanceRemovedSignal"]={ "RBXScriptSignal","D",0,nil }, ["GetTagged"]={ "Instances","D",0,nil }, ["GetTags"]={ "Array","P",0,nil }, ["HasTag"]={ "bool","P",0,nil }, ["RemoveTag"]={ "null","P",0,nil } },
            e = { ["ItemAdded"]=2, ["ItemRemoved"]=2, ["TagAdded"]=0, ["TagRemoved"]=0 },
        },
        ["Color3Value"] = {
            s = "ValueBase", svc = false, dep = false,
            p = { ["Value"]={ "Color3","D",0 } },
            m = {  },
            e = { ["Changed"]=0, ["changed"]=2 },
        },
        ["Constraint"] = {
            s = "Instance", svc = false, dep = false,
            p = { ["Active"]={ "bool","P",1 }, ["Attachment0"]={ "Attachment","C",0 }, ["Attachment1"]={ "Attachment","C",0 }, ["Color"]={ "BrickColor","D",0 }, ["Enabled"]={ "bool","P",0 }, ["Visible"]={ "bool","P",0 } },
            m = { ["GetDebugAppliedForce"]={ "Vector3","D",2,nil }, ["GetDebugAppliedTorque"]={ "Vector3","D",2,nil } },
            e = {  },
        },
        ["ContextActionService"] = {
            s = "Instance", svc = true, dep = false,
            p = {  },
            m = { ["BindAction"]={ "null","P",0,nil }, ["BindActionAtPriority"]={ "null","P",0,nil }, ["BindActionToInputTypes"]={ "null","P",2,nil }, ["BindActivate"]={ "null","P",0,nil }, ["GetAllBoundActionInfo"]={ "Dictionary","P",0,nil }, ["GetBoundActionInfo"]={ "Dictionary","P",0,nil }, ["GetButton"]={ "Instance","C",0,nil }, ["GetCurrentLocalToolIcon"]={ "string","P",0,nil }, ["SetDescription"]={ "null","P",0,nil }, ["SetImage"]={ "null","P",0,nil }, ["SetPosition"]={ "null","P",0,nil }, ["SetTitle"]={ "null","P",0,nil }, ["UnbindAction"]={ "null","P",0,nil }, ["UnbindActivate"]={ "null","P",0,nil }, ["UnbindAllActions"]={ "null","P",0,nil } },
            e = { ["LocalToolEquipped"]=0, ["LocalToolUnequipped"]=0 },
        },
        ["DataModel"] = {
            s = "ServiceProvider", svc = false, dep = false,
            p = { ["CreatorId"]={ "int64","P",1 }, ["CreatorType"]={ "CreatorType","E",1 }, ["GameId"]={ "int64","P",1 }, ["GearGenreSetting"]={ "GearGenreSetting","E",3 }, ["Genre"]={ "Genre","E",1 }, ["JobId"]={ "string","P",1 }, ["MatchmakingType"]={ "MatchmakingType","E",1 }, ["PlaceId"]={ "int64","P",1 }, ["PlaceVersion"]={ "int","P",1 }, ["PrivateServerId"]={ "string","P",1 }, ["PrivateServerOwnerId"]={ "int64","P",1 }, ["RunService"]={ "RunService","C",1 }, ["ServerRegion"]={ "string","P",1 }, ["VIPServerId"]={ "string","P",3 }, ["VIPServerOwnerId"]={ "int64","P",3 }, ["Workspace"]={ "Workspace","C",1 }, ["lighting"]={ "Instance","C",3 }, ["workspace"]={ "Workspace","C",3 } },
            m = { ["BindToClose"]={ "null","P",0,nil }, ["GetMessage"]={ "string","P",2,nil }, ["GetRemoteBuildMode"]={ "bool","P",2,nil }, ["IsGearTypeAllowed"]={ "bool","P",2,nil }, ["IsLoaded"]={ "bool","P",0,nil }, ["SavePlace"]={ "bool","P",2,nil } },
            e = { ["AllowedGearTypeChanged"]=2, ["ClientMemoryPressureChanged"]=0, ["GraphicsQualityChangeRequest"]=0, ["ItemChanged"]=2, ["Loaded"]=0, ["ServerLifecycleChanged"]=0, ["ServerLowMemoryWarning"]=0, ["ServerRestartScheduled"]=0 },
        },
        ["DataStoreService"] = {
            s = "Instance", svc = true, dep = false,
            p = {  },
            m = { ["GetDataStore"]={ "DataStore","C",0,nil }, ["GetGlobalDataStore"]={ "DataStore","C",0,nil }, ["GetOrderedDataStore"]={ "OrderedDataStore","C",0,nil }, ["GetRequestBudgetForRequestType"]={ "int","P",0,nil }, ["ListDataStoresAsync"]={ "DataStoreListingPages","C",0,nil }, ["SetRateLimitForRequestType"]={ "null","P",0,nil } },
            e = {  },
        },
        ["Folder"] = {
            s = "Instance", svc = false, dep = false,
            p = { ["ExplorerIconContent"]={ "Content","D",0 }, ["IconTint"]={ "Color3","D",0 } },
            m = {  },
            e = {  },
        },
        ["FormFactorPart"] = {
            s = "BasePart", svc = false, dep = false,
            p = { ["FormFactor"]={ "FormFactor","E",2 }, ["formFactor"]={ "FormFactor","E",2 } },
            m = {  },
            e = {  },
        },
        ["Frame"] = {
            s = "GuiObject", svc = false, dep = false,
            p = { ["Style"]={ "FrameStyle","E",0 } },
            m = {  },
            e = {  },
        },
        ["GuiBase"] = {
            s = "Instance", svc = false, dep = false,
            p = {  },
            m = {  },
            e = {  },
        },
        ["GuiBase2d"] = {
            s = "GuiBase", svc = false, dep = false,
            p = { ["AbsolutePosition"]={ "Vector2","D",1 }, ["AbsoluteRotation"]={ "float","P",1 }, ["AbsoluteSize"]={ "Vector2","D",1 }, ["AutoLocalize"]={ "bool","P",0 }, ["Localize"]={ "bool","P",2 }, ["RootLocalizationTable"]={ "LocalizationTable","C",0 }, ["SelectionBehaviorDown"]={ "SelectionBehavior","E",0 }, ["SelectionBehaviorLeft"]={ "SelectionBehavior","E",0 }, ["SelectionBehaviorRight"]={ "SelectionBehavior","E",0 }, ["SelectionBehaviorUp"]={ "SelectionBehavior","E",0 }, ["SelectionGroup"]={ "bool","P",0 } },
            m = {  },
            e = { ["SelectionChanged"]=0 },
        },
        ["GuiButton"] = {
            s = "GuiObject", svc = false, dep = false,
            p = { ["AutoButtonColor"]={ "bool","P",0 }, ["HoverHapticEffect"]={ "HapticEffect","C",0 }, ["Modal"]={ "bool","P",0 }, ["PressHapticEffect"]={ "HapticEffect","C",0 }, ["Selected"]={ "bool","P",0 }, ["Style"]={ "ButtonStyle","E",0 } },
            m = {  },
            e = { ["Activated"]=0, ["MouseButton1Click"]=0, ["MouseButton1Down"]=0, ["MouseButton1Up"]=0, ["MouseButton2Click"]=0, ["MouseButton2Down"]=0, ["MouseButton2Up"]=0, ["SecondaryActivated"]=0 },
        },
        ["GuiLabel"] = {
            s = "GuiObject", svc = false, dep = false,
            p = {  },
            m = {  },
            e = {  },
        },
        ["GuiObject"] = {
            s = "GuiBase2d", svc = false, dep = false,
            p = { ["Active"]={ "bool","P",0 }, ["AnchorPoint"]={ "Vector2","D",0 }, ["AutomaticSize"]={ "AutomaticSize","E",0 }, ["BackgroundColor"]={ "BrickColor","D",2 }, ["BackgroundColor3"]={ "Color3","D",0 }, ["BackgroundTransparency"]={ "float","P",0 }, ["BorderColor"]={ "BrickColor","D",2 }, ["BorderColor3"]={ "Color3","D",0 }, ["BorderMode"]={ "BorderMode","E",0 }, ["BorderSizePixel"]={ "int","P",0 }, ["ClipsDescendants"]={ "bool","P",0 }, ["Draggable"]={ "bool","P",2 }, ["GuiState"]={ "GuiState","E",1 }, ["InputSink"]={ "InputSink","E",0 }, ["Interactable"]={ "bool","P",0 }, ["LayoutOrder"]={ "int","P",0 }, ["NextSelectionDown"]={ "GuiObject","C",0 }, ["NextSelectionLeft"]={ "GuiObject","C",0 }, ["NextSelectionRight"]={ "GuiObject","C",0 }, ["NextSelectionUp"]={ "GuiObject","C",0 }, ["Position"]={ "UDim2","D",0 }, ["Rotation"]={ "float","P",0 }, ["Selectable"]={ "bool","P",0 }, ["SelectionImageObject"]={ "GuiObject","C",0 }, ["SelectionOrder"]={ "int","P",0 }, ["Size"]={ "UDim2","D",0 }, ["SizeConstraint"]={ "SizeConstraint","E",0 }, ["Transparency"]={ "float","P",2 }, ["Visible"]={ "bool","P",0 }, ["ZIndex"]={ "int","P",0 } },
            m = { ["TweenPosition"]={ "bool","P",2,nil }, ["TweenSize"]={ "bool","P",2,nil }, ["TweenSizeAndPosition"]={ "bool","P",2,nil } },
            e = { ["DragBegin"]=2, ["DragStopped"]=2, ["InputBegan"]=0, ["InputChanged"]=0, ["InputEnded"]=0, ["MouseEnter"]=0, ["MouseLeave"]=0, ["MouseMoved"]=0, ["MouseWheelBackward"]=0, ["MouseWheelForward"]=0, ["SelectionGained"]=0, ["SelectionLost"]=0, ["TouchLongPress"]=0, ["TouchPan"]=0, ["TouchPinch"]=0, ["TouchRotate"]=0, ["TouchSwipe"]=0, ["TouchTap"]=0 },
        },
        ["GuiService"] = {
            s = "Instance", svc = true, dep = false,
            p = { ["AutoSelectGuiEnabled"]={ "bool","P",0 }, ["GuiNavigationEnabled"]={ "bool","P",0 }, ["IsModalDialog"]={ "bool","P",3 }, ["IsWindows"]={ "bool","P",3 }, ["MenuIsOpen"]={ "bool","P",1 }, ["PreferredTextSize"]={ "PreferredTextSize","E",1 }, ["SelectedObject"]={ "GuiObject","C",0 }, ["TopbarInset"]={ "Rect","D",1 }, ["TouchControlsEnabled"]={ "bool","P",0 }, ["ViewportDisplaySize"]={ "DisplaySize","E",1 } },
            m = { ["AddSelectionParent"]={ "null","P",2,nil }, ["AddSelectionTuple"]={ "null","P",2,nil }, ["CloseInspectMenu"]={ "null","P",0,nil }, ["DismissNotification"]={ "bool","P",0,nil }, ["GetEmotesMenuOpen"]={ "bool","P",0,nil }, ["GetGameplayPausedNotificationEnabled"]={ "bool","P",0,nil }, ["GetGuiInset"]={ "Tuple","P",0,nil }, ["GetInsetArea"]={ "Rect","D",0,nil }, ["GetInspectMenuEnabled"]={ "bool","P",0,nil }, ["InspectPlayerFromHumanoidDescription"]={ "null","P",0,nil }, ["InspectPlayerFromUserId"]={ "null","P",0,nil }, ["IsTenFootInterface"]={ "bool","P",0,nil }, ["RemoveSelectionGroup"]={ "null","P",2,nil }, ["Select"]={ "null","P",0,nil }, ["SendNotification"]={ "string","P",0,nil }, ["SetEmotesMenuOpen"]={ "null","P",0,nil }, ["SetGameplayPausedNotificationEnabled"]={ "null","P",0,nil }, ["SetInspectMenuEnabled"]={ "null","P",0,nil } },
            e = { ["MenuClosed"]=0, ["MenuOpened"]=0 },
        },
        ["Highlight"] = {
            s = "Instance", svc = false, dep = false,
            p = { ["Adornee"]={ "Instance","C",0 }, ["DepthMode"]={ "HighlightDepthMode","E",0 }, ["Enabled"]={ "bool","P",0 }, ["FillColor"]={ "Color3","D",0 }, ["FillTransparency"]={ "float","P",0 }, ["OutlineColor"]={ "Color3","D",0 }, ["OutlineTransparency"]={ "float","P",0 } },
            m = {  },
            e = {  },
        },
        ["HttpService"] = {
            s = "Instance", svc = true, dep = false,
            p = { ["HttpEnabled"]={ "bool","P",1 } },
            m = { ["CreateWebStreamClient"]={ "WebStreamClient","C",0,nil }, ["GenerateGUID"]={ "string","P",0,nil }, ["GetAsync"]={ "string","P",0,"network_call" }, ["GetSecret"]={ "Secret","D",0,nil }, ["JSONDecode"]={ "Variant","P",0,nil }, ["JSONEncode"]={ "string","P",0,nil }, ["PostAsync"]={ "string","P",0,"network_call" }, ["RequestAccessTokenScopesAsync"]={ "Secret","D",0,nil }, ["RequestAsync"]={ "Dictionary","P",0,"network_call" }, ["UrlEncode"]={ "string","P",0,nil } },
            e = {  },
        },
        ["Humanoid"] = {
            s = "Instance", svc = false, dep = false,
            p = { ["AutoJumpEnabled"]={ "bool","P",0 }, ["AutoRotate"]={ "bool","P",0 }, ["AutomaticScalingEnabled"]={ "bool","P",0 }, ["BreakJointsOnDeath"]={ "bool","P",0 }, ["CameraOffset"]={ "Vector3","D",0 }, ["CollisionType"]={ "HumanoidCollisionType","E",3 }, ["DisplayDistanceType"]={ "HumanoidDisplayDistanceType","E",0 }, ["DisplayName"]={ "string","P",0 }, ["EvaluateStateMachine"]={ "bool","P",0 }, ["FloorMaterial"]={ "Material","E",1 }, ["Health"]={ "float","P",0 }, ["HealthDisplayDistance"]={ "float","P",0 }, ["HealthDisplayType"]={ "HumanoidHealthDisplayType","E",0 }, ["HipHeight"]={ "float","P",0 }, ["Jump"]={ "bool","P",0 }, ["JumpHeight"]={ "float","P",0 }, ["JumpPower"]={ "float","P",0 }, ["LeftLeg"]={ "BasePart","C",2 }, ["MaxHealth"]={ "float","P",0 }, ["MaxSlopeAngle"]={ "float","P",0 }, ["MoveDirection"]={ "Vector3","D",1 }, ["NameDisplayDistance"]={ "float","P",0 }, ["NameOcclusion"]={ "NameOcclusion","E",0 }, ["PlatformStand"]={ "bool","P",0 }, ["RequiresNeck"]={ "bool","P",0 }, ["RigType"]={ "HumanoidRigType","E",0 }, ["RightLeg"]={ "BasePart","C",2 }, ["RootPart"]={ "BasePart","C",1 }, ["SeatPart"]={ "BasePart","C",1 }, ["Sit"]={ "bool","P",0 }, ["TargetPoint"]={ "Vector3","D",0 }, ["Torso"]={ "BasePart","C",2 }, ["UseJumpPower"]={ "bool","P",0 }, ["WalkSpeed"]={ "float","P",0 }, ["WalkToPart"]={ "BasePart","C",0 }, ["WalkToPoint"]={ "Vector3","D",0 }, ["maxHealth"]={ "float","P",2 } },
            m = { ["AddAccessory"]={ "null","P",0,nil }, ["AddCustomStatus"]={ "bool","P",2,nil }, ["AddStatus"]={ "bool","P",2,nil }, ["ApplyAvatarRulesAsync"]={ "null","P",0,nil }, ["ApplyDescription"]={ "null","P",2,nil }, ["ApplyDescriptionAsync"]={ "null","P",0,nil }, ["ApplyDescriptionReset"]={ "null","P",2,nil }, ["ApplyDescriptionResetAsync"]={ "null","P",0,nil }, ["BuildRigFromAttachments"]={ "null","P",0,nil }, ["ChangeState"]={ "null","P",0,"action" }, ["EquipTool"]={ "null","P",0,"action" }, ["GetAccessories"]={ "Array","P",0,nil }, ["GetAppliedDescription"]={ "HumanoidDescription","C",0,nil }, ["GetBodyPartR15"]={ "BodyPartR15","E",0,nil }, ["GetCanCollideOnDeath"]={ "bool","P",0,nil }, ["GetLimb"]={ "Limb","E",0,nil }, ["GetMoveVelocity"]={ "Vector3","D",0,nil }, ["GetPlayingAnimationTracks"]={ "Array","P",2,nil }, ["GetRelativeVelocityAtFloor"]={ "Vector3","D",0,nil }, ["GetState"]={ "HumanoidStateType","E",0,nil }, ["GetStateEnabled"]={ "bool","P",0,nil }, ["GetStatuses"]={ "Array","P",2,nil }, ["HasCustomStatus"]={ "bool","P",2,nil }, ["HasStatus"]={ "bool","P",2,nil }, ["LoadAnimation"]={ "AnimationTrack","C",2,"action" }, ["Move"]={ "null","P",0,nil }, ["MoveTo"]={ "null","P",0,"action" }, ["PlayEmote"]={ "bool","P",2,nil }, ["PlayEmoteAsync"]={ "bool","P",0,nil }, ["RemoveAccessories"]={ "null","P",0,nil }, ["RemoveCustomStatus"]={ "bool","P",2,nil }, ["RemoveStatus"]={ "bool","P",2,nil }, ["ReplaceBodyPartR15"]={ "bool","P",0,nil }, ["SetStateEnabled"]={ "null","P",0,nil }, ["TakeDamage"]={ "null","P",0,"action" }, ["UnequipTools"]={ "null","P",0,"action" }, ["loadAnimation"]={ "AnimationTrack","C",2,nil }, ["takeDamage"]={ "null","P",2,nil } },
            e = { ["AnimationPlayed"]=2, ["ApplyDescriptionFinished"]=0, ["Climbing"]=0, ["CustomStatusAdded"]=2, ["CustomStatusRemoved"]=2, ["Died"]=0, ["FallingDown"]=0, ["FreeFalling"]=0, ["GettingUp"]=0, ["HealthChanged"]=0, ["Jumping"]=0, ["MoveToFinished"]=0, ["PlatformStanding"]=0, ["Ragdoll"]=0, ["Running"]=0, ["Seated"]=0, ["StateChanged"]=0, ["StateEnabledChanged"]=0, ["StatusAdded"]=2, ["StatusRemoved"]=2, ["Strafing"]=0, ["Swimming"]=0, ["Touched"]=0 },
        },
        ["ImageButton"] = {
            s = "GuiButton", svc = false, dep = false,
            p = { ["HoverImage"]={ "ContentId","D",0 }, ["HoverImageContent"]={ "Content","D",0 }, ["Image"]={ "ContentId","D",0 }, ["ImageColor3"]={ "Color3","D",0 }, ["ImageContent"]={ "Content","D",0 }, ["ImageRectOffset"]={ "Vector2","D",0 }, ["ImageRectSize"]={ "Vector2","D",0 }, ["ImageTransparency"]={ "float","P",0 }, ["IsLoaded"]={ "bool","P",1 }, ["PressedImage"]={ "ContentId","D",0 }, ["PressedImageContent"]={ "Content","D",0 }, ["ResampleMode"]={ "ResamplerMode","E",0 }, ["ScaleType"]={ "ScaleType","E",0 }, ["SliceCenter"]={ "Rect","D",0 }, ["SliceScale"]={ "float","P",0 }, ["TileSize"]={ "UDim2","D",0 } },
            m = {  },
            e = {  },
        },
        ["ImageLabel"] = {
            s = "GuiLabel", svc = false, dep = false,
            p = { ["Image"]={ "ContentId","D",0 }, ["ImageColor3"]={ "Color3","D",0 }, ["ImageContent"]={ "Content","D",0 }, ["ImageRectOffset"]={ "Vector2","D",0 }, ["ImageRectSize"]={ "Vector2","D",0 }, ["ImageTransparency"]={ "float","P",0 }, ["IsLoaded"]={ "bool","P",1 }, ["ResampleMode"]={ "ResamplerMode","E",0 }, ["ScaleType"]={ "ScaleType","E",0 }, ["SliceCenter"]={ "Rect","D",0 }, ["SliceScale"]={ "float","P",0 }, ["TileSize"]={ "UDim2","D",0 } },
            m = {  },
            e = {  },
        },
        ["Instance"] = {
            s = "Object", svc = false, dep = false,
            p = { ["Archivable"]={ "bool","P",0 }, ["Capabilities"]={ "SecurityCapabilities","D",0 }, ["IsInSandbox"]={ "bool","P",1 }, ["Name"]={ "string","P",0 }, ["Parent"]={ "Instance","C",0 }, ["PredictionMode"]={ "PredictionMode","E",1 }, ["Sandboxed"]={ "bool","P",0 }, ["archivable"]={ "bool","P",2 } },
            m = { ["AddTag"]={ "null","P",0,nil }, ["ClearAllChildren"]={ "null","P",0,"instance_destroy" }, ["Clone"]={ "Instance","C",0,"instance_create" }, ["Destroy"]={ "null","P",0,"instance_destroy" }, ["FindFirstAncestor"]={ "Instance","C",0,nil }, ["FindFirstAncestorOfClass"]={ "Instance","C",0,nil }, ["FindFirstAncestorWhichIsA"]={ "Instance","C",0,nil }, ["FindFirstChild"]={ "Instance","C",0,nil }, ["FindFirstChildOfClass"]={ "Instance","C",0,nil }, ["FindFirstChildWhichIsA"]={ "Instance","C",0,nil }, ["FindFirstDescendant"]={ "Instance","C",0,nil }, ["GetActor"]={ "Actor","C",0,nil }, ["GetAttribute"]={ "Variant","P",0,nil }, ["GetAttributeChangedSignal"]={ "RBXScriptSignal","D",0,nil }, ["GetAttributes"]={ "Dictionary","P",0,nil }, ["GetChildren"]={ "Instances","D",0,nil }, ["GetDescendants"]={ "Instances","D",0,nil }, ["GetFullName"]={ "string","P",0,nil }, ["GetStyled"]={ "Variant","P",0,nil }, ["GetStyledPropertyChangedSignal"]={ "RBXScriptSignal","D",0,nil }, ["GetTags"]={ "Array","P",0,nil }, ["HasTag"]={ "bool","P",0,nil }, ["IsAncestorOf"]={ "bool","P",0,nil }, ["IsDescendantOf"]={ "bool","P",0,nil }, ["IsPropertyModified"]={ "bool","P",0,nil }, ["QueryDescendants"]={ "Instances","D",0,nil }, ["Remove"]={ "null","P",2,"instance_destroy" }, ["RemoveTag"]={ "null","P",0,nil }, ["ResetPropertyToDefault"]={ "null","P",0,nil }, ["SetAttribute"]={ "null","P",0,nil }, ["WaitForChild"]={ "Instance","C",0,nil }, ["children"]={ "Instances","D",2,nil }, ["clone"]={ "Instance","C",2,nil }, ["destroy"]={ "null","P",2,nil }, ["findFirstChild"]={ "Instance","C",2,nil }, ["getChildren"]={ "Instances","D",2,nil }, ["isDescendantOf"]={ "bool","P",2,nil }, ["remove"]={ "null","P",2,nil } },
            e = { ["AncestryChanged"]=0, ["AttributeChanged"]=0, ["ChildAdded"]=0, ["ChildRemoved"]=0, ["DescendantAdded"]=0, ["DescendantRemoving"]=0, ["Destroying"]=0, ["StyledPropertiesChanged"]=0, ["childAdded"]=2 },
        },
        ["IntValue"] = {
            s = "ValueBase", svc = false, dep = false,
            p = { ["Value"]={ "int64","P",0 } },
            m = {  },
            e = { ["Changed"]=0, ["changed"]=2 },
        },
        ["LayerCollector"] = {
            s = "GuiBase2d", svc = false, dep = false,
            p = { ["Enabled"]={ "bool","P",0 }, ["InputSinkEnabled"]={ "RolloutState","E",0 }, ["ResetOnSpawn"]={ "bool","P",0 }, ["ZIndexBehavior"]={ "ZIndexBehavior","E",0 } },
            m = { ["GetGuiObjectsAtPosition"]={ "Instances","D",0,nil }, ["GetLayoutNodeTree"]={ "Dictionary","P",2,nil } },
            e = {  },
        },
        ["Lighting"] = {
            s = "Instance", svc = true, dep = false,
            p = { ["Ambient"]={ "Color3","D",0 }, ["AmbientOcclusionIntensity"]={ "float","P",0 }, ["Brightness"]={ "float","P",0 }, ["ClockTime"]={ "float","P",0 }, ["ColorShift_Bottom"]={ "Color3","D",0 }, ["ColorShift_Top"]={ "Color3","D",0 }, ["EnvironmentDiffuseScale"]={ "float","P",0 }, ["EnvironmentSpecularScale"]={ "float","P",0 }, ["ExposureCompensation"]={ "float","P",0 }, ["ExtendLightRangeTo120"]={ "RolloutState","E",0 }, ["FogColor"]={ "Color3","D",0 }, ["FogEnd"]={ "float","P",0 }, ["FogStart"]={ "float","P",0 }, ["GeographicLatitude"]={ "float","P",0 }, ["GlobalShadows"]={ "bool","P",0 }, ["LightAttenuationMode"]={ "LightAttenuationMode","E",0 }, ["LightingStyle"]={ "LightingStyle","E",0 }, ["OutdoorAmbient"]={ "Color3","D",0 }, ["Outlines"]={ "bool","P",2 }, ["PrioritizeLightingQuality"]={ "bool","P",0 }, ["ShadowColor"]={ "Color3","D",2 }, ["ShadowSoftness"]={ "float","P",0 }, ["TimeOfDay"]={ "string","P",0 } },
            m = { ["GetMinutesAfterMidnight"]={ "double","P",0,nil }, ["GetMoonDirection"]={ "Vector3","D",0,nil }, ["GetMoonPhase"]={ "float","P",0,nil }, ["GetSunDirection"]={ "Vector3","D",0,nil }, ["SetMinutesAfterMidnight"]={ "null","P",0,nil }, ["getMinutesAfterMidnight"]={ "double","P",2,nil }, ["setMinutesAfterMidnight"]={ "null","P",2,nil } },
            e = { ["LightingChanged"]=0 },
        },
        ["LinearVelocity"] = {
            s = "Constraint", svc = false, dep = false,
            p = { ["ForceLimitMode"]={ "ForceLimitMode","E",0 }, ["ForceLimitsEnabled"]={ "bool","P",0 }, ["LineDirection"]={ "Vector3","D",0 }, ["LineVelocity"]={ "float","P",0 }, ["MaxAxesForce"]={ "Vector3","D",0 }, ["MaxForce"]={ "float","P",0 }, ["MaxPlanarAxesForce"]={ "Vector2","D",0 }, ["PlaneVelocity"]={ "Vector2","D",0 }, ["PrimaryTangentAxis"]={ "Vector3","D",0 }, ["ReactionForceEnabled"]={ "bool","P",0 }, ["RelativeTo"]={ "ActuatorRelativeTo","E",0 }, ["SecondaryTangentAxis"]={ "Vector3","D",0 }, ["VectorVelocity"]={ "Vector3","D",0 }, ["VelocityConstraintMode"]={ "VelocityConstraintMode","E",0 } },
            m = {  },
            e = {  },
        },
        ["MarketplaceService"] = {
            s = "Instance", svc = true, dep = false,
            p = {  },
            m = { ["BindReceiptHandler"]={ "RBXScriptConnection","D",0,nil }, ["CanUsersTransferRobuxAsync"]={ "RobuxTransferEligibility","E",0,nil }, ["GetDeveloperProductsAsync"]={ "Instance","C",0,nil }, ["GetPassOwnershipAsync"]={ "Dictionary","P",0,nil }, ["GetProductInfo"]={ "Dictionary","P",2,nil }, ["GetProductInfoAsync"]={ "Dictionary","P",0,nil }, ["GetRobloxSubscriptionDetailsAsync"]={ "Dictionary","P",0,nil }, ["GetSubscriptionProductInfoAsync"]={ "Dictionary","P",0,nil }, ["GetUserSubscriptionDetailsAsync"]={ "Dictionary","P",0,nil }, ["GetUserSubscriptionPaymentHistoryAsync"]={ "Array","P",0,nil }, ["GetUserSubscriptionStatusAsync"]={ "Dictionary","P",0,nil }, ["GetUsersPriceLevelsAsync"]={ "Array","P",0,nil }, ["OpenShop"]={ "null","P",0,nil }, ["PlayerOwnsAsset"]={ "bool","P",2,nil }, ["PlayerOwnsAssetAsync"]={ "bool","P",0,nil }, ["PlayerOwnsBundle"]={ "bool","P",2,nil }, ["PlayerOwnsBundleAsync"]={ "bool","P",0,nil }, ["PromptBulkPurchase"]={ "null","P",0,nil }, ["PromptBundlePurchase"]={ "null","P",0,nil }, ["PromptCancelSubscription"]={ "null","P",0,nil }, ["PromptGamePassPurchase"]={ "null","P",0,nil }, ["PromptPremiumPurchase"]={ "null","P",2,nil }, ["PromptProductPurchase"]={ "null","P",0,nil }, ["PromptPurchase"]={ "null","P",0,nil }, ["PromptRobloxSubscriptionPurchase"]={ "null","P",0,nil }, ["PromptRobuxTransferAsync"]={ "string","P",0,nil }, ["PromptSubscriptionPurchase"]={ "null","P",0,nil }, ["PromptVIPServerPurchase"]={ "null","P",0,nil }, ["RankProductsAsync"]={ "Array","P",0,nil }, ["RecommendTopProductsAsync"]={ "Array","P",0,nil }, ["UserOwnsGamePassAsync"]={ "bool","P",0,nil } },
            e = { ["PromptBulkPurchaseFinished"]=0, ["PromptBundlePurchaseFinished"]=0, ["PromptGamePassPurchaseFinished"]=0, ["PromptPremiumPurchaseFinished"]=0, ["PromptProductPurchaseFinished"]=0, ["PromptPurchaseFinished"]=0, ["PromptRobloxSubscriptionPurchaseFinished"]=0, ["PromptSubscriptionPurchaseFinished"]=0 },
        },
        ["MeshPart"] = {
            s = "TriangleMeshPart", svc = false, dep = false,
            p = { ["DoubleSided"]={ "bool","P",0 }, ["HasJointOffset"]={ "bool","P",3 }, ["JointOffset"]={ "Vector3","D",3 }, ["MeshContent"]={ "Content","D",1 }, ["MeshId"]={ "ContentId","D",1 }, ["RenderFidelity"]={ "RenderFidelity","E",0 }, ["TextureContent"]={ "Content","D",0 }, ["TextureID"]={ "ContentId","D",0 } },
            m = { ["ApplyMesh"]={ "null","P",0,nil }, ["GetSurfaceSlotsAsync"]={ "Array","P",0,nil } },
            e = {  },
        },
        ["Model"] = {
            s = "PVInstance", svc = false, dep = false,
            p = { ["ExplorerIconContent"]={ "Content","D",0 }, ["LevelOfDetail"]={ "ModelLevelOfDetail","E",0 }, ["ModelStreamingMode"]={ "ModelStreamingMode","E",0 }, ["PrimaryPart"]={ "BasePart","C",0 }, ["Scale"]={ "float","P",0 }, ["WorldPivot"]={ "CFrame","D",0 } },
            m = { ["AddPersistentPlayer"]={ "null","P",0,nil }, ["BreakJoints"]={ "null","P",2,nil }, ["GetBoundingBox"]={ "CFrame","D",0,nil }, ["GetExtentsSize"]={ "Vector3","D",0,nil }, ["GetModelCFrame"]={ "CFrame","D",2,nil }, ["GetModelSize"]={ "Vector3","D",2,nil }, ["GetPersistentPlayers"]={ "Instances","D",0,nil }, ["GetPrimaryPartCFrame"]={ "CFrame","D",2,nil }, ["GetScale"]={ "float","P",0,nil }, ["MakeJoints"]={ "null","P",2,nil }, ["MoveTo"]={ "null","P",0,"action" }, ["RemovePersistentPlayer"]={ "null","P",0,nil }, ["ResetOrientationToIdentity"]={ "null","P",2,nil }, ["ScaleTo"]={ "null","P",0,nil }, ["SetIdentityOrientation"]={ "null","P",2,nil }, ["SetPrimaryPartCFrame"]={ "null","P",2,nil }, ["TranslateBy"]={ "null","P",0,nil }, ["breakJoints"]={ "null","P",2,nil }, ["makeJoints"]={ "null","P",2,nil }, ["move"]={ "null","P",2,nil }, ["moveTo"]={ "null","P",2,nil } },
            e = {  },
        },
        ["NumberValue"] = {
            s = "ValueBase", svc = false, dep = false,
            p = { ["Value"]={ "double","P",0 } },
            m = {  },
            e = { ["Changed"]=0, ["changed"]=2 },
        },
        ["Object"] = {
            s = nil, svc = false, dep = false,
            p = { ["ClassName"]={ "string","P",1 }, ["className"]={ "string","P",3 } },
            m = { ["GetPropertyChangedSignal"]={ "RBXScriptSignal","D",0,nil }, ["IsA"]={ "bool","P",0,nil }, ["isA"]={ "bool","P",2,nil } },
            e = { ["Changed"]=0 },
        },
        ["ObjectValue"] = {
            s = "ValueBase", svc = false, dep = false,
            p = { ["Value"]={ "Instance","C",0 } },
            m = {  },
            e = { ["Changed"]=0, ["changed"]=2 },
        },
        ["PVInstance"] = {
            s = "Instance", svc = false, dep = false,
            p = { ["Origin"]={ "CFrame","D",0 }, ["Pivot Offset"]={ "CFrame","D",0 } },
            m = { ["GetPivot"]={ "CFrame","D",0,nil }, ["PivotTo"]={ "null","P",0,"action" } },
            e = {  },
        },
        ["Part"] = {
            s = "FormFactorPart", svc = false, dep = false,
            p = { ["Shape"]={ "PartType","E",0 } },
            m = {  },
            e = {  },
        },
        ["ParticleEmitter"] = {
            s = "Instance", svc = false, dep = false,
            p = { ["Acceleration"]={ "Vector3","D",0 }, ["AlphaErosion"]={ "NumberSequence","D",0 }, ["BaseWarpStrength"]={ "NumberSequence","D",0 }, ["Brightness"]={ "float","P",0 }, ["Color"]={ "ColorSequence","D",0 }, ["DetailContent"]={ "Content","D",0 }, ["DetailEnabled"]={ "bool","P",0 }, ["DetailRotSpeed"]={ "NumberRange","D",0 }, ["DetailRotation"]={ "NumberRange","D",0 }, ["DetailScrollSpeedX"]={ "NumberSequence","D",0 }, ["DetailScrollSpeedY"]={ "NumberSequence","D",0 }, ["DetailSize"]={ "NumberSequence","D",0 }, ["DetailSquash"]={ "NumberSequence","D",0 }, ["DetailWarpStrength"]={ "NumberSequence","D",0 }, ["Drag"]={ "float","P",0 }, ["EmissionDirection"]={ "NormalId","E",0 }, ["Enabled"]={ "bool","P",0 }, ["FlipbookBlendFrames"]={ "bool","P",0 }, ["FlipbookFramerate"]={ "NumberRange","D",0 }, ["FlipbookIncompatible"]={ "string","P",0 }, ["FlipbookLayout"]={ "ParticleFlipbookLayout","E",0 }, ["FlipbookMode"]={ "ParticleFlipbookMode","E",0 }, ["FlipbookSizeX"]={ "int","P",0 }, ["FlipbookSizeY"]={ "int","P",0 }, ["FlipbookStartRandom"]={ "bool","P",0 }, ["Lifetime"]={ "NumberRange","D",0 }, ["LightEmission"]={ "float","P",0 }, ["LightInfluence"]={ "float","P",0 }, ["LockedToPart"]={ "bool","P",0 }, ["Orientation"]={ "ParticleOrientation","E",0 }, ["Rate"]={ "float","P",0 }, ["RotSpeed"]={ "NumberRange","D",0 }, ["Rotation"]={ "NumberRange","D",0 }, ["Shape"]={ "ParticleEmitterShape","E",0 }, ["ShapeInOut"]={ "ParticleEmitterShapeInOut","E",0 }, ["ShapePartial"]={ "float","P",0 }, ["ShapeStyle"]={ "ParticleEmitterShapeStyle","E",0 }, ["Size"]={ "NumberSequence","D",0 }, ["Speed"]={ "NumberRange","D",0 }, ["SpreadAngle"]={ "Vector2","D",0 }, ["Squash"]={ "NumberSequence","D",0 }, ["Texture"]={ "ContentId","D",0 }, ["TextureContent"]={ "Content","D",0 }, ["TimeScale"]={ "float","P",0 }, ["Transparency"]={ "NumberSequence","D",0 }, ["VelocityInheritance"]={ "float","P",0 }, ["VelocitySpread"]={ "float","P",2 }, ["WarpContent"]={ "Content","D",0 }, ["WarpEnabled"]={ "bool","P",0 }, ["WarpRotSpeed"]={ "NumberRange","D",0 }, ["WarpRotation"]={ "NumberRange","D",0 }, ["WarpScrollSpeedX"]={ "NumberSequence","D",0 }, ["WarpScrollSpeedY"]={ "NumberSequence","D",0 }, ["WarpSize"]={ "NumberSequence","D",0 }, ["WarpSquash"]={ "NumberSequence","D",0 }, ["WindAffectsDrag"]={ "bool","P",0 }, ["ZOffset"]={ "float","P",0 } },
            m = { ["Clear"]={ "null","P",0,nil }, ["Emit"]={ "null","P",0,nil } },
            e = {  },
        },
        ["PhysicsService"] = {
            s = "Instance", svc = true, dep = false,
            p = {  },
            m = { ["CollisionGroupContainsPart"]={ "bool","P",2,nil }, ["CollisionGroupSetCollidable"]={ "null","P",0,nil }, ["CollisionGroupsAreCollidable"]={ "bool","P",0,nil }, ["CreateCollisionGroup"]={ "int","P",2,nil }, ["GetCollisionGroupId"]={ "int","P",2,nil }, ["GetCollisionGroupName"]={ "string","P",2,nil }, ["GetCollisionGroups"]={ "Array","P",2,nil }, ["GetMaxCollisionGroups"]={ "int","P",0,nil }, ["GetRegisteredCollisionGroups"]={ "Array","P",0,nil }, ["IsCollisionGroupRegistered"]={ "bool","P",0,nil }, ["RegisterCollisionGroup"]={ "null","P",0,nil }, ["RemoveCollisionGroup"]={ "null","P",2,nil }, ["RenameCollisionGroup"]={ "null","P",0,nil }, ["SetPartCollisionGroup"]={ "null","P",2,nil }, ["UnregisterCollisionGroup"]={ "null","P",0,nil } },
            e = {  },
        },
        ["Player"] = {
            s = "Instance", svc = false, dep = false,
            p = { ["AccountAge"]={ "int","P",1 }, ["AgeChecked"]={ "AgeCheckStatus","E",1 }, ["AutoJumpEnabled"]={ "bool","P",0 }, ["CameraMaxZoomDistance"]={ "float","P",0 }, ["CameraMinZoomDistance"]={ "float","P",0 }, ["CameraMode"]={ "CameraMode","E",0 }, ["CanLoadCharacterAppearance"]={ "bool","P",0 }, ["Character"]={ "Model","C",0 }, ["CharacterAppearance"]={ "string","P",2 }, ["CharacterAppearanceId"]={ "int64","P",0 }, ["DataComplexity"]={ "int","P",3 }, ["DataReady"]={ "bool","P",3 }, ["DevCameraOcclusionMode"]={ "DevCameraOcclusionMode","E",0 }, ["DevComputerCameraMode"]={ "DevComputerCameraMovementMode","E",0 }, ["DevComputerMovementMode"]={ "DevComputerMovementMode","E",0 }, ["DevEnableMouseLock"]={ "bool","P",0 }, ["DevTouchCameraMode"]={ "DevTouchCameraMovementMode","E",0 }, ["DevTouchMovementMode"]={ "DevTouchMovementMode","E",0 }, ["DeviceTrustLevel"]={ "PlayerDeviceTrustLevel","E",1 }, ["DisplayName"]={ "string","P",0 }, ["FollowUserId"]={ "int64","P",1 }, ["FrustumStreaming"]={ "FrustumStreamingMode","E",0 }, ["HasRobloxSubscription"]={ "bool","P",1 }, ["HasVerifiedBadge"]={ "bool","P",0 }, ["HealthDisplayDistance"]={ "float","P",0 }, ["MembershipType"]={ "MembershipType","E",1 }, ["NameDisplayDistance"]={ "float","P",0 }, ["Neutral"]={ "bool","P",0 }, ["Presence"]={ "PlayerPresence","E",1 }, ["ReplicationFocus"]={ "Instance","C",0 }, ["RespawnLocation"]={ "SpawnLocation","C",0 }, ["Team"]={ "Team","C",0 }, ["TeamColor"]={ "BrickColor","D",0 }, ["User"]={ "User","D",1 }, ["UserId"]={ "int64","P",0 }, ["userId"]={ "int64","P",2 } },
            m = { ["AddReplicationFocus"]={ "null","P",0,nil }, ["ClearCachedAvatarAppearance"]={ "null","P",0,nil }, ["ClearCharacterAppearance"]={ "null","P",0,nil }, ["DistanceFromCharacter"]={ "float","P",0,nil }, ["GetCameraState"]={ "Dictionary","P",0,nil }, ["GetFriendsInServerAsync"]={ "Array","P",0,nil }, ["GetFriendsInUniverseAsync"]={ "Array","P",0,nil }, ["GetFriendsOnline"]={ "Array","P",2,nil }, ["GetFriendsOnlineAsync"]={ "Array","P",0,nil }, ["GetFriendsWhoPlayedAsync"]={ "Array","P",0,nil }, ["GetJoinData"]={ "Dictionary","P",0,nil }, ["GetMouse"]={ "Mouse","C",0,nil }, ["GetNetworkPing"]={ "float","P",0,nil }, ["GetRankInGroup"]={ "int","P",2,nil }, ["GetRankInGroupAsync"]={ "int","P",2,nil }, ["GetRoleInGroup"]={ "string","P",2,nil }, ["GetRoleInGroupAsync"]={ "string","P",2,nil }, ["HasAppearanceLoaded"]={ "bool","P",0,nil }, ["IsBestFriendsWith"]={ "bool","P",2,nil }, ["IsFriendsWith"]={ "bool","P",2,nil }, ["IsFriendsWithAsync"]={ "bool","P",0,nil }, ["IsInGroup"]={ "bool","P",2,nil }, ["IsInGroupAsync"]={ "bool","P",0,nil }, ["IsVerified"]={ "bool","P",0,nil }, ["Kick"]={ "null","P",0,nil }, ["LoadBoolean"]={ "bool","P",2,nil }, ["LoadCharacter"]={ "null","P",2,nil }, ["LoadCharacterAppearance"]={ "null","P",2,nil }, ["LoadCharacterAsync"]={ "null","P",0,nil }, ["LoadCharacterWithAvatarRulesAsync"]={ "null","P",0,nil }, ["LoadCharacterWithHumanoidDescription"]={ "null","P",2,nil }, ["LoadCharacterWithHumanoidDescriptionAsync"]={ "null","P",0,nil }, ["LoadInstance"]={ "Instance","C",2,nil }, ["LoadNumber"]={ "double","P",2,nil }, ["LoadString"]={ "string","P",2,nil }, ["Move"]={ "null","P",0,nil }, ["PromptAgeCheck"]={ "null","P",0,nil }, ["RemoveReplicationFocus"]={ "null","P",0,nil }, ["RequestStreamAroundAsync"]={ "null","P",0,nil }, ["SaveBoolean"]={ "null","P",2,nil }, ["SaveInstance"]={ "null","P",2,nil }, ["SaveNumber"]={ "null","P",2,nil }, ["SaveString"]={ "null","P",2,nil }, ["WaitForDataReady"]={ "bool","P",2,nil }, ["isFriendsWith"]={ "bool","P",2,nil }, ["loadBoolean"]={ "bool","P",2,nil }, ["loadInstance"]={ "Instance","C",2,nil }, ["loadNumber"]={ "double","P",2,nil }, ["loadString"]={ "string","P",2,nil }, ["saveBoolean"]={ "null","P",2,nil }, ["saveInstance"]={ "null","P",2,nil }, ["saveNumber"]={ "null","P",2,nil }, ["saveString"]={ "null","P",2,nil }, ["waitForDataReady"]={ "bool","P",2,nil } },
            e = { ["CharacterAdded"]=0, ["CharacterAppearanceLoaded"]=0, ["CharacterRemoving"]=0, ["Chatted"]=0, ["EmotesLoaded"]=0, ["Idled"]=0, ["OnTeleport"]=0 },
        },
        ["Players"] = {
            s = "Instance", svc = true, dep = false,
            p = { ["BanningEnabled"]={ "bool","P",0 }, ["BubbleChat"]={ "bool","P",1 }, ["CharacterAutoLoads"]={ "bool","P",0 }, ["ClassicChat"]={ "bool","P",1 }, ["LocalPlayer"]={ "Player","C",1 }, ["MaxPlayers"]={ "int","P",1 }, ["NumPlayers"]={ "int","P",3 }, ["PreferredPlayers"]={ "int","P",1 }, ["RespawnTime"]={ "float","P",0 }, ["UseStrafingAnimations"]={ "bool","P",0 }, ["localPlayer"]={ "Player","C",3 }, ["numPlayers"]={ "int","P",3 } },
            m = { ["BanAsync"]={ "null","P",0,nil }, ["CreateHumanoidModelFromDescription"]={ "Model","C",2,nil }, ["CreateHumanoidModelFromDescriptionAsync"]={ "Model","C",0,nil }, ["CreateHumanoidModelFromUserId"]={ "Model","C",2,nil }, ["CreateHumanoidModelFromUserIdAsync"]={ "Model","C",0,nil }, ["GetBanHistoryAsync"]={ "BanHistoryPages","C",0,nil }, ["GetCharacterAppearanceAsync"]={ "Model","C",2,nil }, ["GetCharacterAppearanceInfoAsync"]={ "Dictionary","P",0,nil }, ["GetFriendsAsync"]={ "FriendPages","C",0,nil }, ["GetHumanoidDescriptionFromOutfitId"]={ "HumanoidDescription","C",2,nil }, ["GetHumanoidDescriptionFromOutfitIdAsync"]={ "HumanoidDescription","C",0,nil }, ["GetHumanoidDescriptionFromUserId"]={ "HumanoidDescription","C",2,nil }, ["GetHumanoidDescriptionFromUserIdAsync"]={ "HumanoidDescription","C",0,nil }, ["GetNameFromUserIdAsync"]={ "string","P",0,nil }, ["GetPlayerByUserId"]={ "Player","C",0,nil }, ["GetPlayerFromCharacter"]={ "Player","C",0,nil }, ["GetPlayers"]={ "Instances","D",0,nil }, ["GetProfileConfigurationFromUserIdAsync"]={ "Dictionary","P",0,nil }, ["GetUserIdFromNameAsync"]={ "int64","P",0,nil }, ["GetUserThumbnailAsync"]={ "Tuple","P",0,nil }, ["UnbanAsync"]={ "null","P",0,nil }, ["getPlayers"]={ "Instances","D",2,nil }, ["playerFromCharacter"]={ "Player","C",2,nil }, ["players"]={ "Instances","D",2,nil } },
            e = { ["PlayerAdded"]=0, ["PlayerMembershipChanged"]=0, ["PlayerRemoving"]=0, ["UserSubscriptionStatusChanged"]=0 },
        },
        ["ProximityPrompt"] = {
            s = "Instance", svc = false, dep = false,
            p = { ["ActionText"]={ "string","P",0 }, ["AutoLocalize"]={ "bool","P",0 }, ["ClickablePrompt"]={ "bool","P",0 }, ["CollisionGroup"]={ "string","P",0 }, ["Enabled"]={ "bool","P",0 }, ["Exclusivity"]={ "ProximityPromptExclusivity","E",0 }, ["GamepadKeyCode"]={ "KeyCode","E",0 }, ["HoldDuration"]={ "float","P",0 }, ["KeyboardKeyCode"]={ "KeyCode","E",0 }, ["MaxActivationDistance"]={ "float","P",0 }, ["MaxIndicatorDistance"]={ "float","P",0 }, ["ObjectText"]={ "string","P",0 }, ["RequiresLineOfSight"]={ "bool","P",0 }, ["RootLocalizationTable"]={ "LocalizationTable","C",0 }, ["Style"]={ "ProximityPromptStyle","E",0 }, ["UIOffset"]={ "Vector2","D",0 } },
            m = { ["InputHoldBegin"]={ "null","P",0,nil }, ["InputHoldEnd"]={ "null","P",0,nil } },
            e = { ["IndicatorHidden"]=0, ["IndicatorShown"]=0, ["PromptButtonHoldBegan"]=0, ["PromptButtonHoldEnded"]=0, ["PromptHidden"]=0, ["PromptShown"]=0, ["TriggerEnded"]=0, ["Triggered"]=0 },
        },
        ["ProximityPromptService"] = {
            s = "Instance", svc = true, dep = false,
            p = { ["Enabled"]={ "bool","P",0 }, ["MaxIndicatorsVisible"]={ "int","P",0 }, ["MaxPromptsVisible"]={ "int","P",0 } },
            m = {  },
            e = { ["IndicatorHidden"]=0, ["IndicatorShown"]=0, ["PromptButtonHoldBegan"]=0, ["PromptButtonHoldEnded"]=0, ["PromptHidden"]=0, ["PromptShown"]=0, ["PromptTriggerEnded"]=0, ["PromptTriggered"]=0 },
        },
        ["RemoteEvent"] = {
            s = "BaseRemoteEvent", svc = false, dep = false,
            p = {  },
            m = { ["FireAllClients"]={ "null","P",0,"network_call" }, ["FireClient"]={ "null","P",0,"network_call" }, ["FireServer"]={ "null","P",0,"network_call" } },
            e = { ["OnClientEvent"]=0, ["OnServerEvent"]=0 },
        },
        ["RemoteFunction"] = {
            s = "Instance", svc = false, dep = false,
            p = {  },
            m = { ["InvokeClient"]={ "Tuple","P",0,nil }, ["InvokeServer"]={ "Tuple","P",0,"network_call" } },
            e = {  },
        },
        ["ReplicatedStorage"] = {
            s = "Instance", svc = true, dep = false,
            p = {  },
            m = {  },
            e = {  },
        },
        ["RunService"] = {
            s = "Instance", svc = true, dep = false,
            p = { ["FrameNumber"]={ "int64","P",1 }, ["RunState"]={ "RunState","E",1 } },
            m = { ["BindToAnimation"]={ "RBXScriptConnection","D",0,nil }, ["BindToAnimationParallel"]={ "RBXScriptConnection","D",0,nil }, ["BindToRenderStep"]={ "null","P",0,nil }, ["BindToSimulation"]={ "RBXScriptConnection","D",0,nil }, ["BindToSimulationParallel"]={ "RBXScriptConnection","D",0,nil }, ["GetPredictionStatus"]={ "PredictionStatus","E",0,nil }, ["IsClient"]={ "bool","P",0,nil }, ["IsEdit"]={ "bool","P",0,nil }, ["IsResimulating"]={ "bool","P",0,nil }, ["IsRunMode"]={ "bool","P",0,nil }, ["IsRunning"]={ "bool","P",0,nil }, ["IsServer"]={ "bool","P",0,nil }, ["IsStudio"]={ "bool","P",0,nil }, ["SetPredictionMode"]={ "null","P",0,nil }, ["UnbindFromRenderStep"]={ "null","P",0,nil } },
            e = { ["Heartbeat"]=0, ["Misprediction"]=0, ["PostSimulation"]=0, ["PreAnimation"]=0, ["PreRender"]=0, ["PreSimulation"]=0, ["RenderStepped"]=0, ["Rollback"]=0, ["Stepped"]=0 },
        },
        ["ScreenGui"] = {
            s = "LayerCollector", svc = false, dep = false,
            p = { ["ClipToDeviceSafeArea"]={ "bool","P",0 }, ["DisplayOrder"]={ "int","P",0 }, ["IgnoreGuiInset"]={ "bool","P",0 }, ["SafeAreaCompatibility"]={ "SafeAreaCompatibility","E",0 }, ["ScreenInsets"]={ "ScreenInsets","E",0 } },
            m = {  },
            e = {  },
        },
        ["ScrollingFrame"] = {
            s = "GuiObject", svc = false, dep = false,
            p = { ["AbsoluteCanvasSize"]={ "Vector2","D",1 }, ["AbsoluteWindowSize"]={ "Vector2","D",1 }, ["AutomaticCanvasSize"]={ "AutomaticSize","E",0 }, ["BottomImage"]={ "ContentId","D",0 }, ["BottomImageContent"]={ "Content","D",0 }, ["CanvasPosition"]={ "Vector2","D",0 }, ["CanvasSize"]={ "UDim2","D",0 }, ["ElasticBehavior"]={ "ElasticBehavior","E",0 }, ["HorizontalScrollBarInset"]={ "ScrollBarInset","E",0 }, ["MidImage"]={ "ContentId","D",0 }, ["MidImageContent"]={ "Content","D",0 }, ["ScrollBarImageColor3"]={ "Color3","D",0 }, ["ScrollBarImageTransparency"]={ "float","P",0 }, ["ScrollBarThickness"]={ "int","P",0 }, ["ScrollingDirection"]={ "ScrollingDirection","E",0 }, ["ScrollingEnabled"]={ "bool","P",0 }, ["TopImage"]={ "ContentId","D",0 }, ["TopImageContent"]={ "Content","D",0 }, ["VerticalScrollBarInset"]={ "ScrollBarInset","E",0 }, ["VerticalScrollBarPosition"]={ "VerticalScrollBarPosition","E",0 } },
            m = { ["GetScrollVelocity"]={ "Vector2","D",0,nil }, ["ResetScrollVelocity"]={ "null","P",0,nil } },
            e = {  },
        },
        ["ServerScriptService"] = {
            s = "Instance", svc = true, dep = false,
            p = { ["LoadStringEnabled"]={ "bool","P",0 } },
            m = {  },
            e = {  },
        },
        ["ServerStorage"] = {
            s = "Instance", svc = true, dep = false,
            p = {  },
            m = {  },
            e = {  },
        },
        ["ServiceProvider"] = {
            s = "Instance", svc = false, dep = false,
            p = {  },
            m = { ["FindService"]={ "Instance","C",0,nil }, ["GetService"]={ "Instance","C",0,nil }, ["getService"]={ "Instance","C",2,nil }, ["service"]={ "Instance","C",2,nil } },
            e = { ["Close"]=0, ["ServiceAdded"]=0, ["ServiceRemoving"]=0 },
        },
        ["Sound"] = {
            s = "Instance", svc = false, dep = false,
            p = { ["AcousticSimulationEnabled"]={ "bool","P",0 }, ["AudioContent"]={ "Content","D",0 }, ["EmitterSize"]={ "float","P",2 }, ["IsLoaded"]={ "bool","P",1 }, ["LoopRegion"]={ "NumberRange","D",0 }, ["Looped"]={ "bool","P",0 }, ["MaxDistance"]={ "float","P",2 }, ["MinDistance"]={ "float","P",2 }, ["Pitch"]={ "float","P",2 }, ["PlayOnRemove"]={ "bool","P",0 }, ["PlaybackLoudness"]={ "double","P",1 }, ["PlaybackRegion"]={ "NumberRange","D",0 }, ["PlaybackRegionsEnabled"]={ "bool","P",0 }, ["PlaybackSpeed"]={ "float","P",0 }, ["Playing"]={ "bool","P",0 }, ["RollOffMaxDistance"]={ "float","P",0 }, ["RollOffMinDistance"]={ "float","P",0 }, ["RollOffMode"]={ "RollOffMode","E",0 }, ["SoundGroup"]={ "SoundGroup","C",0 }, ["SoundId"]={ "ContentId","D",0 }, ["TimeLength"]={ "double","P",1 }, ["TimePosition"]={ "double","P",0 }, ["Volume"]={ "float","P",0 }, ["isPlaying"]={ "bool","P",3 } },
            m = { ["Pause"]={ "null","P",0,"action" }, ["Play"]={ "null","P",0,"action" }, ["Resume"]={ "null","P",0,"action" }, ["Stop"]={ "null","P",0,"action" }, ["pause"]={ "null","P",2,nil }, ["play"]={ "null","P",2,nil }, ["stop"]={ "null","P",2,nil } },
            e = { ["DidLoop"]=0, ["Ended"]=0, ["Loaded"]=0, ["Paused"]=0, ["Played"]=0, ["Resumed"]=0, ["Stopped"]=0 },
        },
        ["SoundService"] = {
            s = "Instance", svc = true, dep = false,
            p = { ["AcousticSimulationEnabled"]={ "bool","P",0 }, ["AmbientReverb"]={ "ReverbType","E",0 }, ["CharacterSoundsUseNewApi"]={ "RolloutState","E",1 }, ["DefaultListenerLocation"]={ "ListenerLocation","E",0 }, ["DiffractionEnabled"]={ "bool","P",0 }, ["DistanceFactor"]={ "float","P",0 }, ["DopplerScale"]={ "float","P",0 }, ["ListenerCFrame"]={ "CFrame","D",0 }, ["ListenerObject"]={ "Instance","C",0 }, ["ListenerType"]={ "ListenerType","E",0 }, ["OcclusionEnabled"]={ "bool","P",0 }, ["RespectFilteringEnabled"]={ "bool","P",0 }, ["ReverbEnabled"]={ "bool","P",0 }, ["RolloffScale"]={ "float","P",0 }, ["VolumetricAudio"]={ "VolumetricAudio","E",0 } },
            m = { ["GetInputDevice"]={ "Tuple","P",0,nil }, ["GetListener"]={ "Tuple","P",0,nil }, ["GetMixerTime"]={ "double","P",0,nil }, ["PlayLocalSound"]={ "null","P",0,nil }, ["SetInputDevice"]={ "null","P",0,nil }, ["SetListener"]={ "null","P",0,nil } },
            e = {  },
        },
        ["StarterGui"] = {
            s = "BasePlayerGui", svc = true, dep = false,
            p = { ["ClipsDescendantsSupportsRotation"]={ "RolloutState","E",0 }, ["InteractionMode"]={ "UIInteractionMode","E",0 }, ["ResetPlayerGuiOnSpawn"]={ "bool","P",2 }, ["RtlTextSupport"]={ "RtlTextSupport","E",0 }, ["ScreenOrientation"]={ "ScreenOrientation","E",0 }, ["ShowDevelopmentGui"]={ "bool","P",0 }, ["VirtualCursorMode"]={ "VirtualCursorMode","E",0 } },
            m = { ["GetCore"]={ "Variant","P",0,nil }, ["GetCoreGuiEnabled"]={ "bool","P",0,nil }, ["SetCore"]={ "null","P",0,"ui_mutation" }, ["SetCoreGuiEnabled"]={ "null","P",0,"ui_mutation" } },
            e = {  },
        },
        ["StarterPack"] = {
            s = "Instance", svc = true, dep = false,
            p = {  },
            m = {  },
            e = {  },
        },
        ["StarterPlayer"] = {
            s = "Instance", svc = true, dep = false,
            p = { ["AutoJumpEnabled"]={ "bool","P",0 }, ["CameraMaxZoomDistance"]={ "float","P",0 }, ["CameraMinZoomDistance"]={ "float","P",0 }, ["CameraMode"]={ "CameraMode","E",0 }, ["CharacterBreakJointsOnDeath"]={ "bool","P",0 }, ["CharacterJumpHeight"]={ "float","P",0 }, ["CharacterJumpPower"]={ "float","P",0 }, ["CharacterMaxSlopeAngle"]={ "float","P",0 }, ["CharacterUseJumpPower"]={ "bool","P",0 }, ["CharacterWalkSpeed"]={ "float","P",0 }, ["ClassicDeath"]={ "bool","P",0 }, ["CreateDefaultPlayerModule"]={ "bool","P",0 }, ["DevCameraOcclusionMode"]={ "DevCameraOcclusionMode","E",0 }, ["DevComputerCameraMovementMode"]={ "DevComputerCameraMovementMode","E",0 }, ["DevComputerMovementMode"]={ "DevComputerMovementMode","E",0 }, ["DevTouchCameraMovementMode"]={ "DevTouchCameraMovementMode","E",0 }, ["DevTouchMovementMode"]={ "DevTouchMovementMode","E",0 }, ["EnableDynamicHeads"]={ "LoadDynamicHeads","E",0 }, ["EnableMouseLockOption"]={ "bool","P",0 }, ["HealthDisplayDistance"]={ "float","P",0 }, ["LoadCharacterAppearance"]={ "bool","P",0 }, ["LoadCharacterLayeredClothing "]={ "LoadCharacterLayeredClothing","E",0 }, ["LuaCharacterController"]={ "CharacterControlMode","E",0 }, ["NameDisplayDistance"]={ "float","P",0 }, ["PlaceAvatarRules"]={ "Instance","C",0 }, ["UserEmotesEnabled"]={ "bool","P",0 } },
            m = { ["GetLoadCharacterLayeredClothing"]={ "LoadCharacterLayeredClothing","E",0,nil }, ["SetLoadCharacterLayeredClothing"]={ "null","P",0,nil } },
            e = {  },
        },
        ["Stats"] = {
            s = "Instance", svc = true, dep = false,
            p = { ["ContactsCount"]={ "int","P",1 }, ["DataReceiveKbps"]={ "float","P",1 }, ["DataSendKbps"]={ "float","P",1 }, ["FrameTime"]={ "float","P",1 }, ["HeartbeatTime"]={ "float","P",1 }, ["HeartbeatTimeMs"]={ "float","P",3 }, ["InstanceCount"]={ "int","P",1 }, ["MemoryTrackingEnabled"]={ "bool","P",1 }, ["MovingPrimitivesCount"]={ "int","P",1 }, ["PhysicsReceiveKbps"]={ "float","P",1 }, ["PhysicsSendKbps"]={ "float","P",1 }, ["PhysicsStepTime"]={ "float","P",1 }, ["PhysicsStepTimeMs"]={ "float","P",3 }, ["PrimitivesCount"]={ "int","P",1 }, ["RenderCPUFrameTime"]={ "float","P",1 }, ["RenderGPUFrameTime"]={ "float","P",1 }, ["SceneDrawcallCount"]={ "int","P",1 }, ["SceneTriangleCount"]={ "int","P",1 }, ["ShadowsDrawcallCount"]={ "int","P",1 }, ["ShadowsTriangleCount"]={ "int","P",1 }, ["UI2DDrawcallCount"]={ "int","P",1 }, ["UI2DTriangleCount"]={ "int","P",1 }, ["UI3DDrawcallCount"]={ "int","P",1 }, ["UI3DTriangleCount"]={ "int","P",1 } },
            m = { ["GetHarmonyQualityLevel"]={ "int","P",0,nil }, ["GetMemoryCategoryNames"]={ "Array","P",0,nil }, ["GetMemoryUsageMbAllCategories"]={ "Array","P",0,nil }, ["GetMemoryUsageMbAllCategoriesFiltered"]={ "Array","P",0,nil }, ["GetMemoryUsageMbFiltered"]={ "float","P",0,nil }, ["GetMemoryUsageMbForTag"]={ "float","P",0,nil }, ["GetTotalMemoryUsageMb"]={ "float","P",0,nil }, ["ResetHarmonyMemoryTarget"]={ "null","P",0,nil }, ["SetHarmonyMemoryTarget"]={ "null","P",0,nil } },
            e = {  },
        },
        ["StringValue"] = {
            s = "ValueBase", svc = false, dep = false,
            p = { ["Value"]={ "string","P",0 } },
            m = {  },
            e = { ["Changed"]=0, ["changed"]=2 },
        },
        ["Team"] = {
            s = "Instance", svc = false, dep = false,
            p = { ["AutoAssignable"]={ "bool","P",0 }, ["AutoColorCharacters"]={ "bool","P",2 }, ["Score"]={ "int","P",2 }, ["TeamColor"]={ "BrickColor","D",0 } },
            m = { ["GetPlayers"]={ "Instances","D",0,nil } },
            e = { ["PlayerAdded"]=0, ["PlayerRemoved"]=0 },
        },
        ["Teams"] = {
            s = "Instance", svc = true, dep = false,
            p = {  },
            m = { ["GetTeams"]={ "Instances","D",0,nil }, ["RebalanceTeams"]={ "null","P",2,nil } },
            e = {  },
        },
        ["TeleportService"] = {
            s = "Instance", svc = true, dep = false,
            p = { ["CustomizedTeleportUI"]={ "bool","P",2 } },
            m = { ["GetArrivingTeleportGui"]={ "Instance","C",0,nil }, ["GetLocalPlayerTeleportData"]={ "Variant","P",0,nil }, ["GetPlayerPlaceInstanceAsync"]={ "Tuple","P",0,nil }, ["GetTeleportSetting"]={ "Variant","P",0,nil }, ["PromptExperienceDetailsAsync"]={ "PromptExperienceDetailsResult","E",0,nil }, ["ReserveServer"]={ "Tuple","P",2,nil }, ["ReserveServerAsync"]={ "Tuple","P",2,nil }, ["SetTeleportGui"]={ "null","P",0,nil }, ["SetTeleportSetting"]={ "null","P",0,nil }, ["Teleport"]={ "null","P",0,"external_call" }, ["TeleportAsync"]={ "Instance","C",0,"external_call" }, ["TeleportPartyAsync"]={ "string","P",2,nil }, ["TeleportToPlaceInstance"]={ "null","P",2,"external_call" }, ["TeleportToPrivateServer"]={ "null","P",2,nil }, ["TeleportToSpawnByName"]={ "null","P",2,nil } },
            e = { ["LocalPlayerArrivedFromTeleport"]=0, ["TeleportInitFailed"]=0 },
        },
        ["TextBox"] = {
            s = "GuiObject", svc = false, dep = false,
            p = { ["ClearTextOnFocus"]={ "bool","P",0 }, ["ContentText"]={ "string","P",1 }, ["CursorPosition"]={ "int","P",0 }, ["FontFace"]={ "Font","D",0 }, ["FontSize"]={ "FontSize","E",2 }, ["LineHeight"]={ "float","P",0 }, ["MaxVisibleGraphemes"]={ "int","P",0 }, ["MultiLine"]={ "bool","P",0 }, ["OpenTypeFeatures"]={ "string","P",0 }, ["OpenTypeFeaturesError"]={ "string","P",1 }, ["PlaceholderColor3"]={ "Color3","D",0 }, ["PlaceholderText"]={ "string","P",0 }, ["RichText"]={ "bool","P",0 }, ["SelectionStart"]={ "int","P",0 }, ["ShowNativeInput"]={ "bool","P",0 }, ["Text"]={ "string","P",0 }, ["TextBounds"]={ "Vector2","D",1 }, ["TextColor"]={ "BrickColor","D",2 }, ["TextColor3"]={ "Color3","D",0 }, ["TextDirection"]={ "TextDirection","E",0 }, ["TextEditable"]={ "bool","P",0 }, ["TextFits"]={ "bool","P",1 }, ["TextScaled"]={ "bool","P",0 }, ["TextSize"]={ "float","P",0 }, ["TextStrokeColor3"]={ "Color3","D",0 }, ["TextStrokeTransparency"]={ "float","P",0 }, ["TextTransparency"]={ "float","P",0 }, ["TextTruncate"]={ "TextTruncate","E",0 }, ["TextWrap"]={ "bool","P",2 }, ["TextWrapped"]={ "bool","P",0 }, ["TextXAlignment"]={ "TextXAlignment","E",0 }, ["TextYAlignment"]={ "TextYAlignment","E",0 } },
            m = { ["CaptureFocus"]={ "null","P",0,nil }, ["IsFocused"]={ "bool","P",0,nil }, ["ReleaseFocus"]={ "null","P",0,nil } },
            e = { ["FocusLost"]=0, ["Focused"]=0, ["ReturnPressedFromOnScreenKeyboard"]=0 },
        },
        ["TextButton"] = {
            s = "GuiButton", svc = false, dep = false,
            p = { ["ContentText"]={ "string","P",1 }, ["FontFace"]={ "Font","D",0 }, ["FontSize"]={ "FontSize","E",2 }, ["LineHeight"]={ "float","P",0 }, ["MaxVisibleGraphemes"]={ "int","P",0 }, ["OpenTypeFeatures"]={ "string","P",0 }, ["OpenTypeFeaturesError"]={ "string","P",1 }, ["RichText"]={ "bool","P",0 }, ["Text"]={ "string","P",0 }, ["TextBounds"]={ "Vector2","D",1 }, ["TextColor"]={ "BrickColor","D",2 }, ["TextColor3"]={ "Color3","D",0 }, ["TextDirection"]={ "TextDirection","E",0 }, ["TextFits"]={ "bool","P",1 }, ["TextScaled"]={ "bool","P",0 }, ["TextSize"]={ "float","P",0 }, ["TextStrokeColor3"]={ "Color3","D",0 }, ["TextStrokeTransparency"]={ "float","P",0 }, ["TextTransparency"]={ "float","P",0 }, ["TextTruncate"]={ "TextTruncate","E",0 }, ["TextWrap"]={ "bool","P",2 }, ["TextWrapped"]={ "bool","P",0 }, ["TextXAlignment"]={ "TextXAlignment","E",0 }, ["TextYAlignment"]={ "TextYAlignment","E",0 } },
            m = {  },
            e = {  },
        },
        ["TextLabel"] = {
            s = "GuiLabel", svc = false, dep = false,
            p = { ["ContentText"]={ "string","P",1 }, ["FontFace"]={ "Font","D",0 }, ["FontSize"]={ "FontSize","E",2 }, ["LineHeight"]={ "float","P",0 }, ["MaxVisibleGraphemes"]={ "int","P",0 }, ["OpenTypeFeatures"]={ "string","P",0 }, ["OpenTypeFeaturesError"]={ "string","P",1 }, ["RichText"]={ "bool","P",0 }, ["Text"]={ "string","P",0 }, ["TextBounds"]={ "Vector2","D",1 }, ["TextColor"]={ "BrickColor","D",2 }, ["TextColor3"]={ "Color3","D",0 }, ["TextDirection"]={ "TextDirection","E",0 }, ["TextFits"]={ "bool","P",1 }, ["TextScaled"]={ "bool","P",0 }, ["TextSize"]={ "float","P",0 }, ["TextStrokeColor3"]={ "Color3","D",0 }, ["TextStrokeTransparency"]={ "float","P",0 }, ["TextTransparency"]={ "float","P",0 }, ["TextTruncate"]={ "TextTruncate","E",0 }, ["TextWrap"]={ "bool","P",2 }, ["TextWrapped"]={ "bool","P",0 }, ["TextXAlignment"]={ "TextXAlignment","E",0 }, ["TextYAlignment"]={ "TextYAlignment","E",0 } },
            m = {  },
            e = {  },
        },
        ["TextService"] = {
            s = "Instance", svc = true, dep = false,
            p = {  },
            m = { ["FilterAndTranslateStringAsync"]={ "TextFilterTranslatedResult","C",0,nil }, ["FilterStringAsync"]={ "TextFilterResult","C",0,nil }, ["GetFamilyInfoAsync"]={ "Dictionary","P",0,nil }, ["GetTextBoundsAsync"]={ "Vector2","D",0,nil }, ["GetTextSize"]={ "Vector2","D",0,nil }, ["GetTextSizeOffsetAsync"]={ "float","P",0,nil } },
            e = {  },
        },
        ["Tool"] = {
            s = "BackpackItem", svc = false, dep = false,
            p = { ["CanBeDropped"]={ "bool","P",0 }, ["Enabled"]={ "bool","P",0 }, ["Grip"]={ "CFrame","D",0 }, ["ManualActivationOnly"]={ "bool","P",0 }, ["RequiresHandle"]={ "bool","P",0 }, ["ToolTip"]={ "string","P",0 } },
            m = { ["Activate"]={ "null","P",0,nil }, ["Deactivate"]={ "null","P",0,nil } },
            e = { ["Activated"]=0, ["Deactivated"]=0, ["Equipped"]=0, ["Unequipped"]=0 },
        },
        ["TriangleMeshPart"] = {
            s = "BasePart", svc = false, dep = false,
            p = { ["CollisionFidelity"]={ "CollisionFidelity","E",0 }, ["CollisionPrecision"]={ "float","P",1 }, ["FluidFidelity"]={ "FluidFidelity","E",0 }, ["MeshSize"]={ "Vector3","D",1 } },
            m = {  },
            e = {  },
        },
        ["TweenService"] = {
            s = "Instance", svc = true, dep = false,
            p = {  },
            m = { ["Create"]={ "Tween","C",0,"action" }, ["GetValue"]={ "float","P",0,nil }, ["SmoothDamp"]={ "Variant","P",0,nil } },
            e = {  },
        },
        ["UIBase"] = {
            s = "Instance", svc = false, dep = false,
            p = {  },
            m = {  },
            e = {  },
        },
        ["UIComponent"] = {
            s = "UIBase", svc = false, dep = false,
            p = {  },
            m = {  },
            e = {  },
        },
        ["UIGridLayout"] = {
            s = "UIGridStyleLayout", svc = false, dep = false,
            p = { ["AbsoluteCellCount"]={ "Vector2","D",1 }, ["AbsoluteCellSize"]={ "Vector2","D",1 }, ["CellPadding"]={ "UDim2","D",0 }, ["CellSize"]={ "UDim2","D",0 }, ["FillDirectionMaxCells"]={ "int","P",0 }, ["StartCorner"]={ "StartCorner","E",0 } },
            m = {  },
            e = {  },
        },
        ["UIGridStyleLayout"] = {
            s = "UILayout", svc = false, dep = false,
            p = { ["AbsoluteContentSize"]={ "Vector2","D",1 }, ["FillDirection"]={ "FillDirection","E",0 }, ["HorizontalAlignment"]={ "HorizontalAlignment","E",0 }, ["SortOrder"]={ "SortOrder","E",0 }, ["VerticalAlignment"]={ "VerticalAlignment","E",0 } },
            m = { ["ApplyLayout"]={ "null","P",2,nil }, ["SetCustomSortFunction"]={ "null","P",2,nil } },
            e = {  },
        },
        ["UILayout"] = {
            s = "UIComponent", svc = false, dep = false,
            p = {  },
            m = {  },
            e = {  },
        },
        ["UIListLayout"] = {
            s = "UIGridStyleLayout", svc = false, dep = false,
            p = { ["HorizontalFlex"]={ "UIFlexAlignment","E",0 }, ["ItemLineAlignment"]={ "ItemLineAlignment","E",0 }, ["Padding"]={ "UDim","D",0 }, ["VerticalFlex"]={ "UIFlexAlignment","E",0 }, ["Wraps"]={ "bool","P",0 } },
            m = {  },
            e = {  },
        },
        ["UserInputService"] = {
            s = "Instance", svc = true, dep = false,
            p = { ["AccelerometerEnabled"]={ "bool","P",1 }, ["GamepadEnabled"]={ "bool","P",1 }, ["GyroscopeEnabled"]={ "bool","P",1 }, ["KeyboardEnabled"]={ "bool","P",1 }, ["ModalEnabled"]={ "bool","P",2 }, ["MouseBehavior"]={ "MouseBehavior","E",0 }, ["MouseDeltaSensitivity"]={ "float","P",0 }, ["MouseEnabled"]={ "bool","P",1 }, ["MouseIcon"]={ "ContentId","D",0 }, ["MouseIconContent"]={ "Content","D",0 }, ["MouseIconEnabled"]={ "bool","P",0 }, ["OnScreenKeyboardPosition"]={ "Vector2","D",1 }, ["OnScreenKeyboardSize"]={ "Vector2","D",1 }, ["OnScreenKeyboardVisible"]={ "bool","P",1 }, ["PreferredInput"]={ "PreferredInput","E",1 }, ["TouchEnabled"]={ "bool","P",1 }, ["UserHeadCFrame"]={ "CFrame","D",3 }, ["VREnabled"]={ "bool","P",1 } },
            m = { ["CreateVirtualInput"]={ "Object","C",0,nil }, ["GamepadSupports"]={ "bool","P",0,nil }, ["GetConnectedGamepads"]={ "Array","P",0,nil }, ["GetDeviceAcceleration"]={ "InputObject","C",0,nil }, ["GetDeviceGravity"]={ "InputObject","C",0,nil }, ["GetDeviceRotation"]={ "Tuple","P",0,nil }, ["GetFocusedTextBox"]={ "TextBox","C",0,nil }, ["GetGamepadConnected"]={ "bool","P",0,nil }, ["GetGamepadState"]={ "Instances","D",0,nil }, ["GetImageForKeyCode"]={ "ContentId","D",0,nil }, ["GetKeysPressed"]={ "Instances","D",0,nil }, ["GetLastInputType"]={ "UserInputType","E",0,nil }, ["GetMouseButtonsPressed"]={ "Instances","D",0,nil }, ["GetMouseDelta"]={ "Vector2","D",0,nil }, ["GetMouseLocation"]={ "Vector2","D",0,nil }, ["GetNavigationGamepads"]={ "Array","P",0,nil }, ["GetStringForKeyCode"]={ "string","P",0,nil }, ["GetSupportedGamepadKeyCodes"]={ "Array","P",0,nil }, ["GetUserCFrame"]={ "CFrame","D",2,nil }, ["IsGamepadButtonDown"]={ "bool","P",0,nil }, ["IsKeyDown"]={ "bool","P",0,nil }, ["IsMouseButtonPressed"]={ "bool","P",0,nil }, ["IsNavigationGamepad"]={ "bool","P",0,nil }, ["RecenterUserHeadCFrame"]={ "null","P",0,nil }, ["SetNavigationGamepad"]={ "null","P",0,nil } },
            e = { ["DeviceAccelerationChanged"]=0, ["DeviceGravityChanged"]=0, ["DeviceRotationChanged"]=0, ["GamepadConnected"]=0, ["GamepadDisconnected"]=0, ["InputBegan"]=0, ["InputChanged"]=0, ["InputEnded"]=0, ["JumpRequest"]=0, ["LastInputTypeChanged"]=0, ["PointerAction"]=0, ["TextBoxFocusReleased"]=0, ["TextBoxFocused"]=0, ["TouchDrag"]=0, ["TouchEnded"]=0, ["TouchLongPress"]=0, ["TouchMoved"]=0, ["TouchPan"]=0, ["TouchPinch"]=0, ["TouchRotate"]=0, ["TouchStarted"]=0, ["TouchSwipe"]=0, ["TouchTap"]=0, ["TouchTapInWorld"]=0, ["UserCFrameChanged"]=2, ["WindowFocusReleased"]=0, ["WindowFocused"]=0 },
        },
        ["ValueBase"] = {
            s = "Instance", svc = false, dep = false,
            p = {  },
            m = {  },
            e = {  },
        },
        ["VehicleSeat"] = {
            s = "BasePart", svc = false, dep = false,
            p = { ["AreHingesDetected"]={ "int","P",1 }, ["Disabled"]={ "bool","P",0 }, ["HeadsUpDisplay"]={ "bool","P",0 }, ["MaxSpeed"]={ "float","P",0 }, ["Occupant"]={ "Humanoid","C",1 }, ["Steer"]={ "int","P",0 }, ["SteerFloat"]={ "float","P",0 }, ["Throttle"]={ "int","P",0 }, ["ThrottleFloat"]={ "float","P",0 }, ["Torque"]={ "float","P",0 }, ["TurnSpeed"]={ "float","P",0 } },
            m = { ["Sit"]={ "null","P",0,nil } },
            e = {  },
        },
        ["VirtualUser"] = {
            s = "Instance", svc = true, dep = false,
            p = {  },
            m = {  },
            e = {  },
        },
        ["Workspace"] = {
            s = "WorldRoot", svc = true, dep = false,
            p = { ["AirDensity"]={ "float","P",0 }, ["AirTurbulenceIntensity"]={ "float","P",0 }, ["AllowThirdPartySales"]={ "bool","P",0 }, ["AuthorityMode"]={ "AuthorityMode","E",0 }, ["AvatarUnificationMode"]={ "AvatarUnificationMode","E",0 }, ["ClientAnimatorThrottling"]={ "ClientAnimatorThrottlingMode","E",0 }, ["CurrentCamera"]={ "Camera","C",0 }, ["DistributedGameTime"]={ "double","P",0 }, ["EnableSLIMAvatars"]={ "RolloutState","E",0 }, ["ExpandedTerrain"]={ "RolloutState","E",0 }, ["FallHeightEnabled"]={ "bool","P",0 }, ["FallenPartsDestroyHeight"]={ "float","P",0 }, ["FilteringEnabled"]={ "bool","P",3 }, ["FluidForces"]={ "FluidForces","E",0 }, ["GlobalWind"]={ "Vector3","D",0 }, ["Gravity"]={ "float","P",0 }, ["IKControlConstraintSupport"]={ "IKControlConstraintSupport","E",0 }, ["ImprovedPhysicsReplication"]={ "RolloutState","E",0 }, ["InsertPoint"]={ "Vector3","D",0 }, ["InterpolationThrottling"]={ "InterpolationThrottlingMode","E",3 }, ["LayeredClothingCacheOptimizations"]={ "RolloutState","E",0 }, ["LuauTypeCheckMode"]={ "LuauTypeCheckMode","E",0 }, ["MapTVRemoteToGamepadKeycodes"]={ "RolloutState","E",0 }, ["MeshPartHeadsAndAccessories"]={ "MeshPartHeadsAndAccessories","E",0 }, ["MeshStreamingAndImprovedLods"]={ "RolloutState","E",0 }, ["ModelStreamingBehavior"]={ "ModelStreamingBehavior","E",0 }, ["NextGenerationPhysicsSolver"]={ "RolloutState","E",0 }, ["NextGenerationReplication"]={ "RolloutState","E",0 }, ["ParticlesUseDynamicWind"]={ "RolloutState","E",0 }, ["PathfindingUseImprovedSearch"]={ "PathfindingUseImprovedSearch","E",0 }, ["PhysicsSteppingMethod"]={ "PhysicsSteppingMethod","E",0 }, ["PlayerCharacterDestroyBehavior"]={ "PlayerCharacterDestroyBehavior","E",0 }, ["PredictiveStreamingMode"]={ "PredictiveStreamingMode","E",0 }, ["RejectCharacterDeletions"]={ "RejectCharacterDeletions","E",0 }, ["RenderingCacheOptimizations"]={ "RenderingCacheOptimizationMode","E",0 }, ["ReplicationFrequency"]={ "ReplicationMode","E",0 }, ["ReplicationThroughput"]={ "ReplicationMode","E",0 }, ["Retargeting"]={ "AnimatorRetargetingMode","E",0 }, ["SandboxedInstanceMode"]={ "SandboxedInstanceMode","E",0 }, ["SignalBehavior"]={ "SignalBehavior","E",0 }, ["StreamOutBehavior"]={ "StreamOutBehavior","E",0 }, ["StreamingAdaptiveRadius"]={ "bool","P",0 }, ["StreamingEnabled"]={ "bool","P",0 }, ["StreamingIntegrityMode"]={ "StreamingIntegrityMode","E",0 }, ["StreamingMinRadius"]={ "int","P",0 }, ["StreamingTargetRadius"]={ "int","P",0 }, ["Terrain"]={ "Terrain","C",1 }, ["TouchEventsUseCollisionGroups"]={ "RolloutState","E",0 }, ["TouchesUseCollisionGroups"]={ "bool","P",0 }, ["UseFixedSimulation"]={ "RolloutState","E",0 }, ["UseNewLuauTypeSolver"]={ "RolloutState","E",0 }, ["ValidateEnabledProximityPrompt"]={ "RolloutState","E",0 } },
            m = { ["GetNumAwakeParts"]={ "int","P",0,nil }, ["GetPhysicsThrottling"]={ "int","P",0,nil }, ["GetRealPhysicsFPS"]={ "double","P",0,nil }, ["GetServerTimeNow"]={ "double","P",0,nil }, ["JoinToOutsiders"]={ "null","P",0,nil }, ["PGSIsEnabled"]={ "bool","P",0,nil }, ["UnjoinFromOutsiders"]={ "null","P",0,nil } },
            e = { ["PersistentLoaded"]=0 },
        },
        ["WorldRoot"] = {
            s = "Model", svc = false, dep = false,
            p = {  },
            m = { ["ArePartsTouchingOthers"]={ "bool","P",0,nil }, ["Blockcast"]={ "RaycastResult?","D",0,nil }, ["BulkMoveTo"]={ "null","P",0,nil }, ["CollisionGroupSetCollidable"]={ "null","P",0,nil }, ["CollisionGroupsAreCollidable"]={ "bool","P",0,nil }, ["FindPartOnRay"]={ "Tuple","P",2,nil }, ["FindPartOnRayWithIgnoreList"]={ "Tuple","P",2,nil }, ["FindPartOnRayWithWhitelist"]={ "Tuple","P",2,nil }, ["FindPartsInRegion3"]={ "Instances","D",2,nil }, ["FindPartsInRegion3WithIgnoreList"]={ "Instances","D",2,nil }, ["FindPartsInRegion3WithWhiteList"]={ "Instances","D",2,nil }, ["GetMaxCollisionGroups"]={ "int","P",0,nil }, ["GetPartBoundsInBox"]={ "Instances","D",0,nil }, ["GetPartBoundsInRadius"]={ "Instances","D",0,nil }, ["GetPartsInPart"]={ "Instances","D",0,nil }, ["GetRegisteredCollisionGroups"]={ "Array","P",0,nil }, ["IsCollisionGroupRegistered"]={ "bool","P",0,nil }, ["IsRegion3Empty"]={ "bool","P",2,nil }, ["IsRegion3EmptyWithIgnoreList"]={ "bool","P",2,nil }, ["Raycast"]={ "RaycastResult?","D",0,nil }, ["RegisterCollisionGroup"]={ "null","P",0,nil }, ["RenameCollisionGroup"]={ "null","P",0,nil }, ["Shapecast"]={ "RaycastResult?","D",0,nil }, ["Spherecast"]={ "RaycastResult?","D",0,nil }, ["UnregisterCollisionGroup"]={ "null","P",0,nil }, ["findPartOnRay"]={ "Tuple","P",2,nil }, ["findPartsInRegion3"]={ "Instances","D",2,nil } },
            e = {  },
        },
    },
}
]=]
    BUNDLE_MODULES["core/intelligence/roblox/knowledge.lua"] = [=[
local RobloxKnowledge = {}
RobloxKnowledge.__index = RobloxKnowledge

local CATEGORY_NAMES = {
    P = "Primitive",
    C = "Class",
    D = "DataType",
    E = "Enum",
}

local MINIMAL_FALLBACK_DATA = {
    schemaVersion = "2.1.0",
    apiVersion = "offline-minimal",
    semanticPaths = {
        DataModel = { Players = "Players", Workspace = "Workspace", Lighting = "Lighting", RunService = "RunService", UserInputService = "UserInputService" },
        Players = { LocalPlayer = "Player" },
        Player = { Character = "Model" },
        Model = { Humanoid = "Humanoid", HumanoidRootPart = "BasePart" },
        Workspace = { CurrentCamera = "Camera" },
    },
    classes = {
        Instance = { s = nil, svc = false, dep = false, p = { Name = { "string", "P", 0 }, Parent = { "Instance", "C", 0 } }, m = { Destroy = { "void", "P", 0, "instance_destroy" }, FindFirstChild = { "Instance", "C", 0, nil }, FindFirstChildOfClass = { "Instance", "C", 0, nil }, WaitForChild = { "Instance", "C", 0, nil } }, e = { ChildAdded = 0, Destroying = 0 } },
        Model = { s = "Instance", svc = false, dep = false, p = { PrimaryPart = { "BasePart", "C", 0 } }, m = { PivotTo = { "void", "P", 0, "action" } }, e = {} },
        BasePart = { s = "Instance", svc = false, dep = false, p = { CanCollide = { "bool", "P", 0 }, Anchored = { "bool", "P", 0 }, Transparency = { "float", "P", 0 }, Color = { "Color3", "D", 0 }, CFrame = { "CFrame", "D", 0 }, Position = { "Vector3", "D", 0 } }, m = {}, e = { Touched = 0 } },
        Part = { s = "BasePart", svc = false, dep = false, p = {}, m = {}, e = {} },
        Humanoid = { s = "Instance", svc = false, dep = false, p = { WalkSpeed = { "float", "P", 0 }, JumpPower = { "float", "P", 0 }, JumpHeight = { "float", "P", 0 }, Health = { "float", "P", 0 }, MaxHealth = { "float", "P", 0 }, HipHeight = { "float", "P", 0 }, PlatformStand = { "bool", "P", 0 }, Sit = { "bool", "P", 0 } }, m = { ChangeState = { "void", "P", 0, "action" } }, e = { Died = 0, Running = 0 } },
        Player = { s = "Instance", svc = false, dep = false, p = { Character = { "Model", "C", 0 }, DisplayName = { "string", "P", 1 }, UserId = { "int64", "P", 1 } }, m = {}, e = { CharacterAdded = 0 } },
        Camera = { s = "Instance", svc = false, dep = false, p = { FieldOfView = { "float", "P", 0 }, CFrame = { "CFrame", "D", 0 } }, m = {}, e = {} },
        Lighting = { s = "Instance", svc = true, dep = false, p = { Brightness = { "float", "P", 0 }, ClockTime = { "float", "P", 0 }, FogEnd = { "float", "P", 0 }, Ambient = { "Color3", "D", 0 }, GlobalShadows = { "bool", "P", 0 } }, m = {}, e = {} },
        Workspace = { s = "Model", svc = true, dep = false, p = { Gravity = { "float", "P", 0 }, CurrentCamera = { "Camera", "C", 0 } }, m = {}, e = {} },
        Players = { s = "Instance", svc = true, dep = false, p = { LocalPlayer = { "Player", "C", 1 } }, m = { GetPlayers = { "Objects", "P", 0, nil } }, e = { PlayerAdded = 0 } },
        RunService = { s = "Instance", svc = true, dep = false, p = {}, m = {}, e = { Heartbeat = 0, RenderStepped = 0, Stepped = 0 } },
        UserInputService = { s = "Instance", svc = true, dep = false, p = {}, m = { IsKeyDown = { "bool", "P", 0, nil } }, e = { InputBegan = 0, InputEnded = 0 } },
        RemoteEvent = { s = "Instance", svc = false, dep = false, p = {}, m = { FireServer = { "void", "P", 0, "network_call" } }, e = { OnClientEvent = 0 } },
        RemoteFunction = { s = "Instance", svc = false, dep = false, p = {}, m = { InvokeServer = { "Variant", "P", 0, "network_call" } }, e = {} },
    },
}

local function normalizeLuaType(rbxType, cat)
    if cat == "Class" then
        return "Instance"
    elseif cat == "Enum" then
        return "EnumItem"
    end
    local t = tostring(rbxType or "any")
    if t == "float" or t == "double" or t == "int" or t == "int64" then
        return "number"
    elseif t == "bool" then
        return "boolean"
    elseif t == "string" or t == "Content" or t == "ContentId" or t == "ProtectedString" then
        return "string"
    elseif t == "Color3" or t == "BrickColor" then
        return "Color3"
    end
    return t
end

local function hasBit(mask, bit)
    if type(mask) ~= "number" then return false end
    return (math.floor(mask / bit) % 2) == 1
end

function RobloxKnowledge.new(deps)
    deps = type(deps) == "table" and deps or {}
    local data = deps.ApiData or deps.Data
    local usingFallback = false
    if type(data) ~= "table" or type(data.classes) ~= "table" then
        data = MINIMAL_FALLBACK_DATA
        usingFallback = true
    end

    local classCount = 0
    local serviceCount = 0
    for _, cls in pairs(data.classes) do
        classCount = classCount + 1
        if cls.svc then serviceCount = serviceCount + 1 end
    end

    return setmetatable({
        _data = data,
        _usingFallback = usingFallback,
        _classCount = classCount,
        _serviceCount = serviceCount,
        _propCache = {},
        _methodCache = {},
        _eventCache = {},
        _chainCache = {},
    }, RobloxKnowledge)
end

function RobloxKnowledge:GetVersion()
    return {
        schemaVersion = self._data.schemaVersion or "2.1.0",
        apiVersion = self._data.apiVersion or "unknown",
        classCount = self._classCount,
        serviceCount = self._serviceCount,
        offlineFallback = self._usingFallback,
    }
end

function RobloxKnowledge:HasClass(className)
    return type(className) == "string" and self._data.classes[className] ~= nil
end

function RobloxKnowledge:IsService(className)
    local c = type(className) == "string" and self._data.classes[className] or nil
    return c ~= nil and c.svc == true
end

function RobloxKnowledge:GetClass(className)
    if type(className) ~= "string" then return nil end
    local raw = self._data.classes[className]
    if not raw then return nil end
    return {
        name = className,
        superclass = raw.s,
        isService = raw.svc == true,
        deprecated = raw.dep == true,
    }
end

function RobloxKnowledge:GetInheritanceChain(className)
    if type(className) ~= "string" then return {} end
    if self._chainCache[className] then
        return self._chainCache[className]
    end
    local chain = {}
    local seen = {}
    local cur = className
    while cur and self._data.classes[cur] and not seen[cur] do
        seen[cur] = true
        table.insert(chain, cur)
        cur = self._data.classes[cur].s
    end
    self._chainCache[className] = chain
    return chain
end

function RobloxKnowledge:IsA(className, baseClassName)
    if type(className) ~= "string" or type(baseClassName) ~= "string" then
        return false
    end
    if className == baseClassName then
        return self:HasClass(className)
    end
    local chain = self:GetInheritanceChain(className)
    for _, c in ipairs(chain) do
        if c == baseClassName then
            return true
        end
    end
    return false
end

function RobloxKnowledge:GetProperty(className, propName)
    if type(className) ~= "string" or type(propName) ~= "string" then
        return nil
    end
    local ckey = className .. "." .. propName
    local cached = self._propCache[ckey]
    if cached ~= nil then
        return cached ~= false and cached or nil
    end

    local chain = self:GetInheritanceChain(className)
    for _, owner in ipairs(chain) do
        local cls = self._data.classes[owner]
        local entry = cls and cls.p and cls.p[propName] or nil
        if entry then
            local rawType = entry[1]
            local cat = CATEGORY_NAMES[entry[2]] or "Primitive"
            local flags = entry[3] or 0
            local readOnly = hasBit(flags, 1)
            local deprecated = hasBit(flags, 2)
            local res = {
                owner = owner,
                name = propName,
                rawType = rawType,
                category = cat,
                valueType = normalizeLuaType(rawType, cat),
                valueClass = (cat == "Class") and rawType or nil,
                readOnly = readOnly,
                canScriptWrite = not readOnly,
                deprecated = deprecated,
            }
            self._propCache[ckey] = res
            return res
        end
    end

    self._propCache[ckey] = false
    return nil
end

function RobloxKnowledge:GetMethod(className, methodName)
    if type(className) ~= "string" or type(methodName) ~= "string" then
        return nil
    end
    local ckey = className .. ":" .. methodName
    local cached = self._methodCache[ckey]
    if cached ~= nil then
        return cached ~= false and cached or nil
    end

    local chain = self:GetInheritanceChain(className)
    for _, owner in ipairs(chain) do
        local cls = self._data.classes[owner]
        local entry = cls and cls.m and cls.m[methodName] or nil
        if entry then
            local rawRet = entry[1]
            local cat = CATEGORY_NAMES[entry[2]] or "Primitive"
            local flags = entry[3] or 0
            local sideEffect = entry[4]
            local res = {
                owner = owner,
                name = methodName,
                rawReturnType = rawRet,
                returnCategory = cat,
                returnType = normalizeLuaType(rawRet, cat),
                returnClass = (cat == "Class") and rawRet or nil,
                deprecated = hasBit(flags, 2),
                sideEffect = sideEffect,
            }
            self._methodCache[ckey] = res
            return res
        end
    end

    self._methodCache[ckey] = false
    return nil
end

function RobloxKnowledge:GetEvent(className, eventName)
    if type(className) ~= "string" or type(eventName) ~= "string" then
        return nil
    end
    local ckey = className .. "#" .. eventName
    local cached = self._eventCache[ckey]
    if cached ~= nil then
        return cached ~= false and cached or nil
    end

    local chain = self:GetInheritanceChain(className)
    for _, owner in ipairs(chain) do
        local cls = self._data.classes[owner]
        local flags = cls and cls.e and cls.e[eventName]
        if flags ~= nil then
            local res = {
                owner = owner,
                name = eventName,
                deprecated = hasBit(flags, 2),
            }
            self._eventCache[ckey] = res
            return res
        end
    end

    self._eventCache[ckey] = false
    return nil
end

function RobloxKnowledge:ResolveChildClass(parentClass, childName)
    if type(parentClass) ~= "string" or type(childName) ~= "string" then
        return nil
    end

    local prop = self:GetProperty(parentClass, childName)
    if prop and prop.valueClass then
        return prop.valueClass
    end

    local semPaths = self._data.semanticPaths or {}
    local chain = self:GetInheritanceChain(parentClass)
    for _, c in ipairs(chain) do
        local map = semPaths[c]
        if map and map[childName] then
            return map[childName]
        end
    end

    if self:HasClass(childName) and not self:IsService(childName) then
        return childName
    end
    return nil
end

function RobloxKnowledge:ResolvePath(segments)
    if type(segments) ~= "table" or #segments == 0 then
        return nil
    end
    local curClass = nil
    local startIdx = 1
    local first = segments[1]
    if first == "game" then
        curClass = "DataModel"
        startIdx = 2
    elseif first == "workspace" then
        curClass = "Workspace"
        startIdx = 2
    elseif self:HasClass(first) then
        curClass = first
        startIdx = 2
    else
        return nil
    end

    for i = startIdx, #segments do
        local seg = segments[i]
        local isLast = (i == #segments)
        if isLast then
            local ev = self:GetEvent(curClass, seg)
            if ev then
                return { kind = "event", className = curClass, memberName = seg, meta = ev }
            end
            local meth = self:GetMethod(curClass, seg)
            if meth then
                return { kind = "method", className = curClass, memberName = seg, meta = meth }
            end
            local prop = self:GetProperty(curClass, seg)
            if prop then
                return { kind = "property", className = curClass, memberName = seg, meta = prop }
            end
            local childCls = self:ResolveChildClass(curClass, seg)
            if childCls then
                return { kind = "class", className = childCls, memberName = seg }
            end
            return nil
        else
            local nextCls = self:ResolveChildClass(curClass, seg)
            if not nextCls then
                return nil
            end
            curClass = nextCls
        end
    end

    return { kind = "class", className = curClass }
end

function RobloxKnowledge:VerifyConsistency()
    local errors = {}
    local warnings = {}
    local classes = self._data.classes or {}
    local count = 0
    for cname, cls in pairs(classes) do
        count = count + 1
        if cls.s ~= nil and not classes[cls.s] then
            table.insert(errors, "Missing superclass '" .. tostring(cls.s) .. "' for class '" .. tostring(cname) .. "'")
        end
        local seen = { [cname] = true }
        local cur = cls.s
        while cur do
            if seen[cur] then
                table.insert(errors, "Inheritance cycle involving '" .. tostring(cname) .. "'")
                break
            end
            seen[cur] = true
            cur = classes[cur] and classes[cur].s or nil
        end
    end
    if self._usingFallback then
        table.insert(warnings, "Running on minimal offline fallback dataset")
    end
    return {
        ok = (#errors == 0) and (count > 0),
        errors = errors,
        warnings = warnings,
        stats = self:GetVersion(),
    }
end

return RobloxKnowledge
]=]
    BUNDLE_MODULES["core/intelligence/analysis/scope.lua"] = [=[
local ScopeAnalyzer = {}
ScopeAnalyzer.__index = ScopeAnalyzer

function ScopeAnalyzer.new()
    return setmetatable({}, ScopeAnalyzer)
end

function ScopeAnalyzer:Analyze(ast)
    local scopes = {}
    local symbols = {}
    local globals = {}
    local nodeToSymbol = {}
    local nextScopeId = 0
    local nextSymbolId = 0

    local function newScope(kind, parent, ownerNode)
        nextScopeId = nextScopeId + 1
        local sc = {
            id = nextScopeId,
            kind = kind,
            parent = parent,
            functionScope = (kind == "function" or kind == "chunk") and nil or (parent and parent.functionScope or nil),
            ownerNode = ownerNode,
            locals = {},
            children = {},
        }
        if kind == "function" or kind == "chunk" then
            sc.functionScope = sc
        end
        if parent then
            table.insert(parent.children, sc)
        end
        scopes[sc.id] = sc
        return sc
    end

    local function newSymbol(name, kind, scope, declNode, typeAnn)
        nextSymbolId = nextSymbolId + 1
        local prevShadow = nil

        local walk = scope
        while walk do
            if walk.locals[name] then
                prevShadow = walk.locals[name].id
                break
            end
            walk = walk.parent
        end

        local sym = {
            id = nextSymbolId,
            name = name,
            kind = kind,
            scopeId = scope.id,
            functionScopeId = scope.functionScope and scope.functionScope.id or scope.id,
            declNode = declNode,
            typeAnnotation = typeAnn,
            shadows = prevShadow,
            captured = false,
            capturedBy = {},
            reads = {},
            writes = {},
        }
        symbols[sym.id] = sym
        if kind ~= "global" then
            scope.locals[name] = sym
        else
            globals[name] = sym
        end
        return sym
    end

    local function resolveSymbol(name, scope)
        local walk = scope
        while walk do
            local sym = walk.locals[name]
            if sym then

                local curFnId = scope.functionScope and scope.functionScope.id or scope.id
                if sym.functionScopeId ~= curFnId then
                    sym.captured = true
                    local already = false
                    for _, fnId in ipairs(sym.capturedBy) do
                        if fnId == curFnId then
                            already = true
                            break
                        end
                    end
                    if not already then
                        table.insert(sym.capturedBy, curFnId)
                    end
                end
                return sym
            end
            walk = walk.parent
        end

        local gSym = globals[name]
        if not gSym then
            gSym = newSymbol(name, "global", scopes[1], nil, nil)
        end
        return gSym
    end

    local function recordRead(identNode, scope)
        local sym = resolveSymbol(identNode.name, scope)
        table.insert(sym.reads, {
            nodeId = identNode.id,
            loc = identNode.loc,
            scopeId = scope.id,
            functionScopeId = scope.functionScope and scope.functionScope.id or scope.id,
        })
        nodeToSymbol[identNode.id] = sym.id
        return sym
    end

    local function recordWrite(identNode, scope, valueNode, writeKind)
        local sym = resolveSymbol(identNode.name, scope)
        table.insert(sym.writes, {
            nodeId = identNode.id,
            loc = identNode.loc,
            scopeId = scope.id,
            functionScopeId = scope.functionScope and scope.functionScope.id or scope.id,
            valueNode = valueNode,
            kind = writeKind or "assign",
        })
        nodeToSymbol[identNode.id] = sym.id
        return sym
    end

    local visitBlock, visitStat, visitExpr

    local function visitFunction(fnNode, parentScope)
        local fnScope = newScope("function", parentScope, fnNode)
        fnNode._scopeId = fnScope.id
        for _, p in ipairs(fnNode.params or {}) do
            local pSym = newSymbol(p.name, "param", fnScope, fnNode, p.typeAnnotation)
            p._symbolId = pSym.id
        end
        visitBlock(fnNode.body, fnScope, true)
    end

    visitExpr = function(expr, scope)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "Identifier" then
            recordRead(expr, scope)
        elseif t == "MemberExpr" then
            visitExpr(expr.object, scope)
        elseif t == "IndexExpr" then
            visitExpr(expr.object, scope)
            visitExpr(expr.index, scope)
        elseif t == "CallExpr" then
            visitExpr(expr.callee, scope)
            for _, arg in ipairs(expr.args or {}) do
                visitExpr(arg, scope)
            end
        elseif t == "MethodCallExpr" then
            visitExpr(expr.object, scope)
            for _, arg in ipairs(expr.args or {}) do
                visitExpr(arg, scope)
            end
        elseif t == "UnaryExpr" then
            visitExpr(expr.operand, scope)
        elseif t == "BinaryExpr" then
            visitExpr(expr.left, scope)
            visitExpr(expr.right, scope)
        elseif t == "TypeCastExpr" then
            visitExpr(expr.expr, scope)
        elseif t == "Table" then
            for _, entry in ipairs(expr.entries or {}) do
                if entry.kind == "computed" and entry.key then
                    visitExpr(entry.key, scope)
                end
                visitExpr(entry.value, scope)
            end
        elseif t == "FunctionExpr" then
            visitFunction(expr, scope)
        elseif t == "IfExpr" then
            visitExpr(expr.condition, scope)
            visitExpr(expr.thenValue, scope)
            for _, ei in ipairs(expr.elseifs or {}) do
                visitExpr(ei.condition, scope)
                visitExpr(ei.value, scope)
            end
            visitExpr(expr.elseValue, scope)
        elseif t == "InterpolatedString" then
            for _, part in ipairs(expr.parts or {}) do
                if part.kind == "expr" and part.expr then
                    visitExpr(part.expr, scope)
                end
            end
        end
    end

    visitStat = function(stat, scope)
        if type(stat) ~= "table" then return end
        local t = stat.type

        if t == "LocalDecl" then

            for _, val in ipairs(stat.values or {}) do
                visitExpr(val, scope)
            end
            for idx, nameRec in ipairs(stat.names or {}) do
                local sym = newSymbol(nameRec.name, "local", scope, stat, nameRec.typeAnnotation)
                nameRec._symbolId = sym.id
                local initVal = stat.values and stat.values[idx] or nil
                if initVal then
                    table.insert(sym.writes, {
                        nodeId = stat.id,
                        loc = nameRec.loc or stat.loc,
                        scopeId = scope.id,
                        functionScopeId = scope.functionScope and scope.functionScope.id or scope.id,
                        valueNode = initVal,
                        kind = "init",
                    })
                end
            end
        elseif t == "LocalFunction" then

            local sym = newSymbol(stat.name, "function", scope, stat, stat.returnType)
            stat._symbolId = sym.id
            table.insert(sym.writes, {
                nodeId = stat.id,
                loc = stat.nameLoc or stat.loc,
                scopeId = scope.id,
                functionScopeId = scope.functionScope and scope.functionScope.id or scope.id,
                valueNode = stat,
                kind = "func_decl",
            })
            visitFunction(stat, scope)
        elseif t == "FunctionDecl" then
            if stat.target and stat.target.type == "Identifier" then
                local sym = recordWrite(stat.target, scope, stat, "func_decl")
                stat._symbolId = sym.id
            elseif stat.target and stat.target.type == "MemberExpr" then
                visitExpr(stat.target.object, scope)
            end
            visitFunction(stat, scope)
        elseif t == "Assign" then
            for _, val in ipairs(stat.values or {}) do
                visitExpr(val, scope)
            end
            for idx, target in ipairs(stat.targets or {}) do
                local rhs = stat.values and stat.values[idx] or nil
                if target.type == "Identifier" then
                    recordWrite(target, scope, rhs, "assign")
                elseif target.type == "MemberExpr" then
                    visitExpr(target.object, scope)
                elseif target.type == "IndexExpr" then
                    visitExpr(target.object, scope)
                    visitExpr(target.index, scope)
                end
            end
        elseif t == "CompoundAssign" then
            visitExpr(stat.value, scope)
            if stat.target then
                if stat.target.type == "Identifier" then
                    recordRead(stat.target, scope)
                    recordWrite(stat.target, scope, stat.value, "compound_" .. tostring(stat.operator))
                elseif stat.target.type == "MemberExpr" then
                    visitExpr(stat.target.object, scope)
                elseif stat.target.type == "IndexExpr" then
                    visitExpr(stat.target.object, scope)
                    visitExpr(stat.target.index, scope)
                end
            end
        elseif t == "CallStat" then
            visitExpr(stat.call, scope)
        elseif t == "Return" then
            for _, val in ipairs(stat.values or {}) do
                visitExpr(val, scope)
            end
        elseif t == "If" then
            visitExpr(stat.condition, scope)
            visitBlock(stat.thenBody, scope, false)
            for _, ei in ipairs(stat.elseifs or {}) do
                visitExpr(ei.condition, scope)
                visitBlock(ei.body, scope, false)
            end
            if stat.elseBody then
                visitBlock(stat.elseBody, scope, false)
            end
        elseif t == "While" then
            visitExpr(stat.condition, scope)
            visitBlock(stat.body, scope, false)
        elseif t == "Repeat" then

            local repScope = newScope("loop", scope, stat)
            for _, s in ipairs((stat.body and stat.body.statements) or {}) do
                visitStat(s, repScope)
            end
            visitExpr(stat.condition, repScope)
        elseif t == "NumericFor" then
            visitExpr(stat.startExpr, scope)
            visitExpr(stat.endExpr, scope)
            if stat.stepExpr then visitExpr(stat.stepExpr, scope) end
            local loopScope = newScope("loop", scope, stat)
            local sym = newSymbol(stat.var.name, "loop_var", loopScope, stat, stat.var.typeAnnotation)
            stat.var._symbolId = sym.id
            visitBlock(stat.body, loopScope, true)
        elseif t == "GenericFor" then
            for _, it in ipairs(stat.iterators or {}) do
                visitExpr(it, scope)
            end
            local loopScope = newScope("loop", scope, stat)
            for _, v in ipairs(stat.vars or {}) do
                local sym = newSymbol(v.name, "loop_var", loopScope, stat, v.typeAnnotation)
                v._symbolId = sym.id
            end
            visitBlock(stat.body, loopScope, true)
        elseif t == "DoBlock" then
            visitBlock(stat.body, scope, false)
        end
    end

    visitBlock = function(block, parentScope, reuseScope)
        if type(block) ~= "table" then return end
        local sc = reuseScope and parentScope or newScope("block", parentScope, block)
        block._scopeId = sc.id
        for _, stat in ipairs(block.statements or {}) do
            visitStat(stat, sc)
        end
    end

    local chunkScope = newScope("chunk", nil, ast)
    visitBlock(ast, chunkScope, true)

    local capturedSymbols = {}
    local shadowedSymbols = {}
    for _, sym in ipairs(symbols) do
        if sym.captured then table.insert(capturedSymbols, sym) end
        if sym.shadows ~= nil then table.insert(shadowedSymbols, sym) end
    end

    return {
        rootScope = chunkScope,
        scopes = scopes,
        symbols = symbols,
        globals = globals,
        nodeToSymbol = nodeToSymbol,
        capturedSymbols = capturedSymbols,
        shadowedSymbols = shadowedSymbols,
    }
end

return ScopeAnalyzer
]=]
    BUNDLE_MODULES["core/intelligence/analysis/dataflow.lua"] = [=[
local DataFlow = {}
DataFlow.__index = DataFlow

local function memberPathToString(expr)
    if type(expr) ~= "table" then return nil end
    if expr.type == "Identifier" then
        return expr.name
    elseif expr.type == "MemberExpr" then
        local left = memberPathToString(expr.object)
        if left then
            return left .. "." .. tostring(expr.property)
        end
    elseif expr.type == "MethodCallExpr" then
        local left = memberPathToString(expr.object)
        if left then
            return left .. ":" .. tostring(expr.method) .. "()"
        end
    elseif expr.type == "CallExpr" then
        local left = memberPathToString(expr.callee)
        if left then
            return left .. "()"
        end
    end
    return nil
end

local function extractColorLiteral(callExpr)
    if type(callExpr) ~= "table" or callExpr.type ~= "CallExpr" then return nil end
    local path = memberPathToString(callExpr.callee)
    if path == "Color3.fromRGB" or path == "Color3.new" or path == "Color3.fromHex" or path == "Color3.fromHSV" then
        local args = {}
        for _, a in ipairs(callExpr.args or {}) do
            if a.type == "Number" or a.type == "String" then
                table.insert(args, a.value)
            end
        end
        return { ctor = path, args = args }
    end
    return nil
end

local function extractEnumPath(expr)
    local p = memberPathToString(expr)
    if p and p:sub(1, 5) == "Enum." then
        return p
    end
    return nil
end

function DataFlow.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _robloxKB = deps.RobloxKB,
    }, DataFlow)
end

function DataFlow:Analyze(ast, scopeResult, opts)
    opts = type(opts) == "table" and opts or {}
    local rbxKB = opts.RobloxKB or self._robloxKB

    local symbolInfo = {}
    local tableFields = {}
    local propertyWrites = {}
    local propagationChains = {}
    local functionReturnValues = {}
    local clampConstraints = {}
    local functionsBySymId = {}
    local functionsByNodeId = {}

    for _, sym in ipairs(scopeResult.symbols or {}) do
        symbolInfo[sym.id] = {
            id = sym.id,
            name = sym.name,
            kind = sym.kind,
            scopeId = sym.scopeId,
            functionScopeId = sym.functionScopeId,
            typeAnnotation = sym.typeAnnotation,
            valueType = "unknown",
            initialValue = nil,
            robloxClass = nil,
            captured = sym.captured,
            flowsTo = {},
            flowsFrom = {},
            mutations = #sym.writes,
            reads = #sym.reads,
        }
        if sym.kind == "global" and sym.name == "workspace" then
            symbolInfo[sym.id].robloxClass = "Workspace"
            symbolInfo[sym.id].valueType = "Instance"
        elseif sym.kind == "global" and sym.name == "game" then
            symbolInfo[sym.id].robloxClass = "DataModel"
            symbolInfo[sym.id].valueType = "Instance"
        end
    end

    local function ensureTableField(ownerSymId, ownerName, fieldName)
        local key = tostring(ownerSymId) .. "." .. tostring(fieldName)
        if not tableFields[key] then
            tableFields[key] = {
                key = key,
                ownerSymId = ownerSymId,
                ownerName = ownerName,
                field = fieldName,
                ref = tostring(ownerName) .. "." .. tostring(fieldName),
                valueType = "unknown",
                initialValue = nil,
                robloxClass = nil,
                reads = {},
                writes = {},
                flowsTo = {},
            }
        end
        return tableFields[key]
    end

    local function getExprSymId(expr)
        if type(expr) == "table" and expr.type == "Identifier" then
            return scopeResult.nodeToSymbol[expr.id]
        end
        return nil
    end

    local function resolveExprTypeAndClass(expr)
        if type(expr) ~= "table" then
            return "unknown", nil, nil
        end
        local t = expr.type
        if t == "Number" then return "number", expr.value, nil end
        if t == "Boolean" then return "boolean", expr.value, nil end
        if t == "String" then return "string", expr.value, nil end
        if t == "InterpolatedString" then return "string", nil, nil end
        if t == "Nil" then return "nil", nil, nil end
        if t == "Table" then return "table", nil, nil end
        if t == "FunctionExpr" then return "function", nil, nil end
        if t == "UnaryExpr" then
            if expr.operator == "not" then return "boolean", nil, nil end
            if expr.operator == "-" or expr.operator == "#" then
                local innerT, innerVal = resolveExprTypeAndClass(expr.operand)
                if expr.operator == "-" and innerT == "number" and type(innerVal) == "number" then
                    return "number", -innerVal, nil
                end
                return "number", nil, nil
            end
        elseif t == "BinaryExpr" then
            local op = expr.operator
            if op == "==" or op == "~=" or op == "<" or op == "<=" or op == ">" or op == ">=" then
                return "boolean", nil, nil
            elseif op == ".." then
                return "string", nil, nil
            elseif op == "+" or op == "-" or op == "*" or op == "/" or op == "//" or op == "%" or op == "^" then
                return "number", nil, nil
            end
        elseif t == "TypeCastExpr" then
            return resolveExprTypeAndClass(expr.expr)
        elseif t == "Identifier" then
            local sid = scopeResult.nodeToSymbol[expr.id]
            local info = sid and symbolInfo[sid] or nil
            if info then
                return info.valueType, info.initialValue, info.robloxClass
            end
            return "unknown", nil, nil
        elseif t == "MemberExpr" then
            local enumPath = extractEnumPath(expr)
            if enumPath then
                return "EnumItem", enumPath, "EnumItem"
            end
            local _, _, objClass = resolveExprTypeAndClass(expr.object)

            local objSid = getExprSymId(expr.object)
            if objSid then
                local tf = tableFields[tostring(objSid) .. "." .. tostring(expr.property)]
                if tf and tf.valueType ~= "unknown" then
                    return tf.valueType, tf.initialValue, tf.robloxClass
                end
            end
            if rbxKB and objClass then
                local propInfo = rbxKB:GetProperty(objClass, expr.property)
                if propInfo then
                    return propInfo.valueType or "unknown", nil, propInfo.valueClass
                end
                local resolvedClass = rbxKB:ResolveChildClass(objClass, expr.property)
                if resolvedClass then
                    return "Instance", nil, resolvedClass
                end
            end

            if expr.property == "Humanoid" then return "Instance", nil, "Humanoid" end
            if expr.property == "Character" then return "Instance", nil, "Model" end
            if expr.property == "LocalPlayer" then return "Instance", nil, "Player" end
            if expr.property == "CurrentCamera" then return "Instance", nil, "Camera" end
            if expr.property == "Players" then return "Instance", nil, "Players" end
            if expr.property == "Lighting" then return "Instance", nil, "Lighting" end
            if expr.property == "Workspace" then return "Instance", nil, "Workspace" end
            if expr.property == "HumanoidRootPart" then return "Instance", nil, "BasePart" end
            return "unknown", nil, nil
        elseif t == "CallExpr" then
            local colorLit = extractColorLiteral(expr)
            if colorLit then
                return "Color3", colorLit, "Color3"
            end
            local cpath = memberPathToString(expr.callee)
            if cpath == "Instance.new" and expr.args and expr.args[1] and expr.args[1].type == "String" then
                return "Instance", nil, expr.args[1].value
            end
            if cpath == "Vector3.new" then return "Vector3", nil, "Vector3" end
            if cpath == "CFrame.new" then return "CFrame", nil, "CFrame" end
            if cpath == "UDim2.new" or cpath == "UDim2.fromOffset" then return "UDim2", nil, "UDim2" end
            if cpath == "tonumber" then return "number", nil, nil end
            if cpath == "tostring" then return "string", nil, nil end
            if cpath == "math.clamp" or cpath == "math.max" or cpath == "math.min" or cpath == "math.floor" then
                return "number", nil, nil
            end

            local calleeSid = getExprSymId(expr.callee)
            if calleeSid and functionsBySymId[calleeSid] then
                local fnNode = functionsBySymId[calleeSid]
                local rets = functionReturnValues[fnNode.id]
                if rets and rets[1] then
                    return rets[1].valueType, rets[1].initialValue, rets[1].robloxClass
                end
            end
        elseif t == "MethodCallExpr" then
            local m = expr.method
            local arg1 = expr.args and expr.args[1] or nil
            if m == "GetService" and arg1 and arg1.type == "String" then
                return "Instance", nil, arg1.value
            elseif (m == "FindFirstChildOfClass" or m == "FindFirstChildWhichIsA") and arg1 and arg1.type == "String" then
                return "Instance", nil, arg1.value
            elseif (m == "WaitForChild" or m == "FindFirstChild") and arg1 and arg1.type == "String" then
                local childName = arg1.value
                if childName == "Humanoid" then return "Instance", nil, "Humanoid" end
                if childName == "HumanoidRootPart" then return "Instance", nil, "BasePart" end
                if rbxKB and rbxKB:HasClass(childName) then
                    return "Instance", nil, childName
                end
                return "Instance", nil, "Instance"
            end
            local _, _, objClass = resolveExprTypeAndClass(expr.object)
            if rbxKB and objClass then
                local methInfo = rbxKB:GetMethod(objClass, m)
                if methInfo then
                    return methInfo.returnType or "unknown", nil, methInfo.returnClass
                end
            end
        end
        return "unknown", nil, nil
    end

    local function collectReferencedSymbols(expr, outSyms, outFields)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "Identifier" then
            local sid = scopeResult.nodeToSymbol[expr.id]
            if sid then outSyms[sid] = true end
        elseif t == "MemberExpr" then
            local objSid = getExprSymId(expr.object)
            if objSid and symbolInfo[objSid] then
                local key = tostring(objSid) .. "." .. tostring(expr.property)
                outFields[key] = true
            end
            collectReferencedSymbols(expr.object, outSyms, outFields)
        elseif t == "IndexExpr" then
            collectReferencedSymbols(expr.object, outSyms, outFields)
            collectReferencedSymbols(expr.index, outSyms, outFields)
        elseif t == "UnaryExpr" then
            collectReferencedSymbols(expr.operand, outSyms, outFields)
        elseif t == "BinaryExpr" then
            collectReferencedSymbols(expr.left, outSyms, outFields)
            collectReferencedSymbols(expr.right, outSyms, outFields)
        elseif t == "TypeCastExpr" then
            collectReferencedSymbols(expr.expr, outSyms, outFields)
        elseif t == "CallExpr" then
            collectReferencedSymbols(expr.callee, outSyms, outFields)
            for _, a in ipairs(expr.args or {}) do
                collectReferencedSymbols(a, outSyms, outFields)
            end
        elseif t == "MethodCallExpr" then
            collectReferencedSymbols(expr.object, outSyms, outFields)
            for _, a in ipairs(expr.args or {}) do
                collectReferencedSymbols(a, outSyms, outFields)
            end
        elseif t == "IfExpr" then
            collectReferencedSymbols(expr.condition, outSyms, outFields)
            collectReferencedSymbols(expr.thenValue, outSyms, outFields)
            for _, ei in ipairs(expr.elseifs or {}) do
                collectReferencedSymbols(ei.condition, outSyms, outFields)
                collectReferencedSymbols(ei.value, outSyms, outFields)
            end
            collectReferencedSymbols(expr.elseValue, outSyms, outFields)
        end
    end

    local function recordClampIfPresent(expr)
        if type(expr) ~= "table" or expr.type ~= "CallExpr" then return end
        if memberPathToString(expr.callee) == "math.clamp" and expr.args and #expr.args >= 3 then
            local targetExpr = expr.args[1]
            local _, lo = resolveExprTypeAndClass(expr.args[2])
            local _, hi = resolveExprTypeAndClass(expr.args[3])
            if type(lo) == "number" and type(hi) == "number" and hi > lo then
                local sid = getExprSymId(targetExpr)
                if sid then
                    clampConstraints[sid] = { min = lo, max = hi }
                    if symbolInfo[sid] then
                        symbolInfo[sid].clampBounds = { min = lo, max = hi }
                    end
                elseif targetExpr.type == "MemberExpr" then
                    local osid = getExprSymId(targetExpr.object)
                    if osid then
                        local k = tostring(osid) .. "." .. tostring(targetExpr.property)
                        clampConstraints[k] = { min = lo, max = hi }
                    end
                end
            end
        end
    end

    local function indexDeclarations(node)
        if type(node) ~= "table" then return end
        local t = node.type
        if t == "LocalFunction" then
            functionsByNodeId[node.id] = node
            if node._symbolId then
                functionsBySymId[node._symbolId] = node
                if symbolInfo[node._symbolId] then
                    symbolInfo[node._symbolId].valueType = "function"
                end
            end
            indexDeclarations(node.body)
        elseif t == "FunctionDecl" then
            functionsByNodeId[node.id] = node
            if node._symbolId then
                functionsBySymId[node._symbolId] = node
                if symbolInfo[node._symbolId] then
                    symbolInfo[node._symbolId].valueType = "function"
                end
            end
            indexDeclarations(node.body)
        elseif t == "FunctionExpr" then
            functionsByNodeId[node.id] = node
            indexDeclarations(node.body)
        elseif t == "LocalDecl" then
            for idx, nameRec in ipairs(node.names or {}) do
                local sid = nameRec._symbolId
                local valExpr = node.values and node.values[idx] or nil
                if sid and valExpr and valExpr.type == "FunctionExpr" then
                    functionsBySymId[sid] = valExpr
                    symbolInfo[sid].valueType = "function"
                end
                if valExpr then indexDeclarations(valExpr) end
            end
        elseif t == "Block" then
            for _, st in ipairs(node.statements or {}) do indexDeclarations(st) end
        elseif t == "If" then
            indexDeclarations(node.thenBody)
            for _, ei in ipairs(node.elseifs or {}) do indexDeclarations(ei.body) end
            if node.elseBody then indexDeclarations(node.elseBody) end
        elseif t == "While" or t == "Repeat" or t == "NumericFor" or t == "GenericFor" or t == "DoBlock" then
            indexDeclarations(node.body)
        elseif t == "Table" then
            for _, e in ipairs(node.entries or {}) do indexDeclarations(e.value) end
        elseif t == "CallStat" then
            indexDeclarations(node.call)
        elseif t == "CallExpr" or t == "MethodCallExpr" then
            for _, a in ipairs(node.args or {}) do indexDeclarations(a) end
        elseif t == "Return" then
            for _, v in ipairs(node.values or {}) do indexDeclarations(v) end
        elseif t == "Assign" then
            for _, v in ipairs(node.values or {}) do indexDeclarations(v) end
        end
    end
    indexDeclarations(ast)

    local function walkExpr(expr, curFnId)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "CallExpr" then
            recordClampIfPresent(expr)
            walkExpr(expr.callee, curFnId)
            for _, a in ipairs(expr.args or {}) do
                walkExpr(a, curFnId)
            end

            local calleeSid = getExprSymId(expr.callee)
            local targetFn = calleeSid and functionsBySymId[calleeSid] or nil
            if targetFn and type(targetFn.params) == "table" then
                local calleeName = (symbolInfo[calleeSid] and symbolInfo[calleeSid].name) or "fn"
                for argIdx, argExpr in ipairs(expr.args or {}) do
                    local param = targetFn.params[argIdx]
                    if param and param._symbolId then
                        local pInfo = symbolInfo[param._symbolId]
                        local argType, argVal, argClass = resolveExprTypeAndClass(argExpr)
                        if pInfo then
                            if pInfo.valueType == "unknown" and argType ~= "unknown" then
                                pInfo.valueType = argType
                            end
                            if pInfo.initialValue == nil and argVal ~= nil then
                                pInfo.initialValue = argVal
                            end
                            if not pInfo.robloxClass and argClass then
                                pInfo.robloxClass = argClass
                            end
                            local argSid = getExprSymId(argExpr)
                            if argSid and symbolInfo[argSid] then
                                table.insert(symbolInfo[argSid].flowsTo, {
                                    kind = "param",
                                    targetSymId = param._symbolId,
                                    funcNodeId = targetFn.id,
                                    funcName = calleeName,
                                    paramName = param.name,
                                    argIndex = argIdx,
                                    loc = expr.loc,
                                })
                                table.insert(pInfo.flowsFrom, {
                                    kind = "argument",
                                    sourceSymId = argSid,
                                    sourceName = symbolInfo[argSid].name,
                                    argIndex = argIdx,
                                    loc = expr.loc,
                                })
                                table.insert(propagationChains, {
                                    kind = "arg_to_param",
                                    fromSymId = argSid,
                                    fromName = symbolInfo[argSid].name,
                                    viaFunc = calleeName,
                                    viaFuncId = targetFn.id,
                                    toSymId = param._symbolId,
                                    toName = param.name,
                                    loc = expr.loc,
                                })
                            elseif argExpr.type == "MemberExpr" then
                                local osid = getExprSymId(argExpr.object)
                                if osid and symbolInfo[osid] then
                                    local tf = ensureTableField(osid, symbolInfo[osid].name, argExpr.property)
                                    table.insert(tf.flowsTo, {
                                        kind = "param",
                                        targetSymId = param._symbolId,
                                        funcNodeId = targetFn.id,
                                        funcName = calleeName,
                                        paramName = param.name,
                                        loc = expr.loc,
                                    })
                                    table.insert(pInfo.flowsFrom, {
                                        kind = "table_field",
                                        sourceFieldKey = tf.key,
                                        sourceName = tf.ref,
                                        loc = expr.loc,
                                    })
                                    table.insert(propagationChains, {
                                        kind = "field_to_param",
                                        fromFieldKey = tf.key,
                                        fromName = tf.ref,
                                        viaFunc = calleeName,
                                        viaFuncId = targetFn.id,
                                        toSymId = param._symbolId,
                                        toName = param.name,
                                        loc = expr.loc,
                                    })
                                end
                            end
                        end
                    end
                end
            end
        elseif t == "MethodCallExpr" then
            walkExpr(expr.object, curFnId)
            for _, a in ipairs(expr.args or {}) do
                walkExpr(a, curFnId)
            end
        elseif t == "MemberExpr" then
            local objSid = getExprSymId(expr.object)
            if objSid and symbolInfo[objSid] and symbolInfo[objSid].valueType == "table" then
                local tf = ensureTableField(objSid, symbolInfo[objSid].name, expr.property)
                table.insert(tf.reads, { nodeId = expr.id, fnNodeId = curFnId, loc = expr.loc })
            end
            walkExpr(expr.object, curFnId)
        elseif t == "IndexExpr" then
            walkExpr(expr.object, curFnId)
            walkExpr(expr.index, curFnId)
        elseif t == "UnaryExpr" then
            walkExpr(expr.operand, curFnId)
        elseif t == "BinaryExpr" then
            walkExpr(expr.left, curFnId)
            walkExpr(expr.right, curFnId)
        elseif t == "TypeCastExpr" then
            walkExpr(expr.expr, curFnId)
        elseif t == "Table" then
            for _, e in ipairs(expr.entries or {}) do
                if e.kind == "computed" and e.key then walkExpr(e.key, curFnId) end
                walkExpr(e.value, curFnId)
            end
        elseif t == "FunctionExpr" then

            return
        elseif t == "IfExpr" then
            walkExpr(expr.condition, curFnId)
            walkExpr(expr.thenValue, curFnId)
            for _, ei in ipairs(expr.elseifs or {}) do
                walkExpr(ei.condition, curFnId)
                walkExpr(ei.value, curFnId)
            end
            walkExpr(expr.elseValue, curFnId)
        end
    end

    local walkStat, walkBlock

    local function recordTargetWrite(target, rhsExpr, curFnId, loc)
        if not target then return end
        local rhsType, rhsVal, rhsClass = resolveExprTypeAndClass(rhsExpr)
        local refSyms, refFields = {}, {}
        collectReferencedSymbols(rhsExpr, refSyms, refFields)

        if target.type == "Identifier" then
            local sid = scopeResult.nodeToSymbol[target.id]
            local info = sid and symbolInfo[sid] or nil
            if info then
                if info.valueType == "unknown" and rhsType ~= "unknown" then
                    info.valueType = rhsType
                end
                if info.initialValue == nil and rhsVal ~= nil then
                    info.initialValue = rhsVal
                end
                if not info.robloxClass and rhsClass then
                    info.robloxClass = rhsClass
                end
                for srcSid in pairs(refSyms) do
                    if srcSid ~= sid and symbolInfo[srcSid] then
                        table.insert(symbolInfo[srcSid].flowsTo, {
                            kind = "assign",
                            targetSymId = sid,
                            targetName = info.name,
                            fnNodeId = curFnId,
                            loc = loc,
                        })
                        table.insert(info.flowsFrom, {
                            kind = "assign",
                            sourceSymId = srcSid,
                            sourceName = symbolInfo[srcSid].name,
                            fnNodeId = curFnId,
                            loc = loc,
                        })
                    end
                end
            end
        elseif target.type == "MemberExpr" then
            local objSid = getExprSymId(target.object)
            local _, _, objClass = resolveExprTypeAndClass(target.object)
            local objPath = memberPathToString(target.object)

            if objSid and symbolInfo[objSid] and symbolInfo[objSid].valueType == "table" then
                local tf = ensureTableField(objSid, symbolInfo[objSid].name, target.property)
                if tf.valueType == "unknown" and rhsType ~= "unknown" then tf.valueType = rhsType end
                if tf.initialValue == nil and rhsVal ~= nil then tf.initialValue = rhsVal end
                table.insert(tf.writes, { nodeId = target.id, valueExpr = rhsExpr, fnNodeId = curFnId, loc = loc })
                for srcSid in pairs(refSyms) do
                    if symbolInfo[srcSid] then
                        table.insert(symbolInfo[srcSid].flowsTo, {
                            kind = "table_field_write",
                            targetFieldKey = tf.key,
                            targetRef = tf.ref,
                            fnNodeId = curFnId,
                            loc = loc,
                        })
                    end
                end
                return
            end

            local srcList = {}
            local srcParams = {}
            for srcSid in pairs(refSyms) do
                table.insert(srcList, srcSid)
                if symbolInfo[srcSid] then
                    if symbolInfo[srcSid].kind == "param" then
                        table.insert(srcParams, srcSid)
                    end
                    table.insert(symbolInfo[srcSid].flowsTo, {
                        kind = "property_write",
                        objectPath = objPath,
                        objectClass = objClass,
                        property = target.property,
                        fnNodeId = curFnId,
                        loc = loc,
                    })
                    table.insert(propagationChains, {
                        kind = "sym_to_property",
                        fromSymId = srcSid,
                        fromName = symbolInfo[srcSid].name,
                        toObject = objPath,
                        toClass = objClass,
                        toProperty = target.property,
                        fnNodeId = curFnId,
                        loc = loc,
                    })
                end
            end
            for fkey in pairs(refFields) do
                if tableFields[fkey] then
                    table.insert(tableFields[fkey].flowsTo, {
                        kind = "property_write",
                        objectPath = objPath,
                        objectClass = objClass,
                        property = target.property,
                        fnNodeId = curFnId,
                        loc = loc,
                    })
                end
            end

            table.insert(propertyWrites, {
                objectPath = objPath,
                objectClass = objClass,
                property = target.property,
                valueType = rhsType,
                literalValue = rhsVal,
                valueExpr = rhsExpr,
                sourceSymbols = srcList,
                sourceParams = srcParams,
                sourceFields = refFields,
                fnNodeId = curFnId,
                loc = loc,
            })
        end
    end

    local function walkFunctionExprsInExpr(expr, curFnId)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "FunctionExpr" then
            walkBlock(expr.body, expr.id)
        elseif t == "CallExpr" then
            walkFunctionExprsInExpr(expr.callee, curFnId)
            for _, a in ipairs(expr.args or {}) do walkFunctionExprsInExpr(a, curFnId) end
        elseif t == "MethodCallExpr" then
            walkFunctionExprsInExpr(expr.object, curFnId)
            for _, a in ipairs(expr.args or {}) do walkFunctionExprsInExpr(a, curFnId) end
        elseif t == "Table" then
            for _, e in ipairs(expr.entries or {}) do walkFunctionExprsInExpr(e.value, curFnId) end
        elseif t == "BinaryExpr" then
            walkFunctionExprsInExpr(expr.left, curFnId)
            walkFunctionExprsInExpr(expr.right, curFnId)
        elseif t == "UnaryExpr" then
            walkFunctionExprsInExpr(expr.operand, curFnId)
        end
    end

    walkStat = function(stat, curFnId)
        if type(stat) ~= "table" then return end
        local t = stat.type
        if t == "LocalDecl" then
            for idx, nameRec in ipairs(stat.names or {}) do
                local sid = nameRec._symbolId
                local valExpr = stat.values and stat.values[idx] or nil
                if valExpr then
                    walkExpr(valExpr, curFnId)
                    walkFunctionExprsInExpr(valExpr, curFnId)
                    local vt, vv, vc = resolveExprTypeAndClass(valExpr)
                    if sid and symbolInfo[sid] then
                        symbolInfo[sid].valueType = vt
                        symbolInfo[sid].initialValue = vv
                        symbolInfo[sid].robloxClass = vc

                        if valExpr.type == "Table" then
                            for _, entry in ipairs(valExpr.entries or {}) do
                                if entry.kind == "record" and type(entry.key) == "string" then
                                    local tf = ensureTableField(sid, symbolInfo[sid].name, entry.key)
                                    local ft, fv, fc = resolveExprTypeAndClass(entry.value)
                                    tf.valueType = ft
                                    tf.initialValue = fv
                                    tf.robloxClass = fc
                                    table.insert(tf.writes, {
                                        nodeId = entry.id,
                                        valueExpr = entry.value,
                                        fnNodeId = curFnId,
                                        loc = entry.loc,
                                        kind = "init",
                                    })
                                end
                            end
                        else
                            local refSyms = {}
                            collectReferencedSymbols(valExpr, refSyms, {})
                            for srcSid in pairs(refSyms) do
                                if srcSid ~= sid and symbolInfo[srcSid] then
                                    table.insert(symbolInfo[srcSid].flowsTo, {
                                        kind = "local_init",
                                        targetSymId = sid,
                                        targetName = symbolInfo[sid].name,
                                        fnNodeId = curFnId,
                                        loc = stat.loc,
                                    })
                                    table.insert(symbolInfo[sid].flowsFrom, {
                                        kind = "local_init",
                                        sourceSymId = srcSid,
                                        sourceName = symbolInfo[srcSid].name,
                                        fnNodeId = curFnId,
                                        loc = stat.loc,
                                    })
                                end
                            end
                        end
                    end
                end
            end
        elseif t == "LocalFunction" or t == "FunctionDecl" then
            walkBlock(stat.body, stat.id)
        elseif t == "Assign" then
            for _, v in ipairs(stat.values or {}) do
                walkExpr(v, curFnId)
                walkFunctionExprsInExpr(v, curFnId)
            end
            for idx, target in ipairs(stat.targets or {}) do
                local rhs = stat.values and stat.values[idx] or nil
                recordTargetWrite(target, rhs, curFnId, stat.loc)
            end
        elseif t == "CompoundAssign" then
            walkExpr(stat.value, curFnId)
            recordTargetWrite(stat.target, stat.value, curFnId, stat.loc)
        elseif t == "CallStat" then
            walkExpr(stat.call, curFnId)
            walkFunctionExprsInExpr(stat.call, curFnId)
        elseif t == "Return" then
            for _, v in ipairs(stat.values or {}) do
                walkExpr(v, curFnId)
                walkFunctionExprsInExpr(v, curFnId)
                if curFnId then
                    local vt, vv, vc = resolveExprTypeAndClass(v)
                    functionReturnValues[curFnId] = functionReturnValues[curFnId] or {}
                    table.insert(functionReturnValues[curFnId], {
                        expr = v,
                        valueType = vt,
                        initialValue = vv,
                        robloxClass = vc,
                        loc = stat.loc,
                    })
                end
            end
        elseif t == "If" then
            walkExpr(stat.condition, curFnId)
            walkBlock(stat.thenBody, curFnId)
            for _, ei in ipairs(stat.elseifs or {}) do
                walkExpr(ei.condition, curFnId)
                walkBlock(ei.body, curFnId)
            end
            if stat.elseBody then walkBlock(stat.elseBody, curFnId) end
        elseif t == "While" or t == "Repeat" then
            walkExpr(stat.condition, curFnId)
            walkBlock(stat.body, curFnId)
        elseif t == "NumericFor" then
            walkExpr(stat.startExpr, curFnId)
            walkExpr(stat.endExpr, curFnId)
            if stat.stepExpr then walkExpr(stat.stepExpr, curFnId) end
            walkBlock(stat.body, curFnId)
        elseif t == "GenericFor" then
            for _, it in ipairs(stat.iterators or {}) do walkExpr(it, curFnId) end
            walkBlock(stat.body, curFnId)
        elseif t == "DoBlock" then
            walkBlock(stat.body, curFnId)
        end
    end

    walkBlock = function(block, curFnId)
        if type(block) ~= "table" then return end
        for _, st in ipairs(block.statements or {}) do
            walkStat(st, curFnId)
        end
    end

    walkBlock(ast, nil)

    for _, pw in ipairs(propertyWrites) do
        if not pw.objectClass and pw.objectPath then

            local tail = pw.objectPath:match("([^%.]+)$") or pw.objectPath
            if tail == "Humanoid" then pw.objectClass = "Humanoid"
            elseif tail == "CurrentCamera" then pw.objectClass = "Camera"
            elseif tail == "Lighting" then pw.objectClass = "Lighting"
            elseif tail == "HumanoidRootPart" then pw.objectClass = "BasePart"
            end
        end
    end

    local resolvedChains = {}
    local seenChain = {}

    local function pushResolved(rec)
        local sig = tostring(rec.kind) .. "|" .. tostring(rec.sourceSymId or rec.sourceFieldKey) .. "|" .. tostring(rec.targetClass) .. "|" .. tostring(rec.targetProperty or rec.targetFieldKey) .. "|" .. tostring(rec.funcNodeId)
        if not seenChain[sig] then
            seenChain[sig] = true
            table.insert(resolvedChains, rec)
        end
    end

    local function traceFromSym(startSymId, startName, startFieldKey)
        local queue = {}
        local visited = {}
        if startSymId then
            visited["S:" .. tostring(startSymId)] = true
            table.insert(queue, { kind = "sym", id = startSymId, hops = { startName }, viaFunc = nil, viaFuncId = nil, allFuncIds = {}, paramSymId = nil, paramName = nil, allParamSymIds = {}, depth = 0 })
        elseif startFieldKey then
            visited["F:" .. tostring(startFieldKey)] = true
            table.insert(queue, { kind = "field", id = startFieldKey, hops = { startName }, viaFunc = nil, viaFuncId = nil, allFuncIds = {}, paramSymId = nil, paramName = nil, allParamSymIds = {}, depth = 0 })
        end

        local qi = 1
        while qi <= #queue do
            local cur = queue[qi]
            qi = qi + 1
            if cur.depth < 5 then
                local flows = (cur.kind == "sym" and symbolInfo[cur.id] and symbolInfo[cur.id].flowsTo)
                    or (cur.kind == "field" and tableFields[cur.id] and tableFields[cur.id].flowsTo)
                    or {}
                for _, flow in ipairs(flows) do
                    if flow.kind == "property_write" then
                        if cur.depth >= 1 then
                            local hopsCopy = {}
                            for _, h in ipairs(cur.hops) do table.insert(hopsCopy, h) end
                            table.insert(hopsCopy, tostring(flow.objectClass or flow.objectPath or "object") .. "." .. tostring(flow.property))
                            local fnIdsCopy = {}
                            for _, fid in ipairs(cur.allFuncIds or {}) do table.insert(fnIdsCopy, fid) end
                            if flow.fnNodeId then table.insert(fnIdsCopy, flow.fnNodeId) end
                            pushResolved({
                                kind = startFieldKey and "field_via_flow_to_property" or "var_via_func_to_property",
                                sourceSymId = startSymId,
                                sourceFieldKey = startFieldKey,
                                sourceName = startName,
                                funcName = cur.viaFunc,
                                funcNodeId = cur.viaFuncId or flow.fnNodeId,
                                allFuncNodeIds = fnIdsCopy,
                                paramSymId = cur.paramSymId,
                                allParamSymIds = cur.allParamSymIds,
                                paramName = cur.paramName,
                                targetObject = flow.objectPath,
                                targetClass = flow.objectClass,
                                targetProperty = flow.property,
                                trace = table.concat(hopsCopy, " -> "),
                            })
                        end
                    elseif flow.kind == "param" and flow.targetSymId then
                        local vk = "S:" .. tostring(flow.targetSymId)
                        if not visited[vk] then
                            visited[vk] = true
                            local nextHops = {}
                            for _, h in ipairs(cur.hops) do table.insert(nextHops, h) end
                            table.insert(nextHops, tostring(flow.funcName) .. "(" .. tostring(flow.paramName) .. ")")
                            local nextFnIds = {}
                            for _, fid in ipairs(cur.allFuncIds or {}) do table.insert(nextFnIds, fid) end
                            if flow.funcNodeId then table.insert(nextFnIds, flow.funcNodeId) end
                            local nextParams = {}
                            for _, pid in ipairs(cur.allParamSymIds or {}) do table.insert(nextParams, pid) end
                            table.insert(nextParams, flow.targetSymId)
                            table.insert(queue, {
                                kind = "sym",
                                id = flow.targetSymId,
                                hops = nextHops,
                                viaFunc = cur.viaFunc or flow.funcName,
                                viaFuncId = cur.viaFuncId or flow.funcNodeId,
                                allFuncIds = nextFnIds,
                                paramSymId = cur.paramSymId or flow.targetSymId,
                                allParamSymIds = nextParams,
                                paramName = cur.paramName or flow.paramName,
                                depth = cur.depth + 1,
                            })
                        end
                    elseif (flow.kind == "assign" or flow.kind == "local_init") and flow.targetSymId then
                        local vk = "S:" .. tostring(flow.targetSymId)
                        if not visited[vk] then
                            visited[vk] = true
                            local nextHops = {}
                            for _, h in ipairs(cur.hops) do table.insert(nextHops, h) end
                            table.insert(nextHops, tostring(flow.targetName))
                            table.insert(queue, {
                                kind = "sym",
                                id = flow.targetSymId,
                                hops = nextHops,
                                viaFunc = cur.viaFunc,
                                viaFuncId = cur.viaFuncId,
                                allFuncIds = cur.allFuncIds,
                                paramSymId = cur.paramSymId,
                                allParamSymIds = cur.allParamSymIds,
                                paramName = cur.paramName,
                                depth = cur.depth + 1,
                            })
                        end
                    elseif flow.kind == "table_field_write" and flow.targetFieldKey then
                        if cur.viaFunc then
                            local hopsCopy = {}
                            for _, h in ipairs(cur.hops) do table.insert(hopsCopy, h) end
                            table.insert(hopsCopy, tostring(flow.targetRef))
                            pushResolved({
                                kind = "var_via_func_to_field",
                                sourceSymId = startSymId,
                                sourceFieldKey = startFieldKey,
                                sourceName = startName,
                                funcName = cur.viaFunc,
                                funcNodeId = cur.viaFuncId,
                                paramSymId = cur.paramSymId,
                                paramName = cur.paramName,
                                targetFieldKey = flow.targetFieldKey,
                                targetRef = flow.targetRef,
                                trace = table.concat(hopsCopy, " -> "),
                            })
                        end
                        local vk = "F:" .. tostring(flow.targetFieldKey)
                        if not visited[vk] then
                            visited[vk] = true
                            local nextHops = {}
                            for _, h in ipairs(cur.hops) do table.insert(nextHops, h) end
                            table.insert(nextHops, tostring(flow.targetRef))
                            table.insert(queue, {
                                kind = "field",
                                id = flow.targetFieldKey,
                                hops = nextHops,
                                viaFunc = cur.viaFunc,
                                viaFuncId = cur.viaFuncId,
                                paramSymId = cur.paramSymId,
                                paramName = cur.paramName,
                                depth = cur.depth + 1,
                            })
                        end
                    end
                end
            end
        end
    end

    for sid, info in pairs(symbolInfo) do
        if info.kind ~= "param" and #(info.flowsTo or {}) > 0 then
            traceFromSym(sid, info.name, nil)
        end
    end
    for fkey, tf in pairs(tableFields) do
        if #(tf.flowsTo or {}) > 0 then
            traceFromSym(nil, tf.ref, fkey)
        end
    end

    return {
        symbolInfo = symbolInfo,
        tableFields = tableFields,
        propertyWrites = propertyWrites,
        propagationChains = propagationChains,
        resolvedChains = resolvedChains,
        functionReturnValues = functionReturnValues,
        clampConstraints = clampConstraints,
        functionsBySymId = functionsBySymId,
        functionsByNodeId = functionsByNodeId,
    }
end

return DataFlow
]=]
    BUNDLE_MODULES["core/intelligence/analysis/controlflow.lua"] = [=[
local ControlFlow = {}
ControlFlow.__index = ControlFlow

local function memberPath(expr)
    if type(expr) ~= "table" then return nil end
    if expr.type == "Identifier" then return expr.name end
    if expr.type == "MemberExpr" then
        local l = memberPath(expr.object)
        return l and (l .. "." .. tostring(expr.property)) or nil
    end
    return nil
end

local function isEarlyReturnBlock(block)
    if type(block) ~= "table" or type(block.statements) ~= "table" then
        return false
    end
    if #block.statements == 0 then
        return false
    end
    local last = block.statements[#block.statements]
    return last and last.type == "Return"
end

function ControlFlow.new()
    return setmetatable({}, ControlFlow)
end

function ControlFlow:Analyze(ast, scopeResult, dataflowResult)
    local booleanGuards = {}
    local stringOptionSets = {}
    local keyCodeChecks = {}
    local loopGuards = {}
    local branchMutations = {}
    local earlyReturns = {}

    local function symKey(expr)
        if type(expr) ~= "table" then return nil, nil end
        if expr.type == "Identifier" then
            local sid = scopeResult.nodeToSymbol[expr.id]
            return sid, expr.name
        elseif expr.type == "MemberExpr" and expr.object and expr.object.type == "Identifier" then
            local osid = scopeResult.nodeToSymbol[expr.object.id]
            if osid then
                return tostring(osid) .. "." .. tostring(expr.property), expr.object.name .. "." .. tostring(expr.property)
            end
        end
        return nil, memberPath(expr)
    end

    local function addGuard(key, rec)
        if key == nil then return end
        booleanGuards[key] = booleanGuards[key] or {}
        table.insert(booleanGuards[key], rec)
    end

    local function addStringOption(key, name, literal)
        if key == nil or type(literal) ~= "string" or literal == "" then return end
        if not stringOptionSets[key] then
            stringOptionSets[key] = { key = key, name = name, options = {}, seen = {} }
        end
        if not stringOptionSets[key].seen[literal] then
            stringOptionSets[key].seen[literal] = true
            table.insert(stringOptionSets[key].options, literal)
        end
    end

    local function decomposeCondition(cond, meta)
        if type(cond) ~= "table" then return end
        local t = cond.type
        if t == "Identifier" or t == "MemberExpr" then
            local k = symKey(cond)
            if k then
                addGuard(k, {
                    kind = meta.kind,
                    negated = meta.negated == true,
                    earlyReturn = meta.earlyReturn == true,
                    inLoop = meta.inLoop == true,
                    fnNodeId = meta.fnNodeId,
                    loc = cond.loc,
                })
                table.insert(meta.syms, k)
            end
        elseif t == "UnaryExpr" and cond.operator == "not" then
            decomposeCondition(cond.operand, {
                kind = meta.kind,
                negated = not (meta.negated == true),
                earlyReturn = meta.earlyReturn,
                inLoop = meta.inLoop,
                fnNodeId = meta.fnNodeId,
                syms = meta.syms,
            })
        elseif t == "BinaryExpr" then
            local op = cond.operator
            if op == "and" or op == "or" then
                decomposeCondition(cond.left, meta)
                decomposeCondition(cond.right, meta)
            elseif op == "==" or op == "~=" then

                if cond.right and cond.right.type == "String" then
                    local k, nm = symKey(cond.left)
                    addStringOption(k, nm, cond.right.value)
                    if k then table.insert(meta.syms, k) end
                elseif cond.left and cond.left.type == "String" then
                    local k, nm = symKey(cond.right)
                    addStringOption(k, nm, cond.left.value)
                    if k then table.insert(meta.syms, k) end
                end

                if cond.right and cond.right.type == "Boolean" then
                    local k = symKey(cond.left)
                    if k then
                        local neg = (op == "==" and cond.right.value == false) or (op == "~=" and cond.right.value == true)
                        addGuard(k, {
                            kind = meta.kind,
                            negated = neg,
                            earlyReturn = meta.earlyReturn == true,
                            inLoop = meta.inLoop == true,
                            fnNodeId = meta.fnNodeId,
                            loc = cond.loc,
                        })
                        table.insert(meta.syms, k)
                    end
                elseif cond.left and cond.left.type == "Boolean" then
                    local k = symKey(cond.right)
                    if k then
                        local neg = (op == "==" and cond.left.value == false) or (op == "~=" and cond.left.value == true)
                        addGuard(k, {
                            kind = meta.kind,
                            negated = neg,
                            earlyReturn = meta.earlyReturn == true,
                            inLoop = meta.inLoop == true,
                            fnNodeId = meta.fnNodeId,
                            loc = cond.loc,
                        })
                        table.insert(meta.syms, k)
                    end
                end

                local lp = memberPath(cond.left)
                local rp = memberPath(cond.right)
                if rp and rp:sub(1, 13) == "Enum.KeyCode." then
                    local k = symKey(cond.left)
                    table.insert(keyCodeChecks, {
                        keyCode = rp:sub(14),
                        enumPath = rp,
                        comparedPath = lp,
                        comparedKey = k,
                        fnNodeId = meta.fnNodeId,
                        loc = cond.loc,
                    })
                elseif lp and lp:sub(1, 13) == "Enum.KeyCode." then
                    local k = symKey(cond.right)
                    table.insert(keyCodeChecks, {
                        keyCode = lp:sub(14),
                        enumPath = lp,
                        comparedPath = rp,
                        comparedKey = k,
                        fnNodeId = meta.fnNodeId,
                        loc = cond.loc,
                    })
                elseif lp and lp:match("%.KeyCode$") then
                    local rk, rname = symKey(cond.right)
                    if rk then
                        table.insert(keyCodeChecks, {
                            dynamicKeySym = rk,
                            dynamicKeyName = rname,
                            comparedPath = lp,
                            fnNodeId = meta.fnNodeId,
                            loc = cond.loc,
                        })
                        table.insert(meta.syms, rk)
                    end
                end
            end
        end
    end

    local function collectMutatedTargets(block, out)
        if type(block) ~= "table" then return end
        for _, st in ipairs(block.statements or {}) do
            if st.type == "Assign" then
                for _, tgt in ipairs(st.targets or {}) do
                    local k, nm = symKey(tgt)
                    table.insert(out, { key = k, name = nm or memberPath(tgt), loc = st.loc })
                end
            elseif st.type == "CompoundAssign" then
                local k, nm = symKey(st.target)
                table.insert(out, { key = k, name = nm or memberPath(st.target), loc = st.loc })
            elseif st.type == "If" then
                collectMutatedTargets(st.thenBody, out)
                for _, ei in ipairs(st.elseifs or {}) do collectMutatedTargets(ei.body, out) end
                if st.elseBody then collectMutatedTargets(st.elseBody, out) end
            elseif st.type == "While" or st.type == "Repeat" or st.type == "NumericFor" or st.type == "GenericFor" or st.type == "DoBlock" then
                collectMutatedTargets(st.body, out)
            end
        end
    end

    local walkBlock, walkStat, walkExpr

    walkExpr = function(expr, curFnId, inLoop)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "FunctionExpr" then
            walkBlock(expr.body, expr.id, false)
        elseif t == "CallExpr" then
            walkExpr(expr.callee, curFnId, inLoop)
            for _, a in ipairs(expr.args or {}) do walkExpr(a, curFnId, inLoop) end
        elseif t == "MethodCallExpr" then
            walkExpr(expr.object, curFnId, inLoop)
            for _, a in ipairs(expr.args or {}) do walkExpr(a, curFnId, inLoop) end
        elseif t == "Table" then
            for _, e in ipairs(expr.entries or {}) do walkExpr(e.value, curFnId, inLoop) end
        elseif t == "BinaryExpr" then
            walkExpr(expr.left, curFnId, inLoop)
            walkExpr(expr.right, curFnId, inLoop)
        elseif t == "UnaryExpr" then
            walkExpr(expr.operand, curFnId, inLoop)
        elseif t == "IfExpr" then
            local syms = {}
            decomposeCondition(expr.condition, { kind = "if_expr", fnNodeId = curFnId, inLoop = inLoop, syms = syms })
            walkExpr(expr.thenValue, curFnId, inLoop)
            for _, ei in ipairs(expr.elseifs or {}) do
                decomposeCondition(ei.condition, { kind = "elseif_expr", fnNodeId = curFnId, inLoop = inLoop, syms = {} })
                walkExpr(ei.value, curFnId, inLoop)
            end
            walkExpr(expr.elseValue, curFnId, inLoop)
        end
    end

    walkStat = function(stat, curFnId, inLoop)
        if type(stat) ~= "table" then return end
        local t = stat.type
        if t == "If" then
            local isEarly = isEarlyReturnBlock(stat.thenBody) and (#(stat.elseifs or {}) == 0) and (stat.elseBody == nil)
            local syms = {}
            decomposeCondition(stat.condition, {
                kind = "if",
                earlyReturn = isEarly,
                inLoop = inLoop,
                fnNodeId = curFnId,
                syms = syms,
            })
            if isEarly and #syms > 0 then
                table.insert(earlyReturns, { conditionKeys = syms, fnNodeId = curFnId, loc = stat.loc })
            end

            local thenMuts, elseMuts = {}, {}
            collectMutatedTargets(stat.thenBody, thenMuts)
            if stat.elseBody then collectMutatedTargets(stat.elseBody, elseMuts) end
            if #syms > 0 and (#thenMuts > 0 or #elseMuts > 0) then
                table.insert(branchMutations, {
                    conditionKey = syms[1],
                    thenMutates = thenMuts,
                    elseMutates = elseMuts,
                    fnNodeId = curFnId,
                    loc = stat.loc,
                })
            end

            walkBlock(stat.thenBody, curFnId, inLoop)
            for _, ei in ipairs(stat.elseifs or {}) do
                decomposeCondition(ei.condition, { kind = "elseif", inLoop = inLoop, fnNodeId = curFnId, syms = {} })
                walkBlock(ei.body, curFnId, inLoop)
            end
            if stat.elseBody then
                walkBlock(stat.elseBody, curFnId, inLoop)
            end
        elseif t == "While" or t == "Repeat" then
            local syms = {}
            decomposeCondition(stat.condition, {
                kind = string.lower(t),
                inLoop = true,
                fnNodeId = curFnId,
                syms = syms,
            })
            table.insert(loopGuards, {
                loopType = t,
                conditionKeys = syms,
                fnNodeId = curFnId,
                loc = stat.loc,
            })
            walkBlock(stat.body, curFnId, true)
        elseif t == "NumericFor" or t == "GenericFor" then
            walkBlock(stat.body, curFnId, true)
        elseif t == "DoBlock" then
            walkBlock(stat.body, curFnId, inLoop)
        elseif t == "LocalFunction" or t == "FunctionDecl" then
            walkBlock(stat.body, stat.id, false)
        elseif t == "LocalDecl" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v, curFnId, inLoop) end
        elseif t == "Assign" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v, curFnId, inLoop) end
        elseif t == "CallStat" then
            walkExpr(stat.call, curFnId, inLoop)
        elseif t == "Return" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v, curFnId, inLoop) end
        end
    end

    walkBlock = function(block, curFnId, inLoop)
        if type(block) ~= "table" then return end
        for _, st in ipairs(block.statements or {}) do
            walkStat(st, curFnId, inLoop)
        end
    end

    walkBlock(ast, nil, false)

    return {
        booleanGuards = booleanGuards,
        stringOptionSets = stringOptionSets,
        keyCodeChecks = keyCodeChecks,
        loopGuards = loopGuards,
        branchMutations = branchMutations,
        earlyReturns = earlyReturns,
    }
end

return ControlFlow
]=]
    BUNDLE_MODULES["core/intelligence/analysis/callgraph.lua"] = [=[
local CallGraph = {}
CallGraph.__index = CallGraph

local function memberPath(expr)
    if type(expr) ~= "table" then return nil end
    if expr.type == "Identifier" then return expr.name end
    if expr.type == "MemberExpr" then
        local l = memberPath(expr.object)
        return l and (l .. "." .. tostring(expr.property)) or nil
    end
    return nil
end

function CallGraph.new()
    return setmetatable({}, CallGraph)
end

function CallGraph:Analyze(ast, scopeResult, dataflowResult)
    local nodes = {}
    local fnBySymId = {}
    local fnByQualified = {}
    local edges = {}
    local dynamicCalls = {}

    nodes[0] = {
        id = 0,
        name = "<chunk>",
        kind = "chunk",
        params = {},
        parentFnId = nil,
        children = {},
        callees = {},
        callers = {},
        readsSyms = {},
        writesSyms = {},
        setsBoolTo = {},
        isRecursive = false,
    }

    local function registerFn(fnNode, name, kind, symId, parentFnId)
        local paramSyms = {}
        for _, p in ipairs(fnNode.params or {}) do
            if not p.implicit then
                table.insert(paramSyms, { name = p.name, symId = p._symbolId, typeAnnotation = p.typeAnnotation })
            end
        end
        local rec = {
            id = fnNode.id,
            name = name or ("<anonymous@" .. tostring(fnNode.loc and fnNode.loc.line or 0) .. ">"),
            kind = kind,
            symId = symId,
            params = paramSyms,
            isMethod = fnNode.isMethod == true,
            parentFnId = parentFnId or 0,
            loc = fnNode.loc,
            children = {},
            callees = {},
            callers = {},
            readsSyms = {},
            writesSyms = {},
            setsBoolTo = {},
            isRecursive = false,
            node = fnNode,
        }
        nodes[fnNode.id] = rec
        if nodes[rec.parentFnId] then
            table.insert(nodes[rec.parentFnId].children, fnNode.id)
        end
        if symId then
            fnBySymId[symId] = fnNode.id
        end
        if name and name:sub(1, 1) ~= "<" then
            fnByQualified[name] = fnNode.id
        end
        return rec
    end

    local collectFns, collectInExpr

    collectInExpr = function(expr, parentFnId, assignedName, assignedSymId)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "FunctionExpr" then
            registerFn(expr, assignedName, "expr", assignedSymId, parentFnId)
            collectFns(expr.body, expr.id)
        elseif t == "Table" then
            for _, e in ipairs(expr.entries or {}) do
                local ename = (e.kind == "record" and assignedName) and (assignedName .. "." .. e.key) or nil
                collectInExpr(e.value, parentFnId, ename, nil)
            end
        elseif t == "CallExpr" then
            collectInExpr(expr.callee, parentFnId)
            for _, a in ipairs(expr.args or {}) do collectInExpr(a, parentFnId) end
        elseif t == "MethodCallExpr" then
            collectInExpr(expr.object, parentFnId)
            for _, a in ipairs(expr.args or {}) do collectInExpr(a, parentFnId) end
        elseif t == "BinaryExpr" then
            collectInExpr(expr.left, parentFnId)
            collectInExpr(expr.right, parentFnId)
        elseif t == "UnaryExpr" then
            collectInExpr(expr.operand, parentFnId)
        end
    end

    collectFns = function(block, parentFnId)
        if type(block) ~= "table" then return end
        for _, st in ipairs(block.statements or {}) do
            local t = st.type
            if t == "LocalFunction" then
                registerFn(st, st.name, "local_func", st._symbolId, parentFnId)
                collectFns(st.body, st.id)
            elseif t == "FunctionDecl" then
                registerFn(st, st.qualifiedName, "func_decl", st._symbolId, parentFnId)
                collectFns(st.body, st.id)
            elseif t == "LocalDecl" then
                for idx, nrec in ipairs(st.names or {}) do
                    local val = st.values and st.values[idx] or nil
                    if val then
                        collectInExpr(val, parentFnId, nrec.name, nrec._symbolId)
                    end
                end
            elseif t == "Assign" then
                for idx, val in ipairs(st.values or {}) do
                    local tgt = st.targets and st.targets[idx] or nil
                    local tname = tgt and memberPath(tgt) or nil
                    local tsid = (tgt and tgt.type == "Identifier") and scopeResult.nodeToSymbol[tgt.id] or nil
                    collectInExpr(val, parentFnId, tname, tsid)
                end
            elseif t == "CallStat" then
                collectInExpr(st.call, parentFnId)
            elseif t == "Return" then
                for _, v in ipairs(st.values or {}) do collectInExpr(v, parentFnId) end
            elseif t == "If" then
                collectFns(st.thenBody, parentFnId)
                for _, ei in ipairs(st.elseifs or {}) do collectFns(ei.body, parentFnId) end
                if st.elseBody then collectFns(st.elseBody, parentFnId) end
            elseif t == "While" or t == "Repeat" or t == "NumericFor" or t == "GenericFor" or t == "DoBlock" then
                collectFns(st.body, parentFnId)
            end
        end
    end
    collectFns(ast, 0)

    local function addEdge(fromId, toId, calleeName, kind, loc)
        table.insert(edges, {
            fromFnId = fromId,
            toFnId = toId,
            calleeName = calleeName,
            kind = kind,
            loc = loc,
        })
        if nodes[fromId] then
            nodes[fromId].callees[toId] = true
        end
        if nodes[toId] then
            nodes[toId].callers[fromId] = true
        end
    end

    local function resolveCallee(calleeExpr)
        if type(calleeExpr) ~= "table" then return nil, nil, "unknown" end
        if calleeExpr.type == "Identifier" then
            local sid = scopeResult.nodeToSymbol[calleeExpr.id]
            if sid and fnBySymId[sid] then
                return fnBySymId[sid], calleeExpr.name, "direct"
            end

            if sid and dataflowResult and dataflowResult.symbolInfo[sid] then
                for _, ff in ipairs(dataflowResult.symbolInfo[sid].flowsFrom or {}) do
                    if ff.sourceSymId and fnBySymId[ff.sourceSymId] then
                        return fnBySymId[ff.sourceSymId], calleeExpr.name, "indirect"
                    end
                end
            end
            return nil, calleeExpr.name, "external"
        elseif calleeExpr.type == "MemberExpr" then
            local qp = memberPath(calleeExpr)
            if qp and fnByQualified[qp] then
                return fnByQualified[qp], qp, "member_direct"
            end
            return nil, qp, "external"
        end
        return nil, nil, "dynamic"
    end

    local function recordBoolWrite(fnId, targetExpr, rhsExpr)
        local fnRec = nodes[fnId]
        if not fnRec or not targetExpr or not rhsExpr then return end
        local key = nil
        if targetExpr.type == "Identifier" then
            key = scopeResult.nodeToSymbol[targetExpr.id]
        elseif targetExpr.type == "MemberExpr" and targetExpr.object and targetExpr.object.type == "Identifier" then
            local osid = scopeResult.nodeToSymbol[targetExpr.object.id]
            if osid then key = tostring(osid) .. "." .. tostring(targetExpr.property) end
        end
        if not key then return end
        fnRec.writesSyms[key] = true
        fnRec.setsBoolTo[key] = fnRec.setsBoolTo[key] or { trueSeen = false, falseSeen = false, toggled = false }
        if rhsExpr.type == "Boolean" then
            if rhsExpr.value == true then
                fnRec.setsBoolTo[key].trueSeen = true
            else
                fnRec.setsBoolTo[key].falseSeen = true
            end
        elseif rhsExpr.type == "UnaryExpr" and rhsExpr.operator == "not" then
            fnRec.setsBoolTo[key].toggled = true
        end
    end

    local walkBlock, walkStat, walkExpr

    walkExpr = function(expr, curFnId)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "Identifier" then
            local sid = scopeResult.nodeToSymbol[expr.id]
            if sid and nodes[curFnId] then
                nodes[curFnId].readsSyms[sid] = true
            end
        elseif t == "MemberExpr" then
            if expr.object and expr.object.type == "Identifier" then
                local osid = scopeResult.nodeToSymbol[expr.object.id]
                if osid and nodes[curFnId] then
                    nodes[curFnId].readsSyms[tostring(osid) .. "." .. tostring(expr.property)] = true
                end
            end
            walkExpr(expr.object, curFnId)
        elseif t == "CallExpr" then
            local targetId, calleeName, kind = resolveCallee(expr.callee)
            if targetId then
                addEdge(curFnId, targetId, calleeName, kind, expr.loc)
            elseif kind == "dynamic" then
                table.insert(dynamicCalls, { fromFnId = curFnId, calleePath = calleeName, loc = expr.loc })
            end
            walkExpr(expr.callee, curFnId)
            for _, a in ipairs(expr.args or {}) do walkExpr(a, curFnId) end
        elseif t == "MethodCallExpr" then
            local objP = memberPath(expr.object)
            local qm = objP and (objP .. ":" .. tostring(expr.method)) or nil
            local qd = objP and (objP .. "." .. tostring(expr.method)) or nil
            if qm and fnByQualified[qm] then
                addEdge(curFnId, fnByQualified[qm], qm, "method_direct", expr.loc)
            elseif qd and fnByQualified[qd] then
                addEdge(curFnId, fnByQualified[qd], qd, "method_direct", expr.loc)
            end
            walkExpr(expr.object, curFnId)
            for _, a in ipairs(expr.args or {}) do walkExpr(a, curFnId) end
        elseif t == "FunctionExpr" then
            walkBlock(expr.body, expr.id)
        elseif t == "Table" then
            for _, e in ipairs(expr.entries or {}) do
                if e.kind == "computed" and e.key then walkExpr(e.key, curFnId) end
                walkExpr(e.value, curFnId)
            end
        elseif t == "BinaryExpr" then
            walkExpr(expr.left, curFnId)
            walkExpr(expr.right, curFnId)
        elseif t == "UnaryExpr" then
            walkExpr(expr.operand, curFnId)
        elseif t == "IndexExpr" then
            walkExpr(expr.object, curFnId)
            walkExpr(expr.index, curFnId)
        elseif t == "TypeCastExpr" then
            walkExpr(expr.expr, curFnId)
        elseif t == "IfExpr" then
            walkExpr(expr.condition, curFnId)
            walkExpr(expr.thenValue, curFnId)
            for _, ei in ipairs(expr.elseifs or {}) do
                walkExpr(ei.condition, curFnId)
                walkExpr(ei.value, curFnId)
            end
            walkExpr(expr.elseValue, curFnId)
        end
    end

    walkStat = function(stat, curFnId)
        if type(stat) ~= "table" then return end
        local t = stat.type
        if t == "LocalFunction" or t == "FunctionDecl" then
            walkBlock(stat.body, stat.id)
        elseif t == "LocalDecl" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v, curFnId) end
        elseif t == "Assign" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v, curFnId) end
            for idx, tgt in ipairs(stat.targets or {}) do
                local rhs = stat.values and stat.values[idx] or nil
                recordBoolWrite(curFnId, tgt, rhs)
                if tgt.type == "MemberExpr" then walkExpr(tgt.object, curFnId)
                elseif tgt.type == "IndexExpr" then walkExpr(tgt.object, curFnId); walkExpr(tgt.index, curFnId) end
            end
        elseif t == "CompoundAssign" then
            walkExpr(stat.value, curFnId)
            if stat.target and stat.target.type == "Identifier" then
                local sid = scopeResult.nodeToSymbol[stat.target.id]
                if sid and nodes[curFnId] then nodes[curFnId].writesSyms[sid] = true end
            end
        elseif t == "CallStat" then
            walkExpr(stat.call, curFnId)
        elseif t == "Return" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v, curFnId) end
        elseif t == "If" then
            walkExpr(stat.condition, curFnId)
            walkBlock(stat.thenBody, curFnId)
            for _, ei in ipairs(stat.elseifs or {}) do
                walkExpr(ei.condition, curFnId)
                walkBlock(ei.body, curFnId)
            end
            if stat.elseBody then walkBlock(stat.elseBody, curFnId) end
        elseif t == "While" or t == "Repeat" then
            walkExpr(stat.condition, curFnId)
            walkBlock(stat.body, curFnId)
        elseif t == "NumericFor" then
            walkExpr(stat.startExpr, curFnId)
            walkExpr(stat.endExpr, curFnId)
            if stat.stepExpr then walkExpr(stat.stepExpr, curFnId) end
            walkBlock(stat.body, curFnId)
        elseif t == "GenericFor" then
            for _, it in ipairs(stat.iterators or {}) do walkExpr(it, curFnId) end
            walkBlock(stat.body, curFnId)
        elseif t == "DoBlock" then
            walkBlock(stat.body, curFnId)
        end
    end

    walkBlock = function(block, curFnId)
        if type(block) ~= "table" then return end
        for _, st in ipairs(block.statements or {}) do
            walkStat(st, curFnId)
        end
    end
    walkBlock(ast, 0)

    local recursiveFunctions = {}
    local visit = {}
    local function dfs(fnId, stackMap)
        visit[fnId] = 1
        stackMap[fnId] = true
        local rec = nodes[fnId]
        if rec then
            for calleeId in pairs(rec.callees) do
                if stackMap[calleeId] then
                    nodes[calleeId].isRecursive = true
                    recursiveFunctions[calleeId] = true
                elseif visit[calleeId] == nil then
                    dfs(calleeId, stackMap)
                end
            end
        end
        stackMap[fnId] = nil
        visit[fnId] = 2
    end
    for fnId in pairs(nodes) do
        if visit[fnId] == nil then
            dfs(fnId, {})
        end
    end

    local stateWriters = {}
    local sharedStateLinks = {}
    for fnId, rec in pairs(nodes) do
        if fnId ~= 0 then
            for stateKey, flags in pairs(rec.setsBoolTo) do
                stateWriters[stateKey] = stateWriters[stateKey] or { starters = {}, stoppers = {}, togglers = {} }
                if flags.toggled or (flags.trueSeen and flags.falseSeen) then
                    table.insert(stateWriters[stateKey].togglers, fnId)
                elseif flags.trueSeen then
                    table.insert(stateWriters[stateKey].starters, fnId)
                elseif flags.falseSeen then
                    table.insert(stateWriters[stateKey].stoppers, fnId)
                end
            end
        end
    end

    local startStopPairs = {}
    local toggleFunctions = {}
    for stateKey, sw in pairs(stateWriters) do
        if #sw.starters > 0 and #sw.stoppers > 0 then
            table.insert(startStopPairs, {
                stateKey = stateKey,
                startFnId = sw.starters[1],
                startFnName = nodes[sw.starters[1]].name,
                stopFnId = sw.stoppers[1],
                stopFnName = nodes[sw.stoppers[1]].name,
            })
        end
        for _, tid in ipairs(sw.togglers) do
            table.insert(toggleFunctions, {
                stateKey = stateKey,
                fnId = tid,
                fnName = nodes[tid].name,
            })
        end
        if (#sw.starters + #sw.stoppers + #sw.togglers) >= 2 then
            table.insert(sharedStateLinks, {
                stateKey = stateKey,
                functions = sw,
            })
        end
    end

    local configSetters = {}
    for fnId, rec in pairs(nodes) do
        if fnId ~= 0 and #rec.params == 1 and rec.params[1].symId then
            local pSymId = rec.params[1].symId
            local pInfo = dataflowResult and dataflowResult.symbolInfo[pSymId] or nil
            if pInfo and #(pInfo.flowsTo or {}) > 0 then
                for _, flow in ipairs(pInfo.flowsTo) do
                    if flow.kind == "property_write" or flow.kind == "assign" or flow.kind == "table_field_write" then
                        table.insert(configSetters, {
                            fnId = fnId,
                            fnName = rec.name,
                            paramName = rec.params[1].name,
                            paramSymId = pSymId,
                            targetKind = flow.kind,
                            targetProperty = flow.property,
                            targetClass = flow.objectClass,
                            targetSymId = flow.targetSymId,
                            targetFieldKey = flow.targetFieldKey,
                        })
                        break
                    end
                end
            end
        end
    end

    return {
        nodes = nodes,
        edges = edges,
        dynamicCalls = dynamicCalls,
        recursiveFunctions = recursiveFunctions,
        startStopPairs = startStopPairs,
        toggleFunctions = toggleFunctions,
        sharedStateLinks = sharedStateLinks,
        configSetters = configSetters,
        fnBySymId = fnBySymId,
        fnByQualified = fnByQualified,
    }
end

return CallGraph
]=]
    BUNDLE_MODULES["core/intelligence/analysis/sideeffects.lua"] = [=[
local SideEffects = {}
SideEffects.__index = SideEffects

local DYNAMIC_EXEC_NAMES = {
    loadstring = true,
    load = true,
    getfenv = true,
    setfenv = true,
    hookmetamethod = true,
    hookfunction = true,
    replaceclosure = true,
}

local NETWORK_CALL_NAMES = {
    HttpGet = true,
    HttpGetAsync = true,
    HttpPost = true,
    HttpPostAsync = true,
    RequestAsync = true,
    request = true,
    http_request = true,
    FireServer = true,
    InvokeServer = true,
    FireAllClients = true,
    FireClient = true,
}

local UI_CLASSES = {
    ScreenGui = true,
    Frame = true,
    TextButton = true,
    TextLabel = true,
    TextBox = true,
    ScrollingFrame = true,
    ImageLabel = true,
    ImageButton = true,
    UIListLayout = true,
    UIGridLayout = true,
    StarterGui = true,
}

local function memberPath(expr)
    if type(expr) ~= "table" then return nil end
    if expr.type == "Identifier" then return expr.name end
    if expr.type == "MemberExpr" then
        local l = memberPath(expr.object)
        return l and (l .. "." .. tostring(expr.property)) or nil
    end
    return nil
end

function SideEffects.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _robloxKB = deps.RobloxKB,
    }, SideEffects)
end

function SideEffects:Analyze(ast, scopeResult, dataflowResult, callgraphResult, opts)
    opts = type(opts) == "table" and opts or {}
    local rbxKB = opts.RobloxKB or self._robloxKB

    local byFunction = {}
    local allEffects = {}
    local dynamicMarkers = {}

    local function ensureFn(fnId)
        if not byFunction[fnId] then
            byFunction[fnId] = {
                fnId = fnId,
                effects = {},
                flags = {},
                eventsConnected = {},
                instancesCreated = {},
                dynamicMarkers = {},
            }
        end
        return byFunction[fnId]
    end

    local function addEffect(fnId, kind, detail, loc)
        local bucket = ensureFn(fnId)
        local entry = {
            fnId = fnId,
            kind = kind,
            detail = detail,
            loc = loc,
        }
        table.insert(bucket.effects, entry)
        bucket.flags[kind] = true
        table.insert(allEffects, entry)
        if kind == "dynamic_exec" or kind == "unresolved_dynamic" then
            table.insert(bucket.dynamicMarkers, entry)
            table.insert(dynamicMarkers, entry)
        end
    end

    for _, pw in ipairs((dataflowResult and dataflowResult.propertyWrites) or {}) do
        local fnId = pw.fnNodeId or 0
        local targetDesc = tostring(pw.objectClass or pw.objectPath or "object") .. "." .. tostring(pw.property)
        if pw.objectClass and UI_CLASSES[pw.objectClass] then
            addEffect(fnId, "ui_mutation", targetDesc, pw.loc)
        else
            addEffect(fnId, "property_write", targetDesc, pw.loc)
        end
    end

    local walkBlock, walkStat, walkExpr

    walkExpr = function(expr, curFnId)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "CallExpr" then
            local cpath = memberPath(expr.callee)
            local shortName = cpath and (cpath:match("([^%.]+)$") or cpath) or nil
            if cpath == "Instance.new" then
                local cls = (expr.args and expr.args[1] and expr.args[1].type == "String") and expr.args[1].value or "Instance"
                table.insert(ensureFn(curFnId).instancesCreated, cls)
                if UI_CLASSES[cls] then
                    addEffect(curFnId, "ui_mutation", "Instance.new(" .. cls .. ")", expr.loc)
                end
                addEffect(curFnId, "instance_create", cls, expr.loc)
            elseif shortName and DYNAMIC_EXEC_NAMES[shortName] then
                addEffect(curFnId, "dynamic_exec", cpath, expr.loc)
            elseif shortName and NETWORK_CALL_NAMES[shortName] then
                addEffect(curFnId, "network_call", cpath, expr.loc)
            elseif expr.callee and expr.callee.type == "IndexExpr" then
                addEffect(curFnId, "unresolved_dynamic", "computed_call", expr.loc)
            elseif expr.callee and expr.callee.type == "Identifier" then
                local sid = scopeResult.nodeToSymbol[expr.callee.id]
                local sym = sid and scopeResult.symbols[sid] or nil
                if sym and sym.kind == "global" and not (
                    sym.name == "pcall" or sym.name == "xpcall" or sym.name == "pairs" or sym.name == "ipairs"
                    or sym.name == "next" or sym.name == "type" or sym.name == "typeof" or sym.name == "tostring"
                    or sym.name == "tonumber" or sym.name == "print" or sym.name == "warn" or sym.name == "error"
                    or sym.name == "assert" or sym.name == "select" or sym.name == "unpack" or sym.name == "tick"
                    or sym.name == "setmetatable" or sym.name == "getmetatable"
                ) then
                    addEffect(curFnId, "external_call", sym.name, expr.loc)
                end
            end
            walkExpr(expr.callee, curFnId)
            for _, a in ipairs(expr.args or {}) do walkExpr(a, curFnId) end
        elseif t == "MethodCallExpr" then
            local m = expr.method
            local objPath = memberPath(expr.object) or "object"
            if m == "Connect" or m == "Once" or m == "ConnectParallel" then
                table.insert(ensureFn(curFnId).eventsConnected, objPath)
                addEffect(curFnId, "event_connect", objPath .. ":" .. m, expr.loc)
            elseif m == "Disconnect" or m == "DoCleaning" then
                addEffect(curFnId, "event_disconnect", objPath .. ":" .. m, expr.loc)
            elseif m == "Destroy" or m == "Remove" then
                addEffect(curFnId, "instance_destroy", objPath .. ":" .. m, expr.loc)
            elseif NETWORK_CALL_NAMES[m] then
                addEffect(curFnId, "network_call", objPath .. ":" .. m, expr.loc)
            elseif m == "SetCore" or m == "SetCoreGuiEnabled" then
                addEffect(curFnId, "ui_mutation", objPath .. ":" .. m, expr.loc)
            elseif rbxKB then
                local objSid = (expr.object and expr.object.type == "Identifier") and scopeResult.nodeToSymbol[expr.object.id] or nil
                local cls = objSid and dataflowResult and dataflowResult.symbolInfo[objSid] and dataflowResult.symbolInfo[objSid].robloxClass or nil
                if cls then
                    local methInfo = rbxKB:GetMethod(cls, m)
                    if methInfo and methInfo.sideEffect then
                        addEffect(curFnId, methInfo.sideEffect, cls .. ":" .. m, expr.loc)
                    end
                end
            end
            walkExpr(expr.object, curFnId)
            for _, a in ipairs(expr.args or {}) do walkExpr(a, curFnId) end
        elseif t == "FunctionExpr" then
            walkBlock(expr.body, expr.id)
        elseif t == "Table" then
            for _, e in ipairs(expr.entries or {}) do
                if e.kind == "computed" and e.key then walkExpr(e.key, curFnId) end
                walkExpr(e.value, curFnId)
            end
        elseif t == "BinaryExpr" then
            walkExpr(expr.left, curFnId)
            walkExpr(expr.right, curFnId)
        elseif t == "UnaryExpr" then
            walkExpr(expr.operand, curFnId)
        elseif t == "IndexExpr" then
            walkExpr(expr.object, curFnId)
            walkExpr(expr.index, curFnId)
        elseif t == "MemberExpr" then
            walkExpr(expr.object, curFnId)
        elseif t == "IfExpr" then
            walkExpr(expr.condition, curFnId)
            walkExpr(expr.thenValue, curFnId)
            for _, ei in ipairs(expr.elseifs or {}) do
                walkExpr(ei.condition, curFnId)
                walkExpr(ei.value, curFnId)
            end
            walkExpr(expr.elseValue, curFnId)
        end
    end

    walkStat = function(stat, curFnId)
        if type(stat) ~= "table" then return end
        local t = stat.type
        if t == "LocalFunction" or t == "FunctionDecl" then
            ensureFn(stat.id)
            walkBlock(stat.body, stat.id)
        elseif t == "Assign" or t == "CompoundAssign" then
            local targets = (t == "Assign") and (stat.targets or {}) or { stat.target }
            local values = (t == "Assign") and (stat.values or {}) or { stat.value }
            for _, v in ipairs(values) do walkExpr(v, curFnId) end
            for _, tgt in ipairs(targets) do
                if tgt and tgt.type == "Identifier" then
                    local sid = scopeResult.nodeToSymbol[tgt.id]
                    local sym = sid and scopeResult.symbols[sid] or nil
                    if sym and (sym.kind == "global" or sym.captured or curFnId ~= 0) then
                        addEffect(curFnId, "state_mutation", sym.name, stat.loc)
                    end
                elseif tgt and tgt.type == "MemberExpr" then
                    local osid = (tgt.object and tgt.object.type == "Identifier") and scopeResult.nodeToSymbol[tgt.object.id] or nil
                    if osid and dataflowResult and dataflowResult.symbolInfo[osid] and dataflowResult.symbolInfo[osid].valueType == "table" then
                        addEffect(curFnId, "state_mutation", dataflowResult.symbolInfo[osid].name .. "." .. tostring(tgt.property), stat.loc)
                    end
                    walkExpr(tgt.object, curFnId)
                elseif tgt and tgt.type == "IndexExpr" then
                    addEffect(curFnId, "state_mutation", "indexed_mutation", stat.loc)
                    walkExpr(tgt.object, curFnId)
                    walkExpr(tgt.index, curFnId)
                end
            end
        elseif t == "LocalDecl" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v, curFnId) end
        elseif t == "CallStat" then
            walkExpr(stat.call, curFnId)
        elseif t == "Return" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v, curFnId) end
        elseif t == "If" then
            walkExpr(stat.condition, curFnId)
            walkBlock(stat.thenBody, curFnId)
            for _, ei in ipairs(stat.elseifs or {}) do
                walkExpr(ei.condition, curFnId)
                walkBlock(ei.body, curFnId)
            end
            if stat.elseBody then walkBlock(stat.elseBody, curFnId) end
        elseif t == "While" or t == "Repeat" then
            walkExpr(stat.condition, curFnId)
            walkBlock(stat.body, curFnId)
        elseif t == "NumericFor" then
            walkExpr(stat.startExpr, curFnId)
            walkExpr(stat.endExpr, curFnId)
            if stat.stepExpr then walkExpr(stat.stepExpr, curFnId) end
            walkBlock(stat.body, curFnId)
        elseif t == "GenericFor" then
            for _, it in ipairs(stat.iterators or {}) do walkExpr(it, curFnId) end
            walkBlock(stat.body, curFnId)
        elseif t == "DoBlock" then
            walkBlock(stat.body, curFnId)
        end
    end

    walkBlock = function(block, curFnId)
        if type(block) ~= "table" then return end
        ensureFn(curFnId)
        for _, st in ipairs(block.statements or {}) do
            walkStat(st, curFnId)
        end
    end
    walkBlock(ast, 0)

    if callgraphResult and type(callgraphResult.nodes) == "table" then
        for _ = 1, 8 do
            local changed = false
            for fnId, cgNode in pairs(callgraphResult.nodes) do
                local callerFx = ensureFn(fnId)
                for calleeId in pairs(cgNode.callees or {}) do
                    local calleeFx = byFunction[calleeId]
                    if calleeFx then
                        for flag in pairs(calleeFx.flags) do
                            if not callerFx.flags[flag] then
                                callerFx.flags[flag] = true
                                changed = true
                            end
                        end
                    end
                end
            end
            if not changed then break end
        end
    end

    local summaryFlags = {}
    for _, eff in ipairs(allEffects) do
        summaryFlags[eff.kind] = (summaryFlags[eff.kind] or 0) + 1
    end

    return {
        byFunction = byFunction,
        allEffects = allEffects,
        dynamicMarkers = dynamicMarkers,
        summaryFlags = summaryFlags,
        hasDynamicExecution = (summaryFlags.dynamic_exec or 0) > 0,
        hasNetworkCalls = (summaryFlags.network_call or 0) > 0,
        hasUnresolvedDynamic = (summaryFlags.unresolved_dynamic or 0) > 0,
    }
end

return SideEffects
]=]
    BUNDLE_MODULES["core/intelligence/analysis/behavior.lua"] = [=[
local BehaviorDetector = {}
BehaviorDetector.__index = BehaviorDetector

local ROBLOX_PROP_BOUNDS = {
    ["Humanoid.WalkSpeed"] = { min = 0, max = 300, step = 1, default = 16 },
    ["Humanoid.JumpPower"] = { min = 0, max = 300, step = 1, default = 50 },
    ["Humanoid.JumpHeight"] = { min = 0, max = 100, step = 0.5, default = 7.2 },
    ["Humanoid.HipHeight"] = { min = -5, max = 20, step = 0.5, default = 2 },
    ["Humanoid.MaxSlopeAngle"] = { min = 0, max = 89, step = 1, default = 89 },
    ["Camera.FieldOfView"] = { min = 1, max = 120, step = 1, default = 70 },
    ["Workspace.Gravity"] = { min = 0, max = 500, step = 1, default = 196.2 },
    ["Lighting.Brightness"] = { min = 0, max = 10, step = 0.1, default = 2 },
    ["Lighting.ClockTime"] = { min = 0, max = 24, step = 0.25, default = 14 },
    ["Lighting.ExposureCompensation"] = { min = -3, max = 3, step = 0.1, default = 0 },
    ["Lighting.FogEnd"] = { min = 0, max = 100000, step = 100, default = 100000 },
    ["Lighting.FogStart"] = { min = 0, max = 100000, step = 50, default = 0 },
    ["BasePart.Transparency"] = { min = 0, max = 1, step = 0.05, default = 0 },
    ["BasePart.Reflectance"] = { min = 0, max = 1, step = 0.05, default = 0 },
    ["Sound.Volume"] = { min = 0, max = 10, step = 0.1, default = 0.5 },
    ["Sound.PlaybackSpeed"] = { min = 0, max = 5, step = 0.1, default = 1 },
    ["ParticleEmitter.Rate"] = { min = 0, max = 500, step = 5, default = 20 },
    ["ProximityPrompt.HoldDuration"] = { min = 0, max = 10, step = 0.1, default = 0 },
    ["ProximityPrompt.MaxActivationDistance"] = { min = 1, max = 200, step = 1, default = 10 },
}

local MONITOR_EVENTS = {
    Heartbeat = true,
    RenderStepped = true,
    Stepped = true,
    Changed = true,
    HealthChanged = true,
}

local MONITOR_PROPS = {
    Health = true,
    MaxHealth = true,
    MoveDirection = true,
    AssemblyLinearVelocity = true,
    Velocity = true,
    Position = true,
    Magnitude = true,
    Ping = true,
    FPS = true,
}

local function humanize(raw)
    if type(raw) ~= "string" or raw == "" then
        return "Behavior"
    end
    local s = raw:gsub("^.+%.", "")
    s = s:gsub("([a-z0-9])([A-Z])", "%1 %2")
    s = s:gsub("_+", " ")
    s = s:gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
    if #s == 0 then return raw end
    return (s:gsub("(%a)([%w']*)", function(a, b) return string.upper(a) .. b end))
end

local function isOpaqueIdentifier(name)
    if type(name) ~= "string" then return true end
    local clean = name:gsub("^.+%.", "")
    if #clean <= 2 then return true end
    if clean:match("^[a-zA-Z]%d+$") then return true end
    if clean:match("^_[%w]*%d+$") then return true end
    return false
end

local function slugId(prefix, raw)
    local s = tostring(raw or "item"):lower():gsub("[^a-z0-9]+", "_"):gsub("^_+", ""):gsub("_+$", "")
    if s == "" then s = "item" end
    return tostring(prefix) .. "_" .. s
end

local function collectFnFlags(se, fnId)
    local out = {}
    local fx = se and se.byFunction and se.byFunction[fnId]
    if fx and fx.flags then
        for k, v in pairs(fx.flags) do
            if v then table.insert(out, k) end
        end
        table.sort(out)
    end
    return out
end

function BehaviorDetector.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _robloxKB = deps.RobloxKB,
    }, BehaviorDetector)
end

function BehaviorDetector:Detect(bundle, opts)
    opts = type(opts) == "table" and opts or {}
    local ast = bundle.ast
    local sc = bundle.scope
    local df = bundle.dataflow
    local cf = bundle.controlflow
    local cg = bundle.callgraph
    local se = bundle.sideeffects
    local kb = opts.RobloxKB or self._robloxKB

    local behaviors = {}
    local deprecatedApis = {}
    local claimedSyms = {}
    local claimedFields = {}
    local claimedFns = {}
    local claimedPropSinks = {}
    local usedIds = {}

    local function uniqueId(prefix, base)
        local cand = slugId(prefix, base)
        if not usedIds[cand] then
            usedIds[cand] = true
            return cand
        end
        local n = 2
        while usedIds[cand .. "_" .. tostring(n)] do
            n = n + 1
        end
        cand = cand .. "_" .. tostring(n)
        usedIds[cand] = true
        return cand
    end

    local function addBehavior(rec)
        rec.id = rec.id or uniqueId(rec.category or "beh", rec.label or "item")
        rec.evidence = rec.evidence or {}
        rec.assumptions = rec.assumptions or {}
        rec.relatedVars = rec.relatedVars or {}
        rec.relatedFuncs = rec.relatedFuncs or {}
        rec.sideEffects = rec.sideEffects or {}
        table.insert(behaviors, rec)
        return rec
    end

    local function lookupRobloxProp(cls, prop)
        if kb and cls and prop then
            return kb:GetProperty(cls, prop)
        end
        return nil
    end

    local function getBoundsFor(symOrFieldKey, cls, prop, defaultVal)
        local clamp = df.clampConstraints and df.clampConstraints[symOrFieldKey]
        if clamp then
            return { min = clamp.min, max = clamp.max, step = nil, source = "math.clamp" }, false
        end
        if cls and prop then
            local key = cls .. "." .. prop
            local known = ROBLOX_PROP_BOUNDS[key]
            if known then
                local lo = known.min
                local hi = known.max
                if type(defaultVal) == "number" then
                    if defaultVal > hi then hi = math.ceil(defaultVal * 2) end
                    if defaultVal < lo then lo = math.floor(defaultVal) end
                end
                return { min = lo, max = hi, step = known.step, source = "roblox_domain" }, true
            end
        end
        return nil, true
    end

    local stringWritesByKey = {}
    local function recordStringWrite(key, lit)
        if key == nil or type(lit) ~= "string" then return end
        stringWritesByKey[key] = stringWritesByKey[key] or { values = {}, seen = {} }
        if not stringWritesByKey[key].seen[lit] then
            stringWritesByKey[key].seen[lit] = true
            table.insert(stringWritesByKey[key].values, lit)
        end
    end

    local function scanAstExtras(node, curFnId)
        if type(node) ~= "table" then return end
        local t = node.type
        if t == "LocalDecl" then
            for idx, nrec in ipairs(node.names or {}) do
                local v = node.values and node.values[idx]
                if nrec._symbolId and v and v.type == "String" then
                    recordStringWrite(nrec._symbolId, v.value)
                end
                if v then scanAstExtras(v, curFnId) end
            end
        elseif t == "Assign" then
            for idx, tgt in ipairs(node.targets or {}) do
                local v = node.values and node.values[idx]
                if v and v.type == "String" then
                    if tgt.type == "Identifier" then
                        local sid = sc.nodeToSymbol[tgt.id]
                        if sid then recordStringWrite(sid, v.value) end
                    elseif tgt.type == "MemberExpr" and tgt.object and tgt.object.type == "Identifier" then
                        local osid = sc.nodeToSymbol[tgt.object.id]
                        if osid then recordStringWrite(tostring(osid) .. "." .. tostring(tgt.property), v.value) end
                    end
                end
                if v then scanAstExtras(v, curFnId) end
            end
        elseif t == "CallExpr" then

            if kb and node.callee and node.callee.type == "MemberExpr"
                and node.callee.object and node.callee.object.name == "Instance"
                and node.callee.property == "new"
                and node.args and node.args[1] and node.args[1].type == "String"
            then
                local clsName = node.args[1].value
                local cinfo = kb:GetClass(clsName)
                if cinfo and cinfo.deprecated then
                    table.insert(deprecatedApis, {
                        kind = "class",
                        target = clsName,
                        loc = node.loc,
                        message = "Roblox class '" .. clsName .. "' is deprecated.",
                    })
                end
            end
            for _, a in ipairs(node.args or {}) do scanAstExtras(a, curFnId) end
        elseif t == "MethodCallExpr" then
            if kb and node.object and node.object.type == "Identifier" then
                local osid = sc.nodeToSymbol[node.object.id]
                local cls = osid and df.symbolInfo[osid] and df.symbolInfo[osid].robloxClass
                if cls then
                    local minfo = kb:GetMethod(cls, node.method)
                    if minfo and minfo.deprecated then
                        table.insert(deprecatedApis, {
                            kind = "method",
                            target = cls .. ":" .. node.method,
                            loc = node.loc,
                            message = "Roblox method '" .. cls .. ":" .. node.method .. "' is deprecated.",
                        })
                    end
                end
            end
            scanAstExtras(node.object, curFnId)
            for _, a in ipairs(node.args or {}) do scanAstExtras(a, curFnId) end
        elseif t == "Block" then
            for _, st in ipairs(node.statements or {}) do scanAstExtras(st, curFnId) end
        elseif t == "LocalFunction" or t == "FunctionDecl" or t == "FunctionExpr" then
            scanAstExtras(node.body, node.id)
        elseif t == "If" then
            scanAstExtras(node.thenBody, curFnId)
            for _, ei in ipairs(node.elseifs or {}) do scanAstExtras(ei.body, curFnId) end
            if node.elseBody then scanAstExtras(node.elseBody, curFnId) end
        elseif t == "While" or t == "Repeat" or t == "NumericFor" or t == "GenericFor" or t == "DoBlock" then
            scanAstExtras(node.body, curFnId)
        elseif t == "CallStat" then
            scanAstExtras(node.call, curFnId)
        elseif t == "Return" then
            for _, v in ipairs(node.values or {}) do scanAstExtras(v, curFnId) end
        elseif t == "Table" then
            for _, e in ipairs(node.entries or {}) do scanAstExtras(e.value, curFnId) end
        end
    end
    scanAstExtras(ast, 0)

    for _, pw in ipairs(df.propertyWrites or {}) do
        if kb and pw.objectClass and pw.property then
            local pinfo = kb:GetProperty(pw.objectClass, pw.property)
            if pinfo and pinfo.deprecated then
                table.insert(deprecatedApis, {
                    kind = "property",
                    target = pw.objectClass .. "." .. pw.property,
                    loc = pw.loc,
                    message = "Roblox property '" .. pw.objectClass .. "." .. pw.property .. "' is deprecated.",
                })
            end
        end
    end

    local startStopByState = {}
    for _, pair in ipairs(cg.startStopPairs or {}) do
        startStopByState[pair.stateKey] = pair
    end
    local togglerByState = {}
    for _, tog in ipairs(cg.toggleFunctions or {}) do
        togglerByState[tog.stateKey] = togglerByState[tog.stateKey] or {}
        table.insert(togglerByState[tog.stateKey], tog)
    end
    local setterByTargetSym = {}
    local setterByTargetField = {}
    local setterByFnId = {}
    for _, cs in ipairs(cg.configSetters or {}) do
        setterByFnId[cs.fnId] = cs
        if cs.targetSymId then setterByTargetSym[cs.targetSymId] = cs end
        if cs.targetFieldKey then setterByTargetField[cs.targetFieldKey] = cs end
    end

    local chainsBySym = {}
    local chainsByField = {}
    for _, ch in ipairs(df.resolvedChains or {}) do
        if ch.sourceSymId then
            chainsBySym[ch.sourceSymId] = chainsBySym[ch.sourceSymId] or {}
            table.insert(chainsBySym[ch.sourceSymId], ch)
        elseif ch.sourceFieldKey then
            chainsByField[ch.sourceFieldKey] = chainsByField[ch.sourceFieldKey] or {}
            table.insert(chainsByField[ch.sourceFieldKey], ch)
        end
    end

    for key, optSet in pairs(cf.stringOptionSets or {}) do
        local isField = type(key) == "string" and key:find("%.", 1) ~= nil
        local info = (not isField) and df.symbolInfo[key] or nil
        local tf = isField and df.tableFields[key] or nil
        local initVal = (info and info.initialValue) or (tf and tf.initialValue)
        local optsList = {}
        local seen = {}
        if type(initVal) == "string" and initVal ~= "" then
            table.insert(optsList, initVal)
            seen[initVal] = true
        end
        for _, o in ipairs(optSet.options or {}) do
            if not seen[o] then
                table.insert(optsList, o)
                seen[o] = true
            end
        end

        if #optsList >= 2 then
            local sw = stringWritesByKey[key]
            local transitionCount = sw and #sw.values or 0
            local setter = (not isField and setterByTargetSym[key]) or (isField and setterByTargetField[key]) or nil

            local isStateMachine = (transitionCount >= 2) and (not setter) and (#(cf.branchMutations or {}) > 0)
            local cat = isStateMachine and "custom_state_machine" or "finite_option_selection"
            local labelName = optSet.name or (info and info.name) or (tf and tf.ref) or "Mode"

            local ev = {
                { kind = "controlflow_string_options", detail = "Compared against " .. tostring(#optsList) .. " distinct string literals (" .. table.concat(optsList, ", ") .. ")", weight = 35 },
            }
            if type(initVal) == "string" then
                table.insert(ev, { kind = "initial_string_value", detail = "Initialized to '" .. initVal .. "'", weight = 15 })
            end
            if transitionCount >= 2 then
                table.insert(ev, { kind = "state_transitions", detail = "Assigned " .. tostring(transitionCount) .. " distinct state literals across code", weight = 25 })
            end
            if setter then
                table.insert(ev, { kind = "setter_function", detail = "Mutated via setter " .. tostring(setter.fnName) .. "(" .. tostring(setter.paramName) .. ")", weight = 25 })
            end

            local b = addBehavior({
                category = cat,
                subtype = isStateMachine and "state_machine" or "option_selector",
                label = humanize(labelName),
                sourceSymbol = (not isField) and key or nil,
                sourceField = isField and key or nil,
                sourceName = labelName,
                sourceFunc = setter and setter.fnId or nil,
                relatedVars = { labelName },
                relatedFuncs = setter and { setter.fnName } or {},
                valueType = "string",
                defaultValue = type(initVal) == "string" and initVal or optsList[1],
                options = optsList,
                evidence = ev,
                assumptions = isStateMachine and { "Transitions between states appear internally managed; manual override may conflict with state transitions." } or {},
                requiresConfirmation = isStateMachine,
            })
            if not isField then claimedSyms[key] = b.id else claimedFields[key] = b.id end
            if setter then claimedFns[setter.fnId] = b.id end
        end
    end

    local seenKeySyms = {}
    for _, kc in ipairs(cf.keyCodeChecks or {}) do
        if kc.dynamicKeySym and not seenKeySyms[kc.dynamicKeySym] then
            seenKeySyms[kc.dynamicKeySym] = true
            local isField = type(kc.dynamicKeySym) == "string" and kc.dynamicKeySym:find("%.", 1) ~= nil
            local info = (not isField) and df.symbolInfo[kc.dynamicKeySym] or nil
            local tf = isField and df.tableFields[kc.dynamicKeySym] or nil
            local initEnum = (info and info.initialValue) or (tf and tf.initialValue)
            local keyName = (type(initEnum) == "string" and initEnum:match("Enum%.KeyCode%.([%w_]+)$")) or nil
            local varName = kc.dynamicKeyName or (info and info.name) or (tf and tf.ref) or "Keybind"

            local ev = {
                { kind = "keycode_comparison", detail = "Compared against input.KeyCode in input event handler", weight = 45 },
            }
            if keyName then
                table.insert(ev, { kind = "enum_keycode_init", detail = "Initialized to Enum.KeyCode." .. keyName, weight = 35 })
            end

            local b = addBehavior({
                category = "event_driven",
                subtype = "keybind_config",
                label = humanize(varName),
                sourceSymbol = (not isField) and kc.dynamicKeySym or nil,
                sourceField = isField and kc.dynamicKeySym or nil,
                sourceName = varName,
                relatedVars = { varName },
                valueType = "EnumItem",
                defaultValue = keyName or "F",
                loc = kc.loc,
                evidence = ev,
                assumptions = keyName and {} or { "Default Enum.KeyCode value was not statically literal; defaulted to F." },
                requiresConfirmation = false,
            })
            if not isField then claimedSyms[kc.dynamicKeySym] = b.id else claimedFields[kc.dynamicKeySym] = b.id end
        end
    end

    local function inspectBooleanCandidate(key, isField, name, initVal, flowsTo, readsCount, writesCount, loc)
        if (not isField and claimedSyms[key]) or (isField and claimedFields[key]) then return end
        local guards = cf.booleanGuards and cf.booleanGuards[key] or {}
        local pair = startStopByState[key]
        local togglers = togglerByState[key] or {}
        local setter = (not isField and setterByTargetSym[key]) or (isField and setterByTargetField[key]) or nil

        local targetClass, targetProp, propMeta
        for _, fl in ipairs(flowsTo or {}) do
            if fl.kind == "property_write" then
                local pm = lookupRobloxProp(fl.objectClass, fl.property)
                if pm and pm.valueType == "boolean" and pm.canScriptWrite then
                    targetClass, targetProp, propMeta = fl.objectClass, fl.property, pm
                    break
                end
            end
        end

        local hasBehavioralEvidence = (#guards > 0) or (pair ~= nil) or (#togglers > 0) or (setter ~= nil) or (targetProp ~= nil)
        if not hasBehavioralEvidence then

            return
        end

        local ev = {}
        local relatedFuncs = {}
        local sideFx = {}
        if #guards > 0 then
            local hasLoop = false
            local hasEarly = false
            for _, g in ipairs(guards) do
                if g.inLoop then hasLoop = true end
                if g.earlyReturn then hasEarly = true end
            end
            table.insert(ev, {
                kind = "boolean_guard",
                detail = string.format("Controls %d conditional branch(es)%s%s", #guards, hasEarly and " (early-return gate)" or "", hasLoop and " (loop condition)" or ""),
                weight = hasLoop and 40 or 32,
            })
        end
        if pair then
            table.insert(ev, { kind = "start_stop_pair", detail = "Paired lifecycle functions: " .. pair.startFnName .. "() / " .. pair.stopFnName .. "()", weight = 45 })
            table.insert(relatedFuncs, pair.startFnName)
            table.insert(relatedFuncs, pair.stopFnName)
            claimedFns[pair.startFnId] = true
            claimedFns[pair.stopFnId] = true
            for _, fx in ipairs(collectFnFlags(se, pair.startFnId)) do table.insert(sideFx, fx) end
        end
        if #togglers > 0 then
            for _, tog in ipairs(togglers) do
                table.insert(ev, { kind = "toggle_function", detail = "Inverted by function " .. tog.fnName .. "()", weight = 35 })
                table.insert(relatedFuncs, tog.fnName)
                claimedFns[tog.fnId] = true
            end
        end
        if setter then
            table.insert(ev, { kind = "boolean_setter", detail = "Configured via " .. setter.fnName .. "(" .. setter.paramName .. ")", weight = 35 })
            table.insert(relatedFuncs, setter.fnName)
            claimedFns[setter.fnId] = true
        end
        if targetProp then
            table.insert(ev, { kind = "roblox_bool_property", detail = "Flows into writable Roblox boolean property " .. tostring(targetClass) .. "." .. tostring(targetProp), weight = 40 })
        end
        if initVal ~= nil then
            table.insert(ev, { kind = "boolean_init", detail = "Initialized to " .. tostring(initVal), weight = 10 })
        end

        local displayLabel = (isOpaqueIdentifier(name) and targetProp)
            and (humanize(targetClass) .. " " .. humanize(targetProp))
            or humanize(name)

        local b = addBehavior({
            category = "persistent_boolean_state",
            subtype = pair and "start_stop_pair" or (#togglers > 0 and "toggle_fn" or (setter and "setter" or "flag_state")),
            label = displayLabel,
            sourceSymbol = (not isField) and key or nil,
            sourceField = isField and key or nil,
            sourceName = name,
            sourceFunc = pair and pair.startFnId or (setter and setter.fnId) or (#togglers > 0 and togglers[1].fnId) or nil,
            stopFunc = pair and pair.stopFnId or nil,
            relatedVars = { name },
            relatedFuncs = relatedFuncs,
            targetClass = targetClass,
            targetProperty = targetProp,
            targetPropMeta = propMeta,
            valueType = "boolean",
            defaultValue = initVal == true,
            sideEffects = sideFx,
            loc = loc,
            evidence = ev,
            assumptions = (not pair and not setter and #togglers == 0 and not targetProp)
                and { "Boolean variable is guarded by logic, but no explicit setter/start-stop function was found; toggling requires direct state binding." }
                or {},
            requiresConfirmation = false,
        })
        if not isField then claimedSyms[key] = b.id else claimedFields[key] = b.id end
    end

    for sid, info in pairs(df.symbolInfo or {}) do
        if info.kind == "local" or info.kind == "global" then
            if info.valueType == "boolean" or startStopByState[sid] or togglerByState[sid] then
                inspectBooleanCandidate(sid, false, info.name, info.initialValue, info.flowsTo, info.reads, info.mutations, nil)
            end
        end
    end
    for fkey, tf in pairs(df.tableFields or {}) do
        if tf.valueType == "boolean" or startStopByState[fkey] or togglerByState[fkey] then
            inspectBooleanCandidate(fkey, true, tf.ref, tf.initialValue, tf.flowsTo, #tf.reads, #tf.writes, nil)
        end
    end

    local function inspectColorCandidate(key, isField, name, initVal, flowsTo, readsCount, writesCount)
        if (not isField and claimedSyms[key]) or (isField and claimedFields[key]) then return end
        local targetClass, targetProp, propMeta
        for _, fl in ipairs(flowsTo or {}) do
            if fl.kind == "property_write" then
                local pm = lookupRobloxProp(fl.objectClass, fl.property)
                if (pm and pm.valueType == "Color3" and pm.canScriptWrite) or fl.property == "Color" or fl.property == "Ambient" or fl.property == "FillColor" then
                    targetClass, targetProp, propMeta = fl.objectClass, fl.property, pm
                    break
                end
            end
        end
        local setter = (not isField and setterByTargetSym[key]) or (isField and setterByTargetField[key]) or nil
        if not targetProp and not setter and (readsCount or 0) == 0 then return end

        local ev = {
            { kind = "color3_type", detail = "Constructed as Color3 value (" .. tostring(type(initVal) == "table" and initVal.ctor or "Color3") .. ")", weight = 40 },
        }
        if targetProp then
            table.insert(ev, { kind = "roblox_color_property", detail = "Flows into Roblox Color3 property " .. tostring(targetClass) .. "." .. tostring(targetProp), weight = 45 })
        end
        if setter then
            table.insert(ev, { kind = "setter_function", detail = "Configured via " .. setter.fnName .. "(" .. setter.paramName .. ")", weight = 30 })
            claimedFns[setter.fnId] = true
        end

        local b = addBehavior({
            category = "multi_param_config",
            subtype = "color_config",
            label = (isOpaqueIdentifier(name) and targetProp) and (humanize(targetClass) .. " " .. humanize(targetProp)) or humanize(name),
            sourceSymbol = (not isField) and key or nil,
            sourceField = isField and key or nil,
            sourceName = name,
            sourceFunc = setter and setter.fnId or nil,
            relatedVars = { name },
            relatedFuncs = setter and { setter.fnName } or {},
            targetClass = targetClass,
            targetProperty = targetProp,
            targetPropMeta = propMeta,
            valueType = "Color3",
            defaultValue = initVal,
            evidence = ev,
            assumptions = targetProp and {} or { "Color3 value is read in script logic without a direct Roblox Color3 property write." },
            requiresConfirmation = false,
        })
        if not isField then claimedSyms[key] = b.id else claimedFields[key] = b.id end
    end

    for sid, info in pairs(df.symbolInfo or {}) do
        if info.valueType == "Color3" and (info.kind == "local" or info.kind == "global") then
            inspectColorCandidate(sid, false, info.name, info.initialValue, info.flowsTo, info.reads, info.mutations)
        end
    end
    for fkey, tf in pairs(df.tableFields or {}) do
        if tf.valueType == "Color3" then
            inspectColorCandidate(fkey, true, tf.ref, tf.initialValue, tf.flowsTo, #tf.reads, #tf.writes)
        end
    end

    local function inspectNumericCandidate(key, isField, name, initVal, flowsTo, chains, readsCount, writesCount)
        if (not isField and claimedSyms[key]) or (isField and claimedFields[key]) then return end
        local targetClass, targetProp, propMeta, chainTrace, viaFunc, viaFuncId, matchedChain

        for _, ch in ipairs(chains or {}) do
            if ch.targetProperty then
                local pm = lookupRobloxProp(ch.targetClass, ch.targetProperty)
                if (pm and pm.valueType == "number" and pm.canScriptWrite) or (not pm and type(initVal) == "number") then
                    targetClass = ch.targetClass
                    targetProp = ch.targetProperty
                    propMeta = pm
                    chainTrace = ch.trace
                    viaFunc = ch.funcName
                    viaFuncId = ch.funcNodeId
                    matchedChain = ch
                    break
                end
            end
        end

        if not targetProp then
            for _, fl in ipairs(flowsTo or {}) do
                if fl.kind == "property_write" then
                    local pm = lookupRobloxProp(fl.objectClass, fl.property)
                    if (pm and pm.valueType == "number" and pm.canScriptWrite) or (not pm and type(initVal) == "number") then
                        targetClass, targetProp, propMeta = fl.objectClass, fl.property, pm
                        break
                    end
                end
            end
        end

        local propSinkKey = (targetClass and targetProp) and (tostring(targetClass) .. "." .. tostring(targetProp)) or nil
        if propSinkKey and claimedPropSinks[propSinkKey] then
            if not isField then claimedSyms[key] = claimedPropSinks[propSinkKey] else claimedFields[key] = claimedPropSinks[propSinkKey] end
            return
        end

        local setter = (not isField and setterByTargetSym[key]) or (isField and setterByTargetField[key]) or nil
        local clamp = df.clampConstraints and df.clampConstraints[key]

        if not clamp and matchedChain then
            if matchedChain.paramSymId and df.clampConstraints[matchedChain.paramSymId] then
                clamp = df.clampConstraints[matchedChain.paramSymId]
            end
            for _, pid in ipairs(matchedChain.allParamSymIds or {}) do
                if not clamp and df.clampConstraints[pid] then
                    clamp = df.clampConstraints[pid]
                end
            end
        end

        local isMutableTableConfig = isField and ((#((df.tableFields[key] and df.tableFields[key].reads) or {}) > 0) or (#((df.tableFields[key] and df.tableFields[key].writes) or {}) >= 2))
        local hasStrongEvidence = (targetProp ~= nil) or (setter ~= nil) or (clamp ~= nil) or isMutableTableConfig
        if not hasStrongEvidence then

            return
        end

        local bounds, boundsAssumed
        if clamp then
            bounds = { min = clamp.min, max = clamp.max, source = "math.clamp" }
            boundsAssumed = false
        else
            bounds, boundsAssumed = getBoundsFor(key, targetClass, targetProp, initVal)
        end

        local ev = {}
        local assumptions = {}
        local relatedFuncs = {}
        if chainTrace then
            table.insert(ev, { kind = "dataflow_chain", detail = "Data flow trace: " .. chainTrace, weight = 45 })
        elseif targetProp then
            table.insert(ev, { kind = "direct_property_write", detail = "Writes directly to " .. tostring(targetClass or "object") .. "." .. tostring(targetProp), weight = 38 })
        end
        if propMeta then
            table.insert(ev, { kind = "roblox_api_verified", detail = "Verified writable Roblox numeric property (" .. propMeta.owner .. "." .. propMeta.name .. " : " .. propMeta.rawType .. ")", weight = 25 })
        end
        if clamp then
            table.insert(ev, { kind = "explicit_clamp_bounds", detail = string.format("Clamped by math.clamp to [%s, %s]", tostring(clamp.min), tostring(clamp.max)), weight = 25 })
        elseif bounds and boundsAssumed then
            table.insert(assumptions, string.format("Numeric range [%s, %s] inferred from Roblox property domain (no explicit clamp in source).", tostring(bounds.min), tostring(bounds.max)))
        elseif not bounds then
            table.insert(assumptions, "No explicit min/max bounds found in source; numeric Input preferred over bounded Slider unless range is specified.")
        end
        if setter then
            table.insert(ev, { kind = "setter_function", detail = "Mutated via setter " .. setter.fnName .. "(" .. setter.paramName .. ")", weight = 28 })
            table.insert(relatedFuncs, setter.fnName)
            claimedFns[setter.fnId] = true
        end
        if viaFunc then
            table.insert(relatedFuncs, viaFunc)
            if viaFuncId then claimedFns[viaFuncId] = true end
        end
        if matchedChain and matchedChain.allFuncNodeIds then
            for _, fid in ipairs(matchedChain.allFuncNodeIds) do
                claimedFns[fid] = true
            end
        end
        if isMutableTableConfig and not targetProp and not setter then
            table.insert(ev, { kind = "config_table_field", detail = "Numeric field inside configuration table '" .. tostring(name) .. "' read by script logic", weight = 28 })
        end
        if type(initVal) == "number" then
            table.insert(ev, { kind = "numeric_default", detail = "Initial value = " .. tostring(initVal), weight = 10 })
        end

        local displayLabel
        if isOpaqueIdentifier(name) and targetProp then
            displayLabel = humanize(targetProp)
        elseif targetProp and isOpaqueIdentifier(name:gsub("^.+%.", "")) then
            displayLabel = humanize(targetProp)
        else
            displayLabel = humanize(name)
        end

        local b = addBehavior({
            category = "numeric_config",
            subtype = bounds and "bounded_numeric" or "unbounded_numeric",
            label = displayLabel,
            sourceSymbol = (not isField) and key or nil,
            sourceField = isField and key or nil,
            sourceName = name,
            sourceFunc = viaFuncId or (setter and setter.fnId) or nil,
            relatedVars = { name },
            relatedFuncs = relatedFuncs,
            targetClass = targetClass,
            targetProperty = targetProp,
            targetPropMeta = propMeta,
            valueType = "number",
            defaultValue = type(initVal) == "number" and initVal or (bounds and bounds.min or 0),
            bounds = bounds,
            evidence = ev,
            assumptions = assumptions,
            requiresConfirmation = false,
        })
        if not isField then claimedSyms[key] = b.id else claimedFields[key] = b.id end
        if propSinkKey then claimedPropSinks[propSinkKey] = b.id end
    end

    for sid = 1, #(sc.symbols or {}) do
        local info = df.symbolInfo and df.symbolInfo[sid]
        if info and info.valueType == "number" and (info.kind == "local" or info.kind == "global") then
            inspectNumericCandidate(sid, false, info.name, info.initialValue, info.flowsTo, chainsBySym[sid], info.reads, info.mutations)
        end
    end
    for fkey, tf in pairs(df.tableFields or {}) do
        if tf.valueType == "number" then
            inspectNumericCandidate(fkey, true, tf.ref, tf.initialValue, tf.flowsTo, chainsByField[fkey], #tf.reads, #tf.writes)
        end
    end

    for _, cs in ipairs(cg.configSetters or {}) do
        local csPropKey = (cs.targetClass and cs.targetProperty) and (tostring(cs.targetClass) .. "." .. tostring(cs.targetProperty)) or nil
        if not claimedFns[cs.fnId] and not (csPropKey and claimedPropSinks[csPropKey]) then
            local pInfo = df.symbolInfo[cs.paramSymId]
            local propMeta = lookupRobloxProp(cs.targetClass, cs.targetProperty)
            local pType = (propMeta and propMeta.valueType) or (pInfo and pInfo.valueType) or "unknown"
            local clamp = df.clampConstraints and df.clampConstraints[cs.paramSymId]

            if pType == "number" or clamp then
                local bounds, boundsAssumed = getBoundsFor(cs.paramSymId, cs.targetClass, cs.targetProperty, nil)
                if not bounds and clamp then bounds = { min = clamp.min, max = clamp.max, source = "math.clamp" }; boundsAssumed = false end
                local ev = {
                    { kind = "setter_function", detail = "1-parameter setter " .. cs.fnName .. "(" .. cs.paramName .. ") writes to " .. tostring(cs.targetClass or "state") .. "." .. tostring(cs.targetProperty or cs.targetFieldKey or "target"), weight = 45 },
                }
                if propMeta then
                    table.insert(ev, { kind = "roblox_api_verified", detail = "Verified writable Roblox numeric property (" .. propMeta.owner .. "." .. propMeta.name .. ")", weight = 30 })
                end
                if clamp then
                    table.insert(ev, { kind = "explicit_clamp_bounds", detail = string.format("Clamped to [%s, %s]", tostring(clamp.min), tostring(clamp.max)), weight = 25 })
                end
                local lbl = (propMeta and cs.targetProperty) and humanize(cs.targetProperty)
                    or ((isOpaqueIdentifier(cs.fnName) and cs.targetProperty) and humanize(cs.targetProperty))
                    or humanize(cs.fnName:gsub("^[Ss]et_?", ""))

                local linkedDefault = nil
                local linkedVarName = nil
                local fnLow = string.lower(cs.fnName or "")
                local propLow = string.lower(cs.targetProperty or "")
                for sid, sinfo in pairs(df.symbolInfo or {}) do
                    if not claimedSyms[sid] and sinfo.kind == "local" and sinfo.valueType == "number" and type(sinfo.initialValue) == "number" then
                        local vlow = string.lower(sinfo.name or "")
                        if #vlow >= 3 and (fnLow:find(vlow, 1, true) or propLow:find(vlow, 1, true)) then
                            linkedDefault = sinfo.initialValue
                            linkedVarName = sinfo.name
                            claimedSyms[sid] = true
                            table.insert(ev, { kind = "linked_default_var", detail = "Matched initial default variable " .. sinfo.name .. " = " .. tostring(sinfo.initialValue), weight = 10 })
                            break
                        end
                    end
                end

                local resolvedDefault = linkedDefault
                    or (propMeta and ROBLOX_PROP_BOUNDS[cs.targetClass .. "." .. cs.targetProperty] and ROBLOX_PROP_BOUNDS[cs.targetClass .. "." .. cs.targetProperty].default)
                    or (bounds and bounds.min)
                    or 0
                local relVars = { cs.paramName }
                if linkedVarName then table.insert(relVars, linkedVarName) end

                local b = addBehavior({
                    category = "numeric_config",
                    subtype = bounds and "bounded_setter" or "unbounded_setter",
                    label = lbl,
                    sourceFunc = cs.fnId,
                    sourceName = linkedVarName or cs.fnName,
                    relatedVars = relVars,
                    relatedFuncs = { cs.fnName },
                    targetClass = cs.targetClass,
                    targetProperty = cs.targetProperty,
                    targetPropMeta = propMeta,
                    valueType = "number",
                    defaultValue = resolvedDefault,
                    bounds = bounds,
                    evidence = ev,
                    assumptions = boundsAssumed and { "Setter parameter default/bounds inferred from Roblox property domain." } or {},
                    requiresConfirmation = false,
                })
                claimedFns[cs.fnId] = b.id
            elseif pType == "boolean" then
                local b = addBehavior({
                    category = "persistent_boolean_state",
                    subtype = "boolean_setter",
                    label = (isOpaqueIdentifier(cs.fnName) and cs.targetProperty) and humanize(cs.targetProperty) or humanize(cs.fnName:gsub("^[Ss]et_?", "")),
                    sourceFunc = cs.fnId,
                    sourceName = cs.fnName,
                    relatedVars = { cs.paramName },
                    relatedFuncs = { cs.fnName },
                    targetClass = cs.targetClass,
                    targetProperty = cs.targetProperty,
                    targetPropMeta = propMeta,
                    valueType = "boolean",
                    defaultValue = false,
                    evidence = {
                        { kind = "boolean_setter", detail = "1-parameter boolean setter " .. cs.fnName .. "(" .. cs.paramName .. ")", weight = 50 },
                        propMeta and { kind = "roblox_api_verified", detail = "Verified writable Roblox boolean property", weight = 30 } or { kind = "state_target", detail = "Mutates internal boolean state", weight = 20 },
                    },
                    assumptions = {},
                    requiresConfirmation = false,
                })
                claimedFns[cs.fnId] = b.id
            elseif pType == "string" then
                local b = addBehavior({
                    category = "string_config",
                    subtype = "string_setter",
                    label = (isOpaqueIdentifier(cs.fnName) and cs.targetProperty) and humanize(cs.targetProperty) or humanize(cs.fnName:gsub("^[Ss]et_?", "")),
                    sourceFunc = cs.fnId,
                    sourceName = cs.fnName,
                    relatedVars = { cs.paramName },
                    relatedFuncs = { cs.fnName },
                    targetClass = cs.targetClass,
                    targetProperty = cs.targetProperty,
                    targetPropMeta = propMeta,
                    valueType = "string",
                    defaultValue = "",
                    evidence = {
                        { kind = "string_setter", detail = "1-parameter string setter " .. cs.fnName .. "(" .. cs.paramName .. ")", weight = 50 },
                    },
                    assumptions = {},
                    requiresConfirmation = false,
                })
                claimedFns[cs.fnId] = b.id
            end
        end
    end

    local function inspectStringCandidate(key, isField, name, initVal, flowsTo, readsCount)
        if (not isField and claimedSyms[key]) or (isField and claimedFields[key]) then return end
        local targetClass, targetProp, propMeta
        for _, fl in ipairs(flowsTo or {}) do
            if fl.kind == "property_write" then
                local pm = lookupRobloxProp(fl.objectClass, fl.property)
                if pm and pm.valueType == "string" and pm.canScriptWrite then
                    targetClass, targetProp, propMeta = fl.objectClass, fl.property, pm
                    break
                end
            end
        end
        local setter = (not isField and setterByTargetSym[key]) or (isField and setterByTargetField[key]) or nil
        local isTableConfig = isField and (readsCount or 0) > 0
        if not targetProp and not setter and not isTableConfig then return end

        local ev = {}
        if targetProp then
            table.insert(ev, { kind = "roblox_string_property", detail = "Flows into writable Roblox string property " .. tostring(targetClass) .. "." .. tostring(targetProp), weight = 45 })
        end
        if setter then
            table.insert(ev, { kind = "setter_function", detail = "Configured via " .. setter.fnName .. "(" .. setter.paramName .. ")", weight = 35 })
            claimedFns[setter.fnId] = true
        end
        if isTableConfig and not targetProp then
            table.insert(ev, { kind = "config_table_field", detail = "String field in config table read by script logic", weight = 30 })
        end
        local b = addBehavior({
            category = "string_config",
            subtype = targetProp and "property_string" or "config_string",
            label = (isOpaqueIdentifier(name) and targetProp) and humanize(targetProp) or humanize(name),
            sourceSymbol = (not isField) and key or nil,
            sourceField = isField and key or nil,
            sourceName = name,
            sourceFunc = setter and setter.fnId or nil,
            relatedVars = { name },
            relatedFuncs = setter and { setter.fnName } or {},
            targetClass = targetClass,
            targetProperty = targetProp,
            targetPropMeta = propMeta,
            valueType = "string",
            defaultValue = type(initVal) == "string" and initVal or "",
            evidence = ev,
            assumptions = {},
            requiresConfirmation = false,
        })
        if not isField then claimedSyms[key] = b.id else claimedFields[key] = b.id end
    end

    for sid, info in pairs(df.symbolInfo or {}) do
        if info.valueType == "string" and (info.kind == "local" or info.kind == "global") then
            inspectStringCandidate(sid, false, info.name, info.initialValue, info.flowsTo, info.reads)
        end
    end
    for fkey, tf in pairs(df.tableFields or {}) do
        if tf.valueType == "string" then
            inspectStringCandidate(fkey, true, tf.ref, tf.initialValue, tf.flowsTo, #tf.reads)
        end
    end

    for fnId, fnRec in pairs(cg.nodes or {}) do
        if fnId ~= 0 and not claimedFns[fnId] and fnRec.kind ~= "expr" and fnRec.name:sub(1, 1) ~= "<" then
            local fx = se.byFunction and se.byFunction[fnId]
            local flags = fx and fx.flags or {}
            local flagList = collectFnFlags(se, fnId)
            local hasSideEffects = (#flagList > 0)
            local rets = df.functionReturnValues and df.functionReturnValues[fnId] or {}
            local paramCount = #(fnRec.params or {})

            if paramCount >= 2 and (flags.property_write or flags.state_mutation or flags.action or flags.instance_create) then

                local pnames = {}
                for _, p in ipairs(fnRec.params) do table.insert(pnames, p.name) end
                local b = addBehavior({
                    category = "multi_param_config",
                    subtype = "multi_param_function",
                    label = humanize(fnRec.name),
                    sourceFunc = fnId,
                    sourceName = fnRec.name,
                    relatedVars = pnames,
                    relatedFuncs = { fnRec.name },
                    params = fnRec.params,
                    sideEffects = flagList,
                    loc = fnRec.loc,
                    evidence = {
                        { kind = "multi_param_signature", detail = "Accepts " .. tostring(paramCount) .. " parameters (" .. table.concat(pnames, ", ") .. ") with side effects: " .. table.concat(flagList, ", "), weight = 55 },
                    },
                    assumptions = { "Multi-parameter function requires composite input or custom control." },
                    requiresConfirmation = true,
                })
                claimedFns[fnId] = b.id
            elseif paramCount == 0 and hasSideEffects and not flags.dynamic_exec and not flags.unresolved_dynamic then

                local ev = {
                    { kind = "zero_arg_side_effects", detail = "Zero-parameter function executing side effects: " .. table.concat(flagList, ", "), weight = 55 },
                }
                if flags.network_call then
                    table.insert(ev, { kind = "network_action", detail = "Invokes remote/network operation", weight = 15 })
                end
                if flags.property_write or flags.instance_create or flags.instance_destroy or flags.action then
                    table.insert(ev, { kind = "world_or_instance_effect", detail = "Directly alters Roblox instances or properties", weight = 25 })
                end
                local b = addBehavior({
                    category = "one_shot_action",
                    subtype = flags.network_call and "network_action" or "action",
                    label = humanize(fnRec.name),
                    sourceFunc = fnId,
                    sourceName = fnRec.name,
                    relatedFuncs = { fnRec.name },
                    sideEffects = flagList,
                    loc = fnRec.loc,
                    evidence = ev,
                    assumptions = flags.network_call and { "Action triggers a network call; explicit user confirmation recommended." } or {},
                    requiresConfirmation = flags.network_call == true,
                })
                claimedFns[fnId] = b.id
            elseif paramCount == 0 and (not hasSideEffects) and #rets > 0 then

                local retType = rets[1].valueType or "unknown"
                local retClass = rets[1].robloxClass

                if retType ~= "Instance" and retType ~= "function" then
                    local b = addBehavior({
                        category = "read_only_status",
                        subtype = "status_getter",
                        label = humanize(fnRec.name:gsub("^[Gg]et_?", "")),
                        sourceFunc = fnId,
                        sourceName = fnRec.name,
                        relatedFuncs = { fnRec.name },
                        valueType = retType,
                        targetClass = retClass,
                        loc = fnRec.loc,
                        evidence = {
                            { kind = "pure_getter", detail = "Side-effect-free getter returning runtime " .. tostring(retType) .. " value", weight = 65 },
                        },
                        assumptions = {},
                        requiresConfirmation = false,
                    })
                    claimedFns[fnId] = b.id
                end
            end
        end
    end

    for fnId, fx in pairs(se.byFunction or {}) do
        for _, evTarget in ipairs(fx.eventsConnected or {}) do
            local evShort = evTarget:match("([^%.]+)$") or evTarget
            local isMonitorEvent = MONITOR_EVENTS[evShort] == true
            local fnNode = cg.nodes and cg.nodes[fnId]

            local isReadOnlyMonitor = isMonitorEvent
                and (not fx.flags.property_write)
                and (not fx.flags.instance_create)
                and (not fx.flags.instance_destroy)
                and (not fx.flags.network_call)

            if isReadOnlyMonitor then
                addBehavior({
                    category = "resource_monitoring",
                    subtype = "event_monitor",
                    label = humanize(evShort) .. " Monitor",
                    sourceFunc = fnId ~= 0 and fnId or nil,
                    sourceName = evTarget,
                    relatedFuncs = (fnNode and fnId ~= 0) and { fnNode.name } or {},
                    sideEffects = { "event_connect" },
                    evidence = {
                        { kind = "monitoring_event_loop", detail = "Connects observer callback to " .. evTarget .. " without mutating Roblox world properties", weight = 65 },
                    },
                    assumptions = { "Read-only observer detected; suitable for live status display rather than mutating control." },
                    requiresConfirmation = false,
                })
            elseif evShort ~= "InputBegan" and evShort ~= "InputEnded" then
                addBehavior({
                    category = "event_driven",
                    subtype = "event_listener",
                    label = humanize(evShort) .. " Listener",
                    sourceFunc = fnId ~= 0 and fnId or nil,
                    sourceName = evTarget,
                    relatedFuncs = (fnNode and fnId ~= 0) and { fnNode.name } or {},
                    sideEffects = collectFnFlags(se, fnId),
                    evidence = {
                        { kind = "event_connection", detail = "Registers event handler on " .. evTarget, weight = 60 },
                    },
                    assumptions = { "Event-driven behavior runs automatically when " .. evTarget .. " fires." },
                    requiresConfirmation = false,
                })
            end
        end
    end

    for _, dm in ipairs(se.dynamicMarkers or {}) do
        addBehavior({
            category = "unknown_behavior",
            subtype = dm.kind,
            label = "Unresolved Dynamic (" .. tostring(dm.detail or dm.kind) .. ")",
            sourceFunc = dm.fnId ~= 0 and dm.fnId or nil,
            sourceName = tostring(dm.detail or dm.kind),
            sideEffects = { dm.kind },
            loc = dm.loc,
            evidence = {
                { kind = dm.kind, detail = "Static analysis detected dynamic/unresolved behavior: " .. tostring(dm.detail), weight = 20 },
            },
            assumptions = {
                "Dynamic execution or computed call cannot be statically verified.",
                "Developer review and explicit confirmation required before any binding.",
            },
            requiresConfirmation = true,
        })
    end

    for fnId, fnRec in pairs(cg.nodes or {}) do
        if fnId ~= 0 and not claimedFns[fnId] and fnRec.kind ~= "expr" and fnRec.name:sub(1, 1) ~= "<" then
            local flagList = collectFnFlags(se, fnId)
            if #flagList > 0 then
                addBehavior({
                    category = "unknown_behavior",
                    subtype = "unclassified_function",
                    label = humanize(fnRec.name),
                    sourceFunc = fnId,
                    sourceName = fnRec.name,
                    relatedFuncs = { fnRec.name },
                    params = fnRec.params,
                    sideEffects = flagList,
                    loc = fnRec.loc,
                    evidence = {
                        { kind = "observed_mutations", detail = "Custom function '" .. fnRec.name .. "' performs: " .. table.concat(flagList, ", "), weight = 25 },
                    },
                    assumptions = { "Unfamiliar custom pattern; behavior semantics could not be conclusively mapped without developer confirmation." },
                    requiresConfirmation = true,
                })
                claimedFns[fnId] = true
            end
        end
    end

    local categoryCounts = {}
    for _, b in ipairs(behaviors) do
        categoryCounts[b.category] = (categoryCounts[b.category] or 0) + 1
    end

    return {
        behaviors = behaviors,
        categoryCounts = categoryCounts,
        deprecatedApis = deprecatedApis,
        totalDetected = #behaviors,
    }
end

return BehaviorDetector
]=]
    BUNDLE_MODULES["core/intelligence/analysis/confidence.lua"] = [=[
local ConfidenceEngine = {}
ConfidenceEngine.__index = ConfidenceEngine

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

    if behavior.targetPropMeta and behavior.targetPropMeta.canScriptWrite then
        rawScore = rawScore + 10
        table.insert(breakdown, { kind = "api_write_verified", delta = 10, detail = "Target property confirmed writable in Roblox API metadata" })
    end
    if behavior.sourceFunc and (behavior.sourceSymbol or behavior.sourceField) then
        rawScore = rawScore + 8
        table.insert(breakdown, { kind = "dual_var_func_binding", delta = 8, detail = "Both state variable and controlling function resolved" })
    end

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
]=]
    BUNDLE_MODULES["core/intelligence/analysis/mapper.lua"] = [=[
local ControlMapper = {}
ControlMapper.__index = ControlMapper

local CLASS_TO_GROUP = {
    Humanoid = "Character",
    Player = "Character",
    Model = "Character",
    BasePart = "World",
    Part = "World",
    MeshPart = "World",
    Workspace = "World",
    Camera = "Camera",
    Lighting = "Lighting",
    Sound = "Audio",
    SoundService = "Audio",
    ParticleEmitter = "Visuals",
    Highlight = "Visuals",
    BillboardGui = "Visuals",
    ScreenGui = "Interface",
    Frame = "Interface",
    TextLabel = "Interface",
    TextButton = "Interface",
    TextBox = "Interface",
    UserInputService = "Input",
    ContextActionService = "Input",
    RemoteEvent = "Network",
    RemoteFunction = "Network",
    ProximityPrompt = "Interaction",
    ClickDetector = "Interaction",
    VehicleSeat = "Vehicle",
}

local CATEGORY_TO_GROUP = {
    persistent_boolean_state = "Controls",
    numeric_config = "Tuning",
    string_config = "Configuration",
    finite_option_selection = "Modes",
    one_shot_action = "Actions",
    event_driven = "Input",
    read_only_status = "Status",
    resource_monitoring = "Monitoring",
    multi_param_config = "Advanced",
    custom_state_machine = "State Machine",
    unknown_behavior = "Review Required",
}

local function resolveGroup(behavior)
    if behavior.targetClass and CLASS_TO_GROUP[behavior.targetClass] then
        return CLASS_TO_GROUP[behavior.targetClass]
    end
    if behavior.subtype == "color_config" then
        return "Visuals"
    end
    if behavior.subtype == "keybind_config" then
        return "Input"
    end
    return CATEGORY_TO_GROUP[behavior.category] or "General"
end

local function buildExplanation(behavior, controlType)
    local parts = {}
    for _, ev in ipairs(behavior.evidence or {}) do
        if ev.detail and ev.detail ~= "" then
            table.insert(parts, ev.detail)
        end
    end
    local reason = (#parts > 0) and table.concat(parts, "; ") or ("Detected " .. tostring(behavior.category))
    return string.format("Mapped to %s (%s): %s.", tostring(controlType), tostring(behavior.category), reason)
end

function ControlMapper.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _confidence = deps.Confidence,
    }, ControlMapper)
end

function ControlMapper:SelectControl(behavior)
    local cat = behavior.category
    local sub = behavior.subtype

    if cat == "persistent_boolean_state" then
        return "Toggle", {
            default = behavior.defaultValue == true,
        }
    elseif cat == "numeric_config" then
        if behavior.bounds and type(behavior.bounds.min) == "number" and type(behavior.bounds.max) == "number" and behavior.bounds.max > behavior.bounds.min then
            local lo = behavior.bounds.min
            local hi = behavior.bounds.max
            local def = type(behavior.defaultValue) == "number" and behavior.defaultValue or lo
            if def < lo then lo = def end
            if def > hi then hi = def end
            local step = behavior.bounds.step
            if not step then
                local span = hi - lo
                if span <= 2 then step = 0.05
                elseif span <= 20 then step = 0.5
                elseif span <= 500 then step = 1
                else step = 10 end
            end
            return "Slider", {
                min = lo,
                max = hi,
                step = step,
                default = def,
                boundsSource = behavior.bounds.source,
            }
        else

            return "Input", {
                numeric = true,
                default = tostring(behavior.defaultValue or 0),
                placeholder = "Enter number",
            }
        end
    elseif cat == "finite_option_selection" then
        local opts = behavior.options or {}
        return "Dropdown", {
            options = opts,
            default = behavior.defaultValue or opts[1] or "",
            multi = false,
        }
    elseif cat == "string_config" then
        return "Input", {
            numeric = false,
            default = tostring(behavior.defaultValue or ""),
            placeholder = "Enter text",
        }
    elseif cat == "one_shot_action" then
        return "Button", {
            action = true,
        }
    elseif cat == "read_only_status" or cat == "resource_monitoring" then
        return "Paragraph", {
            readOnly = true,
            content = "Monitors " .. tostring(behavior.sourceName or behavior.label or "runtime state"),
        }
    elseif cat == "event_driven" then
        if sub == "keybind_config" then
            return "Keybind", {
                default = tostring(behavior.defaultValue or "F"),
            }
        end
        return "Paragraph", {
            readOnly = true,
            content = "Event listener on " .. tostring(behavior.sourceName or "event"),
        }
    elseif cat == "multi_param_config" then
        if sub == "color_config" then
            return "ColorPicker", {
                default = behavior.defaultValue or { ctor = "Color3.fromRGB", args = { 255, 255, 255 } },
            }
        end
        return "Custom", {
            params = behavior.params or {},
            requiresCustomEditor = true,
        }
    elseif cat == "custom_state_machine" then
        return "Custom", {
            states = behavior.options or {},
            default = behavior.defaultValue,
            requiresCustomEditor = true,
        }
    else
        return "Custom", {
            requiresCustomEditor = true,
            unknown = true,
        }
    end
end

function ControlMapper:BuildBinding(behavior, controlType, cg)
    local fnName = nil
    local stopFnName = nil
    if behavior.sourceFunc and cg and cg.nodes and cg.nodes[behavior.sourceFunc] then
        fnName = cg.nodes[behavior.sourceFunc].name
    end
    if behavior.stopFunc and cg and cg.nodes and cg.nodes[behavior.stopFunc] then
        stopFnName = cg.nodes[behavior.stopFunc].name
    end

    local kind = "state_var"
    if controlType == "Paragraph" then
        kind = "read_only"
    elseif controlType == "Custom" then
        kind = "manual_custom"
    elseif fnName and stopFnName then
        kind = "start_stop_pair"
    elseif fnName and controlType == "Button" then
        kind = "action_call"
    elseif fnName and behavior.subtype == "toggle_fn" then
        kind = "toggle_call"
    elseif fnName then
        kind = "setter_call"
    elseif behavior.sourceField then
        kind = "table_field"
    elseif behavior.targetClass and behavior.targetProperty then
        kind = "property_target"
    end

    return {
        kind = kind,
        varName = behavior.sourceSymbol and behavior.sourceName or nil,
        fieldRef = behavior.sourceField and behavior.sourceName or nil,
        funcName = fnName,
        stopFuncName = stopFnName,
        targetClass = behavior.targetClass,
        targetProperty = behavior.targetProperty,
        readOnly = (controlType == "Paragraph"),
    }
end

function ControlMapper:MapAll(behaviorResult, callgraphResult, opts)
    opts = type(opts) == "table" and opts or {}
    local confEngine = self._confidence
    local mappings = {}
    local controlCounts = {}
    local tierCounts = {
        auto_generate = 0,
        generate_with_review = 0,
        preview_required = 0,
        no_auto_binding = 0,
    }

    for idx, beh in ipairs((behaviorResult and behaviorResult.behaviors) or {}) do
        local controlType, cfg = self:SelectControl(beh)
        local eval = confEngine and confEngine:Evaluate(beh, controlType, opts) or {
            score = 50,
            tier = "preview_required",
            decision = { score = 50, tier = "preview_required", autoGenerate = false, requiresReview = true, previewRequired = true, allowAutoBind = false },
            breakdown = {},
            unresolvedAssumptions = beh.assumptions or {},
            validationStatus = "needs_review",
            securityNotice = "Static confidence measures structural evidence only and does not guarantee script safety.",
        }

        local binding = self:BuildBinding(beh, controlType, callgraphResult)
        local srcRefs = {}
        if beh.loc then
            table.insert(srcRefs, { line = beh.loc.line, col = beh.loc.col })
        end

        local mapping = {
            id = "ctl_" .. tostring(idx) .. "_" .. tostring(beh.id),
            behaviorId = beh.id,
            behaviorCategory = beh.category,
            control = controlType,
            title = beh.label or ("Control " .. tostring(idx)),
            group = resolveGroup(beh),
            explanation = buildExplanation(beh, controlType),
            sourceRefs = srcRefs,
            relatedVars = beh.relatedVars or {},
            relatedFuncs = beh.relatedFuncs or {},
            targetClass = beh.targetClass,
            targetProperty = beh.targetProperty,
            config = cfg,
            binding = binding,
            confidence = eval.score,
            policyTier = eval.tier,
            decision = eval.decision,
            confidenceBreakdown = eval.breakdown,
            evidence = beh.evidence or {},
            unresolvedAssumptions = eval.unresolvedAssumptions or {},
            validationStatus = eval.validationStatus,
            securityNotice = eval.securityNotice,
            order = idx * 10,
            enabled = eval.decision.allowAutoBind == true,
            manualOverride = false,
        }

        table.insert(mappings, mapping)
        controlCounts[controlType] = (controlCounts[controlType] or 0) + 1
        tierCounts[eval.tier] = (tierCounts[eval.tier] or 0) + 1
    end

    return {
        mappings = mappings,
        controlCounts = controlCounts,
        tierCounts = tierCounts,
        totalMapped = #mappings,
    }
end

return ControlMapper
]=]
    BUNDLE_MODULES["core/intelligence/init.lua"] = [=[
local IntelligenceEngine = {}
IntelligenceEngine.__index = IntelligenceEngine

local DEFAULT_MAX_CACHE = 32
local DEFAULT_MAX_TOKENS = 40000
local DEFAULT_MAX_NODES = 25000

local function fallbackHash(str)

    local h1 = 2166136261
    local h2 = 5381
    for i = 1, #str do
        local b = string.byte(str, i)
        h1 = ((h1 * 16777619) + b) % 4294967296
        h2 = ((h2 * 33) + b) % 4294967296
    end
    return string.format("%08x%08x_%d", h1, h2, #str)
end

local function nowClock()
    if type(os) == "table" and type(os.clock) == "function" then
        return os.clock()
    end
    if type(tick) == "function" then
        return tick()
    end
    return 0
end

local function buildRelationshipGraphs(sc, df, cg)
    local fnNodes = {}
    local fnEdges = {}
    for fnId, rec in pairs((cg and cg.nodes) or {}) do
        if fnId ~= 0 then
            table.insert(fnNodes, {
                id = fnId,
                name = rec.name,
                kind = rec.kind,
                paramCount = #(rec.params or {}),
                isRecursive = rec.isRecursive == true,
                line = rec.loc and rec.loc.line or 0,
            })
        end
    end
    table.sort(fnNodes, function(a, b) return (a.line or 0) < (b.line or 0) end)

    for _, edge in ipairs((cg and cg.edges) or {}) do
        local fromNode = cg.nodes and cg.nodes[edge.fromFnId]
        local toNode = cg.nodes and cg.nodes[edge.toFnId]
        table.insert(fnEdges, {
            from = fromNode and fromNode.name or "<chunk>",
            to = toNode and toNode.name or tostring(edge.calleeName),
            kind = edge.kind,
            line = edge.loc and edge.loc.line or 0,
        })
    end

    local varNodes = {}
    local varEdges = {}
    for sid, info in pairs((df and df.symbolInfo) or {}) do
        if info.kind == "local" or info.kind == "param" then
            table.insert(varNodes, {
                id = sid,
                name = info.name,
                kind = info.kind,
                valueType = info.valueType,
                robloxClass = info.robloxClass,
                captured = info.captured == true,
                reads = info.reads or 0,
                mutations = info.mutations or 0,
            })
            for _, fl in ipairs(info.flowsTo or {}) do
                table.insert(varEdges, {
                    from = info.name,
                    to = fl.targetName or fl.paramName or fl.targetRef or (tostring(fl.objectClass or fl.objectPath or "object") .. "." .. tostring(fl.property or "?")),
                    kind = fl.kind,
                })
            end
        end
    end
    table.sort(varNodes, function(a, b) return (a.id or 0) < (b.id or 0) end)

    return {
        functionGraph = { nodes = fnNodes, edges = fnEdges },
        variableGraph = { nodes = varNodes, edges = varEdges },
        resolvedChains = (df and df.resolvedChains) or {},
    }
end

function IntelligenceEngine.new(deps)
    deps = type(deps) == "table" and deps or {}
    local kb = deps.RobloxKB
    if not kb and deps.RobloxKnowledge then
        kb = deps.RobloxKnowledge.new({ ApiData = deps.ApiData })
    end
    local conf = deps.Confidence or (deps.ConfidenceEngine and deps.ConfidenceEngine.new())
    local mapper = deps.Mapper or (deps.ControlMapper and deps.ControlMapper.new({ Confidence = conf }))

    return setmetatable({
        _lexer = deps.Lexer,
        _astParserCls = deps.AstParser,
        _scopeCls = deps.ScopeAnalyzer,
        _dataflowCls = deps.DataFlow,
        _controlflowCls = deps.ControlFlow,
        _callgraphCls = deps.CallGraph,
        _sideeffectsCls = deps.SideEffects,
        _behaviorCls = deps.BehaviorDetector,
        _confidence = conf,
        _mapper = mapper,
        _robloxKB = kb,
        _security = deps.Security,
        _maxCache = deps.MaxCacheEntries or DEFAULT_MAX_CACHE,
        _cache = {},
        _cacheOrder = {},
        _stats = {
            analyses = 0,
            cacheHits = 0,
            cacheMisses = 0,
            cancellations = 0,
        },
    }, IntelligenceEngine)
end

function IntelligenceEngine:HashSource(source)
    local s = tostring(source or "")
    if self._security then
        local fn = self._security.Sha256Normalized or self._security.Sha256
        if type(fn) == "function" then
            local ok, digest = pcall(fn, s)
            if ok and type(digest) == "string" and #digest == 64 then
                return digest
            end
        end
    end
    return fallbackHash(s)
end

function IntelligenceEngine:_cacheGet(key)
    local entry = self._cache[key]
    if not entry then return nil end

    for i, k in ipairs(self._cacheOrder) do
        if k == key then
            table.remove(self._cacheOrder, i)
            break
        end
    end
    table.insert(self._cacheOrder, key)
    return entry
end

function IntelligenceEngine:_cachePut(key, value)
    if self._cache[key] == nil then
        while #self._cacheOrder >= self._maxCache do
            local oldest = table.remove(self._cacheOrder, 1)
            if oldest then self._cache[oldest] = nil end
        end
        table.insert(self._cacheOrder, key)
    end
    self._cache[key] = value
end

function IntelligenceEngine:ClearCache()
    self._cache = {}
    self._cacheOrder = {}
end

function IntelligenceEngine:GetStats()
    return {
        analyses = self._stats.analyses,
        cacheHits = self._stats.cacheHits,
        cacheMisses = self._stats.cacheMisses,
        cancellations = self._stats.cancellations,
        cachedEntries = #self._cacheOrder,
        maxCache = self._maxCache,
        kbVersion = self._robloxKB and self._robloxKB:GetVersion() or nil,
    }
end

function IntelligenceEngine:Analyze(source, opts)
    opts = type(opts) == "table" and opts or {}
    local t0 = nowClock()
    self._stats.analyses = self._stats.analyses + 1

    if type(source) ~= "string" then
        return {
            ok = false,
            partial = false,
            cacheHit = false,
            error = "Source must be a string",
            syntaxErrors = { { line = 1, col = 1, message = "Source must be a string" } },
            mappings = {},
            behaviors = {},
        }
    end

    local sourceHash = self:HashSource(source)
    if not opts.bypassCache then
        local cached = self:_cacheGet(sourceHash)
        if cached then
            self._stats.cacheHits = self._stats.cacheHits + 1
            local clone = {}
            for k, v in pairs(cached) do clone[k] = v end
            clone.cacheHit = true
            clone.elapsedMs = math.floor(((nowClock() - t0) * 1000) * 100 + 0.5) / 100
            return clone
        end
    end
    self._stats.cacheMisses = self._stats.cacheMisses + 1

    local isCancelled = type(opts.isCancelled) == "function" and opts.isCancelled or nil
    local timeoutSec = tonumber(opts.timeoutSeconds) or 5.0
    local diagnostics = {}

    local function checkAbort(stageName)
        if isCancelled and isCancelled() then
            self._stats.cancellations = self._stats.cancellations + 1
            table.insert(diagnostics, { level = "warn", stage = stageName, message = "Analysis cancelled by caller." })
            return true, "cancelled"
        end
        if timeoutSec > 0 and (nowClock() - t0) > timeoutSec then
            table.insert(diagnostics, { level = "warn", stage = stageName, message = "Analysis exceeded time budget (" .. tostring(timeoutSec) .. "s)." })
            return true, "timeout"
        end
        return false, nil
    end

    local parser = self._astParserCls.new({
        Lexer = self._lexer,
        MaxTokens = opts.maxTokens or DEFAULT_MAX_TOKENS,
        MaxNodes = opts.maxNodes or DEFAULT_MAX_NODES,
    })
    local parsed = parser:Parse(source)
    local syntaxErrors = parsed.errors or {}
    local isPartial = (parsed.partial == true) or (#syntaxErrors > 0)

    if #syntaxErrors > 0 then
        table.insert(diagnostics, {
            level = "error",
            stage = "parser",
            message = tostring(#syntaxErrors) .. " syntax error(s) detected; downstream analysis marked partial.",
        })
    end

    if not parsed.ast then
        return {
            ok = false,
            partial = true,
            cacheHit = false,
            sourceHash = sourceHash,
            elapsedMs = math.floor(((nowClock() - t0) * 1000) * 100 + 0.5) / 100,
            syntaxErrors = syntaxErrors,
            diagnostics = diagnostics,
            mappings = {},
            behaviors = {},
            security = {
                requiresExplicitApproval = true,
                staticDisclaimer = "Static analysis failed before AST completion; do not execute unverified source.",
            },
        }
    end

    local aborted, abortReason = checkAbort("parser")
    local sc, df, cf, cg, se, beh, mapped

    if not aborted then

        sc = self._scopeCls.new():Analyze(parsed.ast)
        aborted, abortReason = checkAbort("scope")
    end

    if not aborted then

        df = self._dataflowCls.new({ RobloxKB = self._robloxKB }):Analyze(parsed.ast, sc, { RobloxKB = self._robloxKB })
        aborted, abortReason = checkAbort("dataflow")
    end

    if not aborted then

        cf = self._controlflowCls.new():Analyze(parsed.ast, sc, df)
        cg = self._callgraphCls.new():Analyze(parsed.ast, sc, df)
        se = self._sideeffectsCls.new({ RobloxKB = self._robloxKB }):Analyze(parsed.ast, sc, df, cg, { RobloxKB = self._robloxKB })
        aborted, abortReason = checkAbort("semantic")
    end

    if not aborted then

        beh = self._behaviorCls.new({ RobloxKB = self._robloxKB }):Detect({
            ast = parsed.ast,
            scope = sc,
            dataflow = df,
            controlflow = cf,
            callgraph = cg,
            sideeffects = se,
        }, { RobloxKB = self._robloxKB })

        mapped = self._mapper:MapAll(beh, cg, {
            partialAnalysis = isPartial,
        })
    else
        isPartial = true
        beh = { behaviors = {}, categoryCounts = {}, deprecatedApis = {}, totalDetected = 0 }
        mapped = { mappings = {}, controlCounts = {}, tierCounts = {}, totalMapped = 0 }
    end

    local graphs = buildRelationshipGraphs(sc, df, cg)
    local elapsedMs = math.floor(((nowClock() - t0) * 1000) * 100 + 0.5) / 100

    local report = {
        ok = (not aborted) and (#syntaxErrors == 0),
        partial = isPartial,
        aborted = aborted == true,
        abortReason = abortReason,
        cacheHit = false,
        sourceHash = sourceHash,
        elapsedMs = elapsedMs,
        kbVersion = self._robloxKB and self._robloxKB:GetVersion() or nil,
        parserStats = parsed.stats,
        syntaxErrors = syntaxErrors,
        diagnostics = diagnostics,
        deprecatedApis = beh.deprecatedApis or {},
        ast = opts.includeAst and parsed.ast or nil,
        scope = sc,
        dataflow = df,
        controlflow = cf,
        callgraph = cg,
        sideeffects = se,
        behaviors = beh.behaviors or {},
        behaviorCategories = beh.categoryCounts or {},
        mappings = mapped.mappings or {},
        controlCounts = mapped.controlCounts or {},
        tierCounts = mapped.tierCounts or {},
        graphs = graphs,
        summary = {
            name = opts.name or "Analyzed Script",
            totalBehaviors = beh.totalDetected or 0,
            totalControls = mapped.totalMapped or 0,
            autoGenerateCount = (mapped.tierCounts and mapped.tierCounts.auto_generate) or 0,
            reviewCount = (mapped.tierCounts and mapped.tierCounts.generate_with_review) or 0,
            previewCount = (mapped.tierCounts and mapped.tierCounts.preview_required) or 0,
            blockedCount = (mapped.tierCounts and mapped.tierCounts.no_auto_binding) or 0,
            deprecatedApiCount = #(beh.deprecatedApis or {}),
            syntaxErrorCount = #syntaxErrors,
        },
        security = {
            hasDynamicExecution = se and se.hasDynamicExecution == true or false,
            hasNetworkCalls = se and se.hasNetworkCalls == true or false,
            hasUnresolvedDynamic = se and se.hasUnresolvedDynamic == true or false,
            requiresExplicitApproval = true,
            staticDisclaimer = "Static analysis never executes source code and does not guarantee runtime safety.",
        },
    }

    if not aborted then
        self:_cachePut(sourceHash, report)
    end

    return report
end

return IntelligenceEngine
]=]
    BUNDLE_MODULES["core/intelligence/analysis/multimodule.lua"] = [=[
local MultiModuleAnalyzer = {}
MultiModuleAnalyzer.__index = MultiModuleAnalyzer

local function normalizeModKey(raw)
    local s = tostring(raw or ""):gsub("\\", "/"):gsub("^%./", ""):gsub("%.luau?$", "")
    return string.lower(s)
end

local function baseName(path)
    local norm = normalizeModKey(path)
    return norm:match("([^/]+)$") or norm
end

local function memberPath(expr)
    if type(expr) ~= "table" then return nil end
    if expr.type == "Identifier" then return expr.name end
    if expr.type == "MemberExpr" then
        local l = memberPath(expr.object)
        return l and (l .. "." .. tostring(expr.property)) or nil
    elseif expr.type == "MethodCallExpr" then
        local l = memberPath(expr.object)
        if l and (expr.method == "FindFirstChild" or expr.method == "WaitForChild")
            and expr.args and expr.args[1] and expr.args[1].type == "String"
        then
            return l .. "." .. expr.args[1].value
        end
    end
    return nil
end

local function extractRequireTarget(callExpr)
    if type(callExpr) ~= "table" or callExpr.type ~= "CallExpr" then return nil end
    if not (callExpr.callee and callExpr.callee.type == "Identifier" and callExpr.callee.name == "require") then
        return nil
    end
    local arg = callExpr.args and callExpr.args[1]
    if not arg then
        return { kind = "dynamic", raw = "<empty>", loc = callExpr.loc }
    end
    if arg.type == "String" then
        return { kind = "string", raw = arg.value, candidate = arg.value, loc = callExpr.loc }
    end
    local mp = memberPath(arg)
    if mp then

        local tail = mp:match("([^%.]+)$") or mp
        local rel = mp:gsub("^script%.Parent%.", ""):gsub("^script%.", ""):gsub("%.", "/")
        return { kind = "instance_path", raw = mp, candidate = rel, tail = tail, loc = callExpr.loc }
    end
    return { kind = "dynamic", raw = "<dynamic>", loc = callExpr.loc }
end

local function resolveModuleName(reqInfo, availableMap, availableByBase)
    if not reqInfo or reqInfo.kind == "dynamic" then
        return nil
    end
    local norm = normalizeModKey(reqInfo.candidate)
    if availableMap[norm] then
        return availableMap[norm]
    end
    local b = baseName(reqInfo.tail or reqInfo.candidate)
    if availableByBase[b] then
        return availableByBase[b]
    end
    return nil
end

local function extractModuleExportsAndRequires(ast, sc)
    local requires = {}
    local exports = {
        returnKind = "none",
        returnSymId = nil,
        returnName = nil,
        functions = {},
        fields = {},
    }

    local tableMembersBySym = {}
    local function ensureTbl(sid)
        if not tableMembersBySym[sid] then
            tableMembersBySym[sid] = { functions = {}, fields = {} }
        end
        return tableMembersBySym[sid]
    end

    local walkBlock, walkStat, walkExpr

    walkExpr = function(expr, assignedName, assignedSymId)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "CallExpr" then
            local req = extractRequireTarget(expr)
            if req then
                table.insert(requires, {
                    localName = assignedName,
                    symId = assignedSymId,
                    target = req,
                })
            end
            walkExpr(expr.callee)
            for _, a in ipairs(expr.args or {}) do walkExpr(a) end
        elseif t == "MethodCallExpr" then
            walkExpr(expr.object)
            for _, a in ipairs(expr.args or {}) do walkExpr(a) end
        elseif t == "Table" then
            for _, e in ipairs(expr.entries or {}) do
                if assignedSymId and e.kind == "record" and type(e.key) == "string" then
                    local tbl = ensureTbl(assignedSymId)
                    if e.value and e.value.type == "FunctionExpr" then
                        tbl.functions[e.key] = { name = e.key, params = e.value.params or {}, loc = e.loc }
                    else
                        tbl.fields[e.key] = { name = e.key, valueType = e.value and e.value.type or "unknown", loc = e.loc }
                    end
                end
                walkExpr(e.value)
            end
        elseif t == "FunctionExpr" then
            walkBlock(expr.body)
        elseif t == "BinaryExpr" then
            walkExpr(expr.left); walkExpr(expr.right)
        elseif t == "UnaryExpr" then
            walkExpr(expr.operand)
        end
    end

    walkStat = function(stat, depth)
        if type(stat) ~= "table" then return end
        local t = stat.type
        if t == "LocalDecl" then
            for idx, nrec in ipairs(stat.names or {}) do
                local val = stat.values and stat.values[idx]
                if val then
                    walkExpr(val, nrec.name, nrec._symbolId)
                end
            end
        elseif t == "FunctionDecl" then
            if stat.target and stat.target.type == "MemberExpr" and stat.target.object and stat.target.object.type == "Identifier" then
                local osid = sc.nodeToSymbol[stat.target.object.id]
                if osid then
                    local tbl = ensureTbl(osid)
                    tbl.functions[stat.target.property] = {
                        name = stat.target.property,
                        params = stat.params or {},
                        isMethod = stat.isMethod == true,
                        loc = stat.loc,
                    }
                end
            end
            walkBlock(stat.body, depth + 1)
        elseif t == "LocalFunction" then
            walkBlock(stat.body, depth + 1)
        elseif t == "Assign" then
            for idx, tgt in ipairs(stat.targets or {}) do
                local val = stat.values and stat.values[idx]
                if tgt.type == "MemberExpr" and tgt.object and tgt.object.type == "Identifier" then
                    local osid = sc.nodeToSymbol[tgt.object.id]
                    if osid then
                        local tbl = ensureTbl(osid)
                        if val and val.type == "FunctionExpr" then
                            tbl.functions[tgt.property] = { name = tgt.property, params = val.params or {}, loc = stat.loc }
                        else
                            tbl.fields[tgt.property] = { name = tgt.property, valueType = val and val.type or "unknown", loc = stat.loc }
                        end
                    end
                end
                if val then walkExpr(val) end
            end
        elseif t == "CallStat" then
            walkExpr(stat.call)
        elseif t == "Return" and depth == 0 then
            local retVal = stat.values and stat.values[1]
            if retVal then
                if retVal.type == "Identifier" then
                    local rsid = sc.nodeToSymbol[retVal.id]
                    exports.returnKind = "symbol"
                    exports.returnSymId = rsid
                    exports.returnName = retVal.name
                    if rsid and tableMembersBySym[rsid] then
                        exports.functions = tableMembersBySym[rsid].functions
                        exports.fields = tableMembersBySym[rsid].fields
                    end
                elseif retVal.type == "Table" then
                    exports.returnKind = "inline_table"
                    for _, e in ipairs(retVal.entries or {}) do
                        if e.kind == "record" and type(e.key) == "string" then
                            if e.value and e.value.type == "FunctionExpr" then
                                exports.functions[e.key] = { name = e.key, params = e.value.params or {}, loc = e.loc }
                            else
                                exports.fields[e.key] = { name = e.key, valueType = e.value and e.value.type or "unknown", loc = e.loc }
                            end
                        end
                    end
                elseif retVal.type == "FunctionExpr" then
                    exports.returnKind = "function"
                end
            end
            for _, v in ipairs(stat.values or {}) do walkExpr(v) end
        elseif t == "If" then
            walkExpr(stat.condition)
            walkBlock(stat.thenBody, depth + 1)
            for _, ei in ipairs(stat.elseifs or {}) do
                walkExpr(ei.condition); walkBlock(ei.body, depth + 1)
            end
            if stat.elseBody then walkBlock(stat.elseBody, depth + 1) end
        elseif t == "While" or t == "Repeat" or t == "NumericFor" or t == "GenericFor" or t == "DoBlock" then
            walkBlock(stat.body, depth + 1)
        end
    end

    walkBlock = function(block, depth)
        if type(block) ~= "table" then return end
        for _, st in ipairs(block.statements or {}) do
            walkStat(st, depth or 0)
        end
    end

    walkBlock(ast, 0)
    return exports, requires
end

local function scanCrossModuleUsage(ast, sc, reqVarToMod)
    local crossCalls = {}
    local fieldReads = {}
    local fieldWrites = {}

    local walkBlock, walkStat, walkExpr

    walkExpr = function(expr)
        if type(expr) ~= "table" then return end
        local t = expr.type
        if t == "CallExpr" then
            if expr.callee and expr.callee.type == "MemberExpr"
                and expr.callee.object and expr.callee.object.type == "Identifier"
            then
                local sid = sc.nodeToSymbol[expr.callee.object.id]
                local targetMod = sid and reqVarToMod[sid]
                if targetMod then
                    table.insert(crossCalls, {
                        toModule = targetMod,
                        exportName = expr.callee.property,
                        argCount = #(expr.args or {}),
                        loc = expr.loc,
                    })
                end
            end
            walkExpr(expr.callee)
            for _, a in ipairs(expr.args or {}) do walkExpr(a) end
        elseif t == "MethodCallExpr" then
            if expr.object and expr.object.type == "Identifier" then
                local sid = sc.nodeToSymbol[expr.object.id]
                local targetMod = sid and reqVarToMod[sid]
                if targetMod then
                    table.insert(crossCalls, {
                        toModule = targetMod,
                        exportName = expr.method,
                        isMethod = true,
                        argCount = #(expr.args or {}),
                        loc = expr.loc,
                    })
                end
            end
            walkExpr(expr.object)
            for _, a in ipairs(expr.args or {}) do walkExpr(a) end
        elseif t == "MemberExpr" then
            if expr.object and expr.object.type == "Identifier" then
                local sid = sc.nodeToSymbol[expr.object.id]
                local targetMod = sid and reqVarToMod[sid]
                if targetMod then
                    table.insert(fieldReads, {
                        toModule = targetMod,
                        field = expr.property,
                        loc = expr.loc,
                    })
                end
            end
            walkExpr(expr.object)
        elseif t == "FunctionExpr" then
            walkBlock(expr.body)
        elseif t == "Table" then
            for _, e in ipairs(expr.entries or {}) do walkExpr(e.value) end
        elseif t == "BinaryExpr" then
            walkExpr(expr.left); walkExpr(expr.right)
        elseif t == "UnaryExpr" then
            walkExpr(expr.operand)
        elseif t == "IndexExpr" then
            walkExpr(expr.object); walkExpr(expr.index)
        elseif t == "IfExpr" then
            walkExpr(expr.condition); walkExpr(expr.thenValue); walkExpr(expr.elseValue)
        end
    end

    walkStat = function(stat)
        if type(stat) ~= "table" then return end
        local t = stat.type
        if t == "Assign" or t == "CompoundAssign" then
            local targets = (t == "Assign") and (stat.targets or {}) or { stat.target }
            local values = (t == "Assign") and (stat.values or {}) or { stat.value }
            for _, v in ipairs(values) do walkExpr(v) end
            for _, tgt in ipairs(targets) do
                if tgt and tgt.type == "MemberExpr" and tgt.object and tgt.object.type == "Identifier" then
                    local sid = sc.nodeToSymbol[tgt.object.id]
                    local targetMod = sid and reqVarToMod[sid]
                    if targetMod then
                        table.insert(fieldWrites, {
                            toModule = targetMod,
                            field = tgt.property,
                            loc = stat.loc,
                        })
                    end
                end
            end
        elseif t == "LocalDecl" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v) end
        elseif t == "LocalFunction" or t == "FunctionDecl" then
            walkBlock(stat.body)
        elseif t == "CallStat" then
            walkExpr(stat.call)
        elseif t == "Return" then
            for _, v in ipairs(stat.values or {}) do walkExpr(v) end
        elseif t == "If" then
            walkExpr(stat.condition)
            walkBlock(stat.thenBody)
            for _, ei in ipairs(stat.elseifs or {}) do walkExpr(ei.condition); walkBlock(ei.body) end
            if stat.elseBody then walkBlock(stat.elseBody) end
        elseif t == "While" or t == "Repeat" or t == "NumericFor" or t == "GenericFor" or t == "DoBlock" then
            walkBlock(stat.body)
        end
    end

    walkBlock = function(block)
        if type(block) ~= "table" then return end
        for _, st in ipairs(block.statements or {}) do walkStat(st) end
    end
    walkBlock(ast)
    return crossCalls, fieldReads, fieldWrites
end

function MultiModuleAnalyzer.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _engine = deps.IntelligenceEngine,
    }, MultiModuleAnalyzer)
end

function MultiModuleAnalyzer:AnalyzeProject(modulesMap, opts)
    opts = type(opts) == "table" and opts or {}
    local engine = self._engine
    if not engine or type(modulesMap) ~= "table" then
        return {
            ok = false,
            error = "IntelligenceEngine and modules map are required",
            modules = {},
            edges = {},
            cycles = {},
            missingModules = {},
        }
    end

    local moduleNames = {}
    local availableMap = {}
    local availableByBase = {}
    for modName in pairs(modulesMap) do
        table.insert(moduleNames, modName)
        local norm = normalizeModKey(modName)
        availableMap[norm] = modName
        local b = baseName(modName)
        if not availableByBase[b] then
            availableByBase[b] = modName
        end
    end
    table.sort(moduleNames)

    local moduleReports = {}
    local exportsByMod = {}
    local requiresByMod = {}
    local edges = {}
    local adj = {}
    local missingModules = {}
    local partialProject = false

    for _, modName in ipairs(moduleNames) do
        adj[modName] = {}
        local src = modulesMap[modName]
        local rep = engine:Analyze(src, {
            name = modName,
            includeAst = true,
            bypassCache = true,
        })
        moduleReports[modName] = rep
        if rep.partial or not rep.ok then
            partialProject = true
        end

        if rep.ast and rep.scope then
            local exps, reqs = extractModuleExportsAndRequires(rep.ast, rep.scope)
            exportsByMod[modName] = exps
            requiresByMod[modName] = reqs

            for _, req in ipairs(reqs) do
                local resolved = resolveModuleName(req.target, availableMap, availableByBase)
                if resolved then
                    req.resolvedModule = resolved
                    table.insert(edges, {
                        from = modName,
                        to = resolved,
                        rawRequire = req.target.raw,
                        kind = req.target.kind,
                        loc = req.target.loc,
                    })
                    table.insert(adj[modName], resolved)
                else
                    partialProject = true
                    table.insert(missingModules, {
                        fromModule = modName,
                        rawRequire = req.target.raw,
                        kind = req.target.kind,
                        loc = req.target.loc,
                    })
                end
            end
        else
            exportsByMod[modName] = { returnKind = "none", functions = {}, fields = {} }
            requiresByMod[modName] = {}
        end
    end

    local cycles = {}
    local color = {}
    local pathStack = {}
    local seenCycleSig = {}

    local function dfs(u)
        color[u] = 1
        table.insert(pathStack, u)
        for _, v in ipairs(adj[u] or {}) do
            if color[v] == 1 then
                local cyc = {}
                local start = false
                for _, node in ipairs(pathStack) do
                    if node == v then start = true end
                    if start then table.insert(cyc, node) end
                end
                table.insert(cyc, v)
                local sig = table.concat(cyc, "->")
                if not seenCycleSig[sig] then
                    seenCycleSig[sig] = true
                    table.insert(cycles, {
                        path = cyc,
                        description = table.concat(cyc, " -> "),
                    })
                end
            elseif not color[v] then
                dfs(v)
            end
        end
        table.remove(pathStack)
        color[u] = 2
    end

    for _, modName in ipairs(moduleNames) do
        if not color[modName] then
            dfs(modName)
        end
    end

    local crossModuleCalls = {}
    local sharedAccess = {}

    local function ensureShared(ownerMod, field)
        local key = ownerMod .. "." .. field
        if not sharedAccess[key] then
            sharedAccess[key] = {
                key = key,
                ownerModule = ownerMod,
                field = field,
                readers = {},
                writers = {},
                _seenR = {},
                _seenW = {},
            }
        end
        return sharedAccess[key]
    end

    for _, modName in ipairs(moduleNames) do
        local rep = moduleReports[modName]
        if rep and rep.ast and rep.scope then
            local reqVarToMod = {}
            for _, req in ipairs(requiresByMod[modName] or {}) do
                if req.symId and req.resolvedModule then
                    reqVarToMod[req.symId] = req.resolvedModule
                end
            end
            local calls, reads, writes = scanCrossModuleUsage(rep.ast, rep.scope, reqVarToMod)
            for _, c in ipairs(calls) do
                local targetExp = exportsByMod[c.toModule]
                local exportedMatch = targetExp and targetExp.functions and targetExp.functions[c.exportName] ~= nil
                table.insert(crossModuleCalls, {
                    fromModule = modName,
                    toModule = c.toModule,
                    exportName = c.exportName,
                    verifiedExport = exportedMatch,
                    argCount = c.argCount,
                    loc = c.loc,
                })
            end
            for _, r in ipairs(reads) do
                local sh = ensureShared(r.toModule, r.field)
                if not sh._seenR[modName] then
                    sh._seenR[modName] = true
                    table.insert(sh.readers, modName)
                end
            end
            for _, w in ipairs(writes) do
                local sh = ensureShared(w.toModule, w.field)
                if not sh._seenW[modName] then
                    sh._seenW[modName] = true
                    table.insert(sh.writers, modName)
                end
            end
        end
    end

    local sharedState = {}
    for _, sh in pairs(sharedAccess) do

        local participants = {}
        local seenP = {}
        for _, m in ipairs(sh.readers) do if not seenP[m] then seenP[m] = true; table.insert(participants, m) end end
        for _, m in ipairs(sh.writers) do if not seenP[m] then seenP[m] = true; table.insert(participants, m) end end
        if #participants >= 2 or #sh.writers >= 1 then
            table.insert(sharedState, {
                ownerModule = sh.ownerModule,
                field = sh.field,
                readers = sh.readers,
                writers = sh.writers,
                participants = participants,
            })
        end
    end
    table.sort(sharedState, function(a, b) return (a.ownerModule .. "." .. a.field) < (b.ownerModule .. "." .. b.field) end)

    local duplicateBehaviors = {}
    local seenTargetProp = {}
    local groupedControls = {}

    for _, modName in ipairs(moduleNames) do
        local rep = moduleReports[modName]
        for _, m in ipairs((rep and rep.mappings) or {}) do
            local grp = m.group or "General"
            groupedControls[grp] = groupedControls[grp] or {}
            table.insert(groupedControls[grp], {
                module = modName,
                mapping = m,
            })

            if m.targetClass and m.targetProperty and m.control ~= "Paragraph" then
                local pk = m.targetClass .. "." .. m.targetProperty
                if seenTargetProp[pk] and seenTargetProp[pk].module ~= modName then
                    table.insert(duplicateBehaviors, {
                        target = pk,
                        firstModule = seenTargetProp[pk].module,
                        firstControl = seenTargetProp[pk].title,
                        secondModule = modName,
                        secondControl = m.title,
                    })
                elseif not seenTargetProp[pk] then
                    seenTargetProp[pk] = { module = modName, title = m.title }
                end
            end
        end
    end

    local moduleSummaries = {}
    for _, modName in ipairs(moduleNames) do
        local rep = moduleReports[modName]
        local exp = exportsByMod[modName] or { functions = {}, fields = {} }
        local expFns, expFields = {}, {}
        for fn in pairs(exp.functions or {}) do table.insert(expFns, fn) end
        for fl in pairs(exp.fields or {}) do table.insert(expFields, fl) end
        table.sort(expFns); table.sort(expFields)
        moduleSummaries[modName] = {
            name = modName,
            ok = rep and rep.ok == true,
            partial = rep and rep.partial == true,
            exportedFunctions = expFns,
            exportedFields = expFields,
            controls = rep and #(rep.mappings or {}) or 0,
            behaviors = rep and #(rep.behaviors or {}) or 0,
        }
    end

    return {
        ok = (#cycles == 0) and (#missingModules == 0) and (not partialProject),
        partial = partialProject or (#missingModules > 0),
        moduleCount = #moduleNames,
        modules = moduleSummaries,
        reports = moduleReports,
        edges = edges,
        cycles = cycles,
        missingModules = missingModules,
        crossModuleCalls = crossModuleCalls,
        sharedState = sharedState,
        duplicateBehaviors = duplicateBehaviors,
        semanticGroups = groupedControls,
    }
end

return MultiModuleAnalyzer
]=]
    BUNDLE_MODULES["core/smart_analyzer.lua"] = [=[
local SmartAnalyzer = {}
SmartAnalyzer.__index = SmartAnalyzer

local NUMERIC_PROPERTY_SPECS = {
    jumppower = { label = "Jump Power", min = 0, max = 300, step = 1, default = 50 },
    jumpheight = { label = "Jump Height", min = 0, max = 100, step = 0.5, default = 7.2 },
    walkspeed = { label = "Walk Speed", min = 0, max = 300, step = 1, default = 16 },
    fieldofview = { label = "Field of View", min = 30, max = 120, step = 1, default = 70 },
    gravity = { label = "Gravity", min = 0, max = 400, step = 1, default = 196.2 },
    clocktime = { label = "Clock Time", min = 0, max = 24, step = 0.5, default = 12 },
    brightness = { label = "Brightness", min = 0, max = 10, step = 0.1, default = 2 },
    fogend = { label = "Fog End", min = 100, max = 100000, step = 500, default = 100000 },
    fogstart = { label = "Fog Start", min = 0, max = 50000, step = 100, default = 0 },
    hipheight = { label = "Hip Height", min = 0, max = 50, step = 0.5, default = 0 },
    transparency = { label = "Transparency", min = 0, max = 1, step = 0.05, default = 0 },
    maxslopeangle = { label = "Max Slope Angle", min = 0, max = 89, step = 1, default = 89 },
}

local BOOL_PROPERTIES = {
    cancollide = true,
    anchored = true,
    globalshadows = true,
    autojumpenabled = true,
}

local CONTROL_NAME_BOUNDS = {
    { key = "jumppower", label = "Jump Power", min = 0, max = 300, step = 1 },
    { key = "jumpheight", label = "Jump Height", min = 0, max = 100, step = 0.5 },
    { key = "jump", label = "Jump Power", min = 0, max = 300, step = 1 },
    { key = "walkspeed", label = "Walk Speed", min = 0, max = 300, step = 1 },
    { key = "flyspeed", label = "Fly Speed", min = 10, max = 300, step = 1 },
    { key = "speed", label = "Speed", min = 0, max = 300, step = 1 },
    { key = "fov", label = "Field of View", min = 30, max = 120, step = 1 },
    { key = "gravity", label = "Gravity", min = 0, max = 400, step = 1 },
    { key = "delay", label = "Delay", min = 0.05, max = 10, step = 0.05 },
    { key = "interval", label = "Interval", min = 0.05, max = 10, step = 0.05 },
    { key = "range", label = "Range", min = 5, max = 500, step = 5 },
    { key = "distance", label = "Distance", min = 5, max = 500, step = 5 },
    { key = "radius", label = "Radius", min = 5, max = 300, step = 5 },
    { key = "multiplier", label = "Multiplier", min = 0.5, max = 10, step = 0.1 },
    { key = "scale", label = "Scale", min = 0.1, max = 5, step = 0.1 },
    { key = "brightness", label = "Brightness", min = 0, max = 10, step = 0.1 },
}

local INTERNAL_CONST_NAMES = {
    i = true, j = true, k = true, n = true, idx = true, index = true, count = true,
    len = true, length = true, tries = true, retries = true, maxretries = true,
    max_retries = true, attempt = true, attempts = true, version = true, ver = true,
    status = true, code = true, err = true, ok = true, res = true, result = true,
    pos = true, offset = true, size = true, cap = true, limit = true, pi = true,
    dt = true, tick = true, last = true, prev = true, curr = true, current = true,
    temp = true, tmp = true,
}

local HELPER_FN_PREFIXES = {
    "get", "find", "is", "has", "check", "calc", "compute", "format",
    "parse", "trim", "split", "clamp", "lerp", "round", "log", "warn",
    "debug", "helper", "util", "internal", "encode", "decode",
}

local ACTION_BODY_SIGNALS = {
    "Humanoid", "HumanoidRootPart", "Character", "CFrame", "Velocity",
    "AssemblyLinearVelocity", "BodyVelocity", "BodyGyro", "LinearVelocity",
    "CanCollide", "Lighting", "Workspace", "Teleport", "Camera",
    "FireServer", "InvokeServer", "ChangeState", "Jump", "VirtualUser",
    "RunService", "UserInputService", "StarterGui",
}

local EVENT_LOOP_SIGNALS = {
    "RenderStepped", "Heartbeat", "Stepped", "JumpRequest",
    "CharacterAdded", "InputBegan", "Idled", "while ", "repeat",
}

local TEXT_INPUT_KEYWORDS = {
    "target", "player", "name", "key", "text", "msg", "message",
    "query", "search", "item", "weapon", "quest",
}

local function trim(s)
    return (tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function escapePat(s)
    return (tostring(s or ""):gsub("([%(%)%.%%%+%-%*%?%[%]%^%$])", "%%%1"))
end

local function slugify(raw)
    local s = string.lower(tostring(raw or "")):gsub("[^a-z0-9]+", "_"):gsub("^_+", ""):gsub("_+$", "")
    return s ~= "" and s or "ctrl"
end

local function prettifyLabel(raw)
    local s = tostring(raw or "")
    local prefixes = { "^[Ss][Ee][Tt]_?", "^[Tt][Oo][Gg][Gg][Ll][Ee]_?", "^[Uu][Pp][Dd][Aa][Tt][Ee]_?", "^[Cc][Hh][Aa][Nn][Gg][Ee]_?", "^[Aa][Pp][Pp][Ll][Yy]_?" }
    for _, pref in ipairs(prefixes) do
        local stripped = s:gsub(pref, "")
        if stripped ~= "" and stripped ~= s then
            s = stripped
            break
        end
    end
    s = s:gsub("([a-z0-9])([A-Z])", "%1 %2")
    s = s:gsub("[_%-]+", " ")
    s = trim(s)
    if s == "" then
        s = trim(tostring(raw or "Control"):gsub("[_%-]+", " "))
    end
    s = s:gsub("(%a)([%w']*)", function(a, b)
        return string.upper(a) .. b
    end)
    return s ~= "" and s or "Control"
end

local function stripCommentsPreserveStrings(src)
    local text = tostring(src or ""):gsub("\r\n", "\n"):gsub("\r", "\n")
    local out = {}
    local i = 1
    local n = #text

    while i <= n do
        local ch = text:sub(i, i)
        if ch == "-" and i + 1 <= n and text:sub(i + 1, i + 1) == "-" then
            if i + 2 <= n and text:sub(i + 2, i + 2) == "[" then
                local j = i + 3
                while j <= n and text:sub(j, j) == "=" do
                    j = j + 1
                end
                if j <= n and text:sub(j, j) == "[" then
                    local closeTok = "]" .. string.rep("=", j - i - 3) .. "]"
                    local closeStart = text:find(closeTok, j + 1, true)
                    if not closeStart then
                        break
                    end
                    local seg = text:sub(i, closeStart + #closeTok - 1)
                    local _, nlCount = seg:gsub("\n", "")
                    if nlCount > 0 then
                        table.insert(out, string.rep("\n", nlCount))
                    end
                    i = closeStart + #closeTok
                else
                    local nl = text:find("\n", i + 2, true)
                    if not nl then break end
                    i = nl
                end
            else
                local nl = text:find("\n", i + 2, true)
                if not nl then break end
                i = nl
            end
        elseif ch == '"' or ch == "'" then
            local q = ch
            local startIdx = i
            i = i + 1
            while i <= n do
                local c = text:sub(i, i)
                if c == "\\" then
                    i = i + 2
                elseif c == q then
                    i = i + 1
                    break
                else
                    i = i + 1
                end
            end
            table.insert(out, text:sub(startIdx, i - 1))
        else
            table.insert(out, ch)
            i = i + 1
        end
    end
    return table.concat(out)
end

local function parseLiteral(rawVal)
    local t = trim(rawVal)
    if t == "true" then return "boolean", true end
    if t == "false" then return "boolean", false end
    local dq = t:match('^"(.-)"$')
    if dq ~= nil then return "string", dq end
    local sq = t:match("^'(.-)'$")
    if sq ~= nil then return "string", sq end
    local num = tonumber(t)
    if num ~= nil then return "number", num end
    return nil, nil
end

local function containsAny(haystack, needles)
    for _, needle in ipairs(needles) do
        if haystack:find(needle, 1, true) then
            return true
        end
    end
    return false
end

local function countWordUses(code, ident)
    local pat = "%f[%w_]" .. escapePat(ident) .. "%f[^%w_]"
    local count = 0
    for _ in code:gmatch(pat) do
        count = count + 1
    end
    return count
end

local function hasWord(code, ident)
    return code:find("%f[%w_]" .. escapePat(ident) .. "%f[^%w_]") ~= nil
end

local function findClampBounds(code, ident)
    local pat = "math%.clamp%s*%(%s*" .. escapePat(ident) .. "%s*,%s*(%-?%d+%.?%d*)%s*,%s*(%-?%d+%.?%d*)"
    local loStr, hiStr = code:match(pat)
    if not loStr then
        pat = "math%.clamp%s*%(%s*tonumber%s*%(%s*" .. escapePat(ident) .. "%s*%)%s*,%s*(%-?%d+%.?%d*)%s*,%s*(%-?%d+%.?%d*)"
        loStr, hiStr = code:match(pat)
    end
    local lo, hi = tonumber(loStr), tonumber(hiStr)
    if lo and hi and hi > lo then
        return lo, hi
    end
    return nil, nil
end

local function extractModeOptions(code, varRef)
    local opts = {}
    local seen = {}
    local esc = escapePat(varRef)
    local patterns = {
        "%f[%w_]" .. esc .. "%s*==%s*\"([^\"\n]+)\"",
        "%f[%w_]" .. esc .. "%s*==%s*'([^'\n]+)'",
        "\"([^\"\n]+)\"%s*==%s*" .. esc .. "%f[^%w_]",
        "'([^'\n]+)'%s*==%s*" .. esc .. "%f[^%w_]",
    }
    for _, pat in ipairs(patterns) do
        for opt in code:gmatch(pat) do
            local clean = trim(opt)
            if clean ~= "" and not seen[clean] then
                seen[clean] = true
                table.insert(opts, clean)
            end
        end
    end
    return opts
end

local function detectPropertySinks(code)
    local sinks = {}
    for prop, rhs in code:gmatch("%.([%a_][%w_]*)%s*=%s*([^\n;]+)") do
        local low = string.lower(prop)
        if NUMERIC_PROPERTY_SPECS[low] or BOOL_PROPERTIES[low] then
            table.insert(sinks, {
                property = prop,
                propLow = low,
                rhs = trim(rhs),
            })
        end
    end
    return sinks
end

local function extractFunctions(code)
    local functions = {}
    local lines = {}
    local lineOffsets = {}
    local cursor = 1
    for line in (code .. "\n"):gmatch("(.-)\n") do
        table.insert(lines, line)
        table.insert(lineOffsets, cursor)
        cursor = cursor + #line + 1
    end

    local headers = {}
    for lineIdx, line in ipairs(lines) do
        local loc, fname, params = line:match("^[ \t]*(local%s+)function%s+([%a_][%w_%.:]*)%s*%(([^)]*)%)")
        if not fname then
            fname, params = line:match("^[ \t]*function%s+([%a_][%w_%.:]*)%s*%(([^)]*)%)")
            loc = nil
        end
        if not fname then
            loc, fname, params = line:match("^[ \t]*(local%s+)([%a_][%w_%.]*)%s*=%s*function%s*%(([^)]*)%)")
        end
        if not fname then
            fname, params = line:match("^[ \t]*([%a_][%w_%.]*)%s*=%s*function%s*%(([^)]*)%)")
            loc = nil
        end

        if fname then
            local headerStart = lineOffsets[lineIdx]
            local headerEnd = headerStart + #line
            table.insert(headers, {
                name = fname,
                isLocal = loc ~= nil,
                paramsRaw = params or "",
                startPos = headerStart,
                headerEnd = headerEnd,
                line = lineIdx,
            })
        end
    end

    for _, h in ipairs(headers) do
        local params = {}
        for p in h.paramsRaw:gmatch("[^,]+") do
            local cleanP = trim(p:gsub(":.*$", ""))
            if cleanP ~= "" and cleanP ~= "..." then
                table.insert(params, cleanP)
            end
        end

        local depth = 1
        local pendingLoopDo = 0
        local bodyEnd = #code
        local pos = h.headerEnd
        while pos <= #code do
            local s, e, word = code:find("([%a_][%w_]*)", pos)
            if not s then
                break
            end
            local prevChar = s > 1 and code:sub(s - 1, s - 1) or " "
            if prevChar ~= "." and prevChar ~= ":" then
                if word == "for" or word == "while" then
                    pendingLoopDo = pendingLoopDo + 1
                    depth = depth + 1
                elseif word == "do" then
                    if pendingLoopDo > 0 then
                        pendingLoopDo = pendingLoopDo - 1
                    else
                        depth = depth + 1
                    end
                elseif word == "function" or word == "repeat" then
                    depth = depth + 1
                elseif word == "if" then
                    local before = trim(code:sub(math.max(1, s - 20), s - 1))
                    local lastCh = before:sub(-1)
                    local isExprIf = lastCh == "=" or lastCh == "(" or lastCh == "," or lastCh == "{"
                        or before:match("return$") ~= nil or before:match("and$") ~= nil
                        or before:match("or$") ~= nil or before:match("not$") ~= nil
                    if not isExprIf then
                        depth = depth + 1
                    end
                elseif word == "end" or word == "until" then
                    depth = depth - 1
                    if depth == 0 then
                        bodyEnd = s - 1
                        break
                    end
                end
            end
            pos = e + 1
        end

        local body = code:sub(h.headerEnd, bodyEnd)
        table.insert(functions, {
            name = h.name,
            isLocal = h.isLocal,
            params = params,
            body = body,
            startPos = h.startPos,
            endPos = bodyEnd,
            line = h.line,
        })
    end

    return functions
end

local function extractTopLevelVars(code, functions)
    local function inFunction(pos)
        for _, f in ipairs(functions) do
            if pos >= f.startPos and pos <= f.endPos then
                return true
            end
        end
        return false
    end

    local vars = {}
    local seen = {}
    local cursor = 1
    local lineNo = 0

    for line in (code .. "\n"):gmatch("(.-)\n") do
        lineNo = lineNo + 1
        local startPos = cursor
        cursor = cursor + #line + 1

        if not inFunction(startPos) then
            local loc, vname, rawVal = line:match("^[ \t]*(local%s+)([%a_][%w_]*)%s*=%s*(.-)[ \t]*$")
            if not vname then
                vname, rawVal = line:match("^[ \t]*([%a_][%w_]*)%s*=%s*(.-)[ \t]*$")
                loc = nil
            end
            if vname and rawVal then
                local vtype, parsed = parseLiteral(rawVal)
                if vtype and not seen[vname] then
                    seen[vname] = true
                    table.insert(vars, {
                        name = vname,
                        table = nil,
                        ref = vname,
                        isLocal = loc ~= nil,
                        valueType = vtype,
                        default = parsed,
                        line = lineNo,
                    })
                end
            end
        end
    end

    local pos = 1
    while pos <= #code do
        local s, e, loc, tname, tbody = code:find("\n?[ \t]*(local%s*)([%a_][%w_]*)%s*=%s*{([^{}]*)}", pos)
        if not s then
            break
        end
        if not inFunction(s) and string.lower(tname) ~= "elements" then
            for fname, fval in tbody:gmatch("([%a_][%w_]*)%s*=%s*([^,\n}]+)") do
                local vtype, parsed = parseLiteral(fval)
                local ref = tname .. "." .. fname
                if vtype and not seen[ref] then
                    seen[ref] = true
                    table.insert(vars, {
                        name = fname,
                        table = tname,
                        ref = ref,
                        isLocal = trim(loc) == "local",
                        valueType = vtype,
                        default = parsed,
                        line = 0,
                    })
                end
            end
        end
        pos = e + 1
    end

    return vars
end

local function inferNumericBounds(varName, fnName, defaultVal, code)
    local hay = string.lower(tostring(varName or "") .. " " .. tostring(fnName or ""))
    for _, spec in ipairs(CONTROL_NAME_BOUNDS) do
        if hay:find(spec.key, 1, true) then
            local lo, hi = spec.min, spec.max
            if defaultVal > hi then hi = math.max(hi, math.floor(defaultVal * 2)) end
            if defaultVal < lo then lo = math.min(lo, defaultVal) end
            return spec.label, lo, hi, spec.step, 0.76, { "semantic:" .. spec.key }
        end
    end
    local lo, hi = findClampBounds(code, varName)
    if lo and hi then
        local step = (hi - lo) >= 10 and 1 or 0.1
        return prettifyLabel(varName), lo, hi, step, 0.78, { "clamp:" .. tostring(lo) .. ".." .. tostring(hi) }
    end
    return nil
end

local function startsWithHelperPrefix(lowName)
    for _, pref in ipairs(HELPER_FN_PREFIXES) do
        if lowName:sub(1, #pref) == pref then
            return true
        end
    end
    return false
end

local function hasTopLevelReturnStatement(code, functions)
    local function inFunction(pos)
        for _, f in ipairs(functions) do
            if pos >= f.startPos and pos <= f.endPos then
                return true
            end
        end
        return false
    end
    local pos = 1
    while pos <= #code do
        local s, e = code:find("%f[%w_]return%f[^%w_]", pos)
        if not s then break end
        if not inFunction(s) then
            return true
        end
        pos = e + 1
    end
    return false
end

function SmartAnalyzer.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _logger = deps.Logger,
        _intelligence = deps.IntelligenceEngine,
    }, SmartAnalyzer)
end

function SmartAnalyzer:AnalyzeDeep(rawSource, opts)
    if self._intelligence and type(self._intelligence.Analyze) == "function" then
        return self._intelligence:Analyze(rawSource, opts)
    end
    return nil
end

function SmartAnalyzer:DetectLogic(rawSource)
    local code = stripCommentsPreserveStrings(rawSource)
    local functions = extractFunctions(code)
    local variables = extractTopLevelVars(code, functions)
    local propertySinks = detectPropertySinks(code)
    local hasTopReturn = hasTopLevelReturnStatement(code, functions)

    return {
        code = code,
        functions = functions,
        variables = variables,
        propertySinks = propertySinks,
        hasTopLevelReturn = hasTopReturn,
    }
end

function SmartAnalyzer:MapControls(logic)
    local code = logic.code
    local functions = logic.functions
    local variables = logic.variables
    local allSinks = logic.propertySinks

    local controls = {}
    local consumedVars = {}
    local consumedProps = {}

    for _, fn in ipairs(functions) do
        local fname = fn.name
        local shortName = fname:match("([^%.:]+)$") or fname
        local lowName = string.lower(shortName)
        local body = fn.body
        local params = fn.params
        local fnSinks = detectPropertySinks(body)
        local mapped = false

        if #params == 1 then
            local param = params[1]
            local matchedProp = nil
            for _, sink in ipairs(fnSinks) do
                if hasWord(sink.rhs, param) then
                    matchedProp = sink
                    break
                end
            end

            if matchedProp and NUMERIC_PROPERTY_SPECS[matchedProp.propLow] then
                local spec = NUMERIC_PROPERTY_SPECS[matchedProp.propLow]
                local lo, hi, step = spec.min, spec.max, spec.step
                local cLo, cHi = findClampBounds(body, param)
                if cLo and cHi then lo, hi = cLo, cHi end

                local defaultVal = spec.default
                local linkedVar = nil
                local evidence = { "func:" .. shortName .. "(" .. param .. ")->" .. matchedProp.property }

                for _, v in ipairs(variables) do
                    if v.valueType == "number" then
                        local vlow = string.lower(v.name)
                        local callsWithVar = code:find("%f[%w_]" .. escapePat(shortName) .. "%s*%(%s*" .. escapePat(v.name) .. "%s*%)") ~= nil
                        if matchedProp.propLow:find(vlow, 1, true)
                            or vlow:find(matchedProp.propLow, 1, true)
                            or lowName:find(vlow, 1, true)
                            or callsWithVar then
                            defaultVal = v.default
                            linkedVar = v.ref
                            consumedVars[v.ref] = true
                            table.insert(evidence, "var:" .. v.ref .. "=" .. tostring(defaultVal))
                            break
                        end
                    end
                end

                if defaultVal > hi then hi = math.max(hi, math.floor(defaultVal * 2)) end
                if defaultVal < lo then lo = math.min(lo, defaultVal) end
                consumedProps[matchedProp.propLow] = true

                table.insert(controls, {
                    id = slugify(spec.label),
                    title = spec.label,
                    type = "Slider",
                    min = lo,
                    max = hi,
                    step = step,
                    default = defaultVal,
                    confidence = 0.95,
                    uncertain = false,
                    evidence = evidence,
                    binding = {
                        kind = "function_param",
                        funcName = fname,
                        varName = linkedVar,
                        property = matchedProp.property,
                    },
                })
                mapped = true
            end

            if not mapped then

                for _, v in ipairs(variables) do
                    local assignPat = "%f[%w_]" .. escapePat(v.ref) .. "%s*=%s*" .. escapePat(param) .. "%f[^%w_]"
                    local assignNumPat = "%f[%w_]" .. escapePat(v.ref) .. "%s*=%s*tonumber%s*%(%s*" .. escapePat(param) .. "%s*%)"
                    if body:find(assignPat) or body:find(assignNumPat) then
                        if v.valueType == "number" then
                            local label, lo, hi, step, conf, ev = inferNumericBounds(v.name, shortName, v.default, code)
                            if label then
                                consumedVars[v.ref] = true
                                local fullEv = { "func:" .. shortName .. "(" .. param .. ")->" .. v.ref }
                                for _, eItem in ipairs(ev) do table.insert(fullEv, eItem) end
                                table.insert(controls, {
                                    id = slugify(label),
                                    title = label,
                                    type = "Slider",
                                    min = lo,
                                    max = hi,
                                    step = step,
                                    default = v.default,
                                    confidence = math.min(0.92, conf + 0.1),
                                    uncertain = conf < 0.70,
                                    evidence = fullEv,
                                    binding = { kind = "function_param", funcName = fname, varName = v.ref },
                                })
                                mapped = true
                            end
                        elseif v.valueType == "boolean" then
                            local label = prettifyLabel(shortName)
                            consumedVars[v.ref] = true
                            table.insert(controls, {
                                id = slugify(label),
                                title = label,
                                type = "Toggle",
                                default = v.default == true,
                                confidence = 0.90,
                                uncertain = false,
                                evidence = { "func:" .. shortName .. "(" .. param .. ")->bool:" .. v.ref },
                                binding = { kind = "function_param", funcName = fname, varName = v.ref },
                            })
                            mapped = true
                        elseif v.valueType == "string" then
                            local opts = extractModeOptions(code, v.ref)
                            if #opts >= 2 then
                                local hasDef = false
                                for _, o in ipairs(opts) do
                                    if o == v.default then hasDef = true break end
                                end
                                if v.default ~= "" and not hasDef then
                                    table.insert(opts, 1, v.default)
                                end
                                local label = prettifyLabel(shortName)
                                consumedVars[v.ref] = true
                                table.insert(controls, {
                                    id = slugify(label),
                                    title = label,
                                    type = "Dropdown",
                                    options = opts,
                                    default = v.default ~= "" and v.default or opts[1],
                                    confidence = 0.92,
                                    uncertain = false,
                                    evidence = { "func:" .. shortName .. "(" .. param .. ")->mode:" .. v.ref },
                                    binding = { kind = "function_param", funcName = fname, varName = v.ref },
                                })
                                mapped = true
                            end
                        end
                        break
                    end
                end
            end

            if not mapped then
                local hasBranchOnParam = body:find("%f[%w_]if%s+" .. escapePat(param) .. "%f[^%w_]") ~= nil
                    or body:find("%f[%w_]if%s+not%s+" .. escapePat(param) .. "%f[^%w_]") ~= nil
                if hasBranchOnParam and containsAny(body, ACTION_BODY_SIGNALS) then
                    local label = prettifyLabel(shortName)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Toggle",
                        default = false,
                        confidence = 0.80,
                        uncertain = false,
                        evidence = { "func:" .. shortName .. "(" .. param .. ")->branch+action" },
                        binding = { kind = "function_param", funcName = fname },
                    })
                end
            end
        elseif #params == 0 then
            if not startsWithHelperPrefix(lowName) then
                if containsAny(body, ACTION_BODY_SIGNALS) or #fnSinks > 0 then
                    local label = prettifyLabel(shortName)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Button",
                        confidence = 0.86,
                        uncertain = false,
                        evidence = { "func:" .. shortName .. "()->action" },
                        binding = { kind = "function_call", funcName = fname },
                    })
                end
            end
        end
    end

    for _, v in ipairs(variables) do
        local vref = v.ref
        local vlow = string.lower(v.name)
        if not consumedVars[vref] and not INTERNAL_CONST_NAMES[vlow] then
            local uses = countWordUses(code, vref) - 1
            if v.table then
                local dotUses = countWordUses(code, v.name) - 1
                if dotUses > uses then uses = dotUses end
            end

            if v.valueType == "boolean" then
                local esc = escapePat(vref)
                local gatesBranch = code:find("%f[%w_]if[^\n]*%f[%w_]" .. esc .. "%f[^%w_]") ~= nil
                    or code:find("%f[%w_]elseif[^\n]*%f[%w_]" .. esc .. "%f[^%w_]") ~= nil
                    or code:find("%f[%w_]while[^\n]*%f[%w_]" .. esc .. "%f[^%w_]") ~= nil
                    or code:find("%f[%w_]until[^\n]*%f[%w_]" .. esc .. "%f[^%w_]") ~= nil
                    or code:find("%f[%w_]not%s+" .. esc .. "%f[^%w_]") ~= nil
                local hasLoopOrEvent = containsAny(code, EVENT_LOOP_SIGNALS)
                local setsProp = false
                for _, s in ipairs(allSinks) do
                    if hasWord(s.rhs, vref) then setsProp = true break end
                end

                if gatesBranch or setsProp then
                    local conf = (hasLoopOrEvent or setsProp) and 0.90 or 0.78
                    local ev = { "var:" .. vref .. "=bool" }
                    if gatesBranch then table.insert(ev, "logic:branch_or_loop_guard") end
                    if setsProp then table.insert(ev, "logic:property_sink") end
                    if hasLoopOrEvent then table.insert(ev, "logic:event_or_loop") end
                    local label = prettifyLabel(v.name)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Toggle",
                        default = v.default == true,
                        confidence = conf,
                        uncertain = conf < 0.70,
                        evidence = ev,
                        binding = { kind = "variable", varName = vref },
                    })
                elseif uses > 0 then

                    local label = prettifyLabel(v.name)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Toggle",
                        default = v.default == true,
                        confidence = 0.40,
                        uncertain = true,
                        evidence = { "var:" .. vref .. "=bool", "uncertain:no_branch_or_loop_guard" },
                        binding = { kind = "variable", varName = vref },
                    })
                end
            elseif v.valueType == "number" then
                local linkedProp = nil
                for _, sink in ipairs(allSinks) do
                    if NUMERIC_PROPERTY_SPECS[sink.propLow] and hasWord(sink.rhs, vref) then
                        linkedProp = sink
                        break
                    end
                end
                local usedInWait = code:find("wait%s*%(%s*" .. escapePat(vref) .. "%f[^%w_]") ~= nil
                local cLo, cHi = findClampBounds(code, vref)
                local hasNameHint = false
                for _, spec in ipairs(CONTROL_NAME_BOUNDS) do
                    if vlow:find(spec.key, 1, true) then hasNameHint = true break end
                end
                local usedInRbx = uses > 0 and containsAny(code, ACTION_BODY_SIGNALS) and hasNameHint

                if linkedProp and not consumedProps[linkedProp.propLow] then
                    local spec = NUMERIC_PROPERTY_SPECS[linkedProp.propLow]
                    local lo, hi, step = spec.min, spec.max, spec.step
                    if cLo and cHi then lo, hi = cLo, cHi end
                    local val = v.default
                    if val > hi then hi = math.max(hi, math.floor(val * 2)) end
                    if val < lo then lo = math.min(lo, val) end
                    consumedProps[linkedProp.propLow] = true
                    table.insert(controls, {
                        id = slugify(spec.label),
                        title = spec.label,
                        type = "Slider",
                        min = lo,
                        max = hi,
                        step = step,
                        default = val,
                        confidence = 0.93,
                        uncertain = false,
                        evidence = { "var:" .. vref .. "=" .. tostring(val), "logic:assigns->" .. linkedProp.property },
                        binding = { kind = "variable", varName = vref, property = linkedProp.property },
                    })
                elseif usedInWait then
                    local val = v.default
                    local lo = cLo or 0.05
                    local hi = cHi or math.max(5, val * 3)
                    local label = prettifyLabel(v.name)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Slider",
                        min = lo,
                        max = hi,
                        step = 0.05,
                        default = val,
                        confidence = 0.85,
                        uncertain = false,
                        evidence = { "var:" .. vref .. "=" .. tostring(val), "logic:wait_delay" },
                        binding = { kind = "variable", varName = vref },
                    })
                elseif (cLo and cHi) or usedInRbx then
                    local label, lo, hi, step, conf, ev = inferNumericBounds(v.name, v.name, v.default, code)
                    if label then
                        if cLo and cHi then
                            lo, hi = cLo, cHi
                            conf = math.max(conf, 0.85)
                            table.insert(ev, "logic:clamp")
                        end
                        table.insert(ev, 1, "var:" .. vref .. "=" .. tostring(v.default))
                        table.insert(controls, {
                            id = slugify(label),
                            title = label,
                            type = "Slider",
                            min = lo,
                            max = hi,
                            step = step,
                            default = v.default,
                            confidence = conf,
                            uncertain = conf < 0.70,
                            evidence = ev,
                            binding = { kind = "variable", varName = vref },
                        })
                    end
                end
            elseif v.valueType == "string" then
                local opts = extractModeOptions(code, vref)
                if #opts >= 2 then
                    local hasDef = false
                    for _, o in ipairs(opts) do
                        if o == v.default then hasDef = true break end
                    end
                    if v.default ~= "" and not hasDef then
                        table.insert(opts, 1, v.default)
                    end
                    local label = prettifyLabel(v.name)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Dropdown",
                        options = opts,
                        default = v.default ~= "" and v.default or opts[1],
                        confidence = 0.92,
                        uncertain = false,
                        evidence = { "var:" .. vref .. "='" .. tostring(v.default) .. "'", "logic:mode_comparisons" },
                        binding = { kind = "variable", varName = vref },
                    })
                elseif uses > 0 and containsAny(vlow, TEXT_INPUT_KEYWORDS) then
                    local label = prettifyLabel(v.name)
                    table.insert(controls, {
                        id = slugify(label),
                        title = label,
                        type = "Input",
                        default = tostring(v.default),
                        placeholder = "Enter " .. string.lower(label) .. "...",
                        confidence = 0.74,
                        uncertain = false,
                        evidence = { "var:" .. vref .. "=string", "logic:text_param" },
                        binding = { kind = "variable", varName = vref },
                    })
                end
            end
        end
    end

    for _, sink in ipairs(allSinks) do
        if not consumedProps[sink.propLow] and NUMERIC_PROPERTY_SPECS[sink.propLow] then
            local numVal = tonumber(sink.rhs)
            if numVal then
                local spec = NUMERIC_PROPERTY_SPECS[sink.propLow]
                local lo, hi = spec.min, spec.max
                if numVal > hi then hi = math.max(hi, math.floor(numVal * 2)) end
                if numVal < lo then lo = math.min(lo, numVal) end
                consumedProps[sink.propLow] = true
                table.insert(controls, {
                    id = slugify(spec.label),
                    title = spec.label,
                    type = "Slider",
                    min = lo,
                    max = hi,
                    step = spec.step,
                    default = numVal,
                    confidence = 0.82,
                    uncertain = false,
                    evidence = { "logic:direct_property->" .. sink.property .. "=" .. tostring(numVal) },
                    binding = { kind = "property", property = sink.property },
                })
            end
        end
    end

    local seenIds = {}
    for _, ctrl in ipairs(controls) do
        local cid = ctrl.id
        if seenIds[cid] then
            local idx = 2
            while seenIds[cid .. "_" .. tostring(idx)] do
                idx = idx + 1
            end
            ctrl.id = cid .. "_" .. tostring(idx)
        end
        seenIds[ctrl.id] = true
    end

    return controls
end

function SmartAnalyzer:Analyze(rawSource)
    local logic = self:DetectLogic(rawSource)

    if self._intelligence and type(self._intelligence.Analyze) == "function" then
        local okDeep, report = pcall(function()
            return self._intelligence:Analyze(rawSource)
        end)
        if okDeep and type(report) == "table" and type(report.mappings) == "table" and #report.mappings > 0 then
            local adapted = {}
            local hasUncertain = false
            local sumConf = 0
            for _, m in ipairs(report.mappings) do
                if m.control ~= "Custom" and m.policyTier ~= "no_auto_binding" then
                    local cfg = type(m.config) == "table" and m.config or {}
                    local b = type(m.binding) == "table" and m.binding or {}
                    local confNorm = math.floor(((tonumber(m.confidence) or 50) / 100) * 100 + 0.5) / 100
                    local isUncertain = (m.policyTier ~= "auto_generate")
                    if isUncertain then hasUncertain = true end
                    sumConf = sumConf + confNorm

                    local evList = {}
                    for _, ev in ipairs(m.evidence or {}) do
                        table.insert(evList, tostring(ev.detail or ev.kind))
                    end

                    local compatKind = "variable"
                    if b.kind == "setter_call" then compatKind = "function_param"
                    elseif b.kind == "action_call" or b.kind == "toggle_call" then compatKind = "function_call"
                    elseif b.kind == "start_stop_pair" then compatKind = "start_stop_pair"
                    elseif b.kind == "property_target" then compatKind = "property"
                    end

                    table.insert(adapted, {
                        id = m.id,
                        title = m.title,
                        type = m.control,
                        group = m.group,
                        min = cfg.min,
                        max = cfg.max,
                        step = cfg.step,
                        options = cfg.options,
                        numeric = cfg.numeric,
                        default = cfg.default,
                        confidence = confNorm,
                        policyTier = m.policyTier,
                        uncertain = isUncertain,
                        evidence = evList,
                        explanation = m.explanation,
                        binding = {
                            kind = compatKind,
                            funcName = b.funcName,
                            stopFuncName = b.stopFuncName,
                            varName = b.fieldRef or b.varName,
                            targetClass = b.targetClass,
                            property = b.targetProperty,
                        },
                    })
                end
            end

            if #adapted > 0 then
                local avgConf = math.floor((sumConf / #adapted) * 100 + 0.5) / 100
                local topLocals, seenLoc, configTables, seenTbl, fnNames, seenFn = {}, {}, {}, {}, {}, {}
                for _, v in ipairs(logic.variables) do
                    if v.isLocal and not v.table and not seenLoc[v.name] then
                        seenLoc[v.name] = true; table.insert(topLocals, v.name)
                    elseif v.table and not seenTbl[v.table] then
                        seenTbl[v.table] = true; table.insert(configTables, v.table)
                    end
                end
                for _, f in ipairs(logic.functions) do
                    if not f.name:find(".", 1, true) and not f.name:find(":", 1, true) and not seenFn[f.name] then
                        seenFn[f.name] = true; table.insert(fnNames, f.name)
                    end
                end
                return {
                    controls = adapted,
                    hasUncertain = hasUncertain,
                    confidence = avgConf,
                    hasTopLevelReturn = logic.hasTopLevelReturn,
                    intelligenceReport = report,
                    summary = {
                        variables = #logic.variables,
                        functions = #logic.functions,
                        propertySinks = #logic.propertySinks,
                        behaviors = report.summary and report.summary.totalBehaviors or #adapted,
                    },
                    bindings = {
                        topLevelLocals = topLocals,
                        configTables = configTables,
                        functions = fnNames,
                    },
                }
            end
        end
    end

    local controls = self:MapControls(logic)

    local hasUncertain = false
    local sumConf = 0
    for _, c in ipairs(controls) do
        if c.uncertain then hasUncertain = true end
        sumConf = sumConf + (tonumber(c.confidence) or 0)
    end
    local avgConf = #controls > 0 and (math.floor((sumConf / #controls) * 100 + 0.5) / 100) or 0

    local topLocals = {}
    local seenLoc = {}
    local configTables = {}
    local seenTbl = {}
    for _, v in ipairs(logic.variables) do
        if v.isLocal and not v.table and not seenLoc[v.name] then
            seenLoc[v.name] = true
            table.insert(topLocals, v.name)
        elseif v.table and not seenTbl[v.table] then
            seenTbl[v.table] = true
            table.insert(configTables, v.table)
        end
    end
    local fnNames = {}
    local seenFn = {}
    for _, f in ipairs(logic.functions) do
        if not f.name:find(".", 1, true) and not f.name:find(":", 1, true) and not seenFn[f.name] then
            seenFn[f.name] = true
            table.insert(fnNames, f.name)
        end
    end

    return {
        controls = controls,
        hasUncertain = hasUncertain,
        confidence = avgConf,
        hasTopLevelReturn = logic.hasTopLevelReturn,
        summary = {
            variables = #logic.variables,
            functions = #logic.functions,
            propertySinks = #logic.propertySinks,
        },
        bindings = {
            topLevelLocals = topLocals,
            configTables = configTables,
            functions = fnNames,
        },
    }
end

return SmartAnalyzer
]=]
    BUNDLE_MODULES["core/discovery.lua"] = [=[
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

    if type(baseIndex) == "table" then
        baseIndex.source_mode = baseIndex.source_mode or "Index"
        return baseIndex, false, nil
    end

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
]=]
    BUNDLE_MODULES["core/dependency.lua"] = [=[
local Dependency = {}
Dependency.__index = Dependency

local CORE_PROVIDERS = {
    ["Core.Maid"] = "2.1.0",
    ["Core.Logger"] = "2.1.0",
    ["Core.State"] = "2.1.0",
    ["Core.Config"] = "2.1.0",
    ["Core.Security"] = "2.1.0",
    ["Core.Cache"] = "2.1.0",
    ["Core.Analyzer"] = "2.1.0",
    ["Core.Intelligence.Lexer"] = "2.1.0",
    ["Core.Intelligence.AstParser"] = "2.1.0",
    ["Core.Intelligence.RobloxApiData"] = "2.1.0",
    ["Core.Intelligence.RobloxKB"] = "2.1.0",
    ["Core.Intelligence.Scope"] = "2.1.0",
    ["Core.Intelligence.DataFlow"] = "2.1.0",
    ["Core.Intelligence.ControlFlow"] = "2.1.0",
    ["Core.Intelligence.CallGraph"] = "2.1.0",
    ["Core.Intelligence.SideEffects"] = "2.1.0",
    ["Core.Intelligence.Behavior"] = "2.1.0",
    ["Core.Intelligence.Confidence"] = "2.1.0",
    ["Core.Intelligence.Mapper"] = "2.1.0",
    ["Core.Intelligence"] = "2.1.0",
    ["Core.Intelligence.MultiModule"] = "2.1.0",
    ["Core.SmartAnalyzer"] = "2.1.0",
    ["Core.Discovery"] = "2.1.0",
    ["Core.Dependency"] = "2.1.0",
    ["Core.Updater"] = "2.1.0",
    ["Core.UI"] = "2.1.0",
    ["Core.UIGenerator.Binding"] = "2.1.0",
    ["Core.UIGenerator.Callback"] = "2.1.0",
    ["Core.UIGenerator.Layout"] = "2.1.0",
    ["Core.UIGenerator.ControlFactory"] = "2.1.0",
    ["Core.UIGenerator.Preview"] = "2.1.0",
    ["Core.UIGenerator.Exporter"] = "2.1.0",
    ["Core.UIGenerator.Studio"] = "2.1.0",
    ["Core.AutoUI"] = "2.1.0",
    ["Core.Loader"] = "2.1.0",
}

local function parseSemver(ver)
    local maj, min, pat = tostring(ver or ""):match("^(%d+)%.(%d+)%.(%d+)")
    if not maj then
        return nil
    end
    return tonumber(maj), tonumber(min), tonumber(pat)
end

function Dependency.CompareSemver(v1, v2)
    local a1, a2, a3 = parseSemver(v1)
    local b1, b2, b3 = parseSemver(v2)
    if not a1 or not b1 then
        return 0
    end
    if a1 ~= b1 then return a1 < b1 and -1 or 1 end
    if a2 ~= b2 then return a2 < b2 and -1 or 1 end
    if a3 ~= b3 then return a3 < b3 and -1 or 1 end
    return 0
end

function Dependency.Satisfies(actual, op, required)
    if not op or not required or required == "" then
        return true
    end
    local a1, a2, a3 = parseSemver(actual)
    local r1, r2, r3 = parseSemver(required)
    if not a1 or not r1 then
        return false
    end
    local cmp = Dependency.CompareSemver(actual, required)
    if op == ">=" then return cmp >= 0 end
    if op == "<=" then return cmp <= 0 end
    if op == ">" then return cmp > 0 end
    if op == "<" then return cmp < 0 end
    if op == "=" then return cmp == 0 end
    if op == "^" then return cmp >= 0 and a1 == r1 end
    if op == "~" then return cmp >= 0 and a1 == r1 and a2 == r2 end
    return false
end

local function matchRangeOp(str)
    local op, ver = str:match("^([><]=)%s*(%d+%.%d+%.%d+)$")
    if op then
        return op, ver
    end
    op, ver = str:match("^([><=%^~])%s*(%d+%.%d+%.%d+)$")
    if op then
        return op, ver
    end
    return nil, nil
end

function Dependency.ParseSpec(raw)
    if type(raw) == "table" then
        local id = tostring(raw.id or raw.Id or "")
        local rangeStr = tostring(raw.version or raw.Version or ""):gsub("^%s+", ""):gsub("%s+$", "")
        local op, ver = matchRangeOp(rangeStr)
        if not op and rangeStr:match("^%d+%.%d+%.%d+$") then
            op, ver = ">=", rangeStr
        end
        return {
            id = id,
            op = op,
            version = ver,
            optional = raw.optional == true or raw.Optional == true,
        }
    end
    if type(raw) ~= "string" then
        return nil
    end
    local trimmed = raw:gsub("^%s+", ""):gsub("%s+$", "")
    local id, rest = trimmed:match("^([%w_%.%-]+)%s*(.*)$")
    if id then
        if rest == "" then
            return { id = id, op = nil, version = nil, optional = false }
        end
        local op, ver = matchRangeOp(rest)
        if op and ver then
            return { id = id, op = op, version = ver, optional = false }
        end
    end
    return nil
end

function Dependency.new(deps)
    deps = type(deps) == "table" and deps or {}
    local providers = {}
    for k, v in pairs(CORE_PROVIDERS) do
        providers[k] = v
    end
    if type(deps.Providers) == "table" then
        for k, v in pairs(deps.Providers) do
            providers[k] = tostring(v)
        end
    end
    return setmetatable({
        _logger = deps.Logger,
        _providers = providers,
    }, Dependency)
end

function Dependency:RegisterProvider(id, version)
    self._providers[tostring(id)] = tostring(version or "1.0.0")
end

function Dependency:CheckSingle(pluginRecord, allProviders)
    local providers = allProviders or self._providers
    local depsList = pluginRecord and (pluginRecord.dependencies or pluginRecord.Dependencies)
    if type(depsList) ~= "table" or #depsList == 0 then
        return true, {}
    end

    local errors = {}
    for _, rawSpec in ipairs(depsList) do
        local spec = Dependency.ParseSpec(rawSpec)
        if not spec or spec.id == "" then
            table.insert(errors, "Invalid dependency spec: " .. tostring(rawSpec))
        else
            local foundVer = providers[spec.id]
            if not foundVer then
                if not spec.optional then
                    table.insert(errors, "Missing dependency: " .. spec.id)
                end
            elseif spec.op and spec.version then
                if not Dependency.Satisfies(foundVer, spec.op, spec.version) then
                    table.insert(
                        errors,
                        string.format(
                            "Incompatible dependency %s (need %s%s, have %s)",
                            spec.id,
                            spec.op,
                            spec.version,
                            foundVer
                        )
                    )
                end
            end
        end
    end

    return #errors == 0, errors
end

function Dependency:Resolve(pluginRecords)
    local providers = {}
    for k, v in pairs(self._providers) do
        providers[k] = v
    end

    local byId = {}
    local idList = {}
    for _, rec in ipairs(pluginRecords or {}) do
        if type(rec) == "table" and type(rec.id) == "string" and rec.id ~= "" then
            byId[rec.id] = rec
            providers[rec.id] = tostring(rec.version or "1.0.0")
            table.insert(idList, rec.id)
        end
    end
    table.sort(idList)

    local errors = {}
    local missing = {}
    local graph = {}

    local function addError(pid, msg)
        errors[pid] = errors[pid] or {}
        for _, existing in ipairs(errors[pid]) do
            if existing == msg then
                return
            end
        end
        table.insert(errors[pid], msg)
    end

    for _, pid in ipairs(idList) do
        local rec = byId[pid]
        local edges = {}
        local depsList = rec.dependencies or rec.Dependencies or {}
        for _, rawSpec in ipairs(depsList) do
            local spec = Dependency.ParseSpec(rawSpec)
            if not spec or spec.id == "" then
                addError(pid, "Invalid dependency spec: " .. tostring(rawSpec))
            elseif spec.id == pid then
                addError(pid, "Self-dependency cycle: " .. pid)
            else
                local foundVer = providers[spec.id]
                if not foundVer then
                    if not spec.optional then
                        addError(pid, "Missing dependency: " .. spec.id)
                        missing[pid] = missing[pid] or {}
                        table.insert(missing[pid], spec.id)
                    end
                elseif spec.op and spec.version and not Dependency.Satisfies(foundVer, spec.op, spec.version) then
                    addError(
                        pid,
                        string.format("Incompatible dependency %s (need %s%s, have %s)", spec.id, spec.op, spec.version, foundVer)
                    )
                elseif byId[spec.id] then
                    table.insert(edges, spec.id)
                end
            end
        end
        graph[pid] = edges
    end

    local visitState = {}
    local orderedIds = {}
    local cycles = {}

    local function dfs(node, stack)
        visitState[node] = 1
        for _, depId in ipairs(graph[node] or {}) do
            if visitState[depId] == 1 then
                local startIdx = 1
                for i, s in ipairs(stack) do
                    if s == depId then
                        startIdx = i
                        break
                    end
                end
                local cycle = {}
                for i = startIdx, #stack do
                    table.insert(cycle, stack[i])
                end
                table.insert(cycle, depId)
                table.insert(cycles, cycle)
                local msg = "Circular dependency: " .. table.concat(cycle, " -> ")
                for _, member in ipairs(cycle) do
                    if byId[member] then
                        addError(member, msg)
                    end
                end
            elseif visitState[depId] == nil then
                local nextStack = {}
                for i, s in ipairs(stack) do nextStack[i] = s end
                table.insert(nextStack, depId)
                dfs(depId, nextStack)
            end
        end
        visitState[node] = 2
        table.insert(orderedIds, node)
    end

    for _, pid in ipairs(idList) do
        if visitState[pid] == nil then
            dfs(pid, { pid })
        end
    end

    local changed = true
    while changed do
        changed = false
        for _, pid in ipairs(idList) do
            if not errors[pid] then
                for _, depId in ipairs(graph[pid] or {}) do
                    if errors[depId] then
                        addError(pid, "Blocked by failed dependency: " .. depId)
                        changed = true
                    end
                end
            end
        end
    end

    local ordered = {}
    local validMap = {}
    for _, pid in ipairs(orderedIds) do
        if not errors[pid] and byId[pid] then
            table.insert(ordered, byId[pid])
            validMap[pid] = true
        end
    end

    return {
        ordered = ordered,
        validMap = validMap,
        errors = errors,
        cycles = cycles,
        missing = missing,
    }
end

return Dependency
]=]
    BUNDLE_MODULES["core/updater.lua"] = [=[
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
]=]
    BUNDLE_MODULES["core/ui_adapter.lua"] = [=[
local StarterGui = game:GetService("StarterGui")
local TweenService = game:GetService("TweenService")

local UIAdapter = {}
UIAdapter.__index = UIAdapter

local IOS_SPRING = TweenInfo.new(0.32, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
local IOS_TAB = TweenInfo.new(0.26, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
local IOS_TAP = TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

local function ensureMotionScale(target)
    if typeof(target) ~= "Instance" then
        return nil
    end
    local existing = target:FindFirstChild("SofwanMotionScale")
    if existing and existing:IsA("UIScale") then
        return existing
    end
    local scale = Instance.new("UIScale")
    scale.Name = "SofwanMotionScale"
    scale.Scale = 1
    scale.Parent = target
    return scale
end

local function inferElementType(elementDef)
    if elementDef.Type and tostring(elementDef.Type) ~= "" then
        local rawType = tostring(elementDef.Type)
        local low = string.lower(rawType)
        if low == "textbox" or low == "textinput" then
            return "Input"
        end
        if low == "colorpicker" or low == "color" then
            return "ColorPicker"
        end
        return rawType
    end
    if typeof(elementDef.Default) == "Color3" then
        return "ColorPicker"
    end
    if type(elementDef.Options) == "table" or type(elementDef.Values) == "table" then
        return "Dropdown"
    end
    if elementDef.Min ~= nil and elementDef.Max ~= nil then
        return "Slider"
    end
    if elementDef.Placeholder ~= nil or elementDef.Numeric ~= nil or elementDef.MultiLine ~= nil then
        return "Input"
    end
    if type(elementDef.Default) == "boolean" then
        return "Toggle"
    end
    if typeof(elementDef.Default) == "EnumItem" then
        return "Keybind"
    end
    if elementDef.Content ~= nil and type(elementDef.Callback) ~= "function" then
        return "Paragraph"
    end
    return "Button"
end

local function decodeBytes(bytes)
    local chars = table.create(#bytes)
    for i, code in ipairs(bytes) do
        chars[i] = string.char(code)
    end
    return table.concat(chars)
end

local ENGINE_ENDPOINTS = {

    { 104, 116, 116, 112, 115, 58, 47, 47, 114, 97, 119, 46, 103, 105, 116, 104, 117, 98, 117, 115, 101, 114, 99, 111, 110, 116, 101, 110, 116, 46, 99, 111, 109, 47, 70, 111, 111, 116, 97, 103, 101, 115, 117, 115, 47, 87, 105, 110, 100, 85, 73, 47, 55, 98, 49, 100, 53, 54, 49, 99, 102, 54, 53, 56, 100, 97, 49, 102, 50, 102, 52, 57, 101, 55, 48, 48, 99, 102, 53, 50, 57, 54, 51, 101, 55, 98, 100, 99, 98, 50, 51, 97, 47, 100, 105, 115, 116, 47, 109, 97, 105, 110, 46, 108, 117, 97 },

    { 104, 116, 116, 112, 115, 58, 47, 47, 103, 105, 116, 104, 117, 98, 46, 99, 111, 109, 47, 70, 111, 111, 116, 97, 103, 101, 115, 117, 115, 47, 87, 105, 110, 100, 85, 73, 47, 114, 101, 108, 101, 97, 115, 101, 115, 47, 100, 111, 119, 110, 108, 111, 97, 100, 47, 49, 46, 54, 46, 54, 54, 47, 109, 97, 105, 110, 46, 108, 117, 97 },
}

local function httpGetFallback(url)
    local env = (type(getgenv) == "function" and getgenv()) or _G
    local ok1, res1 = pcall(function()
        return game:HttpGet(url, true)
    end)
    if ok1 and type(res1) == "string" and #res1 > 0 and res1 ~= "404: Not Found" then
        return true, res1
    end

    local ok2, res2 = pcall(function()
        return game:HttpGet(url)
    end)
    if ok2 and type(res2) == "string" and #res2 > 0 and res2 ~= "404: Not Found" then
        return true, res2
    end

    local ok3, res3 = pcall(function()
        return game:HttpGetAsync(url)
    end)
    if ok3 and type(res3) == "string" and #res3 > 0 and res3 ~= "404: Not Found" then
        return true, res3
    end

    local reqFn = (type(request) == "function" and request)
        or (type(http_request) == "function" and http_request)
        or (type(env.request) == "function" and env.request)
        or (type(env.http_request) == "function" and env.http_request)
        or (type(syn) == "table" and type(syn.request) == "function" and syn.request)
        or (type(http) == "table" and type(http.request) == "function" and http.request)
    if reqFn then
        local ok4, resp = pcall(reqFn, { Url = url, Method = "GET" })
        if ok4 and type(resp) == "table" then
            local status = tonumber(resp.StatusCode or resp.Status) or 0
            local body = resp.Body or resp.body
            if (status == 0 or (status >= 200 and status < 300)) and type(body) == "string" and #body > 0 then
                return true, body
            end
        end
    end

    return false, "network fetch failed"
end

local function loadUIEngine(logger, customHttpGet)
    local lastErr = "initialization failed"
    for _, byteList in ipairs(ENGINE_ENDPOINTS) do
        local endpoint = decodeBytes(byteList)
        for attempt = 1, 3 do
            local okFetch, body
            if type(customHttpGet) == "function" then
                okFetch, body = pcall(customHttpGet, endpoint, 1)
            else
                okFetch, body = httpGetFallback(endpoint)
            end
            if okFetch and type(body) == "string" and #body > 0 then
                local fn, compileErr = loadstring(body, "@UIEngine")
                if fn then
                    local okExec, lib = pcall(fn)
                    if okExec and type(lib) == "table" then
                        return lib
                    end
                    lastErr = "runtime execution error"
                    break
                else
                    lastErr = tostring(compileErr)
                    break
                end
            else
                lastErr = "network fetch failed"
                if attempt < 3 then
                    task.wait(0.4 * attempt)
                end
            end
        end
    end

    if logger then
        logger:Error("ui_adapter", "Unable to initialize UI engine: " .. lastErr)
    end
    error("Unable to initialize UI engine")
end

local function maskEngineInstances(engine)
    local map = {
        { prop = "ScreenGui", name = "SofwanGG_Main" },
        { prop = "NotificationGui", name = "SofwanGG_Toast" },
        { prop = "DropdownGui", name = "SofwanGG_Menu" },
        { prop = "TooltipGui", name = "SofwanGG_Tip" },
    }
    for _, item in ipairs(map) do
        local gui = engine[item.prop]
        if typeof(gui) == "Instance" then
            pcall(function()
                gui.Name = item.name
            end)
        end
    end
end

local function registerGlassTheme(engine)
    if type(engine.AddTheme) ~= "function" then
        return "Dark"
    end

    local ok = pcall(function()
        engine:AddTheme({
            Name = "SofwanGlass",

            Accent = Color3.fromHex("#0B1220"),
            Dialog = Color3.fromHex("#151F30"),
            Outline = Color3.fromHex("#FFFFFF"),
            Text = Color3.fromHex("#F5F7FA"),
            Placeholder = Color3.fromHex("#7D8B9F"),
            Background = Color3.fromHex("#070B14"),
            Button = Color3.fromHex("#0A84FF"),
            Icon = Color3.fromHex("#9AD0FF"),
            Primary = Color3.fromHex("#0A84FF"),

            Toggle = Color3.fromHex("#30D158"),
            Slider = Color3.fromHex("#0A84FF"),
            Checkbox = Color3.fromHex("#0A84FF"),
            SliderIcon = Color3.fromHex("#CBD5E1"),

            PanelBackground = Color3.fromHex("#FFFFFF"),
            PanelBackgroundTransparency = 0.93,

            LabelBackground = Color3.fromHex("#0F172A"),
            LabelBackgroundTransparency = 0.68,

            ElementBackground = Color3.fromHex("#E2E8F0"),
            ElementBackgroundTransparency = 0.88,

            SectionBoxBackground = Color3.fromHex("#FFFFFF"),
            SectionBoxBackgroundTransparency = 0.92,
            SectionBoxBorder = Color3.fromHex("#FFFFFF"),
            SectionBoxBorderTransparency = 0.84,

            TabBackground = Color3.fromHex("#FFFFFF"),
            TabBackgroundHoverTransparency = 0.94,
            TabBackgroundActiveTransparency = 0.84,
            TabBorder = Color3.fromHex("#FFFFFF"),
            TabBorderTransparencyActive = 0.78,
        })
    end)

    return ok and "SofwanGlass" or "Dark"
end

local function cloneArray(arr)
    local out = {}
    for i, v in ipairs(arr) do
        out[i] = v
    end
    return out
end

local function wrapControlHandle(raw)
    if type(raw) ~= "table" then
        return raw
    end
    local origLock = raw.Lock
    if type(origLock) == "function" then
        raw.Lock = function(selfHandle, lockTitle)
            if lockTitle ~= nil then
                selfHandle.LockedTitle = tostring(lockTitle)
            end
            return origLock(selfHandle, lockTitle)
        end
    else
        raw.Lock = function() end
    end
    if type(raw.Unlock) ~= "function" then
        raw.Unlock = function() end
    end
    return raw
end

function UIAdapter.new(deps)
    local logger = deps and deps.Logger
    local config = deps and deps.Config
    local checkRequires = deps and deps.CheckRequires
    local customHttpGet = deps and deps.HttpGet

    local engine = loadUIEngine(logger, customHttpGet)
    maskEngineInstances(engine)
    local themeName = registerGlassTheme(engine)

    engine.TransparencyValue = 0.16

    return setmetatable({
        _engine = engine,
        _themeName = themeName,
        _logger = logger,
        _config = config,
        _checkRequires = checkRequires,
        _window = nil,
        _destroyed = false,
        _tabs = {},
        _sections = setmetatable({}, { __mode = "k" }),
        _mountedKeys = {},
        _dialogOpen = false,
        _dialogOpenedAt = 0,
        _motionConns = {},
        _activeTweens = {},
    }, UIAdapter)
end

function UIAdapter:_playTween(slot, obj, info, props)
    local prev = self._activeTweens[slot]
    if prev then
        pcall(function() prev:Cancel() end)
    end
    local ok, tw = pcall(function()
        local created = TweenService:Create(obj, info, props)
        created:Play()
        return created
    end)
    if ok and tw then
        self._activeTweens[slot] = tw
    end
end

function UIAdapter:_attachMotionHooks(window)
    if not window then
        return
    end

    local mainRoot = window.UIElements and window.UIElements.Main and window.UIElements.Main.Main
    local mainScale = ensureMotionScale(mainRoot)

    local function pulseOpen()
        if not mainScale then
            return
        end
        mainScale.Scale = 0.94
        self:_playTween("windowOpen", mainScale, IOS_SPRING, { Scale = 1 })
    end

    if type(window.OnOpen) == "function" then
        pcall(function()
            window:OnOpen(pulseOpen)
        end)
    end
    pulseOpen()

    if window.TabModule and type(window.TabModule.OnChange) == "function" then
        local prevOnChange = window.TabModule.OnChangeFunc
        pcall(function()
            window.TabModule:OnChange(function(tabIndex)
                if type(prevOnChange) == "function" then
                    prevOnChange(tabIndex)
                end
                local container = window.TabModule.Containers and window.TabModule.Containers[tabIndex]
                local cScale = ensureMotionScale(container)
                if cScale then
                    cScale.Scale = 0.985
                    self:_playTween("tabSwitch", cScale, IOS_TAB, { Scale = 1 })
                end
            end)
        end)
    end

    local openBtnWrap = window.OpenButtonMain and window.OpenButtonMain.Button
    local openBtn = openBtnWrap and openBtnWrap.TextButton
    if typeof(openBtn) == "Instance" then
        local pillScale = ensureMotionScale(openBtnWrap.Frame or openBtn)
        if pillScale then
            local function tweenPill(targetScale)
                self:_playTween("openPill", pillScale, IOS_TAP, { Scale = targetScale })
            end
            pcall(function()
                table.insert(self._motionConns, openBtn.MouseEnter:Connect(function()
                    tweenPill(1.04)
                end))
                table.insert(self._motionConns, openBtn.MouseLeave:Connect(function()
                    tweenPill(1)
                end))
                table.insert(self._motionConns, openBtn.MouseButton1Down:Connect(function()
                    tweenPill(0.92)
                end))
                table.insert(self._motionConns, openBtn.MouseButton1Up:Connect(function()
                    tweenPill(1)
                end))
            end)
        end
    end
end

function UIAdapter:SelectTab(index)
    if self._window and type(self._window.SelectTab) == "function" then
        pcall(function()
            self._window:SelectTab(index or 1)
        end)
    end
end

function UIAdapter:SetRequiresChecker(fn)
    if type(fn) == "function" or fn == nil then
        self._checkRequires = fn
    end
end

function UIAdapter:IsDestroyed()
    return self._destroyed == true
end

function UIAdapter:IsReady()
    return (self._destroyed ~= true) and (self._window ~= nil)
end

function UIAdapter:CreateWindow(opts)
    opts = opts or {}
    if self._destroyed then
        return nil
    end
    if self._window then
        return self._window
    end

    local title = tostring(opts.Title or "Sofwan.gg")

    if type(self._engine) == "table" and self._engine.Window ~= nil then
        self._engine.Window = nil
    end

    local primaryConfig = {
        Title = title,
        Author = opts.Author,
        Icon = opts.Icon or "sparkles",
        Folder = opts.Folder or "SofwanGG",
        Size = opts.Size or UDim2.fromOffset(580, 420),
        SideBarWidth = opts.SideBarWidth or 178,
        Radius = opts.Radius or 20,
        ElementsRadius = opts.ElementsRadius or 12,
        Theme = opts.Theme or self._themeName,
        Transparent = opts.Transparent ~= false,
        Acrylic = opts.Acrylic ~= false,
        NewElements = true,
        HideSearchBar = opts.HideSearchBar == true,
        IgnoreAlerts = opts.IgnoreAlerts == true,
        ToggleKey = opts.ToggleKey or Enum.KeyCode.RightControl,
        Topbar = {
            Height = 42,
            ButtonsType = "Mac",
        },
        OpenButton = {
            Title = title,
            Icon = opts.Icon or "sparkles",
            CornerRadius = UDim.new(1, 0),
            StrokeThickness = 1.2,
            Enabled = true,
            Draggable = true,
            OnlyMobile = opts.OnlyMobile == true,
            Scale = opts.OpenButtonScale or 0.58,
            Color = ColorSequence.new(
                Color3.fromHex("#38BDF8"),
                Color3.fromHex("#0A84FF")
            ),
        },
    }

    local okWin, window = pcall(function()
        return self._engine:CreateWindow(primaryConfig)
    end)

    if (not okWin) or window == nil then
        if self._logger then
            self._logger:Warn("ui_adapter", "Primary CreateWindow failed; retrying safe fallback.")
        end
        if type(self._engine) == "table" then
            self._engine.Window = nil
        end
        local okFallback, fallbackWin = pcall(function()
            return self._engine:CreateWindow({
                Title = title,
                Folder = opts.Folder or "SofwanGG",
                Size = opts.Size or UDim2.fromOffset(580, 420),
                Theme = "Dark",
                Transparent = false,
                Acrylic = false,
                ToggleKey = opts.ToggleKey or Enum.KeyCode.RightControl,
            })
        end)
        if okFallback and fallbackWin ~= nil then
            window = fallbackWin
        else
            local errMsg = (not okWin and tostring(window)) or (not okFallback and tostring(fallbackWin)) or "CreateWindow returned nil"
            error("UIAdapter: Failed to create window (" .. errMsg .. ")")
        end
    end

    maskEngineInstances(self._engine)
    self:_attachMotionHooks(window)
    self._window = window
    return window
end

function UIAdapter:Confirm(opts)
    opts = type(opts) == "table" and opts or {}
    local title = tostring(opts.Title or "Konfirmasi")
    local content = tostring(opts.Content or "Lanjutkan tindakan ini?")
    local confirmText = tostring(opts.ConfirmText or "Lanjutkan")
    local cancelText = tostring(opts.CancelText or "Batal")
    local icon = opts.Icon or "shield-alert"

    if self._dialogOpen then
        if (os.clock() - (self._dialogOpenedAt or 0)) < 15 then
            return false
        end
        self._dialogOpen = false
    end

    if not self._window or type(self._window.Dialog) ~= "function" then
        self:Notify(title, "Dialog tidak tersedia; tindakan dibatalkan.", 4)
        if type(opts.OnCancel) == "function" then
            pcall(opts.OnCancel)
        end
        return false
    end

    self._dialogOpen = true
    self._dialogOpenedAt = os.clock()
    local settled = false

    local function finish(callback)
        if settled then
            return
        end
        settled = true
        self._dialogOpen = false
        if type(callback) == "function" then
            task.defer(function()
                self:_safeInvoke("dialog", callback)
            end)
        end
    end

    local ok, dialogObj = pcall(function()
        return self._window:Dialog({
            Icon = icon,
            Title = title,
            Content = content,
            Buttons = {
                {
                    Title = cancelText,
                    Variant = "Secondary",
                    Callback = function()
                        finish(opts.OnCancel)
                    end,
                },
                {
                    Title = confirmText,
                    Variant = "Primary",
                    Callback = function()
                        finish(opts.OnConfirm)
                    end,
                },
            },
        })
    end)

    if ok and type(dialogObj) == "table" and dialogObj.UIElements and typeof(dialogObj.UIElements.Main) == "Instance" then
        pcall(function()
            local conn
            conn = dialogObj.UIElements.Main.AncestryChanged:Connect(function(_, parent)
                if parent == nil then
                    if not settled then
                        settled = true
                        self._dialogOpen = false
                    end
                    if conn then
                        conn:Disconnect()
                    end
                end
            end)
        end)
    end

    if not ok then
        self._dialogOpen = false
        if self._logger then
            self._logger:Warn("ui_adapter", "Dialog error: " .. tostring(dialogObj))
        end
        self:Notify(title, "Gagal membuka dialog konfirmasi.", 4)
        if type(opts.OnCancel) == "function" then
            pcall(opts.OnCancel)
        end
        return false
    end

    return true
end

function UIAdapter:GetOrCreateTab(tabName, icon)
    if self._destroyed then
        return nil
    end

    local key = tostring(tabName or "General")
    if self._tabs[key] then
        return self._tabs[key]
    end

    if not self._window then
        error("UIAdapter: Window must be created before GetOrCreateTab")
    end

    local tabObj = self._window:Tab({
        Title = key,
        Icon = icon or "sliders-horizontal",
        Border = true,
    })

    self._tabs[key] = tabObj
    self._sections[tabObj] = {}
    return tabObj
end

function UIAdapter:GetOrCreateSection(tabObj, sectionName)
    if self._destroyed or tabObj == nil then
        return nil
    end

    local key = tostring(sectionName or "General")
    self._sections[tabObj] = self._sections[tabObj] or {}

    if self._sections[tabObj][key] then
        return self._sections[tabObj][key]
    end

    local sectionObj = tabObj:Section({
        Title = key,
        Box = true,
        BoxBorder = true,
        Opened = true,
    })

    self._sections[tabObj][key] = sectionObj
    return sectionObj
end

function UIAdapter:_safeInvoke(sourceName, callback, ...)
    if type(callback) ~= "function" then
        return true
    end

    local args = { ... }
    local ok, err = xpcall(function()
        callback(table.unpack(args))
    end, debug.traceback)

    if not ok then
        if self._logger then
            self._logger:Error(sourceName, tostring(err))
        else
            warn("[Sofwan.gg][" .. tostring(sourceName) .. "] execution error")
        end
        self:Notify("Module Error", string.format("%s failed. See Diagnostics.", tostring(sourceName)), 4)
    end

    return ok
end

function UIAdapter:_buildElementCtx(baseCtx, elementMaid)
    return {
        State = baseCtx.State,
        Maid = elementMaid or baseCtx.Maid,
        RootMaid = baseCtx.Maid,
        Notify = baseCtx.Notify,
        Logger = baseCtx.Logger,
        Config = baseCtx.Config,
        UI = baseCtx.UI,
        ModuleName = baseCtx.ModuleName,
        CheckRequires = baseCtx.CheckRequires or self._checkRequires,
    }
end

function UIAdapter:_readSavedValue(moduleName, elementDef, configKey)
    if not self._config or not configKey then
        return nil
    end

    local val = self._config:Get(configKey, nil)
    if val ~= nil then
        return val
    end

    if elementDef.Id and tostring(elementDef.Id) ~= "" and type(self._config.MakeLegacyKey) == "function" then
        local legacyKey = self._config.MakeLegacyKey(moduleName, elementDef)
        if legacyKey ~= configKey then
            local legacyVal = self._config:Get(legacyKey, nil)
            if legacyVal ~= nil then
                self._config:Set(configKey, legacyVal)
                return legacyVal
            end
        end
    end

    return nil
end

function UIAdapter:_resolveLockState(elementDef)
    if elementDef.Locked == true then
        return true, tostring(elementDef.LockedTitle or "Unavailable")
    end

    if elementDef.Requires ~= nil and type(self._checkRequires) == "function" then
        local ok, reason = self._checkRequires(elementDef.Requires)
        if not ok then
            return true, tostring(reason or "Unsupported by executor")
        end
    end

    return false, nil
end

function UIAdapter:AddElement(sectionObj, elementDef, ctx)
    if sectionObj == nil or type(elementDef) ~= "table" then
        if self._logger then
            self._logger:Warn("ui_adapter", "Skipped invalid UI element definition.")
        end
        return nil
    end

    ctx = ctx or {}
    local moduleName = tostring(ctx.ModuleName or "Module")
    local elType = inferElementType(elementDef)
    local title = tostring(elementDef.Title or elType)
    local desc = elementDef.Desc
    local saveEnabled = elementDef.Save ~= false and self._config ~= nil
    local configKey = saveEnabled and self._config.MakeKey(moduleName, elementDef) or nil
    local sourceLabel = moduleName .. ":" .. title
    local isLocked, lockReason = self:_resolveLockState(elementDef)

    local explicitMountId = elementDef.Flag or elementDef.Id
    local mountKey = (explicitMountId and tostring(explicitMountId) ~= "")
        and (moduleName .. "::" .. tostring(explicitMountId))
        or nil
    if mountKey and elementDef.AllowDuplicate ~= true and self._mountedKeys[mountKey] then
        if self._logger then
            self._logger:Warn("ui_adapter", "Prevented duplicate mount for '" .. mountKey .. "'.")
        end
        return self._mountedKeys[mountKey]
    end

    local function registerMounted(handle)
        if mountKey and handle ~= nil then
            self._mountedKeys[mountKey] = handle
        end
        return handle
    end

    if isLocked and lockReason and not desc then
        desc = lockReason
    end

    if elType == "Toggle" then
        local savedVal = (not isLocked) and self:_readSavedValue(moduleName, elementDef, configKey) or nil
        local initialBool = if isLocked then false elseif savedVal ~= nil then (savedVal == true) else (elementDef.Default == true)
        local elementMaid = ctx.Maid and ctx.Maid:CreateChildMaid() or nil
        local elementCtx = self:_buildElementCtx(ctx, elementMaid)
        local mounted = false
        local firedDuringMount = false

        local function handleToggle(state)
            if not mounted then
                firedDuringMount = true
            end
            if isLocked then
                self:Notify(title, lockReason or "Unavailable", 3)
                return
            end
            local active = state == true
            if saveEnabled and mounted then
                self._config:Set(configKey, active)
            end
            if active then
                if elementMaid then
                    elementMaid:DoCleaning()
                end
                self:_safeInvoke(sourceLabel, elementDef.Callback, true, elementCtx)
            else
                self:_safeInvoke(sourceLabel, elementDef.Callback, false, elementCtx)
                if elementMaid then
                    elementMaid:DoCleaning()
                end
            end
        end

        local control = sectionObj:Toggle({
            Title = title,
            Desc = desc,
            Icon = elementDef.Icon,
            Value = initialBool,
            Locked = isLocked,
            LockedTitle = lockReason,
            Callback = handleToggle,
        })

        mounted = true
        if (not isLocked) and initialBool and (not firedDuringMount) and elementDef.RunOnLoad ~= false then
            task.defer(function()
                handleToggle(true)
            end)
        end

        return registerMounted(wrapControlHandle(control))
    elseif elType == "Slider" then
        local minVal = tonumber(elementDef.Min) or 0
        local maxVal = tonumber(elementDef.Max) or 100
        if maxVal <= minVal then
            maxVal = minVal + 1
        end
        local stepVal = tonumber(elementDef.Step) or 1
        if stepVal <= 0 then
            stepVal = 1
        end
        local savedVal = (not isLocked) and tonumber(self:_readSavedValue(moduleName, elementDef, configKey)) or nil
        local defaultVal = savedVal or tonumber(elementDef.Default) or minVal
        defaultVal = math.clamp(defaultVal, minVal, maxVal)

        local sliderDesc = desc
        if elementDef.Suffix and tostring(elementDef.Suffix) ~= "" then
            local suffixText = tostring(elementDef.Suffix)
            sliderDesc = sliderDesc and (sliderDesc .. " (" .. suffixText .. ")") or suffixText
        end

        local elementCtx = self:_buildElementCtx(ctx, ctx.Maid)
        local mounted = false

        local control = sectionObj:Slider({
            Title = title,
            Desc = sliderDesc,
            Step = stepVal,
            IsTooltip = true,
            Locked = isLocked,
            LockedTitle = lockReason,
            Value = {
                Min = minVal,
                Max = maxVal,
                Default = defaultVal,
            },
            Callback = function(value)
                if isLocked then
                    return
                end
                local num = tonumber(value) or defaultVal
                if saveEnabled and mounted then
                    self._config:Set(configKey, num)
                end
                self:_safeInvoke(sourceLabel, elementDef.Callback, num, elementCtx)
            end,
        })

        mounted = true
        if (not isLocked) and savedVal ~= nil and elementDef.RunOnLoad ~= false then
            task.defer(function()
                self:_safeInvoke(sourceLabel, elementDef.Callback, defaultVal, elementCtx)
            end)
        end

        return registerMounted(wrapControlHandle(control))
    elseif elType == "Button" then
        local elementCtx = self:_buildElementCtx(ctx, ctx.Maid)
        local control = sectionObj:Button({
            Title = title,
            Desc = desc,
            Icon = elementDef.Icon or "play",
            Locked = isLocked,
            LockedTitle = lockReason,
            Callback = function()
                if isLocked then
                    self:Notify(title, lockReason or "Unavailable", 3)
                    return
                end
                self:_safeInvoke(sourceLabel, elementDef.Callback, elementCtx)
            end,
        })
        return registerMounted(wrapControlHandle(control))
    elseif elType == "Dropdown" then
        local options = cloneArray(elementDef.Options or elementDef.Values or {})
        local isMulti = elementDef.Multi == true
        local savedVal = (not isLocked) and self:_readSavedValue(moduleName, elementDef, configKey) or nil
        local initialSelection = if savedVal ~= nil then savedVal else elementDef.Default
        local elementCtx = self:_buildElementCtx(ctx, ctx.Maid)
        local mounted = false

        local control = sectionObj:Dropdown({
            Title = title,
            Desc = desc,
            Values = options,
            Value = initialSelection,
            Multi = isMulti,
            AllowNone = elementDef.AllowNone,
            SearchBarEnabled = elementDef.SearchBarEnabled,
            Locked = isLocked,
            LockedTitle = lockReason,
            Callback = function(selected)
                if isLocked then
                    return
                end
                if saveEnabled and mounted then
                    self._config:Set(configKey, selected)
                end
                self:_safeInvoke(sourceLabel, elementDef.Callback, selected, elementCtx)
            end,
        })

        mounted = true
        if (not isLocked) and savedVal ~= nil and elementDef.RunOnLoad ~= false then
            task.defer(function()
                self:_safeInvoke(sourceLabel, elementDef.Callback, initialSelection, elementCtx)
            end)
        end

        return registerMounted(wrapControlHandle(control))
    elseif elType == "Input" then
        local savedVal = (not isLocked) and self:_readSavedValue(moduleName, elementDef, configKey) or nil
        local initialText = tostring(if savedVal ~= nil then savedVal else (elementDef.Default or ""))
        local elementCtx = self:_buildElementCtx(ctx, ctx.Maid)
        local initialized = false

        local control = sectionObj:Input({
            Title = title,
            Desc = desc,
            Placeholder = elementDef.Placeholder or "Enter text...",
            Value = initialText,
            InputIcon = elementDef.Icon,
            Type = elementDef.MultiLine and "Textarea" or "Input",
            Locked = isLocked,
            LockedTitle = lockReason,
            Callback = function(text)
                if not initialized or isLocked then
                    return
                end
                local strText = tostring(text or "")
                if elementDef.Numeric then
                    local num = tonumber(strText)
                    if not num then
                        self:Notify(title, "Please enter a valid number.", 3)
                        return
                    end
                    strText = tostring(num)
                end
                if saveEnabled then
                    self._config:Set(configKey, strText)
                end
                self:_safeInvoke(sourceLabel, elementDef.Callback, strText, elementCtx)
            end,
        })

        initialized = true
        if (not isLocked) and savedVal ~= nil and elementDef.RunOnLoad ~= false then
            task.defer(function()
                self:_safeInvoke(sourceLabel, elementDef.Callback, initialText, elementCtx)
            end)
        end

        return registerMounted(wrapControlHandle(control))
    elseif elType == "Keybind" then
        local savedVal = (not isLocked) and self:_readSavedValue(moduleName, elementDef, configKey) or nil
        local initialKey = savedVal or elementDef.Default or "F"
        if typeof(initialKey) == "EnumItem" then
            initialKey = initialKey.Name
        end
        local elementCtx = self:_buildElementCtx(ctx, ctx.Maid)

        local control = sectionObj:Keybind({
            Title = title,
            Desc = desc,
            Value = tostring(initialKey),
            Locked = isLocked,
            LockedTitle = lockReason,
            Callback = function(keyName)
                if isLocked then
                    return
                end
                if saveEnabled then
                    self._config:Set(configKey, tostring(keyName))
                end
                self:_safeInvoke(sourceLabel, elementDef.Callback, keyName, elementCtx)
            end,
        })
        return registerMounted(wrapControlHandle(control))
    elseif elType == "ColorPicker" then
        local savedVal = (not isLocked) and self:_readSavedValue(moduleName, elementDef, configKey) or nil
        local initialColor = (typeof(savedVal) == "Color3") and savedVal
            or (typeof(elementDef.Default) == "Color3" and elementDef.Default)
            or Color3.fromRGB(10, 132, 255)
        local elementCtx = self:_buildElementCtx(ctx, ctx.Maid)

        if type(sectionObj.Colorpicker) == "function" then
            local okCp, control = pcall(function()
                return sectionObj:Colorpicker({
                    Title = title,
                    Desc = desc,
                    Default = initialColor,
                    Transparency = elementDef.Transparency,
                    Locked = isLocked,
                    LockedTitle = lockReason,
                    Callback = function(color)
                        if isLocked then
                            return
                        end
                        if saveEnabled and typeof(color) == "Color3" then
                            self._config:Set(configKey, color)
                        end
                        self:_safeInvoke(sourceLabel, elementDef.Callback, color, elementCtx)
                    end,
                })
            end)
            if okCp and control then
                return registerMounted(wrapControlHandle(control))
            end
        end

        local fallback = sectionObj:Paragraph({
            Title = title,
            Desc = desc or "Color picker unavailable",
        })
        return registerMounted(wrapControlHandle(fallback))
    elseif elType == "Label" or elType == "Paragraph" then
        local contentText = tostring(elementDef.Content or elementDef.Desc or "")
        local para = sectionObj:Paragraph({
            Title = title,
            Desc = contentText,
        })

        return registerMounted({
            _raw = para,
            SetTitle = function(_, newTitle)
                if para and type(para.SetTitle) == "function" then
                    pcall(para.SetTitle, para, tostring(newTitle))
                end
            end,
            SetDesc = function(_, newContent)
                if para and type(para.SetDesc) == "function" then
                    pcall(para.SetDesc, para, tostring(newContent))
                end
            end,
            SetContent = function(_, newTitle, newContent)
                if para and type(para.SetTitle) == "function" and newTitle ~= nil then
                    pcall(para.SetTitle, para, tostring(newTitle))
                end
                if para and type(para.SetDesc) == "function" and newContent ~= nil then
                    pcall(para.SetDesc, para, tostring(newContent))
                end
            end,
            Lock = function() end,
            Unlock = function() end,
        })
    end

    if self._logger then
        self._logger:Warn(sourceLabel, "Unsupported control type '" .. elType .. "', rendering button fallback.")
    end
    return registerMounted(wrapControlHandle(sectionObj:Button({
        Title = title,
        Desc = desc or "Run action",
        Locked = isLocked,
        LockedTitle = lockReason,
        Callback = function()
            if isLocked then
                self:Notify(title, lockReason or "Unavailable", 3)
                return
            end
            self:_safeInvoke(sourceLabel, elementDef.Callback, self:_buildElementCtx(ctx, ctx.Maid))
        end,
    })))
end

function UIAdapter:Notify(title, content, duration)
    local t = tostring(title or "Sofwan.gg")
    local c = tostring(content or "")
    local d = tonumber(duration) or 3

    local ok = false
    if self._engine and type(self._engine.Notify) == "function" then
        ok = pcall(function()
            self._engine:Notify({
                Title = t,
                Content = c,
                Icon = "bell",
                Duration = d,
            })
        end)
    end

    if not ok then
        pcall(function()
            StarterGui:SetCore("SendNotification", {
                Title = t,
                Text = c,
                Duration = d,
            })
        end)
    end
end

function UIAdapter:Destroy()
    self._destroyed = true
    self._dialogOpen = false
    for slot, tw in pairs(self._activeTweens) do
        pcall(function() tw:Cancel() end)
        self._activeTweens[slot] = nil
    end
    for i, conn in ipairs(self._motionConns) do
        pcall(function() conn:Disconnect() end)
        self._motionConns[i] = nil
    end
    if self._window then
        pcall(function()
            self._window:Destroy()
        end)
        self._window = nil
    end

    if self._engine then
        for _, propName in ipairs({ "ScreenGui", "NotificationGui", "DropdownGui", "TooltipGui" }) do
            local gui = self._engine[propName]
            if typeof(gui) == "Instance" then
                pcall(function()
                    gui:Destroy()
                end)
            end
        end
    end

    self._tabs = {}
    self._sections = setmetatable({}, { __mode = "k" })
    self._mountedKeys = {}
end

return UIAdapter
]=]
    BUNDLE_MODULES["core/ui_generator/binding_engine.lua"] = [=[
local BindingEngine = {}
BindingEngine.__index = BindingEngine

local SUPPORTED_CONTROLS = {
    Toggle = true,
    Slider = true,
    Dropdown = true,
    Button = true,
    Input = true,
    Paragraph = true,
    Keybind = true,
    ColorPicker = true,
    Custom = true,
}

function BindingEngine.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _security = deps.Security,
        _robloxKB = deps.RobloxKB,
    }, BindingEngine)
end

function BindingEngine:IsSupportedControl(controlType)
    return type(controlType) == "string" and SUPPORTED_CONTROLS[controlType] == true
end

function BindingEngine:ValidateBinding(mapping)
    local issues = {}
    if type(mapping) ~= "table" then
        return false, { "Mapping definition is not a table" }
    end
    if not self:IsSupportedControl(mapping.control) then
        table.insert(issues, "Unsupported control type: " .. tostring(mapping.control))
    end
    if type(mapping.title) ~= "string" or mapping.title == "" then
        table.insert(issues, "Mapping missing non-empty title")
    end

    if mapping.policyTier == "no_auto_binding" and mapping.manualOverride ~= true and mapping.enabled == true then
        table.insert(issues, "Blocked mapping (confidence <= 39) cannot be auto-bound without manual override")
    end

    local cfg = type(mapping.config) == "table" and mapping.config or {}
    if mapping.control == "Slider" then
        local lo = tonumber(cfg.min)
        local hi = tonumber(cfg.max)
        if not lo or not hi or hi <= lo then
            table.insert(issues, "Slider requires valid numeric min < max")
        end
    elseif mapping.control == "Dropdown" then
        if type(cfg.options) ~= "table" or #cfg.options == 0 then
            table.insert(issues, "Dropdown requires at least one option")
        end
    end

    local b = type(mapping.binding) == "table" and mapping.binding or {}
    if b.targetClass and b.targetProperty and self._robloxKB and not b.readOnly then
        local pinfo = self._robloxKB:GetProperty(b.targetClass, b.targetProperty)
        if pinfo and pinfo.readOnly then
            table.insert(issues, "Target Roblox property '" .. b.targetClass .. "." .. b.targetProperty .. "' is read-only")
        end
    end

    return (#issues == 0), issues
end

function BindingEngine:DetectConflicts(mappings)
    local conflicts = {}
    local seenIds = {}
    local seenProps = {}
    local seenVars = {}
    local seenFuncs = {}

    for idx, m in ipairs(mappings or {}) do
        if type(m) == "table" and m.enabled ~= false then

            if m.id then
                if seenIds[m.id] then
                    table.insert(conflicts, {
                        kind = "duplicate_id",
                        key = m.id,
                        firstIndex = seenIds[m.id],
                        secondIndex = idx,
                        message = "Duplicate control ID '" .. tostring(m.id) .. "'",
                    })
                else
                    seenIds[m.id] = idx
                end
            end

            local b = type(m.binding) == "table" and m.binding or {}
            if not b.readOnly and m.control ~= "Paragraph" then

                if b.targetClass and b.targetProperty then
                    local pk = tostring(b.targetClass) .. "." .. tostring(b.targetProperty)
                    if seenProps[pk] then
                        table.insert(conflicts, {
                            kind = "property_conflict",
                            key = pk,
                            firstIndex = seenProps[pk],
                            secondIndex = idx,
                            message = "Multiple active controls write to property '" .. pk .. "'",
                        })
                    else
                        seenProps[pk] = idx
                    end
                end

                local vkey = b.fieldRef or b.varName
                if vkey and vkey ~= "" then
                    if seenVars[vkey] then
                        table.insert(conflicts, {
                            kind = "variable_conflict",
                            key = vkey,
                            firstIndex = seenVars[vkey],
                            secondIndex = idx,
                            message = "Multiple active controls bind to variable '" .. tostring(vkey) .. "'",
                        })
                    else
                        seenVars[vkey] = idx
                    end
                end

                if b.funcName and b.funcName ~= "" then
                    if seenFuncs[b.funcName] then
                        table.insert(conflicts, {
                            kind = "function_conflict",
                            key = b.funcName,
                            firstIndex = seenFuncs[b.funcName],
                            secondIndex = idx,
                            message = "Multiple active controls invoke function '" .. tostring(b.funcName) .. "'",
                        })
                    else
                        seenFuncs[b.funcName] = idx
                    end
                end
            end
        end
    end

    return conflicts
end

function BindingEngine:CreateRuntimeBridge(sourceCode, opts)
    opts = type(opts) == "table" and opts or {}
    local security = self._security
    local expectedSha = opts.expectedSha256

    local bridge = {
        _source = tostring(sourceCode or ""),
        _approved = false,
        _executed = false,
        _sandboxEnv = nil,
        _exportedResult = nil,
        _values = {},
        _lastError = nil,
        _expectedSha = expectedSha,
        _security = security,
        _baseEnv = opts.BaseEnv,
        _loader = opts.Loader,
    }

    function bridge:IsApproved()
        return self._approved == true
    end

    function bridge:IsExecuted()
        return self._executed == true
    end

    function bridge:GetValue(key, defaultVal)
        local v = self._values[key]
        if v == nil then return defaultVal end
        return v
    end

    function bridge:SetValue(key, val)
        self._values[key] = val
    end

    function bridge:ApproveAndLoad()
        if self._executed then
            return true, nil
        end
        if self._security and self._expectedSha and self._expectedSha ~= "" then
            local okHash, _, errHash = self._security:VerifyHash(self._source, self._expectedSha)
            if not okHash then
                self._lastError = errHash or "Integrity check failed"
                return false, self._lastError
            end
        end

        self._approved = true
        local loader = self._loader or (type(loadstring) == "function" and loadstring) or (type(load) == "function" and load)
        if not loader then
            self._lastError = "Runtime loader unavailable"
            return false, self._lastError
        end

        local chunk, compErr = loader(self._source)
        if type(chunk) ~= "function" then
            self._lastError = "Compile error: " .. tostring(compErr)
            return false, self._lastError
        end

        local sandbox = setmetatable({}, { __index = self._baseEnv or _G })
        if type(setfenv) == "function" then
            pcall(setfenv, chunk, sandbox)
        end

        local okRun, res = xpcall(chunk, debug.traceback)
        if not okRun then
            self._lastError = tostring(res)
            return false, self._lastError
        end

        self._sandboxEnv = sandbox
        self._exportedResult = res
        self._executed = true
        return true, nil
    end

    function bridge:ResolveCallable(name)
        if type(name) ~= "string" or name == "" then return nil end
        if type(self._exportedResult) == "table" and type(self._exportedResult[name]) == "function" then
            return self._exportedResult[name]
        end
        if type(self._sandboxEnv) == "table" then
            local cur = self._sandboxEnv
            for part in name:gmatch("[^%.]+") do
                if type(cur) ~= "table" then
                    cur = nil
                    break
                end
                cur = cur[part]
            end
            if type(cur) == "function" then
                return cur
            end
        end
        return nil
    end

    function bridge:WriteSandboxVar(varOrField, value)
        if type(varOrField) ~= "string" or varOrField == "" then
            return false
        end
        self._values[varOrField] = value
        if type(self._sandboxEnv) ~= "table" then
            return false
        end
        local parts = {}
        for part in varOrField:gmatch("[^%.]+") do
            table.insert(parts, part)
        end
        if #parts == 1 then
            self._sandboxEnv[parts[1]] = value
            return true
        elseif #parts >= 2 then
            local cur = self._sandboxEnv
            for i = 1, #parts - 1 do
                if type(cur[parts[i]]) ~= "table" then
                    return false
                end
                cur = cur[parts[i]]
            end
            cur[parts[#parts]] = value
            return true
        end
        return false
    end

    return bridge
end

return BindingEngine
]=]
    BUNDLE_MODULES["core/ui_generator/callback_factory.lua"] = [=[
local CallbackFactory = {}
CallbackFactory.__index = CallbackFactory

local function resolveRobloxTarget(targetClass, gameRef)
    local g = gameRef or (type(game) == "userdata" or type(game) == "table") and game or nil
    if not g or type(g.GetService) ~= "function" then
        return nil
    end
    if targetClass == "Humanoid" then
        local ok, players = pcall(g.GetService, g, "Players")
        local lp = ok and players and players.LocalPlayer
        local char = lp and lp.Character
        return char and type(char.FindFirstChildOfClass) == "function" and char:FindFirstChildOfClass("Humanoid") or nil
    elseif targetClass == "Camera" then
        local ok, ws = pcall(g.GetService, g, "Workspace")
        return ok and ws and ws.CurrentCamera or nil
    elseif targetClass == "Lighting" or targetClass == "Workspace" or targetClass == "SoundService" then
        local ok, svc = pcall(g.GetService, g, targetClass)
        return ok and svc or nil
    end
    return nil
end

function CallbackFactory.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _logger = deps.Logger,
        _ui = deps.UI,
        _gameRef = deps.Game,
    }, CallbackFactory)
end

function CallbackFactory:_applyBinding(mapping, value, bridge, ctx)
    local binding = type(mapping.binding) == "table" and mapping.binding or {}
    local kind = binding.kind
    local control = mapping.control

    if control == "Paragraph" or binding.readOnly then
        return true, "read_only"
    end

    if kind == "start_stop_pair" then
        local fnName = (value == true) and binding.funcName or binding.stopFuncName
        local fn = bridge and bridge:ResolveCallable(fnName)
        if type(fn) == "function" then
            fn()
            return true, "called:" .. tostring(fnName)
        end
        if binding.varName or binding.fieldRef then
            bridge:WriteSandboxVar(binding.fieldRef or binding.varName, value == true)
            return true, "state_fallback"
        end
        return false, "Start/Stop function unavailable in runtime environment"
    elseif kind == "toggle_call" then
        local fn = bridge and bridge:ResolveCallable(binding.funcName)
        if type(fn) == "function" then
            fn()
            return true, "toggled:" .. tostring(binding.funcName)
        end
        if binding.varName or binding.fieldRef then
            bridge:WriteSandboxVar(binding.fieldRef or binding.varName, value == true)
            return true, "state_fallback"
        end
        return false, "Toggle function unavailable"
    elseif kind == "action_call" then
        local fn = bridge and bridge:ResolveCallable(binding.funcName)
        if type(fn) == "function" then
            fn()
            return true, "invoked:" .. tostring(binding.funcName)
        end
        return false, "Action function '" .. tostring(binding.funcName) .. "' unavailable"
    elseif kind == "setter_call" then
        local val = value
        if control == "Input" and mapping.config and mapping.config.numeric then
            local n = tonumber(value)
            if not n then
                return false, "Invalid numeric input"
            end
            val = n
        end
        local fn = bridge and bridge:ResolveCallable(binding.funcName)
        if type(fn) == "function" then
            fn(val)
            return true, "setter:" .. tostring(binding.funcName)
        end

        if binding.targetClass and binding.targetProperty then
            local inst = resolveRobloxTarget(binding.targetClass, self._gameRef)
            if inst then
                local okSet, errSet = pcall(function()
                    inst[binding.targetProperty] = val
                end)
                if okSet then
                    return true, "property_fallback:" .. binding.targetClass .. "." .. binding.targetProperty
                end
                return false, tostring(errSet)
            end
        end
        if binding.varName or binding.fieldRef then
            bridge:WriteSandboxVar(binding.fieldRef or binding.varName, val)
            return true, "state_fallback"
        end
        return false, "Setter '" .. tostring(binding.funcName) .. "' unavailable"
    elseif kind == "property_target" or (binding.targetClass and binding.targetProperty) then
        local val = value
        if control == "Input" and mapping.config and mapping.config.numeric then
            local n = tonumber(value)
            if not n then return false, "Invalid numeric input" end
            val = n
        end
        local inst = resolveRobloxTarget(binding.targetClass, self._gameRef)
        if inst then
            local okSet, errSet = pcall(function()
                inst[binding.targetProperty] = val
            end)
            if okSet then
                return true, "property:" .. binding.targetClass .. "." .. binding.targetProperty
            end
            return false, tostring(errSet)
        end
        if bridge and (binding.varName or binding.fieldRef) then
            bridge:WriteSandboxVar(binding.fieldRef or binding.varName, val)
            return true, "state_stored"
        end
        return false, "Target object '" .. tostring(binding.targetClass) .. "' not currently available"
    elseif kind == "state_var" or kind == "table_field" then
        local val = value
        if control == "Input" and mapping.config and mapping.config.numeric then
            local n = tonumber(value)
            if not n then return false, "Invalid numeric input" end
            val = n
        end
        if bridge then
            bridge:WriteSandboxVar(binding.fieldRef or binding.varName, val)
            return true, "state_updated"
        end
        return false, "Runtime bridge unavailable"
    end

    return false, "Custom control requires manual callback binding"
end

function CallbackFactory:Build(mapping, bridge, opts)
    opts = type(opts) == "table" and opts or {}
    local ui = opts.UI or self._ui
    local logger = opts.Logger or self._logger
    local moduleName = tostring(opts.ModuleName or "GeneratedUI")
    local requireApproval = opts.RequireApproval ~= false

    return function(arg1, arg2)

        local value, ctx
        if mapping.control == "Button" then
            value = true
            ctx = arg1
        else
            value = arg1
            ctx = arg2
        end

        if mapping.control == "Paragraph" or (mapping.binding and mapping.binding.readOnly) then
            return true, "read_only"
        end

        if not bridge then
            return false, "No runtime bridge bound"
        end

        local function executeBound()
            local ok, resOrErr, detail = xpcall(function()
                return self:_applyBinding(mapping, value, bridge, ctx)
            end, debug.traceback)

            if not ok then
                if logger then
                    logger:Error(moduleName, "Generated callback crashed: " .. tostring(resOrErr))
                end
                return false, tostring(resOrErr)
            end
            if not resOrErr and logger then
                logger:Warn(moduleName, "Binding warning (" .. tostring(mapping.title) .. "): " .. tostring(detail))
            end
            return resOrErr, detail
        end

        if requireApproval and not bridge:IsApproved() then
            if ui and type(ui.Confirm) == "function" then
                local confirmed = false
                ui:Confirm({
                    Title = "Run Script Binding",
                    Content = "Approve loading '" .. moduleName .. "' to apply '" .. tostring(mapping.title) .. "'? Static analysis does not guarantee safety.",
                    ConfirmText = "Approve & Run",
                    CancelText = "Cancel",
                    OnConfirm = function()
                        local okLoad, errLoad = bridge:ApproveAndLoad()
                        if okLoad then
                            confirmed = true
                            executeBound()
                        elseif ui.Notify then
                            ui:Notify(moduleName, "Load failed: " .. tostring(errLoad), 4)
                        end
                    end,
                })
                return confirmed, confirmed and "approved" or "awaiting_approval"
            end
            return false, "Execution requires explicit user approval"
        end

        if not bridge:IsExecuted() then
            local okLoad, errLoad = bridge:ApproveAndLoad()
            if not okLoad then
                return false, errLoad
            end
        end

        return executeBound()
    end
end

return CallbackFactory
]=]
    BUNDLE_MODULES["core/ui_generator/layout_engine.lua"] = [=[
local LayoutEngine = {}
LayoutEngine.__index = LayoutEngine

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
]=]
    BUNDLE_MODULES["core/ui_generator/control_factory.lua"] = [=[
local ControlFactory = {}
ControlFactory.__index = ControlFactory

local function buildColor3(defaultCfg)
    if typeof and typeof(defaultCfg) == "Color3" then
        return defaultCfg
    end
    if type(Color3) == "table" or type(Color3) == "userdata" then
        if type(defaultCfg) == "table" and type(defaultCfg.args) == "table" then
            local a = defaultCfg.args
            if defaultCfg.ctor == "Color3.fromRGB" and #a >= 3 and type(Color3.fromRGB) == "function" then
                return Color3.fromRGB(tonumber(a[1]) or 255, tonumber(a[2]) or 255, tonumber(a[3]) or 255)
            elseif defaultCfg.ctor == "Color3.new" and #a >= 3 and type(Color3.new) == "function" then
                return Color3.new(tonumber(a[1]) or 1, tonumber(a[2]) or 1, tonumber(a[3]) or 1)
            elseif defaultCfg.ctor == "Color3.fromHex" and type(a[1]) == "string" and type(Color3.fromHex) == "function" then
                local ok, c = pcall(Color3.fromHex, a[1])
                if ok and c then return c end
            end
        end
        if type(Color3.fromRGB) == "function" then
            return Color3.fromRGB(10, 132, 255)
        end
    end
    return defaultCfg
end

function ControlFactory.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _ui = deps.UI,
        _bindingEngine = deps.BindingEngine,
        _callbackFactory = deps.CallbackFactory,
        _layoutEngine = deps.LayoutEngine,
        _logger = deps.Logger,
    }, ControlFactory)
end

function ControlFactory:ToElementDef(item, bridge, opts)
    local m = item.mapping
    local ctl = m.control
    local cfg = type(m.config) == "table" and m.config or {}

    if self._bindingEngine and not self._bindingEngine:IsSupportedControl(ctl) then
        return nil, "Unsupported control type: " .. tostring(ctl)
    end

    if self._bindingEngine then
        local okBind, issues = self._bindingEngine:ValidateBinding(m)
        if not okBind then
            return nil, table.concat(issues, "; ")
        end
    end

    local cb = self._callbackFactory and self._callbackFactory:Build(m, bridge, opts) or nil

    local baseDef = {
        Id = item.id,
        Title = item.title,
        Desc = item.desc,
        Order = item.order,
        Save = (ctl ~= "Button" and ctl ~= "Paragraph" and ctl ~= "Custom"),
        RunOnLoad = false,
    }

    if ctl == "Toggle" then
        baseDef.Type = "Toggle"
        baseDef.Default = cfg.default == true
        baseDef.Callback = cb
    elseif ctl == "Slider" then
        baseDef.Type = "Slider"
        baseDef.Min = tonumber(cfg.min) or 0
        baseDef.Max = tonumber(cfg.max) or 100
        baseDef.Step = tonumber(cfg.step) or 1
        baseDef.Default = tonumber(cfg.default) or baseDef.Min
        baseDef.Callback = cb
    elseif ctl == "Dropdown" then
        baseDef.Type = "Dropdown"
        baseDef.Options = cfg.options or {}
        baseDef.Multi = cfg.multi == true
        baseDef.Default = cfg.default or baseDef.Options[1]
        baseDef.Callback = cb
    elseif ctl == "Button" then
        baseDef.Type = "Button"
        baseDef.Callback = cb
    elseif ctl == "Input" then
        baseDef.Type = "Input"
        baseDef.Numeric = cfg.numeric == true
        baseDef.Default = tostring(cfg.default or "")
        baseDef.Placeholder = cfg.placeholder or (baseDef.Numeric and "Enter number" or "Enter value")
        baseDef.Callback = cb
    elseif ctl == "Keybind" then
        baseDef.Type = "Keybind"
        baseDef.Default = tostring(cfg.default or "F")
        baseDef.Callback = cb
    elseif ctl == "ColorPicker" then
        baseDef.Type = "ColorPicker"
        baseDef.Default = buildColor3(cfg.default)
        baseDef.Callback = cb
    elseif ctl == "Paragraph" then
        baseDef.Type = "Paragraph"
        baseDef.Content = cfg.content or item.desc or "Read-only status"
    elseif ctl == "Custom" then

        baseDef.Type = "Paragraph"
        baseDef.Content = (item.desc or "Complex behavior") .. " (configure in UI Studio)"
    else
        return nil, "Unsupported control type: " .. tostring(ctl)
    end

    return baseDef, nil
end

function ControlFactory:Render(tabObj, mappings, bridge, ctx, opts)
    opts = type(opts) == "table" and opts or {}
    local ui = opts.UI or self._ui
    if not ui or not tabObj then
        return {
            ok = false,
            error = "UIAdapter and target tab are required",
            mounted = {},
            rejected = {},
            conflicts = {},
        }
    end

    local conflicts = self._bindingEngine and self._bindingEngine:DetectConflicts(mappings) or {}
    local layout = self._layoutEngine and self._layoutEngine:BuildLayout(mappings, opts) or { sections = {} }

    local mounted = {}
    local rejected = {}
    local sectionPrefix = opts.SectionPrefix and (tostring(opts.SectionPrefix) .. " — ") or ""
    local childMaid = ctx and ctx.Maid and type(ctx.Maid.CreateChildMaid) == "function" and ctx.Maid:CreateChildMaid() or nil
    local renderCtx = {}
    if type(ctx) == "table" then
        for k, v in pairs(ctx) do renderCtx[k] = v end
    end
    if childMaid then renderCtx.Maid = childMaid end
    renderCtx.ModuleName = opts.ModuleName or renderCtx.ModuleName or "GeneratedUI"

    for _, section in ipairs(layout.sections or {}) do
        local secObj = ui:GetOrCreateSection(tabObj, sectionPrefix .. section.name)
        for _, item in ipairs(section.items or {}) do
            local elemDef, errDef = self:ToElementDef(item, bridge, {
                UI = ui,
                Logger = self._logger,
                ModuleName = renderCtx.ModuleName,
                RequireApproval = opts.RequireApproval,
            })
            if not elemDef then
                table.insert(rejected, { id = item.id, title = item.title, reason = errDef })
            else
                local okAdd, handleOrErr = xpcall(function()
                    return ui:AddElement(secObj, elemDef, renderCtx)
                end, debug.traceback)
                if okAdd and handleOrErr then
                    table.insert(mounted, {
                        id = item.id,
                        title = item.title,
                        control = item.control,
                        section = section.name,
                        handle = handleOrErr,
                    })
                else
                    table.insert(rejected, {
                        id = item.id,
                        title = item.title,
                        reason = tostring(handleOrErr),
                    })
                end
            end
        end
    end

    return {
        ok = true,
        mounted = mounted,
        mountedCount = #mounted,
        rejected = rejected,
        conflicts = conflicts,
        duplicatesRemoved = layout.duplicatesRemoved or {},
        skipped = layout.skipped or {},
        maid = childMaid,
    }
end

return ControlFactory
]=]
    BUNDLE_MODULES["core/ui_generator/preview.lua"] = [=[
local PreviewEngine = {}
PreviewEngine.__index = PreviewEngine

local TIER_BADGES = {
    auto_generate = "Auto",
    generate_with_review = "Review",
    preview_required = "Preview",
    no_auto_binding = "Blocked",
}

function PreviewEngine.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _layoutEngine = deps.LayoutEngine,
        _bindingEngine = deps.BindingEngine,
    }, PreviewEngine)
end

function PreviewEngine:BuildModel(report, mappings, opts)
    opts = type(opts) == "table" and opts or {}
    local list = mappings or (report and report.mappings) or {}
    local layout = self._layoutEngine
        and self._layoutEngine:BuildLayout(list, {
            includeDisabled = opts.includeDisabled == true,
            includeBlocked = opts.includeBlocked == true,
        })
        or { sections = {}, totalControls = 0, duplicatesRemoved = {}, skipped = {} }

    local conflicts = self._bindingEngine and self._bindingEngine:DetectConflicts(list) or {}

    local state = {}
    local indexById = {}
    local previewSections = {}

    for _, sec in ipairs(layout.sections or {}) do
        local pItems = {}
        for _, item in ipairs(sec.items or {}) do
            local m = item.mapping
            local badge = TIER_BADGES[m.policyTier or "preview_required"] or "Preview"
            local cfg = type(m.config) == "table" and m.config or {}
            local initVal = cfg.default
            if initVal == nil then
                if m.control == "Toggle" then initVal = false
                elseif m.control == "Slider" then initVal = cfg.min or 0
                elseif m.control == "Dropdown" then initVal = (cfg.options and cfg.options[1]) or ""
                elseif m.control == "Input" then initVal = ""
                elseif m.control == "Keybind" then initVal = "F"
                end
            end
            state[item.id] = initVal

            local card = {
                id = item.id,
                title = item.title,
                control = m.control,
                group = sec.name,
                desc = item.desc,
                confidence = m.confidence or 0,
                badge = string.format("%d%% %s", tonumber(m.confidence) or 0, badge),
                policyTier = m.policyTier,
                config = cfg,
                binding = m.binding,
                manualOverride = m.manualOverride == true,
                simulatedOnly = true,
            }
            table.insert(pItems, card)
            indexById[item.id] = card
        end
        table.insert(previewSections, {
            name = sec.name,
            items = pItems,
        })
    end

    local model = {
        scriptName = (report and report.summary and report.summary.name) or opts.name or "Preview",
        executedSource = false,
        sections = previewSections,
        totalControls = layout.totalControls or 0,
        duplicatesRemoved = layout.duplicatesRemoved or {},
        skipped = layout.skipped or {},
        conflicts = conflicts,
        _state = state,
        _indexById = indexById,
        _log = {},
    }

    function model:SimulateInteraction(controlId, newValue)
        local card = self._indexById[controlId]
        if not card then
            return false, "Unknown preview control: " .. tostring(controlId)
        end
        if card.control == "Paragraph" or card.control == "Custom" then
            local msg = string.format("[Preview] %s is read-only/custom (no mutation)", card.title)
            table.insert(self._log, msg)
            return true, msg
        end
        self._state[controlId] = newValue
        local targetDesc = ""
        if card.binding then
            if card.binding.targetClass and card.binding.targetProperty then
                targetDesc = " -> " .. card.binding.targetClass .. "." .. card.binding.targetProperty
            elseif card.binding.funcName then
                targetDesc = " -> " .. card.binding.funcName .. "()"
            elseif card.binding.varName or card.binding.fieldRef then
                targetDesc = " -> " .. tostring(card.binding.fieldRef or card.binding.varName)
            end
        end
        local msg = string.format("[Preview] %s = %s%s (simulated, source not executed)", card.title, tostring(newValue), targetDesc)
        table.insert(self._log, msg)
        return true, msg
    end

    function model:GetState(controlId)
        return self._state[controlId]
    end

    function model:GetLog()
        return self._log
    end

    function model:FormatSummaryText()
        local lines = {
            string.format("Live Preview (Non-Executing) — %d control(s), %d section(s), %d conflict(s)", self.totalControls, #self.sections, #self.conflicts),
        }
        for _, sec in ipairs(self.sections) do
            table.insert(lines, "[" .. sec.name .. "]")
            for _, item in ipairs(sec.items) do
                table.insert(lines, string.format("  - [%s] %s (%s)", item.control, item.title, item.badge))
            end
        end
        return table.concat(lines, "\n")
    end

    return model
end

function PreviewEngine:RenderToUI(ui, tabObj, model, ctx, onSimulate)
    if not ui or not tabObj or not model then
        return { ok = false, mountedCount = 0 }
    end

    local mounted = 0
    local readout = nil
    local statusSec = ui:GetOrCreateSection(tabObj, "Preview Status")
    readout = ui:AddElement(statusSec, {
        Type = "Paragraph",
        Id = "studio_preview_readout",
        Title = "Simulated Preview Output",
        Content = "Preview controls do not execute script source. Interact below to verify layout.",
        Save = false,
        AllowDuplicate = true,
    }, ctx)

    local function pushSim(cardId, val)
        local _, msg = model:SimulateInteraction(cardId, val)
        if readout and type(readout.SetDesc) == "function" then
            readout:SetDesc(msg)
        end
        if type(onSimulate) == "function" then
            pcall(onSimulate, cardId, val, msg)
        end
    end

    for _, sec in ipairs(model.sections or {}) do
        local secObj = ui:GetOrCreateSection(tabObj, "Preview: " .. sec.name)
        for _, card in ipairs(sec.items or {}) do
            local elemDef = {
                Id = "preview_" .. tostring(card.id),
                Title = card.title,
                Desc = card.badge .. (card.desc and (" | " .. card.desc) or ""),
                Save = false,
                RunOnLoad = false,
                AllowDuplicate = true,
            }
            if card.control == "Toggle" then
                elemDef.Type = "Toggle"
                elemDef.Default = card.config.default == true
                elemDef.Callback = function(v) pushSim(card.id, v == true) end
            elseif card.control == "Slider" then
                elemDef.Type = "Slider"
                elemDef.Min = tonumber(card.config.min) or 0
                elemDef.Max = tonumber(card.config.max) or 100
                elemDef.Step = tonumber(card.config.step) or 1
                elemDef.Default = tonumber(card.config.default) or elemDef.Min
                elemDef.Callback = function(v) pushSim(card.id, v) end
            elseif card.control == "Dropdown" then
                elemDef.Type = "Dropdown"
                elemDef.Options = card.config.options or { "Option 1" }
                elemDef.Default = card.config.default or elemDef.Options[1]
                elemDef.Callback = function(v) pushSim(card.id, v) end
            elseif card.control == "Input" then
                elemDef.Type = "Input"
                elemDef.Numeric = card.config.numeric == true
                elemDef.Default = tostring(card.config.default or "")
                elemDef.Callback = function(v) pushSim(card.id, v) end
            elseif card.control == "Keybind" then
                elemDef.Type = "Keybind"
                elemDef.Default = tostring(card.config.default or "F")
                elemDef.Callback = function(v) pushSim(card.id, v) end
            elseif card.control == "ColorPicker" then
                elemDef.Type = "ColorPicker"
                elemDef.Callback = function(v) pushSim(card.id, tostring(v)) end
            elseif card.control == "Button" then
                elemDef.Type = "Button"
                elemDef.Callback = function() pushSim(card.id, "clicked") end
            else
                elemDef.Type = "Paragraph"
                elemDef.Content = tostring(card.config.content or card.desc or "Read-only / Custom control")
            end

            ui:AddElement(secObj, elemDef, ctx)
            mounted = mounted + 1
        end
    end

    return {
        ok = true,
        mountedCount = mounted,
        executedSource = false,
    }
end

return PreviewEngine
]=]
    BUNDLE_MODULES["core/ui_generator/exporter.lua"] = [=[
local PluginExporter = {}
PluginExporter.__index = PluginExporter

local function escapeLuaString(s)
    local str = tostring(s or "")
    str = str:gsub("\\", "\\\\")
    str = str:gsub('"', '\\"')
    str = str:gsub("\r", "")
    str = str:gsub("\n", "\\n")
    return '"' .. str .. '"'
end

local function slugId(raw)
    local s = tostring(raw or "ctl"):lower():gsub("[^a-z0-9]+", "_"):gsub("^_+", ""):gsub("_+$", "")
    if s == "" then s = "ctl" end
    return s
end

local function formatColorExpr(cfg)
    if type(cfg) == "table" and type(cfg.args) == "table" then
        local a = cfg.args
        if cfg.ctor == "Color3.fromRGB" and #a >= 3 then
            return string.format("Color3.fromRGB(%d, %d, %d)", tonumber(a[1]) or 255, tonumber(a[2]) or 255, tonumber(a[3]) or 255)
        elseif cfg.ctor == "Color3.new" and #a >= 3 then
            return string.format("Color3.new(%s, %s, %s)", tostring(tonumber(a[1]) or 1), tostring(tonumber(a[2]) or 1), tostring(tonumber(a[3]) or 1))
        elseif cfg.ctor == "Color3.fromHex" and type(a[1]) == "string" then
            return "Color3.fromHex(" .. escapeLuaString(a[1]) .. ")"
        end
    end
    return "Color3.fromRGB(10, 132, 255)"
end

local function buildTargetResolveSnippet(targetClass)
    if targetClass == "Humanoid" then
        return "local char = Players.LocalPlayer and Players.LocalPlayer.Character\n                    local target = char and char:FindFirstChildOfClass(\"Humanoid\")"
    elseif targetClass == "Camera" then
        return "local target = workspace and workspace.CurrentCamera"
    elseif targetClass == "Lighting" then
        return "local target = game:GetService(\"Lighting\")"
    elseif targetClass == "Workspace" then
        return "local target = workspace"
    elseif targetClass == "SoundService" then
        return "local target = game:GetService(\"SoundService\")"
    end
    return nil
end

function PluginExporter.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _layoutEngine = deps.LayoutEngine,
    }, PluginExporter)
end

function PluginExporter:Export(report, mappings, opts)
    opts = type(opts) == "table" and opts or {}
    local name = tostring(opts.name or (report and report.summary and report.summary.name) or "Generated Plugin")
    local version = tostring(opts.version or "1.0.0")
    local category = tostring(opts.category or "Utility")
    local tab = tostring(opts.tab or category)
    local author = tostring(opts.author or "Sofwan.GG")
    local description = tostring(opts.description or ("Generated plugin module for " .. name))
    local placeIds = opts.placeIds
    local list = mappings or (report and report.mappings) or {}

    local layout = self._layoutEngine
        and self._layoutEngine:BuildLayout(list, { includeDisabled = false, includeBlocked = false })
        or { sections = {} }

    local lines = {
        "--[[",
        "@name: " .. name,
        "@version: " .. version,
        "@category: " .. category,
        "@author: " .. author,
        "@description: " .. description,
        "@type: module",
        "@entry: true",
    }
    if type(placeIds) == "table" and #placeIds > 0 then
        local ids = {}
        for _, id in ipairs(placeIds) do table.insert(ids, tostring(id)) end
        table.insert(lines, "@placeid: " .. table.concat(ids, ","))
    end
    table.insert(lines, "]]")
    table.insert(lines, "")
    table.insert(lines, 'local Players = game:GetService("Players")')
    table.insert(lines, 'local RunService = game:GetService("RunService")')
    table.insert(lines, "")
    table.insert(lines, "return {")
    table.insert(lines, "    Name = " .. escapeLuaString(name) .. ",")
    table.insert(lines, "    Version = " .. escapeLuaString(version) .. ",")
    table.insert(lines, "    Category = " .. escapeLuaString(category) .. ",")
    table.insert(lines, "    Tab = " .. escapeLuaString(tab) .. ",")
    table.insert(lines, "    Order = " .. tostring(tonumber(opts.order) or 50) .. ",")
    table.insert(lines, "    Enabled = true,")
    if type(placeIds) == "table" and #placeIds > 0 then
        local nums = {}
        for _, id in ipairs(placeIds) do
            if tonumber(id) then table.insert(nums, tostring(tonumber(id))) end
        end
        if #nums > 0 then
            table.insert(lines, "    PlaceIds = { " .. table.concat(nums, ", ") .. " },")
        end
    end
    table.insert(lines, "")
    table.insert(lines, "    Init = function(ctx)")
    table.insert(lines, "        ctx.State:Set(" .. escapeLuaString(slugId(name) .. "_ready") .. ", true)")
    table.insert(lines, "    end,")
    table.insert(lines, "")
    table.insert(lines, "    Elements = {")

    local exportedCount = 0
    local orderCounter = 0

    for _, sec in ipairs(layout.sections or {}) do
        for _, item in ipairs(sec.items or {}) do
            local m = item.mapping
            local ctl = m.control
            local cfg = type(m.config) == "table" and m.config or {}
            local b = type(m.binding) == "table" and m.binding or {}
            local elemId = slugId(m.id or m.title)
            local stateKey = slugId(name) .. "_" .. elemId
            orderCounter = orderCounter + 10
            exportedCount = exportedCount + 1

            local targetSnippet = b.targetClass and b.targetProperty and buildTargetResolveSnippet(b.targetClass) or nil

            table.insert(lines, "        {")
            if ctl == "Custom" then
                table.insert(lines, '            Type = "Paragraph",')
            else
                table.insert(lines, "            Type = " .. escapeLuaString(ctl) .. ",")
            end
            table.insert(lines, "            Id = " .. escapeLuaString(elemId) .. ",")
            table.insert(lines, "            Section = " .. escapeLuaString(sec.name) .. ",")
            table.insert(lines, "            Title = " .. escapeLuaString(item.title) .. ",")
            if item.desc and item.desc ~= "" then
                table.insert(lines, "            Desc = " .. escapeLuaString(item.desc) .. ",")
            end
            table.insert(lines, "            Order = " .. tostring(orderCounter) .. ",")

            if ctl == "Toggle" then
                table.insert(lines, "            Default = " .. tostring(cfg.default == true) .. ",")
                table.insert(lines, "            RunOnLoad = false,")
                table.insert(lines, "            Callback = function(enabled, ctx)")
                table.insert(lines, "                ctx.State:Set(" .. escapeLuaString(stateKey) .. ", enabled == true)")
                if targetSnippet then
                    table.insert(lines, "                if enabled then")
                    table.insert(lines, "                    ctx.Maid:GiveTask(RunService.Heartbeat:Connect(function()")
                    table.insert(lines, "                        " .. targetSnippet)
                    table.insert(lines, "                        if target then pcall(function() target[" .. escapeLuaString(b.targetProperty) .. "] = true end) end")
                    table.insert(lines, "                    end))")
                    table.insert(lines, "                else")
                    table.insert(lines, "                    " .. targetSnippet)
                    table.insert(lines, "                    if target then pcall(function() target[" .. escapeLuaString(b.targetProperty) .. "] = false end) end")
                    table.insert(lines, "                end")
                end
                table.insert(lines, "            end,")
            elseif ctl == "Slider" then
                local lo = tonumber(cfg.min) or 0
                local hi = tonumber(cfg.max) or 100
                local st = tonumber(cfg.step) or 1
                local def = tonumber(cfg.default) or lo
                table.insert(lines, "            Min = " .. tostring(lo) .. ",")
                table.insert(lines, "            Max = " .. tostring(hi) .. ",")
                table.insert(lines, "            Step = " .. tostring(st) .. ",")
                table.insert(lines, "            Default = " .. tostring(def) .. ",")
                table.insert(lines, "            RunOnLoad = false,")
                table.insert(lines, "            Callback = function(value, ctx)")
                table.insert(lines, "                local clamped = math.clamp(tonumber(value) or " .. tostring(def) .. ", " .. tostring(lo) .. ", " .. tostring(hi) .. ")")
                table.insert(lines, "                ctx.State:Set(" .. escapeLuaString(stateKey) .. ", clamped)")
                if targetSnippet then
                    table.insert(lines, "                " .. targetSnippet)
                    table.insert(lines, "                if target then pcall(function() target[" .. escapeLuaString(b.targetProperty) .. "] = clamped end) end")
                end
                table.insert(lines, "            end,")
            elseif ctl == "Dropdown" then
                local optLits = {}
                for _, o in ipairs(cfg.options or { "Default" }) do
                    table.insert(optLits, escapeLuaString(o))
                end
                table.insert(lines, "            Options = { " .. table.concat(optLits, ", ") .. " },")
                table.insert(lines, "            Multi = " .. tostring(cfg.multi == true) .. ",")
                table.insert(lines, "            Default = " .. escapeLuaString(cfg.default or (cfg.options and cfg.options[1]) or "Default") .. ",")
                table.insert(lines, "            RunOnLoad = false,")
                table.insert(lines, "            Callback = function(selected, ctx)")
                table.insert(lines, "                ctx.State:Set(" .. escapeLuaString(stateKey) .. ", selected)")
                table.insert(lines, "            end,")
            elseif ctl == "Input" then
                table.insert(lines, "            Numeric = " .. tostring(cfg.numeric == true) .. ",")
                table.insert(lines, "            Default = " .. escapeLuaString(cfg.default or "") .. ",")
                table.insert(lines, "            Placeholder = " .. escapeLuaString(cfg.placeholder or "Enter value") .. ",")
                table.insert(lines, "            RunOnLoad = false,")
                table.insert(lines, "            Callback = function(value, ctx)")
                if cfg.numeric then
                    table.insert(lines, "                local num = tonumber(value)")
                    table.insert(lines, "                if not num then return end")
                    table.insert(lines, "                ctx.State:Set(" .. escapeLuaString(stateKey) .. ", num)")
                else
                    table.insert(lines, "                ctx.State:Set(" .. escapeLuaString(stateKey) .. ", tostring(value or \"\"))")
                end
                table.insert(lines, "            end,")
            elseif ctl == "Keybind" then
                table.insert(lines, "            Default = " .. escapeLuaString(cfg.default or "F") .. ",")
                table.insert(lines, "            RunOnLoad = false,")
                table.insert(lines, "            Callback = function(key, ctx)")
                table.insert(lines, "                ctx.State:Set(" .. escapeLuaString(stateKey) .. ", key)")
                table.insert(lines, "            end,")
            elseif ctl == "ColorPicker" then
                table.insert(lines, "            Default = " .. formatColorExpr(cfg.default) .. ",")
                table.insert(lines, "            RunOnLoad = false,")
                table.insert(lines, "            Callback = function(color, ctx)")
                table.insert(lines, "                ctx.State:Set(" .. escapeLuaString(stateKey) .. ", color)")
                if targetSnippet then
                    table.insert(lines, "                " .. targetSnippet)
                    table.insert(lines, "                if target then pcall(function() target[" .. escapeLuaString(b.targetProperty) .. "] = color end) end")
                end
                table.insert(lines, "            end,")
            elseif ctl == "Button" then
                table.insert(lines, "            Save = false,")
                table.insert(lines, "            Callback = function(ctx)")
                table.insert(lines, "                ctx.Notify(" .. escapeLuaString(name) .. ", " .. escapeLuaString("Executed " .. item.title) .. ", 2)")
                table.insert(lines, "            end,")
            else
                table.insert(lines, "            Save = false,")
                table.insert(lines, "            Content = " .. escapeLuaString(cfg.content or item.desc or "Read-only status") .. ",")
            end

            table.insert(lines, "        },")
        end
    end

    table.insert(lines, "    },")
    table.insert(lines, "}")
    table.insert(lines, "")

    local sourceOut = table.concat(lines, "\n")
    return {
        ok = true,
        source = sourceOut,
        exportedControls = exportedCount,
        suggestedFilename = slugId(name) .. ".lua",
    }
end

return PluginExporter
]=]
    BUNDLE_MODULES["core/ui_generator/editor.lua"] = [=[
local SmartUIStudio = {}
SmartUIStudio.__index = SmartUIStudio

local VALID_TYPES = {
    "Toggle", "Slider", "Dropdown", "Button", "Input", "Paragraph", "Keybind", "ColorPicker", "Custom",
}

local function deepCopy(val)
    if type(val) ~= "table" then return val end
    local out = {}
    for k, v in pairs(val) do
        out[k] = deepCopy(v)
    end
    return out
end

function SmartUIStudio.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _engine = deps.IntelligenceEngine,
        _bindingEngine = deps.BindingEngine,
        _layoutEngine = deps.LayoutEngine,
        _preview = deps.Preview,
        _exporter = deps.Exporter,
        _ui = deps.UI,
        _logger = deps.Logger,
    }, SmartUIStudio)
end

function SmartUIStudio:CreateSession(opts)
    opts = type(opts) == "table" and opts or {}
    local engine = self._engine
    local bindEng = self._bindingEngine
    local previewEng = self._preview
    local exporter = self._exporter

    local session = {
        name = tostring(opts.name or "Untitled Script"),
        source = "",
        report = nil,
        mappings = {},
        selectedIndex = 1,
        manualCounter = 0,
        lastExport = nil,
        lastPreview = nil,
    }

    function session:AnalyzeSource(sourceCode, analyzeOpts)
        analyzeOpts = type(analyzeOpts) == "table" and analyzeOpts or {}
        self.source = tostring(sourceCode or "")
        if analyzeOpts.name then
            self.name = tostring(analyzeOpts.name)
        end
        if not engine then
            return nil, "IntelligenceEngine unavailable"
        end
        local rep = engine:Analyze(self.source, {
            name = self.name,
            bypassCache = analyzeOpts.bypassCache,
            isCancelled = analyzeOpts.isCancelled,
            timeoutSeconds = analyzeOpts.timeoutSeconds,
        })
        self.report = rep
        self.mappings = deepCopy(rep.mappings or {})
        self.selectedIndex = (#self.mappings > 0) and 1 or 0
        self.lastPreview = nil
        self.lastExport = nil
        return rep, nil
    end

    function session:GetMappings()
        return self.mappings
    end

    function session:GetSelected()
        if self.selectedIndex >= 1 and self.selectedIndex <= #self.mappings then
            return self.mappings[self.selectedIndex], self.selectedIndex
        end
        return nil, 0
    end

    function session:SelectControl(indexOrId)
        if type(indexOrId) == "number" then
            if indexOrId >= 1 and indexOrId <= #self.mappings then
                self.selectedIndex = indexOrId
                return self.mappings[indexOrId]
            end
        elseif type(indexOrId) == "string" then
            for i, m in ipairs(self.mappings) do
                if m.id == indexOrId or m.title == indexOrId then
                    self.selectedIndex = i
                    return m
                end
            end
        end
        return nil
    end

    function session:UpdateMapping(index, patch)
        local m = self.mappings[index]
        if not m or type(patch) ~= "table" then
            return false, "Invalid mapping index or patch"
        end

        if patch.title ~= nil and tostring(patch.title) ~= "" then
            m.title = tostring(patch.title)
        end
        if patch.desc ~= nil then
            m.desc = tostring(patch.desc)
        end
        if patch.group ~= nil and tostring(patch.group) ~= "" then
            m.group = tostring(patch.group)
        end
        if patch.enabled ~= nil then
            m.enabled = (patch.enabled == true)
        end
        if patch.control ~= nil then
            if bindEng and not bindEng:IsSupportedControl(patch.control) then
                return false, "Unsupported control type: " .. tostring(patch.control)
            end
            m.control = patch.control
            m.config = type(m.config) == "table" and m.config or {}
            if patch.control == "Slider" then
                m.config.min = tonumber(m.config.min) or 0
                m.config.max = tonumber(m.config.max) or 100
                if m.config.max <= m.config.min then m.config.max = m.config.min + 100 end
                m.config.step = tonumber(m.config.step) or 1
                m.config.default = tonumber(m.config.default) or m.config.min
            elseif patch.control == "Dropdown" then
                if type(m.config.options) ~= "table" or #m.config.options == 0 then
                    m.config.options = { "Option A", "Option B" }
                end
                m.config.default = m.config.default or m.config.options[1]
            end
        end
        if patch.min ~= nil or patch.max ~= nil or patch.step ~= nil or patch.default ~= nil then
            m.config = type(m.config) == "table" and m.config or {}
            if patch.min ~= nil then m.config.min = tonumber(patch.min) end
            if patch.max ~= nil then m.config.max = tonumber(patch.max) end
            if patch.step ~= nil then m.config.step = tonumber(patch.step) end
            if patch.default ~= nil then m.config.default = patch.default end
        end
        if type(patch.options) == "table" and #patch.options > 0 then
            m.config = type(m.config) == "table" and m.config or {}
            m.config.options = deepCopy(patch.options)
            m.config.default = m.config.options[1]
        end

        m.manualOverride = true
        m.validationStatus = "valid"
        return true, nil
    end

    function session:AddManualControl(spec)
        if type(spec) ~= "table" then
            return nil, "Control specification required"
        end
        local ctl = tostring(spec.control or "Button")
        if bindEng and not bindEng:IsSupportedControl(ctl) then
            return nil, "Unsupported control type: " .. ctl
        end
        self.manualCounter = self.manualCounter + 1
        local id = spec.id or ("manual_" .. tostring(self.manualCounter))
        local cfg = deepCopy(spec.config or {})
        if ctl == "Slider" then
            cfg.min = tonumber(cfg.min or spec.min) or 0
            cfg.max = tonumber(cfg.max or spec.max) or 100
            cfg.step = tonumber(cfg.step or spec.step) or 1
            cfg.default = tonumber(cfg.default or spec.default) or cfg.min
        elseif ctl == "Dropdown" then
            cfg.options = (type(cfg.options or spec.options) == "table" and #(cfg.options or spec.options) > 0)
                and deepCopy(cfg.options or spec.options) or { "Default" }
            cfg.default = cfg.default or cfg.options[1]
        elseif ctl == "Toggle" then
            cfg.default = (cfg.default == true) or (spec.default == true)
        elseif ctl == "Input" then
            cfg.numeric = (cfg.numeric == true) or (spec.numeric == true)
            cfg.default = tostring(cfg.default or spec.default or "")
        end

        local rec = {
            id = id,
            behaviorId = "manual_" .. tostring(self.manualCounter),
            behaviorCategory = "manual_override",
            control = ctl,
            title = tostring(spec.title or ("Custom " .. ctl)),
            desc = spec.desc,
            group = tostring(spec.group or "Custom"),
            explanation = "Manually created control in Smart UI Studio.",
            sourceRefs = {},
            relatedVars = {},
            relatedFuncs = {},
            targetClass = spec.targetClass,
            targetProperty = spec.targetProperty,
            config = cfg,
            binding = {
                kind = (spec.targetClass and spec.targetProperty) and "property_target" or "manual_custom",
                targetClass = spec.targetClass,
                targetProperty = spec.targetProperty,
                funcName = spec.funcName,
                varName = spec.varName,
                readOnly = (ctl == "Paragraph"),
            },
            confidence = 100,
            policyTier = "auto_generate",
            evidence = { { kind = "manual_definition", detail = "Defined explicitly by developer in Studio", weight = 100 } },
            unresolvedAssumptions = {},
            validationStatus = "valid",
            securityNotice = "Manual control bindings require user approval before executing external source.",
            order = (#self.mappings + 1) * 10,
            enabled = true,
            manualOverride = true,
        }
        table.insert(self.mappings, rec)
        self.selectedIndex = #self.mappings
        return rec, nil
    end

    function session:RemoveControl(index)
        if index < 1 or index > #self.mappings then
            return false
        end
        table.remove(self.mappings, index)
        if self.selectedIndex > #self.mappings then
            self.selectedIndex = #self.mappings
        end
        return true
    end

    function session:MoveControl(index, direction)
        local targetIdx = (direction == "up") and (index - 1) or (index + 1)
        if index < 1 or index > #self.mappings or targetIdx < 1 or targetIdx > #self.mappings then
            return false
        end
        local tmp = self.mappings[index]
        self.mappings[index] = self.mappings[targetIdx]
        self.mappings[targetIdx] = tmp
        for i, m in ipairs(self.mappings) do
            m.order = i * 10
        end
        self.selectedIndex = targetIdx
        return true
    end

    function session:GetConflicts()
        if not bindEng then return {} end
        return bindEng:DetectConflicts(self.mappings)
    end

    function session:BuildPreview(previewOpts)
        if not previewEng then
            return nil, "PreviewEngine unavailable"
        end
        local model = previewEng:BuildModel(self.report, self.mappings, previewOpts)
        self.lastPreview = model
        return model, nil
    end

    function session:ExportPlugin(exportOpts)
        if not exporter then
            return nil, "PluginExporter unavailable"
        end
        exportOpts = type(exportOpts) == "table" and exportOpts or {}
        if not exportOpts.name then exportOpts.name = self.name end
        local res = exporter:Export(self.report, self.mappings, exportOpts)
        self.lastExport = res
        return res, nil
    end

    function session:GetSummaryText()
        if not self.report then
            return "No script analyzed yet. Paste or select a script to begin."
        end
        local s = self.report.summary or {}
        local conflicts = self:GetConflicts()
        local cats = {}
        for k, v in pairs(self.report.behaviorCategories or {}) do
            table.insert(cats, tostring(k) .. "=" .. tostring(v))
        end
        table.sort(cats)
        local lines = {
            string.format("Script: %s | Status: %s | Time: %sms", self.name, self.report.ok and "OK" or (self.report.partial and "Partial" or "Error"), tostring(self.report.elapsedMs or 0)),
            string.format("Behaviors: %d | Controls: %d | Conflicts: %d | Deprecated APIs: %d", s.totalBehaviors or 0, #self.mappings, #conflicts, s.deprecatedApiCount or 0),
            string.format("Tiers: Auto=%d, Review=%d, Preview=%d, Blocked=%d", s.autoGenerateCount or 0, s.reviewCount or 0, s.previewCount or 0, s.blockedCount or 0),
            "Categories: " .. (#cats > 0 and table.concat(cats, ", ") or "None"),
            "Security: " .. ((self.report.security and self.report.security.hasDynamicExecution) and "Dynamic exec flagged! " or "") .. "Static only (source not executed).",
        }
        return table.concat(lines, "\n")
    end

    function session:GetFunctionGraphText()
        local fg = self.report and self.report.graphs and self.report.graphs.functionGraph
        if not fg or (#fg.nodes == 0 and #fg.edges == 0) then
            return "No function relationships detected."
        end
        local lines = { string.format("Functions (%d), Call Edges (%d):", #fg.nodes, #fg.edges) }
        for _, n in ipairs(fg.nodes) do
            table.insert(lines, string.format("  fn %s(%d args)%s @L%d", n.name, n.paramCount or 0, n.isRecursive and " [recursive]" or "", n.line or 0))
        end
        for _, e in ipairs(fg.edges) do
            table.insert(lines, string.format("  %s -> %s (%s)", e.from, e.to, e.kind))
        end
        return table.concat(lines, "\n")
    end

    function session:GetVariableGraphText()
        local vg = self.report and self.report.graphs and self.report.graphs.variableGraph
        local chains = self.report and self.report.graphs and self.report.graphs.resolvedChains or {}
        if not vg or (#vg.nodes == 0 and #chains == 0) then
            return "No variable data-flow relationships detected."
        end
        local lines = { string.format("Variables (%d), Flow Edges (%d), Resolved Chains (%d):", #vg.nodes, #vg.edges, #chains) }
        for _, ch in ipairs(chains) do
            table.insert(lines, "  [Chain] " .. tostring(ch.trace))
        end
        local shown = 0
        for _, e in ipairs(vg.edges) do
            if shown < 15 then
                table.insert(lines, string.format("  %s -[%s]-> %s", tostring(e.from), tostring(e.kind), tostring(e.to)))
                shown = shown + 1
            end
        end
        return table.concat(lines, "\n")
    end

    function session:GetEvidenceText(index)
        local m = self.mappings[index or self.selectedIndex]
        if not m then
            return "Select a control to inspect its confidence & semantic evidence."
        end
        local lines = {
            string.format("%s [%s] — Confidence: %d%% (%s)", m.title, m.control, tonumber(m.confidence) or 0, tostring(m.policyTier)),
            m.explanation or "",
        }
        if m.targetClass and m.targetProperty then
            table.insert(lines, "Target API: " .. m.targetClass .. "." .. m.targetProperty)
        end
        if #(m.evidence or {}) > 0 then
            table.insert(lines, "Evidence:")
            for _, ev in ipairs(m.evidence) do
                table.insert(lines, "  + " .. tostring(ev.detail) .. " (+" .. tostring(ev.weight or 0) .. ")")
            end
        end
        if #(m.unresolvedAssumptions or {}) > 0 then
            table.insert(lines, "Assumptions:")
            for _, a in ipairs(m.unresolvedAssumptions) do
                table.insert(lines, "  ! " .. tostring(a))
            end
        end
        table.insert(lines, "Note: " .. tostring(m.securityNotice or "Static analysis does not guarantee safety."))
        return table.concat(lines, "\n")
    end

    return session
end

function SmartUIStudio:MountTab(ui, ctx, opts)
    opts = type(opts) == "table" and opts or {}
    local targetUI = ui or self._ui
    if not targetUI then
        return nil
    end

    local tab = targetUI:GetOrCreateTab(opts.TabName or "UI Studio", "wand-sparkles")
    local session = self:CreateSession({ name = "Studio Script" })
    local studioCtx = {
        State = ctx and ctx.State,
        Maid = ctx and ctx.Maid,
        Logger = ctx and ctx.Logger or self._logger,
        Config = ctx and ctx.Config,
        UI = targetUI,
        ModuleName = "UIStudio",
        Notify = ctx and ctx.Notify or function(t, c, d) targetUI:Notify(t, c, d) end,
    }

    local inputSec = targetUI:GetOrCreateSection(tab, "1. Script Analysis")
    local pendingSource = ""
    local summaryPara, fnGraphPara, varGraphPara, evidencePara, exportPara

    targetUI:AddElement(inputSec, {
        Type = "Input",
        Id = "studio_script_name",
        Title = "Plugin Name",
        Default = "Custom Plugin",
        Save = false,
        Callback = function(v)
            if type(v) == "string" and v ~= "" then session.name = v end
        end,
    }, studioCtx)

    targetUI:AddElement(inputSec, {
        Type = "Input",
        Id = "studio_script_source",
        Title = "Lua / Luau Source",
        Placeholder = "Paste script source (analyzed statically, never executed)",
        MultiLine = true,
        Save = false,
        Callback = function(v)
            pendingSource = tostring(v or "")
        end,
    }, studioCtx)

    local function refreshDisplays()
        if summaryPara and summaryPara.SetDesc then summaryPara:SetDesc(session:GetSummaryText()) end
        if fnGraphPara and fnGraphPara.SetDesc then fnGraphPara:SetDesc(session:GetFunctionGraphText()) end
        if varGraphPara and varGraphPara.SetDesc then varGraphPara:SetDesc(session:GetVariableGraphText()) end
        if evidencePara and evidencePara.SetDesc then evidencePara:SetDesc(session:GetEvidenceText()) end
    end

    targetUI:AddElement(inputSec, {
        Type = "Button",
        Id = "studio_run_analyze",
        Title = "Analyze Script (Static Only)",
        Desc = "Parse AST, trace logic, and suggest UI",
        Save = false,
        Callback = function()
            if pendingSource == "" then
                studioCtx.Notify("UI Studio", "Paste Lua/Luau source first.", 3)
                return
            end
            session:AnalyzeSource(pendingSource, { name = session.name, bypassCache = true })
            refreshDisplays()
            studioCtx.Notify("UI Studio", "Detected " .. tostring(#session.mappings) .. " control(s).", 3)
        end,
    }, studioCtx)

    summaryPara = targetUI:AddElement(inputSec, {
        Type = "Paragraph",
        Id = "studio_summary",
        Title = "Analysis Summary",
        Content = session:GetSummaryText(),
        Save = false,
    }, studioCtx)

    local graphSec = targetUI:GetOrCreateSection(tab, "2. Relationship Graphs & Evidence")
    fnGraphPara = targetUI:AddElement(graphSec, {
        Type = "Paragraph",
        Id = "studio_fn_graph",
        Title = "Function Relationship Graph",
        Content = "Run analysis to view call graph.",
        Save = false,
    }, studioCtx)

    varGraphPara = targetUI:AddElement(graphSec, {
        Type = "Paragraph",
        Id = "studio_var_graph",
        Title = "Variable Data-Flow Graph",
        Content = "Run analysis to view data-flow chains.",
        Save = false,
    }, studioCtx)

    evidencePara = targetUI:AddElement(graphSec, {
        Type = "Paragraph",
        Id = "studio_evidence",
        Title = "Selected Control Evidence",
        Content = "Select a control to inspect confidence & evidence.",
        Save = false,
    }, studioCtx)

    local editSec = targetUI:GetOrCreateSection(tab, "3. Mapping Editor")
    local editTitle, editMin, editMax = "", "", ""
    local editType = "Slider"

    targetUI:AddElement(editSec, {
        Type = "Input",
        Id = "studio_sel_idx",
        Title = "Select Control #",
        Numeric = true,
        Default = "1",
        Save = false,
        Callback = function(v)
            local idx = tonumber(v)
            if idx and session:SelectControl(idx) then
                refreshDisplays()
            end
        end,
    }, studioCtx)

    targetUI:AddElement(editSec, {
        Type = "Input",
        Id = "studio_edit_title",
        Title = "Override Title",
        Placeholder = "New control title",
        Save = false,
        Callback = function(v) editTitle = tostring(v or "") end,
    }, studioCtx)

    targetUI:AddElement(editSec, {
        Type = "Dropdown",
        Id = "studio_edit_type",
        Title = "Control Type",
        Options = VALID_TYPES,
        Default = "Slider",
        Save = false,
        Callback = function(v) editType = tostring(v or "Slider") end,
    }, studioCtx)

    targetUI:AddElement(editSec, {
        Type = "Input",
        Id = "studio_edit_min",
        Title = "Slider Min",
        Numeric = true,
        Placeholder = "0",
        Save = false,
        Callback = function(v) editMin = tostring(v or "") end,
    }, studioCtx)

    targetUI:AddElement(editSec, {
        Type = "Input",
        Id = "studio_edit_max",
        Title = "Slider Max",
        Numeric = true,
        Placeholder = "100",
        Save = false,
        Callback = function(v) editMax = tostring(v or "") end,
    }, studioCtx)

    targetUI:AddElement(editSec, {
        Type = "Button",
        Id = "studio_apply_edit",
        Title = "Apply Override to Selected",
        Save = false,
        Callback = function()
            local _, idx = session:GetSelected()
            if idx <= 0 then
                studioCtx.Notify("UI Studio", "No control selected.", 3)
                return
            end
            local patch = { control = editType, enabled = true }
            if editTitle ~= "" then patch.title = editTitle end
            if tonumber(editMin) then patch.min = tonumber(editMin) end
            if tonumber(editMax) then patch.max = tonumber(editMax) end
            local ok, err = session:UpdateMapping(idx, patch)
            refreshDisplays()
            studioCtx.Notify("UI Studio", ok and "Override applied." or tostring(err), 3)
        end,
    }, studioCtx)

    targetUI:AddElement(editSec, {
        Type = "Button",
        Id = "studio_add_manual",
        Title = "Add Manual Control",
        Save = false,
        Callback = function()
            local rec = session:AddManualControl({
                title = (editTitle ~= "" and editTitle) or ("Manual " .. editType),
                control = editType,
                min = tonumber(editMin),
                max = tonumber(editMax),
            })
            refreshDisplays()
            if rec then
                studioCtx.Notify("UI Studio", "Added manual control #" .. tostring(#session.mappings), 3)
            end
        end,
    }, studioCtx)

    targetUI:AddElement(editSec, {
        Type = "Button",
        Id = "studio_move_up",
        Title = "Move Selected Up",
        Save = false,
        Callback = function()
            local _, idx = session:GetSelected()
            if session:MoveControl(idx, "up") then
                refreshDisplays()
            end
        end,
    }, studioCtx)

    local outSec = targetUI:GetOrCreateSection(tab, "4. Preview & Export")
    targetUI:AddElement(outSec, {
        Type = "Button",
        Id = "studio_build_preview",
        Title = "Build Live Preview (Non-Executing)",
        Save = false,
        Callback = function()
            local model = session:BuildPreview()
            if model then
                if exportPara and exportPara.SetDesc then
                    exportPara:SetDesc(model:FormatSummaryText())
                end
                if self._preview then
                    self._preview:RenderToUI(targetUI, tab, model, studioCtx)
                end
                studioCtx.Notify("UI Studio", "Preview built (" .. tostring(model.totalControls) .. " controls).", 3)
            end
        end,
    }, studioCtx)

    targetUI:AddElement(outSec, {
        Type = "Button",
        Id = "studio_export_supf",
        Title = "Export Reusable Plugin",
        Save = false,
        Callback = function()
            local res = session:ExportPlugin({ name = session.name })
            if res and res.ok then
                local copied = false
                if type(setclipboard) == "function" then
                    copied = pcall(setclipboard, res.source)
                end
                if exportPara and exportPara.SetDesc then
                    exportPara:SetDesc("Exported " .. tostring(res.exportedControls) .. " control(s) -> " .. res.suggestedFilename .. (copied and " (copied to clipboard)" or ""))
                end
                studioCtx.Notify("UI Studio", "Exported " .. res.suggestedFilename .. (copied and " (copied)." or "."), 3)
            end
        end,
    }, studioCtx)

    exportPara = targetUI:AddElement(outSec, {
        Type = "Paragraph",
        Id = "studio_export_status",
        Title = "Preview / Export Output",
        Content = "Build preview or export to generate reusable module.",
        Save = false,
    }, studioCtx)

    return {
        tab = tab,
        session = session,
    }
end

return SmartUIStudio
]=]
    BUNDLE_MODULES["core/auto_ui.lua"] = [=[
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")

local AutoUI = {}
AutoUI.__index = AutoUI

local OVERRIDE_CONFIG_KEY = "SofwanGG::AutoUIOverrides"
local CONTROL_TYPES = { "Slider", "Toggle", "Button", "Dropdown", "Input", "Hidden" }

local function trim(s)
    return (tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function isSafeIdentifier(name)
    return type(name) == "string" and name:match("^[%a_][%w_]*$") ~= nil
end

local function splitCsv(raw)
    local out = {}
    local seen = {}
    for part in tostring(raw or ""):gmatch("[^,]+") do
        local t = trim(part)
        if t ~= "" and not seen[t] then
            seen[t] = true
            table.insert(out, t)
        end
    end
    return out
end

local function cloneControl(ctrl)
    local copy = {}
    for k, v in pairs(ctrl) do
        if type(v) == "table" then
            local sub = {}
            for sk, sv in pairs(v) do
                sub[sk] = sv
            end
            copy[k] = sub
        else
            copy[k] = v
        end
    end
    return copy
end

local function applyDirectRobloxProperty(propName, value)
    local low = string.lower(tostring(propName or ""))
    if low == "jumppower" or low == "jumpheight" or low == "walkspeed" or low == "hipheight" or low == "maxslopeangle" or low == "autojumpenabled" then
        local lp = Players.LocalPlayer
        local char = lp and lp.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            return pcall(function() hum[propName] = value end)
        end
        return false
    end
    if low == "clocktime" or low == "brightness" or low == "fogend" or low == "fogstart" or low == "globalshadows" then
        return pcall(function() Lighting[propName] = value end)
    end
    if low == "gravity" then
        return pcall(function() workspace.Gravity = value end)
    end
    if low == "fieldofview" then
        return pcall(function()
            if workspace.CurrentCamera then
                workspace.CurrentCamera.FieldOfView = value
            end
        end)
    end
    return false
end

function AutoUI.new(deps)
    deps = type(deps) == "table" and deps or {}
    return setmetatable({
        _logger = deps.Logger,
        _config = deps.Config,
        _security = deps.Security,
        _ui = deps.UI,
        _smartAnalyzer = deps.SmartAnalyzer,
        _scripts = {},
        _scriptOrder = {},
        _runtimes = {},
        _editorState = {
            scriptId = nil,
            controlId = nil,
            draftTitle = "",
            draftType = "Slider",
            draftMin = "",
            draftMax = "",
            draftStep = "",
            draftDefault = "",
            draftOptions = "",
        },
        _editorRefs = {},
    }, AutoUI)
end

function AutoUI:_getAllOverrides()
    if not self._config then
        return {}
    end
    local saved = self._config:Get(OVERRIDE_CONFIG_KEY, {})
    return type(saved) == "table" and saved or {}
end

function AutoUI:_saveAllOverrides(allOverrides)
    if not self._config then
        return false
    end
    self._config:Set(OVERRIDE_CONFIG_KEY, allOverrides)
    return self._config:Save()
end

function AutoUI:GetScriptOverrides(pluginId)
    local all = self:_getAllOverrides()
    local ov = all[tostring(pluginId or "")]
    return type(ov) == "table" and ov or {}
end

function AutoUI:SaveControlOverride(pluginId, controlId, patch)
    if not pluginId or not controlId or type(patch) ~= "table" then
        return false
    end
    local all = self:_getAllOverrides()
    local key = tostring(pluginId)
    local cid = tostring(controlId)
    all[key] = type(all[key]) == "table" and all[key] or {}
    local cur = type(all[key][cid]) == "table" and all[key][cid] or {}
    for k, v in pairs(patch) do
        cur[k] = v
    end
    all[key][cid] = cur
    return self:_saveAllOverrides(all)
end

function AutoUI:ResetOverrides(pluginId)
    local all = self:_getAllOverrides()
    all[tostring(pluginId or "")] = nil
    return self:_saveAllOverrides(all)
end

function AutoUI:GetEffectiveControls(pluginId, includeHidden)
    local rec = self._scripts[tostring(pluginId or "")]
    if not rec or type(rec.analysis) ~= "table" then
        return {}
    end
    local overrides = self:GetScriptOverrides(pluginId)
    local out = {}
    for _, baseCtrl in ipairs(rec.analysis.controls or {}) do
        local merged = cloneControl(baseCtrl)
        local ov = overrides[merged.id]
        if type(ov) == "table" then
            if type(ov.title) == "string" and ov.title ~= "" then merged.title = ov.title end
            if type(ov.type) == "string" and ov.type ~= "" then merged.type = ov.type end
            if tonumber(ov.min) ~= nil then merged.min = tonumber(ov.min) end
            if tonumber(ov.max) ~= nil then merged.max = tonumber(ov.max) end
            if tonumber(ov.step) ~= nil and tonumber(ov.step) > 0 then merged.step = tonumber(ov.step) end
            if ov.default ~= nil then merged.default = ov.default end
            if type(ov.options) == "table" and #ov.options > 0 then merged.options = ov.options end
            merged.overridden = true
            merged.uncertain = false
        end
        if includeHidden or merged.type ~= "Hidden" then
            table.insert(out, merged)
        end
    end
    return out
end

function AutoUI:RegisterScript(spec)
    local pluginId = tostring(spec.pluginId or spec.title or "script")
    local analysis = spec.analysis
    if not analysis and self._smartAnalyzer and type(spec.source) == "string" then
        analysis = self._smartAnalyzer:Analyze(spec.source)
    end
    analysis = analysis or { controls = {}, hasUncertain = false, confidence = 0, bindings = {}, summary = {} }

    if not self._scripts[pluginId] then
        table.insert(self._scriptOrder, pluginId)
    end
    self._scripts[pluginId] = {
        pluginId = pluginId,
        title = tostring(spec.title or pluginId),
        source = tostring(spec.source or ""),
        validationStatus = tostring(spec.validationStatus or "published"),
        isPinned = spec.isPinned,
        analysis = analysis,
    }
    return analysis
end

function AutoUI:BuildExecutionBridge(cleanSource, analysis)
    if type(analysis) ~= "table" or analysis.hasTopLevelReturn == true then
        return cleanSource, false
    end

    local bindings = type(analysis.bindings) == "table" and analysis.bindings or {}
    local localsList = bindings.topLevelLocals or {}
    local tablesList = bindings.configTables or {}
    local fnsList = bindings.functions or {}

    if #localsList == 0 and #tablesList == 0 and #fnsList == 0 then
        return cleanSource, false
    end

    local lines = { cleanSource, "", "return {" }

    table.insert(lines, "    __set = function(__k, __v)")
    for _, vname in ipairs(localsList) do
        if isSafeIdentifier(vname) then
            table.insert(lines, string.format('        if __k == "%s" then %s = __v; return true end', vname, vname))
        end
    end
    table.insert(lines, "        return false")
    table.insert(lines, "    end,")

    table.insert(lines, "    __get = function(__k)")
    for _, vname in ipairs(localsList) do
        if isSafeIdentifier(vname) then
            table.insert(lines, string.format('        if __k == "%s" then return %s end', vname, vname))
        end
    end
    table.insert(lines, "        return nil")
    table.insert(lines, "    end,")

    table.insert(lines, "    __tables = {")
    for _, tname in ipairs(tablesList) do
        if isSafeIdentifier(tname) then
            table.insert(lines, string.format('        ["%s"] = %s,', tname, tname))
        end
    end
    table.insert(lines, "    },")

    table.insert(lines, "    __fns = {")
    for _, fname in ipairs(fnsList) do
        if isSafeIdentifier(fname) then
            table.insert(lines, string.format('        ["%s"] = %s,', fname, fname))
        end
    end
    table.insert(lines, "    },")
    table.insert(lines, "}")

    return table.concat(lines, "\n"), true
end

function AutoUI:ActivateScript(pluginId)
    local rec = self._scripts[tostring(pluginId or "")]
    if not rec then
        return nil, "Script not registered"
    end
    local existing = self._runtimes[rec.pluginId]
    if existing and existing.armed then
        return existing, nil
    end

    local bridgedSource, hasBridge = self:BuildExecutionBridge(rec.source, rec.analysis)
    local fn, compileErr = loadstring(bridgedSource, "@" .. rec.title)
    if not fn and hasBridge then

        hasBridge = false
        fn, compileErr = loadstring(rec.source, "@" .. rec.title)
    end
    if not fn then
        if self._logger then
            self._logger:Error(rec.title, "Compile error: " .. tostring(compileErr))
        end
        return nil, "Compile error: " .. tostring(compileErr)
    end

    local okExec, bridgeResult = xpcall(fn, debug.traceback)
    if not okExec then
        if self._logger then
            self._logger:Error(rec.title, "Runtime error: " .. tostring(bridgeResult))
        end
        return nil, "Runtime error: " .. tostring(bridgeResult)
    end

    local rt = {
        armed = true,
        bridge = (hasBridge and type(bridgeResult) == "table") and bridgeResult or nil,
        title = rec.title,
    }
    self._runtimes[rec.pluginId] = rt
    if self._logger then
        self._logger:Info(rec.title, "Activated Auto-UI script.")
    end
    return rt, nil
end

function AutoUI:DispatchControl(pluginId, ctrlDef, value)
    local rt = self._runtimes[tostring(pluginId or "")]
    if not rt or not rt.armed then
        return false, "Script not activated"
    end

    local binding = type(ctrlDef.binding) == "table" and ctrlDef.binding or {}
    local bridge = rt.bridge
    local handled = false

    if type(binding.varName) == "string" and binding.varName ~= "" then
        local tblName, fieldName = binding.varName:match("^([%a_][%w_]*)%.([%a_][%w_]*)$")
        if tblName and fieldName then
            if bridge and type(bridge.__tables) == "table" and type(bridge.__tables[tblName]) == "table" then
                bridge.__tables[tblName][fieldName] = value
                handled = true
            elseif type(_G[tblName]) == "table" then
                _G[tblName][fieldName] = value
                handled = true
            end
        else
            if bridge and type(bridge.__set) == "function" then
                local okSet, didSet = pcall(bridge.__set, binding.varName, value)
                if okSet and didSet then
                    handled = true
                end
            end
            if not handled and _G[binding.varName] ~= nil then
                _G[binding.varName] = value
                handled = true
            end
        end
    end

    if type(binding.funcName) == "string" and binding.funcName ~= "" then
        local targetFn = bridge and type(bridge.__fns) == "table" and bridge.__fns[binding.funcName] or _G[binding.funcName]
        if type(targetFn) == "function" then
            local okCall, err
            if binding.kind == "function_call" or ctrlDef.type == "Button" then
                okCall, err = xpcall(targetFn, debug.traceback)
            else
                okCall, err = xpcall(function() targetFn(value) end, debug.traceback)
            end
            if not okCall then
                if self._logger then
                    self._logger:Error(rt.title, "Control error (" .. tostring(ctrlDef.title) .. "): " .. tostring(err))
                end
                return false, tostring(err)
            end
            handled = true
        end
    end

    if (not handled) and type(binding.property) == "string" and binding.property ~= "" then
        handled = applyDirectRobloxProperty(binding.property, value)
    end

    return handled, nil
end

function AutoUI:MountScript(sectionObj, spec, ctx)
    if not self._ui or not sectionObj then
        return false
    end
    local analysis = self:RegisterScript(spec)
    local pluginId = tostring(spec.pluginId or spec.title or "script")
    local title = tostring(spec.title or pluginId)
    local controls = self:GetEffectiveControls(pluginId, false)

    if #controls == 0 then
        return false
    end

    local warnText
    if tostring(spec.validationStatus or "") == "unvalidated" then
        warnText = "Newly discovered (unvalidated) - review before running."
    elseif spec.isPinned == false then
        warnText = "Auto-UI Script (dynamic) - tidak bisa di-unload."
    else
        warnText = "Auto-UI Script - confirm before executing."
    end

    local function ensureArmedAndRun(onReady)
        local rt = self._runtimes[pluginId]
        if rt and rt.armed then
            onReady()
            return
        end
        self._ui:Confirm({
            Icon = "shield-alert",
            Title = "Run " .. title .. "?",
            Content = warnText,
            ConfirmText = "Run",
            CancelText = "Cancel",
            OnConfirm = function()
                local activated, err = self:ActivateScript(pluginId)
                if not activated then
                    self._ui:Notify("Script Error", title .. ": " .. tostring(err or "failed"), 4)
                    return
                end
                self._ui:Notify("Sofwan.gg", title .. " activated.", 2.5)
                onReady()
            end,
        })
    end

    if analysis.hasUncertain then
        self._ui:AddElement(sectionObj, {
            Type = "Paragraph",
            Id = "autoui_warn_" .. pluginId,
            Title = title .. " (Auto UI)",
            Content = "Uncertain detection - customize in UI Editor tab.",
        }, ctx)
    end

    for _, ctrl in ipairs(controls) do
        local ctrlDef = ctrl
        local elId = "autoui_" .. pluginId .. "_" .. tostring(ctrlDef.id)
        local desc = ctrlDef.uncertain and "Uncertain - edit in UI Editor" or nil

        if ctrlDef.type == "Slider" then
            self._ui:AddElement(sectionObj, {
                Type = "Slider",
                Id = elId,
                Title = ctrlDef.title,
                Desc = desc,
                Min = tonumber(ctrlDef.min) or 0,
                Max = tonumber(ctrlDef.max) or 100,
                Step = tonumber(ctrlDef.step) or 1,
                Default = tonumber(ctrlDef.default) or tonumber(ctrlDef.min) or 0,
                Save = false,
                RunOnLoad = false,
                Callback = function(val)
                    ensureArmedAndRun(function()
                        self:DispatchControl(pluginId, ctrlDef, val)
                    end)
                end,
            }, ctx)
        elseif ctrlDef.type == "Toggle" then
            self._ui:AddElement(sectionObj, {
                Type = "Toggle",
                Id = elId,
                Title = ctrlDef.title,
                Desc = desc,
                Default = false,
                Save = false,
                RunOnLoad = false,
                Callback = function(enabled)
                    if not enabled and not (self._runtimes[pluginId] and self._runtimes[pluginId].armed) then
                        return
                    end
                    ensureArmedAndRun(function()
                        self:DispatchControl(pluginId, ctrlDef, enabled == true)
                    end)
                end,
            }, ctx)
        elseif ctrlDef.type == "Dropdown" then
            local opts = (type(ctrlDef.options) == "table" and #ctrlDef.options > 0) and ctrlDef.options or { tostring(ctrlDef.default or "Default") }
            self._ui:AddElement(sectionObj, {
                Type = "Dropdown",
                Id = elId,
                Title = ctrlDef.title,
                Desc = desc,
                Options = opts,
                Default = ctrlDef.default or opts[1],
                Save = false,
                RunOnLoad = false,
                Callback = function(selected)
                    ensureArmedAndRun(function()
                        self:DispatchControl(pluginId, ctrlDef, selected)
                    end)
                end,
            }, ctx)
        elseif ctrlDef.type == "Input" then
            self._ui:AddElement(sectionObj, {
                Type = "Input",
                Id = elId,
                Title = ctrlDef.title,
                Desc = desc,
                Default = tostring(ctrlDef.default or ""),
                Placeholder = ctrlDef.placeholder or "Enter value...",
                Save = false,
                RunOnLoad = false,
                Callback = function(text)
                    ensureArmedAndRun(function()
                        self:DispatchControl(pluginId, ctrlDef, text)
                    end)
                end,
            }, ctx)
        elseif ctrlDef.type == "Button" then
            self._ui:AddElement(sectionObj, {
                Type = "Button",
                Id = elId,
                Title = ctrlDef.title,
                Desc = desc,
                Icon = "play",
                Save = false,
                Callback = function()
                    ensureArmedAndRun(function()
                        self:DispatchControl(pluginId, ctrlDef, true)
                    end)
                end,
            }, ctx)
        end
    end

    return true
end

function AutoUI:_refreshEditorSummary()
    local refs = self._editorRefs
    if not refs.summary then
        return
    end

    local sid = self._editorState.scriptId
    local rec = sid and self._scripts[sid] or nil
    if not rec then
        refs.summary:SetDesc("Drop a raw .lua script into features/ to inspect and customize Auto UI.")
        return
    end

    local controls = self:GetEffectiveControls(sid, true)
    local selCtrl = nil
    for _, c in ipairs(controls) do
        if c.id == self._editorState.controlId then
            selCtrl = c
            break
        end
    end
    if not selCtrl and #controls > 0 then
        selCtrl = controls[1]
        self._editorState.controlId = selCtrl.id
    end

    local sum = rec.analysis.summary or {}
    local header = string.format(
        "%s | Conf: %d%% | Vars: %d, Funcs: %d, Controls: %d%s",
        rec.title,
        math.floor((tonumber(rec.analysis.confidence) or 0) * 100),
        tonumber(sum.variables) or 0,
        tonumber(sum.functions) or 0,
        #controls,
        rec.analysis.hasUncertain and " [Needs Review]" or ""
    )

    if selCtrl then
        self._editorState.draftTitle = tostring(selCtrl.title or "")
        self._editorState.draftType = tostring(selCtrl.type or "Button")
        self._editorState.draftMin = selCtrl.min ~= nil and tostring(selCtrl.min) or ""
        self._editorState.draftMax = selCtrl.max ~= nil and tostring(selCtrl.max) or ""
        self._editorState.draftStep = selCtrl.step ~= nil and tostring(selCtrl.step) or ""
        self._editorState.draftDefault = selCtrl.default ~= nil and tostring(selCtrl.default) or ""
        self._editorState.draftOptions = type(selCtrl.options) == "table" and table.concat(selCtrl.options, ", ") or ""

        local evText = type(selCtrl.evidence) == "table" and table.concat(selCtrl.evidence, " | ") or ""
        local detail = string.format(
            "%s\nSelected: %s (%s) | Conf %d%%%s\nBounds: %s..%s (default %s)\nEvidence: %s",
            header,
            tostring(selCtrl.title),
            tostring(selCtrl.type),
            math.floor((tonumber(selCtrl.confidence) or 0) * 100),
            selCtrl.uncertain and " [Uncertain]" or (selCtrl.overridden and " [Custom]" or ""),
            tostring(selCtrl.min or "-"),
            tostring(selCtrl.max or "-"),
            tostring(selCtrl.default or "-"),
            evText
        )
        refs.summary:SetDesc(detail)
    else
        refs.summary:SetDesc(header .. "\nNo auto-detected controls.")
    end
end

function AutoUI:BuildManualEditorTab(ctx)
    if not self._ui then
        return
    end
    local tab = self._ui:GetOrCreateTab("UI Editor", "wrench")
    if not tab then
        return
    end

    local selSec = self._ui:GetOrCreateSection(tab, "Analyzed Scripts")
    local editSec = self._ui:GetOrCreateSection(tab, "Manual Override")

    self._editorRefs.summary = self._ui:AddElement(selSec, {
        Type = "Paragraph",
        Id = "uieditor_summary",
        Title = "Smart Analyzer",
        Content = "Drop a raw .lua script into features/ to inspect and customize Auto UI.",
    }, ctx)

    if #self._scriptOrder == 0 then
        return
    end

    local scriptLabels = {}
    local labelToId = {}
    for _, sid in ipairs(self._scriptOrder) do
        local rec = self._scripts[sid]
        local tag = rec.analysis.hasUncertain and "[?] " or ""
        local lbl = tag .. rec.title .. " (" .. sid .. ")"
        table.insert(scriptLabels, lbl)
        labelToId[lbl] = sid
    end
    self._editorState.scriptId = self._scriptOrder[1]

    local ctrlOptions = {}
    local firstControls = self:GetEffectiveControls(self._editorState.scriptId, true)
    for _, c in ipairs(firstControls) do
        table.insert(ctrlOptions, c.id)
    end
    self._editorState.controlId = ctrlOptions[1]

    self._ui:AddElement(selSec, {
        Type = "Dropdown",
        Id = "uieditor_script_select",
        Title = "Script",
        Options = scriptLabels,
        Default = scriptLabels[1],
        Save = false,
        Callback = function(selectedLabel)
            local sid = labelToId[selectedLabel] or selectedLabel
            if self._scripts[sid] then
                self._editorState.scriptId = sid
                local ctrls = self:GetEffectiveControls(sid, true)
                self._editorState.controlId = ctrls[1] and ctrls[1].id or nil
                self:_refreshEditorSummary()
            end
        end,
    }, ctx)

    if #ctrlOptions > 0 then
        self._ui:AddElement(selSec, {
            Type = "Dropdown",
            Id = "uieditor_control_select",
            Title = "Control ID",
            Options = ctrlOptions,
            Default = ctrlOptions[1],
            Save = false,
            Callback = function(cid)
                self._editorState.controlId = tostring(cid or "")
                self:_refreshEditorSummary()
            end,
        }, ctx)
    end

    self._ui:AddElement(editSec, {
        Type = "Input",
        Id = "uieditor_label",
        Title = "Control Name",
        Placeholder = "New label...",
        Save = false,
        Callback = function(val)
            self._editorState.draftTitle = trim(val)
        end,
    }, ctx)

    self._ui:AddElement(editSec, {
        Type = "Dropdown",
        Id = "uieditor_type",
        Title = "Control Type",
        Options = CONTROL_TYPES,
        Default = "Slider",
        Save = false,
        Callback = function(val)
            self._editorState.draftType = tostring(val or "Slider")
        end,
    }, ctx)

    self._ui:AddElement(editSec, {
        Type = "Input",
        Id = "uieditor_min",
        Title = "Slider Min",
        Placeholder = "0",
        Numeric = true,
        Save = false,
        Callback = function(val)
            self._editorState.draftMin = trim(val)
        end,
    }, ctx)

    self._ui:AddElement(editSec, {
        Type = "Input",
        Id = "uieditor_max",
        Title = "Slider Max",
        Placeholder = "300",
        Numeric = true,
        Save = false,
        Callback = function(val)
            self._editorState.draftMax = trim(val)
        end,
    }, ctx)

    self._ui:AddElement(editSec, {
        Type = "Input",
        Id = "uieditor_step",
        Title = "Slider Step",
        Placeholder = "1",
        Numeric = true,
        Save = false,
        Callback = function(val)
            self._editorState.draftStep = trim(val)
        end,
    }, ctx)

    self._ui:AddElement(editSec, {
        Type = "Input",
        Id = "uieditor_default",
        Title = "Default Value",
        Placeholder = "100 / true / Normal",
        Save = false,
        Callback = function(val)
            self._editorState.draftDefault = trim(val)
        end,
    }, ctx)

    self._ui:AddElement(editSec, {
        Type = "Input",
        Id = "uieditor_options",
        Title = "Dropdown Options",
        Placeholder = "Normal, Fast, Ultra",
        Save = false,
        Callback = function(val)
            self._editorState.draftOptions = trim(val)
        end,
    }, ctx)

    self._ui:AddElement(editSec, {
        Type = "Button",
        Id = "uieditor_save",
        Title = "Apply & Save Override",
        Icon = "save",
        Save = false,
        Callback = function()
            local sid = self._editorState.scriptId
            local cid = self._editorState.controlId
            if not sid or not cid then
                self._ui:Notify("UI Editor", "Select a script and control first.", 3)
                return
            end
            local patch = {}
            if self._editorState.draftTitle ~= "" then patch.title = self._editorState.draftTitle end
            if self._editorState.draftType ~= "" then patch.type = self._editorState.draftType end
            local minN = tonumber(self._editorState.draftMin)
            local maxN = tonumber(self._editorState.draftMax)
            local stepN = tonumber(self._editorState.draftStep)
            if minN ~= nil then patch.min = minN end
            if maxN ~= nil then patch.max = maxN end
            if stepN ~= nil and stepN > 0 then patch.step = stepN end

            local defStr = self._editorState.draftDefault
            if defStr ~= "" then
                if defStr == "true" then patch.default = true
                elseif defStr == "false" then patch.default = false
                elseif tonumber(defStr) ~= nil then patch.default = tonumber(defStr)
                else patch.default = defStr end
            end

            local opts = splitCsv(self._editorState.draftOptions)
            if #opts > 0 then patch.options = opts end

            self:SaveControlOverride(sid, cid, patch)
            self:_refreshEditorSummary()
            self._ui:Notify("UI Editor", "Override saved. Click Reload / Update to rebuild UI.", 3.5)
        end,
    }, ctx)

    self._ui:AddElement(editSec, {
        Type = "Button",
        Id = "uieditor_reset",
        Title = "Reset Script Overrides",
        Icon = "rotate-ccw",
        Save = false,
        Callback = function()
            local sid = self._editorState.scriptId
            if not sid then return end
            self:ResetOverrides(sid)
            self:_refreshEditorSummary()
            self._ui:Notify("UI Editor", "Overrides reset to auto-detected defaults.", 3)
        end,
    }, ctx)

    self:_refreshEditorSummary()
end

return AutoUI
]=]
    BUNDLE_MODULES["core/loader.lua"] = [=[
local HttpService = game:GetService("HttpService")
local MarketplaceService = game:GetService("MarketplaceService")

local Loader = {}
Loader.__index = Loader

local cachedGameName = nil

local function getRuntimeEnv()
    return (type(getgenv) == "function" and getgenv()) or _G
end

local function isGlobalCallable(name)
    local env = getRuntimeEnv()
    if type(env[name]) == "function" then
        return true
    end
    if type(_G[name]) == "function" then
        return true
    end
    return false
end

local CAPABILITY_ALIASES = {
    metahook = {
        globals = { "getrawmetatable", "setreadonly", "newcclosure", "checkcaller" },
        reason = "Executor lacks MetaHook support",
    },
    filesystem = {
        globals = { "writefile", "readfile", "isfile", "isfolder", "makefolder" },
        reason = "Executor lacks filesystem support",
    },
    clipboard = {
        anyOf = { "setclipboard", "toclipboard" },
        reason = "Executor lacks clipboard support",
    },
    http = {
        custom = function()
            if pcall(function() return type(game.HttpGet) == "function" end) and type(game.HttpGet) == "function" then
                return true
            end
            return isGlobalCallable("request") or isGlobalCallable("http_request")
        end,
        reason = "Executor lacks HTTP support",
    },
}

local function checkRequires(requiresSpec)
    if requiresSpec == nil then
        return true, nil
    end
    if type(requiresSpec) == "function" then
        local okCall, supported, reason = pcall(requiresSpec, getRuntimeEnv())
        if not okCall then
            return false, "Requirement check failed"
        end
        if supported == false then
            return false, tostring(reason or "Unsupported by executor")
        end
        return true, nil
    end
    if type(requiresSpec) == "string" then
        local alias = CAPABILITY_ALIASES[string.lower(requiresSpec)]
        if alias then
            if alias.custom then
                local okCustom, res = pcall(alias.custom)
                if okCustom and res then
                    return true, nil
                end
                return false, alias.reason
            end
            if alias.anyOf then
                for _, fnName in ipairs(alias.anyOf) do
                    if isGlobalCallable(fnName) then
                        return true, nil
                    end
                end
                return false, alias.reason
            end
            for _, fnName in ipairs(alias.globals or {}) do
                if not isGlobalCallable(fnName) then
                    return false, alias.reason .. " (" .. fnName .. ")"
                end
            end
            return true, nil
        end
        if isGlobalCallable(requiresSpec) then
            return true, nil
        end
        return false, "Missing: " .. requiresSpec
    end
    if type(requiresSpec) == "table" then
        if type(requiresSpec.Check) == "function" then
            local okCall, supported, reason = pcall(requiresSpec.Check, getRuntimeEnv())
            if not okCall then
                return false, tostring(requiresSpec.Reason or "Requirement check failed")
            end
            if supported == false then
                return false, tostring(reason or requiresSpec.Reason or "Unsupported by executor")
            end
        end
        local list = requiresSpec.Globals or requiresSpec
        local customReason = requiresSpec.Reason
        if type(list) == "table" then
            local missing = {}
            for _, item in ipairs(list) do
                local okItem, reason = checkRequires(item)
                if not okItem then
                    table.insert(missing, reason or tostring(item))
                end
            end
            if #missing > 0 then
                if customReason and tostring(customReason) ~= "" then
                    return false, tostring(customReason)
                end
                return false, table.concat(missing, ", ")
            end
        end
    end
    return true, nil
end

local function getGameName()
    if cachedGameName then
        return cachedGameName
    end
    local ok, info = pcall(function()
        return MarketplaceService:GetProductInfo(game.PlaceId)
    end)
    if ok and type(info) == "table" and info.Name then
        cachedGameName = tostring(info.Name)
    else
        cachedGameName = "Game " .. tostring(game.GameId > 0 and game.GameId or game.PlaceId)
    end
    return cachedGameName
end

local function trim(str)
    return (tostring(str or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function prettifyName(rawName)
    local clean = tostring(rawName or "Feature")
    clean = clean:gsub("%.lua[u]?$", ""):gsub("%.txt$", ""):gsub("%.list$", "")
    clean = clean:gsub("[_%-]+", " ")
    clean = clean:gsub("(%a)([%w']*)", function(first, rest)
        return string.upper(first) .. rest
    end)
    return trim(clean)
end

local TAB_HINTS = {
    { keywords = { "speed", "walk", "jump", "noclip", "fly", "dash", "sprint", "move" }, tab = "Movement", icon = "footprints" },
    { keywords = { "day", "night", "light", "fog", "esp", "cam", "fov", "bright", "sky", "visual", "interface" }, tab = "Visuals", icon = "eye" },
    { keywords = { "aim", "combat", "hit", "kill", "parry", "pvp", "weapon" }, tab = "Combat", icon = "crosshair" },
    { keywords = { "farm", "farming", "collect", "quest", "teleport", "tp", "grind" }, tab = "Farm", icon = "zap" },
    { keywords = { "admin", "hub", "addon", "script" }, tab = "Addons", icon = "terminal" },
}

local function inferTabAndIcon(rawName, groupName, categoryName)
    local haystack = string.lower(tostring(rawName or "") .. " " .. tostring(groupName or "") .. " " .. tostring(categoryName or ""))
    for _, rule in ipairs(TAB_HINTS) do
        for _, kw in ipairs(rule.keywords) do
            if haystack:find(kw, 1, true) then
                return rule.tab, rule.icon
            end
        end
    end
    return "Universal", "sparkles"
end

local function mergeIdLists(listA, listB)
    local seen = {}
    local out = {}
    local function appendList(list)
        if type(list) ~= "table" then
            return
        end
        for _, rawId in ipairs(list) do
            local num = tonumber(rawId)
            if num and not seen[num] then
                seen[num] = true
                table.insert(out, num)
            end
        end
    end
    appendList(listA)
    appendList(listB)
    table.sort(out)
    return out
end

local function matchesGameIds(idList)
    if type(idList) ~= "table" or #idList == 0 then
        return true
    end
    local currentPlace = game.PlaceId
    local currentGame = game.GameId
    for _, rawId in ipairs(idList) do
        local numId = tonumber(rawId)
        if numId and (numId == currentPlace or (currentGame > 0 and numId == currentGame)) then
            return true
        end
    end
    return false
end

local function moduleMatchesCurrentGame(mod, indexIds)
    if indexIds and #indexIds > 0 and not matchesGameIds(indexIds) then
        return false
    end
    if type(mod) == "table" then
        local hasPlaceFilter = type(mod.PlaceIds) == "table" and #mod.PlaceIds > 0
        local hasGameFilter = type(mod.GameIds) == "table" and #mod.GameIds > 0
        if hasPlaceFilter or hasGameFilter then
            local placeOk = hasPlaceFilter and matchesGameIds(mod.PlaceIds)
            local gameOk = hasGameFilter and matchesGameIds(mod.GameIds)
            return placeOk or gameOk
        end
    end
    return true
end

local function sortElements(elements)
    local indexed = {}
    for idx, el in ipairs(elements) do
        indexed[idx] = { idx = idx, el = el }
    end
    table.sort(indexed, function(a, b)
        local orderA = tonumber(a.el.Order) or 100
        local orderB = tonumber(b.el.Order) or 100
        if orderA == orderB then
            return a.idx < b.idx
        end
        return orderA < orderB
    end)
    local sorted = {}
    for i, item in ipairs(indexed) do
        sorted[i] = item.el
    end
    return sorted
end

local function defaultHttpGetRetry(url, maxRetries)
    local tries = maxRetries or 3
    local lastErr = "network error"
    for attempt = 1, tries do
        local ok, result = pcall(function()
            return game:HttpGet(url, true)
        end)
        if not ok or type(result) ~= "string" or #result == 0 or result == "404: Not Found" then
            ok, result = pcall(function()
                return game:HttpGet(url)
            end)
        end
        if ok and type(result) == "string" and #result > 0 and result ~= "404: Not Found" then
            return result
        end
        lastErr = ok and "empty response" or tostring(result)
        if attempt < tries then
            task.wait(0.4 * attempt)
        end
    end
    error("fetch failed: " .. tostring(lastErr))
end

local function getLaunchedRegistry()
    local env = getRuntimeEnv()
    if type(env.__SOFWAN_LAUNCHED_ADDONS) ~= "table" then
        env.__SOFWAN_LAUNCHED_ADDONS = {}
    end
    return env.__SOFWAN_LAUNCHED_ADDONS
end

local function fallbackParseMeta(source)
    local normalized = tostring(source or ""):gsub("\r\n", "\n"):gsub("\r", "\n")
    return { ids = {}, placeIds = {}, gameIds = {}, dependencies = {}, permissions = {} }, trim(normalized), {}
end

function Loader.new(deps)
    local ui = deps.UI
    if ui and type(ui.SetRequiresChecker) == "function" then
        ui:SetRequiresChecker(checkRequires)
    end

    return setmetatable({
        _fetchRaw = deps.FetchRaw,
        _fetchIndex = deps.FetchIndex,
        _httpGet = deps.HttpGet or defaultHttpGetRetry,
        _sourceMode = tostring(deps.SourceMode or "Live"),
        _indexPath = deps.IndexPath,
        _maid = deps.Maid,
        _logger = deps.Logger,
        _state = deps.State,
        _config = deps.Config,
        _security = deps.Security,
        _cache = deps.Cache,
        _analyzer = deps.Analyzer,
        _smartAnalyzer = deps.SmartAnalyzer,
        _discovery = deps.Discovery,
        _dependency = deps.Dependency,
        _updater = deps.Updater,
        _ui = ui,
        _autoUI = deps.AutoUI,
        _intelligence = deps.Intelligence,
        _multiModule = deps.MultiModule,
        _uiStudio = deps.UIStudio,
        _controlFactory = deps.ControlFactory,
        _reloadCallback = deps.ReloadCallback,
        _unloadCallback = deps.UnloadCallback,
        _aborted = false,
        _diagRefs = {},
        _inFlightAddons = {},
        _catalogItems = {},
        _catalogState = {
            query = "",
            category = "All",
            compatibleOnly = false,
            favoritesOnly = false,
            selectedId = nil,
        },
        _catalogRefs = {},
    }, Loader)
end

function Loader:Abort()
    self._aborted = true
end

function Loader:_isCancelled()
    if self._aborted then
        return true
    end
    if self._ui and type(self._ui.IsReady) == "function" and not self._ui:IsReady() then
        return true
    end
    return false
end

function Loader:_parseMetaAndBody(source)
    if self._analyzer and type(self._analyzer.ParseMetadata) == "function" then
        return self._analyzer.ParseMetadata(source)
    end
    return fallbackParseMeta(source)
end

function Loader:_extractSingleUrl(source)
    if self._analyzer and type(self._analyzer.ExtractSingleUrl) == "function" then
        return self._analyzer.ExtractSingleUrl(source)
    end
    local _, body = self:_parseMetaAndBody(source)
    if body ~= "" and not body:find("\n") and body:match("^https?://%S+$") then
        return body
    end
    return nil
end

function Loader:_looksLikeModuleContract(body)
    if self._analyzer and type(self._analyzer.LooksLikeModuleContract) == "function" then
        return self._analyzer.LooksLikeModuleContract(body)
    end
    local stripped = tostring(body or ""):gsub("%-%-%[%[.-%]%]", ""):gsub("%-%-[^\n]*", "")
    return stripped:match("return%s*{") ~= nil and stripped:match("Elements%s*=") ~= nil
end

function Loader:_parseQuickList(source, defaultGroup)
    if self._analyzer and type(self._analyzer.ParseQuickList) == "function" then
        return self._analyzer.ParseQuickList(source, defaultGroup)
    end
    return {}
end

function Loader:_getDisabledMap()
    if not self._config then
        return {}
    end
    local raw = self._config:Get("SofwanGG::DisabledPlugins", {})
    return type(raw) == "table" and raw or {}
end

function Loader:_setPluginDisabled(pluginId, isDisabled)
    if not self._config then
        return
    end
    local map = self:_getDisabledMap()
    if isDisabled then
        map[tostring(pluginId)] = true
    else
        map[tostring(pluginId)] = nil
    end
    self._config:Set("SofwanGG::DisabledPlugins", map)
    self._config:Save()
end

function Loader:_getFavoritesMap()
    if not self._config then
        return {}
    end
    local raw = self._config:Get("SofwanGG::Favorites", {})
    return type(raw) == "table" and raw or {}
end

function Loader:_toggleFavorite(pluginId)
    if not self._config then
        return false
    end
    local map = self:_getFavoritesMap()
    local key = tostring(pluginId)
    local nextVal = not (map[key] == true)
    if nextVal then
        map[key] = true
    else
        map[key] = nil
    end
    self._config:Set("SofwanGG::Favorites", map)
    self._config:Save()
    return nextVal
end

function Loader:_createContext(moduleName, moduleMaid)
    local logger = self._logger
    local ui = self._ui
    return {
        State = self._state,
        Maid = moduleMaid,
        Logger = logger,
        Config = self._config,
        Security = self._security,
        Cache = self._cache,
        Analyzer = self._analyzer,
        SmartAnalyzer = self._smartAnalyzer,
        Dependency = self._dependency,
        Updater = self._updater,
        UI = ui,
        AutoUI = self._autoUI,
        ModuleName = moduleName,
        CheckRequires = checkRequires,
        Notify = function(title, content, duration)
            ui:Notify(title, content, duration)
        end,
    }
end

function Loader:_fetchPluginSource(entry, buildId)
    local pluginId = tostring(entry.id or entry.path or entry.name or "plugin")
    local expectedSha = (self._sourceMode ~= "Bundle" and type(entry.sha256) == "string" and #entry.sha256 == 64)
        and entry.sha256
        or nil

    if self._cache and expectedSha then
        local cachedSrc = self._cache:GetPlugin(pluginId, expectedSha)
        if type(cachedSrc) == "string" and #cachedSrc > 0 then
            return true, cachedSrc, true
        end
    end

    local okFetch, source = pcall(self._fetchRaw, entry.path, buildId)
    if not okFetch or type(source) ~= "string" then
        return false, "Unable to read plugin source", false
    end

    if self._security and expectedSha then
        local okHash, _, hashErr = self._security:VerifyHash(source, expectedSha)
        if not okHash then
            self._security:Quarantine(pluginId, hashErr or "SHA-256 mismatch")
            return false, hashErr or "SHA-256 integrity mismatch", false
        end
    end

    if self._cache and expectedSha then
        self._cache:SetPlugin(pluginId, source, expectedSha, entry.version or "1.0.0")
    end

    return true, source, false
end

function Loader:_renderModuleTable(category, entry, mod, defaultTab, defaultIcon, meta)
    if self:_isCancelled() then
        return false
    end
    local logSource = tostring((meta and meta.title) or entry.title or prettifyName(entry.name))
    local combinedIds = mergeIdLists(entry.ids, meta and meta.ids or nil)

    if mod.Enabled == false then
        self._state:RecordSkipped(category, logSource, "Disabled")
        self._logger:Info(logSource, "Skipped disabled module.")
        return true
    end

    if not moduleMatchesCurrentGame(mod, combinedIds) then
        self._state:RecordSkipped(category, logSource, "Game mismatch")
        self._logger:Info(logSource, "Skipped module for current PlaceId/GameId.")
        return true
    end

    if self._dependency and type(mod.Dependencies) == "table" and #mod.Dependencies > 0 then
        local okDep, depErrs = self._dependency:CheckSingle(mod)
        if not okDep then
            local reason = table.concat(depErrs, "; ")
            if self._security then
                self._security:Quarantine(entry.id or logSource, reason)
            end
            self._state:RecordQuarantined(category, logSource, reason)
            self._logger:Error(logSource, "Dependency failed: " .. reason)
            return false
        end
    end

    local moduleName = tostring(mod.Name or logSource)
    local groupName = (meta and meta.group) or entry.group
    local categoryName = mod.Category or (meta and meta.category) or entry.category
    local inferredTab, inferredIcon = inferTabAndIcon(moduleName, groupName, categoryName)
    local tabName = tostring(mod.Tab or (meta and meta.tab) or (category == "games" and defaultTab) or inferredTab or defaultTab or "Universal")
    local tabIcon = mod.TabIcon or (meta and meta.icon) or (category == "games" and defaultIcon) or inferredIcon or defaultIcon or "sliders-horizontal"
    local defaultSection = tostring(mod.Section or groupName or moduleName)

    local reqOk, reqReason = checkRequires(mod.Requires)
    if not reqOk then
        local reasonText = tostring(reqReason or "Unsupported")
        self._state:RecordSkipped(category, moduleName, reasonText)
        self._logger:Warn(moduleName, "Disabled module: " .. reasonText)

        local tabObj = self._ui:GetOrCreateTab(tabName, tabIcon)
        local moduleMaid = self._maid:CreateChildMaid()
        local ctx = self:_createContext(moduleName, moduleMaid)
        local elements = sortElements(mod.Elements or {})
        local bannerSectionName = tostring((elements[1] and elements[1].Section) or defaultSection)
        local bannerSection = self._ui:GetOrCreateSection(tabObj, bannerSectionName)

        self._ui:AddElement(bannerSection, {
            Type = "Paragraph",
            Title = moduleName,
            Content = reasonText,
        }, ctx)

        for _, el in ipairs(elements) do
            local lockedCopy = {}
            for k, v in pairs(el) do lockedCopy[k] = v end
            lockedCopy.Locked = true
            lockedCopy.LockedTitle = reasonText
            lockedCopy.RunOnLoad = false
            lockedCopy.Save = false
            lockedCopy.Callback = nil
            local sectionName = tostring(el.Section or defaultSection)
            local sectionObj = self._ui:GetOrCreateSection(tabObj, sectionName)
            pcall(function() self._ui:AddElement(sectionObj, lockedCopy, ctx) end)
        end
        return true
    end

    local moduleMaid = self._maid:CreateChildMaid()
    local ctx = self:_createContext(moduleName, moduleMaid)

    if type(mod.Init) == "function" then
        local okInit, initErr = xpcall(function()
            mod.Init(ctx)
        end, debug.traceback)
        if not okInit then
            moduleMaid:DoCleaning()
            self._state:RecordFailed(category, moduleName, initErr)
            self._logger:Error(moduleName, "Init failed: " .. tostring(initErr))
            return false
        end
    end

    local tabObj = self._ui:GetOrCreateTab(tabName, tabIcon)
    local elements = sortElements(mod.Elements or {})
    for _, el in ipairs(elements) do
        local sectionName = tostring(el.Section or defaultSection)
        local sectionObj = self._ui:GetOrCreateSection(tabObj, sectionName)
        local okRender, renderErr = xpcall(function()
            self._ui:AddElement(sectionObj, el, ctx)
        end, debug.traceback)
        if not okRender then
            self._logger:Error(moduleName, "Control error (" .. tostring(el.Title) .. "): " .. tostring(renderErr))
        end
    end

    self._state:RecordLoaded(category, { name = moduleName, tab = tabName, id = entry.id })
    self._logger:Info(moduleName, "Loaded into tab '" .. tabName .. "'.")
    return true
end

function Loader:_executeRawCode(sourceCode, label)
    local cleanSource = self._analyzer and self._analyzer.StripHeaders(sourceCode) or sourceCode
    local fn, compileErr = loadstring(cleanSource, "@" .. tostring(label))
    if not fn then
        self._logger:Error(label, "Compile error: " .. tostring(compileErr))
        self._ui:Notify("Script Error", label .. ": compile error", 4)
        return false
    end
    local okExec, execErr = xpcall(fn, debug.traceback)
    if not okExec then
        self._logger:Error(label, "Runtime error: " .. tostring(execErr))
        self._ui:Notify("Script Error", label .. ": execution failed", 4)
        return false
    end
    self._logger:Info(label, "Launched script.")
    self._ui:Notify("Sofwan.gg", label .. " launched.", 3)
    return true
end

function Loader:_registerScriptButton(opts)
    if self:_isCancelled() then
        return
    end
    local category = opts.category or "external"
    local tabName = tostring(opts.tabName or "Addons")
    local tabIcon = opts.tabIcon or "terminal"
    local groupName = tostring(opts.groupName or "Utility")
    local title = tostring(opts.title or "Script")
    local desc = opts.desc
    local addonKey = string.lower(tostring(opts.addonKey or (tabName .. "_" .. title))):gsub("[^%w_]+", "_")
    local isPinned = opts.isPinned
    local validationStatus = tostring(opts.validationStatus or "published")
    local runFn = opts.runFn

    local tabObj = self._ui:GetOrCreateTab(tabName, tabIcon)
    local sectionObj = self._ui:GetOrCreateSection(tabObj, groupName)
    local ctx = self:_createContext(title, self._maid:CreateChildMaid())
    local launchedRegistry = getLaunchedRegistry()
    local alreadyLaunched = launchedRegistry[addonKey] == true
    local buttonHandle

    local warnText
    if validationStatus == "unvalidated" then
        warnText = "Newly discovered (unvalidated) - review before running."
    elseif isPinned == false then
        warnText = "External (dynamic) - tidak bisa di-unload."
    else
        warnText = "External - tidak bisa di-unload."
    end

    buttonHandle = self._ui:AddElement(sectionObj, {
        Type = "Button",
        Id = "addon_" .. addonKey,
        Title = title,
        Desc = desc,
        Icon = "play",
        Save = false,
        Locked = alreadyLaunched,
        LockedTitle = alreadyLaunched and "Launched" or nil,
        Callback = function()
            if launchedRegistry[addonKey] then
                self._ui:Notify(tabName, title .. " already running.", 2.5)
                return
            end
            if self._inFlightAddons[addonKey] then
                return
            end

            self._ui:Confirm({
                Icon = "shield-alert",
                Title = "Run " .. title .. "?",
                Content = warnText,
                ConfirmText = "Run",
                CancelText = "Cancel",
                OnConfirm = function()
                    if launchedRegistry[addonKey] or self._inFlightAddons[addonKey] then
                        return
                    end
                    self._inFlightAddons[addonKey] = true

                    local okRun, launched = pcall(runFn)
                    self._inFlightAddons[addonKey] = nil

                    if okRun and launched == true then
                        launchedRegistry[addonKey] = true
                        if buttonHandle and type(buttonHandle.Lock) == "function" then
                            pcall(buttonHandle.Lock, buttonHandle, "Launched")
                        end
                    elseif not okRun then
                        self._logger:Error(title, "Launch error: " .. tostring(launched))
                        self._ui:Notify(tabName, "Failed: " .. title, 3.5)
                    end
                end,
            })
        end,
    }, ctx)

    self._state:RecordLoaded(category, { name = title, tab = tabName, id = opts.pluginId })
    self._logger:Info(title, "Registered script button in '" .. tabName .. "'.")
end

function Loader:_executeValidatedUrl(targetUrl, label, tabName)
    if self._security then
        local okUrl, urlErr = self._security:ValidateUrl(targetUrl)
        if not okUrl then
            self._security:Quarantine(label, urlErr or "Invalid URL")
            self._logger:Error(label, "Blocked URL: " .. tostring(urlErr))
            self._ui:Notify("Security", "Blocked invalid URL for " .. label, 4)
            return false
        end
    end

    local okGet, remoteSource = pcall(self._httpGet, targetUrl, 3)
    if not okGet or type(remoteSource) ~= "string" then
        self._logger:Error(label, "Unable to fetch script payload.")
        self._ui:Notify(tabName, "Failed: " .. label, 3.5)
        return false
    end
    return self:_executeRawCode(remoteSource, label)
end

function Loader:_mountQuickListItems(category, entry, items, defaultTab, defaultIcon, baseKey)
    local count = 0
    for idx, item in ipairs(items) do
        local combinedIds = mergeIdLists(entry.ids, item.ids)
        if #combinedIds > 0 and not matchesGameIds(combinedIds) then
            self._state:RecordSkipped(category, tostring(item.title or "Script"), "Game mismatch")
        else
            local title = tostring(item.title or ("Script " .. tostring(idx)))
            local groupName = tostring(item.group or entry.group or "Utility")
            local itemKey = tostring(baseKey or entry.name or "list") .. "_" .. tostring(idx) .. "_" .. title
            local runFn
            if type(item.run) == "function" then
                runFn = function()
                    local okRun, res = xpcall(item.run, debug.traceback)
                    if not okRun then
                        self._logger:Error(title, "Runtime error: " .. tostring(res))
                        self._ui:Notify("Script Error", title .. ": execution failed", 4)
                        return false
                    end
                    self._logger:Info(title, "Launched script.")
                    self._ui:Notify("Sofwan.gg", title .. " launched.", 3)
                    return true
                end
            elseif item.isUrl then
                local targetUrl = item.payload
                runFn = function()
                    return self:_executeValidatedUrl(targetUrl, title, defaultTab)
                end
            else
                local rawPayload = item.payload
                runFn = function()
                    return self:_executeRawCode(rawPayload, title)
                end
            end

            self:_registerScriptButton({
                category = category,
                tabName = defaultTab,
                tabIcon = defaultIcon,
                groupName = groupName,
                title = title,
                addonKey = itemKey,
                isPinned = item.pinned,
                validationStatus = entry.validationStatus,
                runFn = runFn,
            })
            count = count + 1
        end
    end
    return count
end

function Loader:_fetchModule(category, entry, buildId)
    local pluginId = tostring(entry.id or entry.path or entry.name)
    local fallbackLabel = tostring(entry.title or prettifyName(entry.name))

    local disabledMap = self:_getDisabledMap()
    if disabledMap[pluginId] == true then
        self._state:RecordSkipped(category, fallbackLabel, "Disabled by user")
        self._logger:Info(fallbackLabel, "Skipped user-disabled plugin.")
        return nil
    end

    if self._security and self._security:IsQuarantined(pluginId) then
        self._state:RecordQuarantined(category, fallbackLabel, "Quarantined")
        return nil
    end

    if entry.ids and #entry.ids > 0 and not matchesGameIds(entry.ids) then
        self._state:RecordSkipped(category, fallbackLabel, "Game mismatch")
        self._logger:Info(fallbackLabel, "Skipped module (PlaceId/GameId mismatch).")
        return nil
    end

    local okFetch, source = self:_fetchPluginSource(entry, buildId)
    if not okFetch or type(source) ~= "string" then
        if self._security and self._security:IsQuarantined(pluginId) then
            self._state:RecordQuarantined(category, fallbackLabel, tostring(source))
        else
            self._state:RecordFailed(category, fallbackLabel, tostring(source))
        end
        self._logger:Error(fallbackLabel, tostring(source))
        return nil
    end

    local meta, cleanBody = self:_parseMetaAndBody(source)
    local label = tostring(meta.title or entry.title or prettifyName(entry.name))
    local combinedIds = mergeIdLists(entry.ids, meta.ids)
    if #combinedIds > 0 and not matchesGameIds(combinedIds) then
        self._state:RecordSkipped(category, label, "Game mismatch")
        self._logger:Info(label, "Skipped module (PlaceId/GameId mismatch).")
        return nil
    end

    local pathLower = string.lower(tostring(entry.path or ""))
    if pathLower:sub(-5) == ".list" then
        if self:_looksLikeModuleContract(cleanBody) then
            local fn = loadstring(cleanBody, "@" .. label)
            if fn then
                local okExec, res = xpcall(fn, debug.traceback)
                if okExec and type(res) == "table" and res.__sofwan_quick_list then
                    return {
                        kind = "quick_list_table",
                        category = category,
                        entry = entry,
                        meta = meta,
                        label = label,
                        items = res.items or {},
                        order = meta.order or 80,
                    }
                end
            end
        end
        return {
            kind = "quick_list_text",
            category = category,
            entry = entry,
            meta = meta,
            label = label,
            source = source,
            order = meta.order or 80,
        }
    end

    if cleanBody == "" then
        self._state:RecordSkipped(category, label, "Empty file")
        return nil
    end

    local singleUrl = self:_extractSingleUrl(source)
    if singleUrl then
        return {
            kind = "url",
            category = category,
            entry = entry,
            meta = meta,
            label = label,
            url = singleUrl,
            order = meta.order or 70,
        }
    end

    local isUnvalidated = tostring(entry.validationStatus or "") == "unvalidated"
    if isUnvalidated or not self:_looksLikeModuleContract(cleanBody) then
        return {
            kind = "raw_script",
            category = category,
            entry = entry,
            meta = meta,
            label = label,
            source = cleanBody,
            isUnvalidated = isUnvalidated,
            order = meta.order or 70,
        }
    end

    local fn, compileErr = loadstring(cleanBody, "@" .. label)
    if not fn then
        self._state:RecordFailed(category, label, compileErr)
        self._logger:Error(label, "Compile error: " .. tostring(compileErr))
        return nil
    end

    local okExec, result = xpcall(fn, debug.traceback)
    if not okExec then
        self._state:RecordFailed(category, label, result)
        self._logger:Error(label, "Runtime error: " .. tostring(result))
        return nil
    end

    if type(result) == "table" and result.__sofwan_quick_list then
        return {
            kind = "quick_list_table",
            category = category,
            entry = entry,
            meta = meta,
            label = label,
            items = result.items or {},
            order = meta.order or 80,
        }
    end

    return {
        kind = "module",
        category = category,
        entry = entry,
        meta = meta,
        label = label,
        result = result,
        order = (type(result) == "table" and tonumber(result.Order)) or meta.order or 50,
    }
end

function Loader:_mountModule(item)
    local category = item.category
    local entry = item.entry
    local meta = item.meta or {}
    local label = item.label
    local groupName = meta.group or entry.group
    local inferredTab, inferredIcon = inferTabAndIcon(label, groupName, meta.category or entry.category)
    local defaultTab = meta.tab or (category == "games" and ("Game: " .. getGameName()) or inferredTab)
    local defaultIcon = meta.icon or (category == "games" and "gamepad-2" or inferredIcon)

    if item.kind == "quick_list_table" then
        self:_mountQuickListItems(category, entry, item.items, defaultTab, defaultIcon, entry.name)
        return
    end
    if item.kind == "quick_list_text" then
        local parsed = self:_parseQuickList(item.source, groupName or "Scripts")
        self:_mountQuickListItems(category, entry, parsed, defaultTab, defaultIcon, entry.name)
        return
    end
    if item.kind == "url" then
        local targetUrl = item.url
        self:_registerScriptButton({
            category = category,
            pluginId = entry.id,
            tabName = defaultTab,
            tabIcon = defaultIcon,
            groupName = groupName or (category == "games" and "Game Scripts" or "Scripts"),
            title = label,
            desc = meta.desc,
            addonKey = category .. "_" .. tostring(entry.name or label),
            isPinned = entry.pinned,
            validationStatus = entry.validationStatus,
            runFn = function()
                return self:_executeValidatedUrl(targetUrl, label, defaultTab)
            end,
        })
        return
    end
    if item.kind == "raw_script" then
        local rawSrc = item.source
        if self._autoUI and self._smartAnalyzer and not self:_looksLikeModuleContract(rawSrc) then
            local analysis = self._smartAnalyzer:Analyze(rawSrc)
            local pluginId = tostring(entry.id or (category .. "_" .. tostring(entry.name or label)))
            local scriptSpec = {
                pluginId = pluginId,
                title = label,
                source = rawSrc,
                validationStatus = item.isUnvalidated and "unvalidated" or entry.validationStatus,
                isPinned = entry.pinned,
                analysis = analysis,
            }
            if #analysis.controls > 0 then
                local tabObj = self._ui:GetOrCreateTab(defaultTab, defaultIcon)
                local secObj = self._ui:GetOrCreateSection(tabObj, tostring(groupName or label))
                local ctx = self:_createContext(label, self._maid:CreateChildMaid())
                if self._autoUI:MountScript(secObj, scriptSpec, ctx) then
                    self._state:RecordLoaded(category, {
                        name = label,
                        tab = defaultTab,
                        id = entry.id,
                        autoUiControls = #analysis.controls,
                    })
                    self._logger:Info(label, string.format("Auto-UI mounted (%d controls) in '%s'.", #analysis.controls, defaultTab))
                    return
                end
            else
                self._autoUI:RegisterScript(scriptSpec)
            end
        end

        self:_registerScriptButton({
            category = category,
            pluginId = entry.id,
            tabName = defaultTab,
            tabIcon = defaultIcon,
            groupName = groupName or (category == "games" and "Game Scripts" or "Scripts"),
            title = label,
            desc = item.isUnvalidated and "Unvalidated (confirm to run)" or meta.desc,
            addonKey = category .. "_" .. tostring(entry.name or label),
            isPinned = entry.pinned,
            validationStatus = item.isUnvalidated and "unvalidated" or entry.validationStatus,
            runFn = function()
                if self:_looksLikeModuleContract(rawSrc) then
                    local fn, cErr = loadstring(rawSrc, "@" .. label)
                    if not fn then
                        self._logger:Error(label, "Compile error: " .. tostring(cErr))
                        self._ui:Notify("Script Error", label .. ": compile error", 4)
                        return false
                    end
                    local okRun, mod = xpcall(fn, debug.traceback)
                    if not okRun then
                        self._logger:Error(label, "Runtime error: " .. tostring(mod))
                        return false
                    end
                    if type(mod) == "table" and (mod.Elements or mod.Name) then
                        return self:_renderModuleTable(category, entry, mod, defaultTab, defaultIcon, meta)
                    elseif type(mod) == "function" then
                        local ctx = self:_createContext(label, self._maid:CreateChildMaid())
                        local okFn, fnErr = xpcall(function() mod(ctx) end, debug.traceback)
                        if not okFn then
                            self._logger:Error(label, "Runtime error: " .. tostring(fnErr))
                            return false
                        end
                        return true
                    end
                end
                return self:_executeRawCode(rawSrc, label)
            end,
        })
        return
    end

    local result = item.result
    if type(result) == "function" then
        local tabObj = self._ui:GetOrCreateTab(defaultTab, defaultIcon)
        local sectionObj = self._ui:GetOrCreateSection(tabObj, tostring(groupName or "Actions"))
        local moduleMaid = self._maid:CreateChildMaid()
        local ctx = self:_createContext(label, moduleMaid)

        self._ui:AddElement(sectionObj, {
            Type = "Button",
            Title = label,
            Desc = meta.desc,
            Save = false,
            Callback = function(btnCtx)
                result(btnCtx)
            end,
        }, ctx)

        self._state:RecordLoaded(category, { name = label, tab = defaultTab, id = entry.id })
        self._logger:Info(label, "Registered quick action.")
        return
    end

    if type(result) ~= "table" then
        self._state:RecordFailed(category, label, "Invalid module return type: " .. typeof(result))
        self._logger:Error(label, "Unexpected module return type: " .. typeof(result))
        return
    end

    self:_renderModuleTable(category, entry, result, defaultTab, defaultIcon, meta)
end

function Loader:_loadExternal(entry, buildId)
    if self:_isCancelled() then
        return
    end
    local pluginId = tostring(entry.id or entry.path or entry.name)
    local fallbackTitle = tostring(entry.title or prettifyName(entry.name))
    local addonKey = string.lower(tostring(entry.name or fallbackTitle)):gsub("[^%w_]+", "_")

    local disabledMap = self:_getDisabledMap()
    if disabledMap[pluginId] == true then
        self._state:RecordSkipped("external", fallbackTitle, "Disabled by user")
        return
    end
    if self._security and self._security:IsQuarantined(pluginId) then
        self._state:RecordQuarantined("external", fallbackTitle, "Quarantined")
        return
    end
    if entry.ids and #entry.ids > 0 and not matchesGameIds(entry.ids) then
        self._state:RecordSkipped("external", fallbackTitle, "Game mismatch")
        self._logger:Info(fallbackTitle, "Skipped addon (PlaceId/GameId mismatch).")
        return
    end

    local okFetch, source = self:_fetchPluginSource(entry, buildId)
    if not okFetch or type(source) ~= "string" then
        if self._security and self._security:IsQuarantined(pluginId) then
            self._state:RecordQuarantined("external", fallbackTitle, tostring(source))
        else
            self._state:RecordFailed("external", fallbackTitle, tostring(source))
        end
        self._logger:Error(fallbackTitle, tostring(source))
        return
    end

    local meta, cleanBody = self:_parseMetaAndBody(source)
    local title = tostring(meta.title or entry.title or prettifyName(entry.name))
    local combinedIds = mergeIdLists(entry.ids, meta.ids)
    if #combinedIds > 0 and not matchesGameIds(combinedIds) then
        self._state:RecordSkipped("external", title, "Game mismatch")
        self._logger:Info(title, "Skipped addon (PlaceId/GameId mismatch).")
        return
    end

    local tabName = tostring(meta.tab or "Addons")
    local tabIcon = meta.icon or "terminal"
    local groupName = tostring(meta.group or entry.group or "Utility")
    if groupName == "Loaded Scripts" or groupName == "Utility Addons" then
        groupName = "Utility"
    end
    local isPinned = entry.pinned

    local pathLower = string.lower(tostring(entry.path or ""))
    if pathLower:sub(-5) == ".list" then
        if self:_looksLikeModuleContract(cleanBody) then
            local fn = loadstring(cleanBody, "@" .. title)
            if fn then
                local okExec, res = xpcall(fn, debug.traceback)
                if okExec and type(res) == "table" and res.__sofwan_quick_list then
                    self:_mountQuickListItems("external", entry, res.items or {}, tabName, tabIcon, addonKey)
                    return
                end
            end
        end
        local parsed = self:_parseQuickList(source, groupName)
        self:_mountQuickListItems("external", entry, parsed, tabName, tabIcon, addonKey)
        return
    end

    if cleanBody == "" then
        return
    end

    local singleUrl = self:_extractSingleUrl(source)
    if singleUrl then
        self:_registerScriptButton({
            category = "external",
            pluginId = entry.id,
            tabName = tabName,
            tabIcon = tabIcon,
            groupName = groupName,
            title = title,
            desc = meta.desc,
            addonKey = addonKey,
            isPinned = isPinned,
            validationStatus = entry.validationStatus,
            runFn = function()
                return self:_executeValidatedUrl(singleUrl, title, tabName)
            end,
        })
        return
    end

    local isUnvalidated = tostring(entry.validationStatus or "") == "unvalidated"
    if (not isUnvalidated) and self:_looksLikeModuleContract(cleanBody) then
        local fn, compileErr = loadstring(cleanBody, "@" .. title)
        if not fn then
            self._state:RecordFailed("external", title, compileErr)
            self._logger:Error(title, "Compile error: " .. tostring(compileErr))
            return
        end
        local okExec, result = xpcall(fn, debug.traceback)
        if not okExec then
            self._state:RecordFailed("external", title, result)
            self._logger:Error(title, "Runtime error: " .. tostring(result))
            return
        end
        if type(result) == "table" and result.__sofwan_quick_list then
            self:_mountQuickListItems("external", entry, result.items or {}, tabName, tabIcon, addonKey)
            return
        end
        if type(result) == "table" and (result.Elements or result.Name) then
            self:_renderModuleTable("external", entry, result, tabName, tabIcon, meta)
            return
        end
    end

    self:_registerScriptButton({
        category = "external",
        pluginId = entry.id,
        tabName = tabName,
        tabIcon = tabIcon,
        groupName = groupName,
        title = title,
        desc = meta.desc,
        addonKey = addonKey,
        isPinned = isPinned,
        validationStatus = entry.validationStatus,
        runFn = function()
            return self:_executeRawCode(cleanBody, title)
        end,
    })
end

function Loader:_filterCatalog()
    local q = string.lower(trim(self._catalogState.query or ""))
    local cat = tostring(self._catalogState.category or "All")
    local compatOnly = self._catalogState.compatibleOnly == true
    local favOnly = self._catalogState.favoritesOnly == true
    local favs = self:_getFavoritesMap()
    local results = {}

    for _, item in ipairs(self._catalogItems) do
        local keep = true
        if cat ~= "All" and tostring(item.category or "Other") ~= cat then
            keep = false
        end
        if keep and compatOnly then
            local ids = mergeIdLists(item.placeIds, item.gameIds)
            if #ids > 0 and not matchesGameIds(ids) then
                keep = false
            end
        end
        if keep and favOnly and favs[item.id] ~= true then
            keep = false
        end
        if keep and q ~= "" then
            local hay = string.lower(
                tostring(item.name or "")
                .. " " .. tostring(item.id or "")
                .. " " .. tostring(item.category or "")
                .. " " .. tostring(item.game or "")
                .. " " .. tostring(item.author or "")
                .. " " .. table.concat(item.tags or {}, " ")
            )
            if not hay:find(q, 1, true) then
                keep = false
            end
        end
        if keep then
            table.insert(results, item)
        end
    end
    return results
end

function Loader:_refreshCatalogUI()
    if not self._catalogRefs.results then
        return
    end
    local matched = self:_filterCatalog()
    local favs = self:_getFavoritesMap()
    local disabled = self:_getDisabledMap()

    if #matched == 0 then
        self._catalogRefs.results:SetDesc("No matching plugins.")
    else
        local lines = {}
        local limit = math.min(#matched, 15)
        for i = 1, limit do
            local p = matched[i]
            local star = favs[p.id] and "[*] " or ""
            local off = disabled[p.id] and " [OFF]" or ""
            table.insert(
                lines,
                string.format(
                    "%s%s v%s | %s | %s%s",
                    star,
                    tostring(p.name or p.id),
                    tostring(p.version or "1.0.0"),
                    tostring(p.category or "Utility"),
                    tostring(p.game or "Universal"),
                    off
                )
            )
        end
        if #matched > limit then
            table.insert(lines, string.format("... +%d more", #matched - limit))
        end
        self._catalogRefs.results:SetDesc(table.concat(lines, "\n"))
    end

    if self._catalogRefs.details then
        local sel = nil
        local selId = self._catalogState.selectedId
        for _, p in ipairs(self._catalogItems) do
            if p.id == selId then
                sel = p
                break
            end
        end
        if not sel then
            sel = matched[1]
            self._catalogState.selectedId = sel and sel.id or nil
        end
        if sel then
            local statusStr = disabled[sel.id] and "Disabled" or tostring(sel.validationStatus or "published")
            local favStr = favs[sel.id] and "Yes" or "No"
            local depsStr = (type(sel.dependencies) == "table" and #sel.dependencies > 0)
                and table.concat(sel.dependencies, ", ")
                or "None"
            self._catalogRefs.details:SetDesc(string.format(
                "%s (v%s) by %s\nCategory: %s | Game: %s | Status: %s\nFavorite: %s | Deps: %s",
                tostring(sel.name or sel.id),
                tostring(sel.version or "1.0.0"),
                tostring(sel.author or "Sofwan.GG"),
                tostring(sel.category or "Utility"),
                tostring(sel.game or "Universal"),
                statusStr,
                favStr,
                depsStr
            ))
        else
            self._catalogRefs.details:SetDesc("Select a plugin to view details.")
        end
    end
end

function Loader:BuildCatalogTab()
    local tab = self._ui:GetOrCreateTab("Catalog", "layout-grid")
    local filterSec = self._ui:GetOrCreateSection(tab, "Browse")
    local listSec = self._ui:GetOrCreateSection(tab, "Plugins")
    local detailSec = self._ui:GetOrCreateSection(tab, "Details")
    local catCtx = self:_createContext("Catalog", self._maid)

    self._ui:AddElement(filterSec, {
        Type = "Input",
        Id = "catalog_search",
        Title = "Search",
        Placeholder = "Name, category, game, tag...",
        Save = false,
        Callback = function(text)
            self._catalogState.query = tostring(text or "")
            self:_refreshCatalogUI()
        end,
    }, catCtx)

    self._ui:AddElement(filterSec, {
        Type = "Dropdown",
        Id = "catalog_category",
        Title = "Category",
        Options = { "All", "Admin", "Farming", "Combat", "Utility", "Movement", "Teleport", "Interface", "Performance", "Universal", "Other" },
        Default = "All",
        Save = false,
        Callback = function(val)
            self._catalogState.category = tostring(val or "All")
            self:_refreshCatalogUI()
        end,
    }, catCtx)

    self._ui:AddElement(filterSec, {
        Type = "Toggle",
        Id = "catalog_compat_only",
        Title = "Compatible Only",
        Default = false,
        Save = false,
        Callback = function(enabled)
            self._catalogState.compatibleOnly = enabled == true
            self:_refreshCatalogUI()
        end,
    }, catCtx)

    self._ui:AddElement(filterSec, {
        Type = "Toggle",
        Id = "catalog_fav_only",
        Title = "Favorites Only",
        Default = false,
        Save = false,
        Callback = function(enabled)
            self._catalogState.favoritesOnly = enabled == true
            self:_refreshCatalogUI()
        end,
    }, catCtx)

    self._catalogRefs.results = self._ui:AddElement(listSec, {
        Type = "Paragraph",
        Id = "catalog_results",
        Title = string.format("Catalog (%d)", #self._catalogItems),
        Content = "Loading...",
    }, catCtx)

    local idOptions = {}
    for _, item in ipairs(self._catalogItems) do
        table.insert(idOptions, tostring(item.id))
    end
    if #idOptions > 0 then
        self._catalogState.selectedId = idOptions[1]
        self._ui:AddElement(detailSec, {
            Type = "Dropdown",
            Id = "catalog_select_plugin",
            Title = "Plugin",
            Options = idOptions,
            Default = idOptions[1],
            Save = false,
            Callback = function(val)
                self._catalogState.selectedId = tostring(val or "")
                self:_refreshCatalogUI()
            end,
        }, catCtx)
    end

    self._catalogRefs.details = self._ui:AddElement(detailSec, {
        Type = "Paragraph",
        Id = "catalog_details",
        Title = "Plugin Info",
        Content = "Select a plugin to view details.",
    }, catCtx)

    self._ui:AddElement(detailSec, {
        Type = "Button",
        Id = "catalog_toggle_fav",
        Title = "Toggle Favorite",
        Icon = "star",
        Save = false,
        Callback = function()
            local sid = self._catalogState.selectedId
            if not sid then return end
            local isFav = self:_toggleFavorite(sid)
            self:_refreshCatalogUI()
            self._ui:Notify("Catalog", sid .. (isFav and " favorited." or " unfavorited."), 2)
        end,
    }, catCtx)

    self._ui:AddElement(detailSec, {
        Type = "Button",
        Id = "catalog_toggle_enable",
        Title = "Enable / Disable Plugin",
        Icon = "power",
        Save = false,
        Callback = function()
            local sid = self._catalogState.selectedId
            if not sid then return end
            local disabledMap = self:_getDisabledMap()
            local nextDisabled = not (disabledMap[sid] == true)
            self:_setPluginDisabled(sid, nextDisabled)
            self:_refreshCatalogUI()
            self._ui:Notify("Catalog", sid .. (nextDisabled and " disabled (Reload to apply)." or " enabled (Reload to apply)."), 3)
        end,
    }, catCtx)

    self:_refreshCatalogUI()
end

function Loader:_refreshDiagnosticsLabels()
    if not self._diagRefs.summary then
        return
    end
    local stats = self._state:GetStats()
    local counts = self._logger:GetCounts()
    local cacheInfo = ""
    if self._cache then
        local cs = self._cache:GetStats()
        cacheInfo = string.format(" | Cache %d (%s)", cs.cachedPlugins, cs.diskSupported and "Disk" or "Mem")
    end
    local summaryText = string.format(
        "%dU | %dG | %dA | %d Skip | %d Quar | %d Fail\n%d logs (%d err)%s",
        stats.universal,
        stats.games,
        stats.external,
        stats.skipped,
        stats.quarantined or 0,
        stats.failed,
        counts.TOTAL,
        counts.ERROR,
        cacheInfo
    )
    self._diagRefs.summary:SetDesc(summaryText)

    local lines = {}
    if self._security then
        for _, q in ipairs(self._security:GetQuarantined()) do
            table.insert(lines, string.format("[QUAR] %s: %s", q.id, q.reason))
        end
    end
    for _, err in ipairs(self._logger:GetRecentErrors(6)) do
        table.insert(lines, string.format("[%s] %s: %s", err.time, err.source, err.message))
    end
    if #lines == 0 then
        self._diagRefs.errors:SetDesc("All healthy")
    else
        self._diagRefs.errors:SetDesc(table.concat(lines, "\n"))
    end
end

function Loader:BuildSystemTabs()
    if self:_isCancelled() then
        return
    end
    self:BuildCatalogTab()
    if self._autoUI and type(self._autoUI.BuildManualEditorTab) == "function" then
        self._autoUI:BuildManualEditorTab(self:_createContext("UI Editor", self._maid))
    end

    local settingsTab = self._ui:GetOrCreateTab("Settings", "settings")
    local fwSection = self._ui:GetOrCreateSection(settingsTab, "System")
    local infoSection = self._ui:GetOrCreateSection(settingsTab, "Runtime")
    local sysCtx = self:_createContext("Settings", self._maid)

    if self._updater then
        self._ui:AddElement(fwSection, {
            Type = "Dropdown",
            Id = "settings_release_channel",
            Title = "Channel",
            Options = self._updater:GetChannels(),
            Default = self._updater:GetChannel(),
            Save = false,
            Callback = function(ch)
                self._updater:SetChannel(ch)
                self._state:SetChannel(ch)
                self._ui:Notify("Updater", "Channel set to " .. tostring(ch), 2.5)
            end,
        }, sysCtx)

        self._ui:AddElement(fwSection, {
            Type = "Button",
            Id = "settings_check_updates",
            Title = "Check Updates",
            Icon = "download",
            Save = false,
            Callback = function()
                local preview, err = self._updater:CheckUpdates()
                if not preview then
                    self._ui:Notify("Updater", tostring(err or "Unable to check updates"), 3.5)
                    return
                end
                self._ui:Notify("Updater", self._updater:FormatPreview(preview), 5)
            end,
        }, sysCtx)
    end

    self._ui:AddElement(fwSection, {
        Type = "Button",
        Id = "settings_reload",
        Title = "Reload / Update",
        Icon = "refresh-cw",
        Save = false,
        Callback = function()
            if type(self._reloadCallback) == "function" then
                self._ui:Notify("Sofwan.gg", "Updating...", 2)
                task.spawn(self._reloadCallback)
            end
        end,
    }, sysCtx)

    if self._updater then
        self._ui:AddElement(fwSection, {
            Type = "Button",
            Id = "settings_rollback",
            Title = "Rollback",
            Icon = "history",
            Save = false,
            Callback = function()
                if not self._updater:HasRollback() then
                    self._ui:Notify("Updater", "No previous snapshot available.", 2.5)
                    return
                end
                local ok, err = self._updater:Rollback()
                self._ui:Notify("Updater", ok and "Rolled back." or ("Rollback failed: " .. tostring(err)), 3)
            end,
        }, sysCtx)
    end

    if self._cache then
        self._ui:AddElement(fwSection, {
            Type = "Button",
            Id = "settings_clear_cache",
            Title = "Clear Cache",
            Icon = "trash",
            Save = false,
            Callback = function()
                self._cache:ClearAll()
                self._ui:Notify("Cache", "Cleared.", 2)
            end,
        }, sysCtx)
    end

    self._ui:AddElement(fwSection, {
        Type = "Button",
        Id = "settings_save_config",
        Title = "Save Config",
        Icon = "save",
        Save = false,
        Callback = function()
            local ok = self._config:Save()
            self._ui:Notify("Config", ok and "Saved." or "Save failed.", 2)
        end,
    }, sysCtx)

    self._ui:AddElement(fwSection, {
        Type = "Button",
        Id = "settings_reset_config",
        Title = "Reset Config",
        Icon = "rotate-ccw",
        Save = false,
        Callback = function()
            self._ui:Confirm({
                Icon = "rotate-ccw",
                Title = "Reset Config?",
                Content = "Clear saved settings for this game?",
                ConfirmText = "Reset",
                CancelText = "Cancel",
                OnConfirm = function()
                    self._config:Reset()
                    self._ui:Notify("Config", "Cleared.", 2)
                end,
            })
        end,
    }, sysCtx)

    self._ui:AddElement(fwSection, {
        Type = "Button",
        Id = "settings_unload",
        Title = "Unload",
        Icon = "power",
        Save = false,
        Callback = function()
            self._ui:Confirm({
                Icon = "power",
                Title = "Unload UI?",
                Content = "Stop loops and close Sofwan.gg?",
                ConfirmText = "Unload",
                CancelText = "Cancel",
                OnConfirm = function()
                    if type(self._unloadCallback) == "function" then
                        task.spawn(self._unloadCallback)
                    end
                end,
            })
        end,
    }, sysCtx)

    local persistenceMode = self._config:IsPersistent() and "Local" or "Memory"
    local cacheMode = (self._cache and self._cache:IsDiskSupported()) and "Disk" or "Memory"

    self._ui:AddElement(infoSection, {
        Type = "Paragraph",
        Id = "settings_runtime_info",
        Title = "Sofwan.gg",
        Content = string.format(
            "v%s (%s) | Build %s (%s) | %s\nPlace %s | Game %s | Config %s | Cache %s",
            self._state:GetVersion(),
            self._state:GetChannel(),
            self._state:GetBuildId(),
            self._sourceMode,
            self._logger.GetExecutorName(),
            tostring(game.PlaceId),
            tostring(game.GameId),
            persistenceMode,
            cacheMode
        ),
    }, sysCtx)

    self._ui:AddElement(infoSection, {
        Type = "Button",
        Id = "settings_copy_ids",
        Title = "Copy PlaceId / GameId",
        Icon = "copy",
        Save = false,
        Callback = function()
            local infoText = string.format("PlaceId: %s | GameId: %s", tostring(game.PlaceId), tostring(game.GameId))
            local clipFn = (typeof(setclipboard) == "function" and setclipboard)
                or (typeof(toclipboard) == "function" and toclipboard)
            if clipFn and pcall(clipFn, infoText) then
                self._ui:Notify("Runtime", "Copied: " .. infoText, 2.5)
            else
                self._ui:Notify("Runtime", infoText, 4)
            end
        end,
    }, sysCtx)

    local diagTab = self._ui:GetOrCreateTab("Diagnostics", "activity")
    local summarySec = self._ui:GetOrCreateSection(diagTab, "Status")
    local errorsSec = self._ui:GetOrCreateSection(diagTab, "Errors")
    local actionsSec = self._ui:GetOrCreateSection(diagTab, "Actions")
    local diagCtx = self:_createContext("Diagnostics", self._maid)

    self._diagRefs.summary = self._ui:AddElement(summarySec, {
        Type = "Paragraph",
        Id = "diag_overview",
        Title = "Overview",
        Content = "Loading...",
    }, diagCtx)

    self._diagRefs.errors = self._ui:AddElement(errorsSec, {
        Type = "Paragraph",
        Id = "diag_feed",
        Title = "Feed",
        Content = "All healthy",
    }, diagCtx)

    self._ui:AddElement(actionsSec, {
        Type = "Button",
        Id = "diag_copy_report",
        Title = "Salin Laporan",
        Icon = "copy",
        Save = false,
        Callback = function()
            self._logger:CopyReport(self._ui, {
                BuildId = self._state:GetBuildId(),
                Stats = self._state:GetStats(),
            })
        end,
    }, diagCtx)

    self._ui:AddElement(actionsSec, {
        Type = "Button",
        Id = "diag_clear_log",
        Title = "Clear Log",
        Icon = "trash-2",
        Save = false,
        Callback = function()
            self._logger:Clear()
            self:_refreshDiagnosticsLabels()
            self._ui:Notify("Diagnostics", "Cleared.", 2)
        end,
    }, diagCtx)

    self:_refreshDiagnosticsLabels()

    local refreshing = false
    self._logger:SetOnLog(function(entry)
        if refreshing or not self._diagRefs.summary then
            return
        end
        if entry.level == "ERROR" or entry.level == "WARN" then
            refreshing = true
            task.defer(function()
                pcall(function() self:_refreshDiagnosticsLabels() end)
                refreshing = false
            end)
        end
    end)

    self._maid:GiveTask(function()
        self._logger:SetOnLog(nil)
    end)

    if self._uiStudio and type(self._uiStudio.MountTab) == "function" then
        pcall(function()
            self._uiStudio:MountTab(self._ui, self:_createContext("UIStudio", self._maid), { TabName = "UI Studio" })
        end)
    end
end

function Loader:LoadAll()
    local nonce = tostring(os.time()) .. "-" .. tostring(math.random(1000, 9999))
    local indexData = nil

    if type(self._fetchIndex) == "function" then
        local okIdx, idx = pcall(self._fetchIndex)
        if okIdx and type(idx) == "table" then
            indexData = idx
        end
    end

    if not indexData then
        if type(self._indexPath) ~= "string" or self._indexPath == "" then
            self._logger:Error("bootstrap", "Module index unavailable.")
            self._ui:Notify("Loader Error", "Unable to initialize module index.", 5)
            self:BuildSystemTabs()
            return false
        end
        local okRaw, rawIndex = pcall(self._fetchRaw, self._indexPath, nonce)
        if not okRaw or type(rawIndex) ~= "string" then
            self._logger:Error("bootstrap", "Failed to load module index.")
            self._ui:Notify("Loader Error", "Unable to initialize module index.", 5)
            self:BuildSystemTabs()
            return false
        end
        local okDecode, decoded = pcall(function()
            return HttpService:JSONDecode(rawIndex)
        end)
        if not okDecode or type(decoded) ~= "table" then
            self._logger:Error("bootstrap", "Invalid module index payload.")
            self._ui:Notify("Loader Error", "Module index format error.", 5)
            self:BuildSystemTabs()
            return false
        end
        indexData = decoded
    end

    if indexData.source_mode then
        self._sourceMode = tostring(indexData.source_mode)
    end

    local buildId = tostring(indexData.build_id or nonce) .. "-" .. tostring(math.random(100, 999))
    self._state:SetBuildId(tostring(indexData.build_id or "2.0.0"))
    self._state:SetVersion(tostring(indexData.version or "2.0.0"))
    if indexData.channel then
        self._state:SetChannel(tostring(indexData.channel))
    end

    for _, q in ipairs(indexData.quarantined or {}) do
        local qid = tostring(q.id or q.name or "plugin")
        local reason = (type(q.validationErrors) == "table" and table.concat(q.validationErrors, "; "))
            or tostring(q.reason or "Validation failed")
        if self._security then
            self._security:Quarantine(qid, reason)
        end
        self._state:RecordQuarantined("registry", tostring(q.name or qid), reason)
    end

    local catalog = {}
    if type(indexData.plugins) == "table" and #indexData.plugins > 0 then
        for _, p in ipairs(indexData.plugins) do
            table.insert(catalog, p)
        end
    else
        for _, bucket in ipairs({ "universal", "games", "external" }) do
            for _, entry in ipairs(indexData[bucket] or {}) do
                table.insert(catalog, {
                    id = entry.id or (bucket .. "." .. tostring(entry.name)),
                    name = entry.title or prettifyName(entry.name),
                    category = entry.category or "Utility",
                    version = entry.version or "1.0.0",
                    author = "Sofwan.GG",
                    game = "Universal",
                    placeIds = entry.ids or {},
                    gameIds = {},
                    dependencies = entry.dependencies or {},
                    validationStatus = entry.validationStatus or "published",
                    sourceBucket = bucket,
                })
            end
        end
    end
    self._catalogItems = catalog
    self._state:SetCatalog(catalog)

    local allModRecords = {}
    local bucketById = {}
    for _, entry in ipairs(indexData.universal or {}) do
        local recId = tostring(entry.id or ("universal." .. tostring(entry.name)))
        entry.id = recId
        bucketById[recId] = "universal"
        table.insert(allModRecords, entry)
    end
    for _, entry in ipairs(indexData.games or {}) do
        local recId = tostring(entry.id or ("games." .. tostring(entry.name)))
        entry.id = recId
        bucketById[recId] = "games"
        table.insert(allModRecords, entry)
    end

    local resolvedEntries = allModRecords
    if self._dependency and #allModRecords > 0 then
        local depRes = self._dependency:Resolve(allModRecords)
        for pid, errs in pairs(depRes.errors or {}) do
            local reason = table.concat(errs, "; ")
            if self._security then
                self._security:Quarantine(pid, reason)
            end
            self._state:RecordQuarantined(bucketById[pid] or "module", pid, reason)
            self._logger:Error(pid, "Quarantined (dependency): " .. reason)
        end
        resolvedEntries = depRes.ordered
    end

    local loadedItems = {}
    for _, entry in ipairs(resolvedEntries) do
        if self:_isCancelled() then
            return false
        end
        local cat = bucketById[entry.id] or "universal"
        local item = self:_fetchModule(cat, entry, buildId)
        if item then
            table.insert(loadedItems, item)
        end
    end

    for _, item in ipairs(loadedItems) do
        if self:_isCancelled() then
            return false
        end
        self:_mountModule(item)
    end

    for _, entry in ipairs(indexData.external or {}) do
        if self:_isCancelled() then
            return false
        end
        entry.id = entry.id or ("external." .. tostring(entry.name))
        self:_loadExternal(entry, buildId)
    end

    if self:_isCancelled() then
        return false
    end

    if self._cache then
        local activeIds = {}
        for _, p in ipairs(catalog) do
            if p.id then table.insert(activeIds, p.id) end
        end
        self._cache:Prune(activeIds)
    end

    self:BuildSystemTabs()
    if self._ui and type(self._ui.SelectTab) == "function" then
        self._ui:SelectTab(1)
    end
    return true
end

return Loader
]=]
    BUNDLE_MODULES["features/universal/day_lock.lua"] = [=[
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")

local env = (type(getgenv) == "function" and getgenv()) or _G

local DayConfig = {
    Enabled = false,
    TargetClockTime = 12,
    AdjustBrightness = true,
    Brightness = 2,
    Ambient = Color3.fromRGB(70, 70, 70),
    OutdoorAmbient = Color3.fromRGB(128, 128, 128),
    FogEnd = 100000,
    FogColor = Color3.fromRGB(192, 192, 192),
    GlobalShadows = true,
}

local LOOK_PROPS = {
    "Brightness",
    "Ambient",
    "OutdoorAmbient",
    "FogEnd",
    "FogColor",
    "GlobalShadows",
}

local saved = {}

local function forceProperty(obj, prop, value)
    local okGet, current = pcall(function()
        return obj[prop]
    end)
    if not okGet then
        return
    end

    if type(value) == "number" then
        if math.abs((tonumber(current) or 0) - value) < 0.01 then
            return
        end
    elseif current == value then
        return
    end

    saved[obj] = saved[obj] or {}
    if saved[obj][prop] == nil then
        saved[obj][prop] = current
    end

    pcall(function()
        obj[prop] = value
    end)
end

local function applyDayLock()
    if not DayConfig.Enabled then
        return
    end

    forceProperty(Lighting, "ClockTime", DayConfig.TargetClockTime)
    if DayConfig.AdjustBrightness then
        for _, prop in ipairs(LOOK_PROPS) do
            forceProperty(Lighting, prop, DayConfig[prop])
        end
    end

    for _, child in ipairs(Lighting:GetChildren()) do
        if child:IsA("Sky") then
            forceProperty(child, "StarCount", 0)
        end
    end
end

local function restoreSavedProperties()
    for obj, props in pairs(saved) do
        if typeof(obj) == "Instance" and obj.Parent then
            for prop, value in pairs(props) do
                pcall(function()
                    obj[prop] = value
                end)
            end
        end
    end
    saved = {}
end

return {
    Name = "Day & Lighting Lock",
    Tab = "Visuals",
    TabIcon = "sun",
    Order = 10,
    Enabled = true,

    Init = function(ctx)
        if type(env.CleanupDayNightSystem) == "function" then
            pcall(env.CleanupDayNightSystem)
        end

        ctx.State:Set("DayNightConfig", DayConfig)
        env.SofwanDayNightConfig = DayConfig

        ctx.Maid:GiveTask(function()
            DayConfig.Enabled = false
            restoreSavedProperties()
        end)
    end,

    Elements = {
        {
            Type = "Toggle",
            Id = "day_lock_enabled",
            Section = "Day Lock",
            Title = "Day Lock",
            Order = 10,
            Default = true,
            Callback = function(enabled, ctx)
                DayConfig.Enabled = enabled
                if not enabled then
                    restoreSavedProperties()
                    return
                end

                applyDayLock()
                ctx.Maid:GiveTask(restoreSavedProperties)
                ctx.Maid:GiveTask(RunService.RenderStepped:Connect(applyDayLock))
            end,
        },
        {
            Type = "Slider",
            Id = "day_lock_clock_time",
            Section = "Day Lock",
            Title = "Clock Time",
            Order = 20,
            Min = 0,
            Max = 24,
            Default = 12,
            Step = 0.5,
            Suffix = "h",
            Callback = function(value)
                DayConfig.TargetClockTime = value
                if DayConfig.Enabled then
                    applyDayLock()
                end
            end,
        },
        {
            Type = "Toggle",
            Id = "day_lock_adjust_look",
            Section = "Day Lock",
            Title = "Lighting & Fog",
            Order = 30,
            Default = true,
            Callback = function(enabled)
                DayConfig.AdjustBrightness = enabled
                if not enabled then
                    for _, prop in ipairs(LOOK_PROPS) do
                        if saved[Lighting] and saved[Lighting][prop] ~= nil then
                            pcall(function()
                                Lighting[prop] = saved[Lighting][prop]
                            end)
                            saved[Lighting][prop] = nil
                        end
                    end
                elseif DayConfig.Enabled then
                    applyDayLock()
                end
            end,
        },
        {
            Type = "Slider",
            Id = "day_lock_brightness",
            Section = "Day Lock",
            Title = "Brightness",
            Order = 40,
            Min = 0,
            Max = 10,
            Default = 2,
            Step = 0.1,
            Callback = function(value)
                DayConfig.Brightness = value
                if DayConfig.Enabled and DayConfig.AdjustBrightness then
                    applyDayLock()
                end
            end,
        },
        {
            Type = "Slider",
            Id = "day_lock_fog_end",
            Section = "Day Lock",
            Title = "Fog End",
            Order = 50,
            Min = 500,
            Max = 100000,
            Default = 100000,
            Step = 500,
            Callback = function(value)
                DayConfig.FogEnd = value
                if DayConfig.Enabled and DayConfig.AdjustBrightness then
                    applyDayLock()
                end
            end,
        },
    },
}
]=]
    BUNDLE_MODULES["features/universal/movement_hub.lua"] = [=[
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")

local env = (type(getgenv) == "function" and getgenv()) or _G

local SpeedConfig = {
    Enabled = false,
    Speed = 100,
    UseMetaHook = false,
    ForceMetaHook = false,
    InfJump = false,
    AntiAFK = false,
    DebugMode = false,
}

local function getHumanoid(char)
    local character = char or (Players.LocalPlayer and Players.LocalPlayer.Character)
    if not character then
        return nil
    end
    return character:FindFirstChildOfClass("Humanoid")
end

local function applyWalkSpeed(hum, value)
    if not hum then
        return
    end
    pcall(function()
        hum.AutoJumpEnabled = false
        hum.WalkSpeed = value
    end)
end

local function supportsMetaHook()
    return type(getrawmetatable) == "function"
        and type(setreadonly) == "function"
        and type(newcclosure) == "function"
        and type(checkcaller) == "function"
end

local function installMetaHook(logger)
    if env.SofwanMetaHookInstalled then
        return true
    end

    if not supportsMetaHook() then
        if logger then
            logger:Warn("movement_hub", "MetaHook functions unavailable in this environment.")
        end
        return false
    end

    local ok, err = pcall(function()
        local mt = getrawmetatable(game)
        setreadonly(mt, false)

        if not env._SofwanOriginalNewIndex then
            env._SofwanOriginalNewIndex = mt.__newindex
        end

        local originalFunc = env._SofwanOriginalNewIndex
        mt.__newindex = newcclosure(function(self, idx, val)
            if idx == "WalkSpeed" and not checkcaller() then
                if SpeedConfig.Enabled and (SpeedConfig.UseMetaHook or SpeedConfig.ForceMetaHook) then
                    return originalFunc(self, idx, SpeedConfig.Speed)
                end
            end
            return originalFunc(self, idx, val)
        end)

        setreadonly(mt, true)
        env.SofwanMetaHookInstalled = true
    end)

    if not ok and logger then
        logger:Warn("movement_hub", "Failed to install MetaHook: " .. tostring(err))
    end
    return ok
end

return {
    Name = "Movement Hub",
    Tab = "Movement",
    TabIcon = "footprints",
    Order = 10,
    Enabled = true,

    Init = function(ctx)
        if type(env.CleanupWalkspeedSystem) == "function" then
            pcall(env.CleanupWalkspeedSystem)
            env.WalkspeedSystemLoaded = false
        end

        ctx.State:Set("SpeedConfig", SpeedConfig)
        env.SofwanSpeedConfig = SpeedConfig

        ctx.Maid:GiveTask(function()
            SpeedConfig.Enabled = false
            SpeedConfig.UseMetaHook = false
            SpeedConfig.InfJump = false
            SpeedConfig.AntiAFK = false
        end)
    end,

    Elements = {
        {
            Type = "Toggle",
            Id = "walkspeed_enabled",
            Section = "WalkSpeed",
            Title = "WalkSpeed",
            Order = 10,
            Default = false,
            Callback = function(enabled, ctx)
                local player = Players.LocalPlayer
                if not player then
                    return
                end

                SpeedConfig.Enabled = enabled
                if not enabled then
                    SpeedConfig.UseMetaHook = false
                    local hum = getHumanoid()
                    if hum then
                        pcall(function()
                            hum.WalkSpeed = 16
                        end)
                    end
                    return
                end

                local smartCheckToken = 0

                local function bindCharacter(char)
                    if not char or not SpeedConfig.Enabled then
                        return
                    end
                    local hum = char:WaitForChild("Humanoid", 10)
                    if not hum or not SpeedConfig.Enabled then
                        return
                    end

                    ctx.Maid:SetTask("speedLock", hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
                        if not SpeedConfig.Enabled then
                            return
                        end
                        if SpeedConfig.UseMetaHook or SpeedConfig.ForceMetaHook then
                            return
                        end
                        if math.abs(hum.WalkSpeed - SpeedConfig.Speed) > 1 then
                            applyWalkSpeed(hum, SpeedConfig.Speed)
                        end
                    end))

                    smartCheckToken = smartCheckToken + 1
                    local currentToken = smartCheckToken
                    ctx.Maid:SetTask("smartCheck", task.spawn(function()
                        task.wait(1.0)
                        if not SpeedConfig.Enabled or currentToken ~= smartCheckToken then
                            return
                        end
                        if player.Character ~= char then
                            return
                        end

                        if SpeedConfig.ForceMetaHook then
                            installMetaHook(ctx.Logger)
                            SpeedConfig.UseMetaHook = true
                            applyWalkSpeed(hum, SpeedConfig.Speed)
                            return
                        end

                        applyWalkSpeed(hum, SpeedConfig.Speed)
                        task.wait(0.4)
                        if not SpeedConfig.Enabled or currentToken ~= smartCheckToken then
                            return
                        end

                        local diff = math.abs(hum.WalkSpeed - SpeedConfig.Speed)
                        if diff <= 1 then
                            SpeedConfig.UseMetaHook = false
                        else
                            if installMetaHook(ctx.Logger) then
                                SpeedConfig.UseMetaHook = true
                                applyWalkSpeed(hum, SpeedConfig.Speed)
                            end
                        end
                    end))
                end

                ctx.Maid:SetTask("charAdded", player.CharacterAdded:Connect(function(char)
                    task.wait(0.4)
                    bindCharacter(char)
                end))

                if player.Character then
                    bindCharacter(player.Character)
                end
            end,
        },
        {
            Type = "Slider",
            Id = "walkspeed_value",
            Section = "WalkSpeed",
            Title = "Speed",
            Order = 20,
            Min = 16,
            Max = 300,
            Default = 100,
            Step = 1,
            Suffix = "ws",
            Callback = function(value)
                SpeedConfig.Speed = value
                if SpeedConfig.Enabled then
                    local hum = getHumanoid()
                    if hum then
                        applyWalkSpeed(hum, value)
                    end
                end
            end,
        },
        {
            Type = "Toggle",
            Id = "walkspeed_force_compat",
            Section = "WalkSpeed",
            Title = "Compat Mode",
            Order = 30,
            Default = false,
            Requires = "metahook",
            Callback = function(enabled, ctx)
                SpeedConfig.ForceMetaHook = enabled
                if enabled then
                    local ok = installMetaHook(ctx.Logger)
                    if not ok then
                        ctx.Notify("WalkSpeed", "Unsupported here.", 2.5)
                    else
                        SpeedConfig.UseMetaHook = true
                    end
                elseif not SpeedConfig.Enabled then
                    SpeedConfig.UseMetaHook = false
                end
            end,
        },
        {
            Type = "Toggle",
            Id = "infinite_jump",
            Section = "Utilities",
            Title = "Infinite Jump",
            Order = 40,
            Default = false,
            Callback = function(enabled, ctx)
                SpeedConfig.InfJump = enabled
                if not enabled then
                    return
                end

                ctx.Maid:GiveTask(UserInputService.JumpRequest:Connect(function()
                    if not SpeedConfig.InfJump then
                        return
                    end
                    local hum = getHumanoid()
                    if hum then
                        hum:ChangeState(Enum.HumanoidStateType.Jumping)
                    end
                end))
            end,
        },
        {
            Type = "Toggle",
            Id = "anti_afk",
            Section = "Utilities",
            Title = "Anti-AFK",
            Order = 50,
            Default = true,
            Callback = function(enabled, ctx)
                SpeedConfig.AntiAFK = enabled
                if not enabled then
                    return
                end

                local player = Players.LocalPlayer
                if not player then
                    return
                end

                local lastAction = 0
                ctx.Maid:GiveTask(player.Idled:Connect(function()
                    if not SpeedConfig.AntiAFK then
                        return
                    end
                    if tick() - lastAction < 3 then
                        return
                    end
                    lastAction = tick()

                    pcall(function()
                        VirtualUser:CaptureController()
                        VirtualUser:ClickButton2(Vector2.new())
                    end)
                end))
            end,
        },
    },
}
]=]
    BUNDLE_MODULES["features/universal/noclip.lua"] = [=[
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

return {
    Name = "Noclip System",
    Tab = "Movement",
    TabIcon = "footprints",
    Order = 20,
    Enabled = true,

    Elements = {
        {
            Type = "Toggle",
            Id = "noclip_enabled",
            Section = "Collision",
            Title = "Noclip",
            Order = 10,
            Default = false,
            Callback = function(enabled, ctx)
                local player = Players.LocalPlayer
                if not player then
                    return
                end

                local parts = {}
                local changed = {}

                local function unbind()
                    ctx.Maid:CleanTask("noclipStepped")
                    ctx.Maid:CleanTask("noclipAdded")
                    ctx.Maid:CleanTask("noclipRemoving")

                    for part in pairs(changed) do
                        if typeof(part) == "Instance" and part.Parent then
                            pcall(function()
                                part.CanCollide = true
                            end)
                        end
                    end
                    parts = {}
                    changed = {}
                end

                if not enabled then
                    unbind()
                    return
                end

                local function bind(char)
                    unbind()
                    if not char then
                        return
                    end

                    local function addPart(obj)
                        if obj:IsA("BasePart") then
                            parts[obj] = true
                        end
                    end

                    for _, obj in ipairs(char:GetDescendants()) do
                        addPart(obj)
                    end

                    ctx.Maid:SetTask("noclipAdded", char.DescendantAdded:Connect(addPart))
                    ctx.Maid:SetTask("noclipRemoving", char.DescendantRemoving:Connect(function(obj)
                        if changed[obj] then
                            pcall(function()
                                obj.CanCollide = true
                            end)
                        end
                        parts[obj] = nil
                        changed[obj] = nil
                    end))

                    ctx.Maid:SetTask("noclipStepped", RunService.Stepped:Connect(function()
                        for part in pairs(parts) do
                            if part.Parent == nil then
                                parts[part] = nil
                                changed[part] = nil
                            elseif part.CanCollide then
                                changed[part] = true
                                part.CanCollide = false
                            end
                        end
                    end))
                end

                ctx.Maid:GiveTask(unbind)
                ctx.Maid:SetTask("noclipCharAdded", player.CharacterAdded:Connect(function(char)
                    task.wait(0.2)
                    bind(char)
                end))

                if player.Character then
                    bind(player.Character)
                end
            end,
        },
    },
}
]=]
    BUNDLE_MODULES["features/external/ak_admin.txt"] = [=[
local function _d(t) local c={} for i=1,#t do c[i]=string.char(t[i]) end return table.concat(c) end
local function _fetch(u) local ok,r=pcall(function() return game:HttpGet(u,true) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end ok,r=pcall(function() return game:HttpGet(u) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end ok,r=pcall(function() return game:HttpGetAsync(u) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end error('fetch failed') end
local _fn, _err = loadstring(_fetch(_d({ 104, 116, 116, 112, 115, 58, 47, 47, 97, 107, 97, 100, 109, 105, 110, 46, 110, 101, 116 })))
if not _fn then error(_err) end
return _fn()
]=]
    BUNDLE_MODULES["features/external/infinite_yield.txt"] = [=[
local function _d(t) local c={} for i=1,#t do c[i]=string.char(t[i]) end return table.concat(c) end
local function _fetch(u) local ok,r=pcall(function() return game:HttpGet(u,true) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end ok,r=pcall(function() return game:HttpGet(u) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end ok,r=pcall(function() return game:HttpGetAsync(u) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end error('fetch failed') end
local _fn, _err = loadstring(_fetch(_d({ 104, 116, 116, 112, 115, 58, 47, 47, 114, 97, 119, 46, 103, 105, 116, 104, 117, 98, 117, 115, 101, 114, 99, 111, 110, 116, 101, 110, 116, 46, 99, 111, 109, 47, 69, 100, 103, 101, 73, 89, 47, 105, 110, 102, 105, 110, 105, 116, 101, 121, 105, 101, 108, 100, 47, 99, 102, 97, 49, 97, 56, 57, 51, 57, 50, 48, 102, 55, 100, 53, 53, 98, 57, 50, 48, 97, 50, 49, 99, 51, 51, 97, 56, 55, 97, 56, 50, 51, 100, 101, 57, 57, 54, 102, 55, 47, 115, 111, 117, 114, 99, 101 })))
if not _fn then error(_err) end
return _fn()
]=]
    BUNDLE_MODULES["features/external/quick_list.list"] = [=[
return { __sofwan_quick_list = true, items = {} }
]=]
    BUNDLE_MODULES["features/external/speed_hub_x.txt"] = [=[
local function _d(t) local c={} for i=1,#t do c[i]=string.char(t[i]) end return table.concat(c) end
local function _fetch(u) local ok,r=pcall(function() return game:HttpGet(u,true) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end ok,r=pcall(function() return game:HttpGet(u) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end ok,r=pcall(function() return game:HttpGetAsync(u) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end error('fetch failed') end
local _fn, _err = loadstring(_fetch(_d({ 104, 116, 116, 112, 115, 58, 47, 47, 114, 97, 119, 46, 103, 105, 116, 104, 117, 98, 117, 115, 101, 114, 99, 111, 110, 116, 101, 110, 116, 46, 99, 111, 109, 47, 65, 104, 109, 97, 100, 86, 57, 57, 47, 83, 112, 101, 101, 100, 45, 72, 117, 98, 45, 88, 47, 102, 53, 101, 97, 54, 99, 99, 97, 49, 52, 99, 98, 101, 57, 55, 48, 57, 101, 102, 55, 50, 55, 49, 56, 54, 52, 100, 49, 98, 55, 50, 97, 55, 50, 102, 57, 55, 102, 97, 49, 47, 83, 112, 101, 101, 100, 37, 50, 48, 72, 117, 98, 37, 50, 48, 88, 46, 108, 117, 97 })))
if not _fn then error(_err) end
return _fn()
]=]
    BUNDLE_MODULES["features/external/talentless.txt"] = [=[
local function _d(t) local c={} for i=1,#t do c[i]=string.char(t[i]) end return table.concat(c) end
local function _fetch(u) local ok,r=pcall(function() return game:HttpGet(u,true) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end ok,r=pcall(function() return game:HttpGet(u) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end ok,r=pcall(function() return game:HttpGetAsync(u) end) if ok and type(r)=='string' and #r>0 and r~='404: Not Found' then return r end error('fetch failed') end
local _fn, _err = loadstring(_fetch(_d({ 104, 116, 116, 112, 115, 58, 47, 47, 104, 101, 108, 108, 111, 104, 101, 108, 108, 111, 104, 101, 108, 108, 48, 46, 99, 111, 109, 47, 116, 97, 108, 101, 110, 116, 108, 101, 115, 115, 45, 114, 97, 119, 47, 84, 65, 76, 69, 78, 84, 76, 69, 83, 83, 46, 108, 117, 97 })))
if not _fn then error(_err) end
return _fn()
]=]
    local env = (type(getgenv) == 'function' and getgenv()) or _G
    local CORE_PATHS = { "core/maid.lua", "core/logger.lua", "core/state.lua", "core/config.lua", "core/security.lua", "core/cache.lua", "core/analyzer.lua", "core/intelligence/parser/lexer.lua", "core/intelligence/parser/ast_parser.lua", "core/intelligence/roblox/api_data.lua", "core/intelligence/roblox/knowledge.lua", "core/intelligence/analysis/scope.lua", "core/intelligence/analysis/dataflow.lua", "core/intelligence/analysis/controlflow.lua", "core/intelligence/analysis/callgraph.lua", "core/intelligence/analysis/sideeffects.lua", "core/intelligence/analysis/behavior.lua", "core/intelligence/analysis/confidence.lua", "core/intelligence/analysis/mapper.lua", "core/intelligence/init.lua", "core/intelligence/analysis/multimodule.lua", "core/smart_analyzer.lua", "core/discovery.lua", "core/dependency.lua", "core/updater.lua", "core/ui_adapter.lua", "core/ui_generator/binding_engine.lua", "core/ui_generator/callback_factory.lua", "core/ui_generator/layout_engine.lua", "core/ui_generator/control_factory.lua", "core/ui_generator/preview.lua", "core/ui_generator/exporter.lua", "core/ui_generator/editor.lua", "core/auto_ui.lua", "core/loader.lua" }
    local UPDATE_URL_BYTES = { 104, 116, 116, 112, 115, 58, 47, 47, 114, 97, 119, 46, 103, 105, 116, 104, 117, 98, 117, 115, 101, 114, 99, 111, 110, 116, 101, 110, 116, 46, 99, 111, 109, 47, 115, 111, 102, 119, 97, 110, 97, 108, 102, 97, 114, 105, 122, 47, 83, 111, 102, 119, 97, 110, 46, 71, 71, 47, 109, 97, 105, 110, 47, 100, 105, 115, 116, 47, 83, 111, 102, 119, 97, 110, 46, 103, 103, 46, 108, 117, 97 }
    local function decodeBytes(bytes)
        local chars = table.create(#bytes)
        for i, code in ipairs(bytes) do chars[i] = string.char(code) end
        return table.concat(chars)
    end
    local function getReqFn()
        if type(request) == 'function' then return request end
        if type(http_request) == 'function' then return http_request end
        if type(env.request) == 'function' then return env.request end
        if type(env.http_request) == 'function' then return env.http_request end
        if type(syn) == 'table' and type(syn.request) == 'function' then return syn.request end
        if type(fluxus) == 'table' and type(fluxus.request) == 'function' then return fluxus.request end
        if type(http) == 'table' and type(http.request) == 'function' then return http.request end
        return nil
    end
    local function httpGetOnce(url)
        local ok1, res1 = pcall(function() return game:HttpGet(url, true) end)
        if ok1 and type(res1) == 'string' and #res1 > 0 and res1 ~= '404: Not Found' then return true, res1 end
        local ok2, res2 = pcall(function() return game:HttpGet(url) end)
        if ok2 and type(res2) == 'string' and #res2 > 0 and res2 ~= '404: Not Found' then return true, res2 end
        local ok3, res3 = pcall(function() return game:HttpGetAsync(url) end)
        if ok3 and type(res3) == 'string' and #res3 > 0 and res3 ~= '404: Not Found' then return true, res3 end
        local reqFn = getReqFn()
        if reqFn then
            local ok4, resp = pcall(reqFn, { Url = url, Method = 'GET' })
            if ok4 and type(resp) == 'table' then
                local st = tonumber(resp.StatusCode or resp.Status) or 0
                local body = resp.Body or resp.body
                if (st == 0 or (st >= 200 and st < 300)) and type(body) == 'string' and #body > 0 then
                    return true, body
                end
            end
        end
        return false, 'network error'
    end
    local function httpGetWithRetry(url, maxRetries)
        local tries = maxRetries or 3
        local lastErr = 'network error'
        for attempt = 1, tries do
            local ok, res = httpGetOnce(url)
            if ok then return res end
            lastErr = tostring(res)
            if attempt < tries then task.wait(0.35 * attempt) end
        end
        error('fetch failed: ' .. lastErr)
    end
    local function notifyFatal(msg)
        local text = tostring(msg or 'Startup failed'):sub(1, 180)
        warn('[Sofwan.gg] ' .. text)
        pcall(function()
            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = 'Sofwan.gg Error',
                Text = text,
                Duration = 6,
            })
        end)
    end
    local function waitGameLoaded()
        if not game:IsLoaded() then
            pcall(function() game.Loaded:Wait() end)
        end
    end
    local function compileCoreCache(cache)
        local compiled = {}
        for _, path in ipairs(CORE_PATHS) do
            local src = cache[path]
            if type(src) ~= 'string' then
                return nil, 'Missing core module'
            end
            local fn, compileErr = loadstring(src, '@' .. tostring(path))
            if not fn then
                return nil, 'Core compile error: ' .. tostring(compileErr)
            end
            compiled[path] = fn
        end
        return compiled, nil
    end
    local runEntry
    runEntry = function(precompiledCore)
        waitGameLoaded()
        local function fetchRaw(path)
            local cleanPath = tostring(path):gsub('^/+', '')
            local src = BUNDLE_MODULES[cleanPath]
            if type(src) ~= 'string' then
                error('Missing embedded module')
            end
            return src
        end
        local function fetchIndex()
            return BUNDLE_INDEX
        end
        local compiled = precompiledCore
        if not compiled then
            local err
            compiled, err = compileCoreCache(BUNDLE_MODULES)
            if not compiled then
                notifyFatal(err)
                return false
            end
        end
        if env.__MODULAR_UI_INSTANCE and type(env.__MODULAR_UI_INSTANCE.Cleanup) == 'function' then
            pcall(env.__MODULAR_UI_INSTANCE.Cleanup)
            task.wait(0.15)
        elseif _G.__MODULAR_UI_INSTANCE and type(_G.__MODULAR_UI_INSTANCE.Cleanup) == 'function' then
            pcall(_G.__MODULAR_UI_INSTANCE.Cleanup)
            task.wait(0.15)
        end
        local function execCore(path)
            if not compiled[path] then return nil end
            local ok, mod = xpcall(compiled[path], debug.traceback)
            if not ok then
                error('Core execution error: ' .. tostring(mod))
            end
            return mod
        end
        local okBoot, bootErr = xpcall(function()
            local Maid = execCore('core/maid.lua')
            local Logger = execCore('core/logger.lua')
            local State = execCore('core/state.lua')
            local Config = execCore('core/config.lua')
            local Security = execCore('core/security.lua')
            local Cache = execCore('core/cache.lua')
            local Analyzer = execCore('core/analyzer.lua')
            local Lexer = execCore('core/intelligence/parser/lexer.lua')
            local AstParser = execCore('core/intelligence/parser/ast_parser.lua')
            local RobloxApiData = execCore('core/intelligence/roblox/api_data.lua')
            local RobloxKnowledge = execCore('core/intelligence/roblox/knowledge.lua')
            local ScopeAnalyzer = execCore('core/intelligence/analysis/scope.lua')
            local DataFlow = execCore('core/intelligence/analysis/dataflow.lua')
            local ControlFlow = execCore('core/intelligence/analysis/controlflow.lua')
            local CallGraph = execCore('core/intelligence/analysis/callgraph.lua')
            local SideEffects = execCore('core/intelligence/analysis/sideeffects.lua')
            local BehaviorDetector = execCore('core/intelligence/analysis/behavior.lua')
            local ConfidenceEngine = execCore('core/intelligence/analysis/confidence.lua')
            local ControlMapper = execCore('core/intelligence/analysis/mapper.lua')
            local IntelligenceEngine = execCore('core/intelligence/init.lua')
            local MultiModuleAnalyzer = execCore('core/intelligence/analysis/multimodule.lua')
            local SmartAnalyzer = execCore('core/smart_analyzer.lua')
            local Discovery = execCore('core/discovery.lua')
            local Dependency = execCore('core/dependency.lua')
            local Updater = execCore('core/updater.lua')
            local UIAdapter = execCore('core/ui_adapter.lua')
            local BindingEngine = execCore('core/ui_generator/binding_engine.lua')
            local CallbackFactory = execCore('core/ui_generator/callback_factory.lua')
            local LayoutEngine = execCore('core/ui_generator/layout_engine.lua')
            local ControlFactory = execCore('core/ui_generator/control_factory.lua')
            local PreviewEngine = execCore('core/ui_generator/preview.lua')
            local PluginExporter = execCore('core/ui_generator/exporter.lua')
            local SmartUIStudio = execCore('core/ui_generator/editor.lua')
            local AutoUI = execCore('core/auto_ui.lua')
            local Loader = execCore('core/loader.lua')
            local rootMaid = Maid.new()
            local logger = Logger.new()
            local state = State.new()
            local config = Config.new(logger)
            local security = Security and Security.new({ Logger = logger }) or nil
            local cache = Cache and Cache.new({ Logger = logger, Security = security }) or nil
            local analyzer = Analyzer and Analyzer.new({ Logger = logger }) or nil
            local robloxKB = RobloxKnowledge and RobloxKnowledge.new({ ApiData = RobloxApiData }) or nil
            local intelligence = IntelligenceEngine and IntelligenceEngine.new({ Lexer = Lexer, AstParser = AstParser, ScopeAnalyzer = ScopeAnalyzer, DataFlow = DataFlow, ControlFlow = ControlFlow, CallGraph = CallGraph, SideEffects = SideEffects, BehaviorDetector = BehaviorDetector, ConfidenceEngine = ConfidenceEngine, ControlMapper = ControlMapper, RobloxKB = robloxKB, Security = security }) or nil
            local multiModule = (MultiModuleAnalyzer and intelligence) and MultiModuleAnalyzer.new({ IntelligenceEngine = intelligence }) or nil
            local smartAnalyzer = SmartAnalyzer and SmartAnalyzer.new({ Logger = logger, IntelligenceEngine = intelligence }) or nil
            local discovery = Discovery and Discovery.new({ Logger = logger, Cache = cache, Analyzer = analyzer }) or nil
            local dependency = Dependency and Dependency.new({ Logger = logger }) or nil
            local updater = Updater and Updater.new({ Logger = logger, Config = config, Security = security, Cache = cache, CurrentIndex = BUNDLE_INDEX }) or nil
            local ui = UIAdapter.new({ Logger = logger, Config = config, HttpGet = httpGetWithRetry })
            local bindingEngine = BindingEngine and BindingEngine.new({ Security = security, RobloxKB = robloxKB }) or nil
            local callbackFactory = CallbackFactory and CallbackFactory.new({ Logger = logger, UI = ui }) or nil
            local layoutEngine = LayoutEngine and LayoutEngine.new() or nil
            local controlFactory = ControlFactory and ControlFactory.new({ UI = ui, BindingEngine = bindingEngine, CallbackFactory = callbackFactory, LayoutEngine = layoutEngine, Logger = logger }) or nil
            local previewEngine = PreviewEngine and PreviewEngine.new({ LayoutEngine = layoutEngine, BindingEngine = bindingEngine }) or nil
            local pluginExporter = PluginExporter and PluginExporter.new({ LayoutEngine = layoutEngine }) or nil
            local uiStudio = (SmartUIStudio and intelligence) and SmartUIStudio.new({ IntelligenceEngine = intelligence, BindingEngine = bindingEngine, LayoutEngine = layoutEngine, Preview = previewEngine, Exporter = pluginExporter, UI = ui, Logger = logger }) or nil
            local autoUI = AutoUI and AutoUI.new({ Logger = logger, Config = config, Security = security, UI = ui, SmartAnalyzer = smartAnalyzer }) or nil
            local instance = {}
            local isReloading = false
            local activeLoader = nil
            local function cleanupInstance()
                if activeLoader and type(activeLoader.Abort) == 'function' then pcall(function() activeLoader:Abort() end) end
                pcall(function() config:Save() end)
                pcall(function() rootMaid:Destroy() end)
                pcall(function() ui:Destroy() end)
                if env.__MODULAR_UI_INSTANCE == instance then env.__MODULAR_UI_INSTANCE = nil end
                if _G.__MODULAR_UI_INSTANCE == instance then _G.__MODULAR_UI_INSTANCE = nil end
            end
            instance.Cleanup = cleanupInstance
            instance.Maid = rootMaid
            instance.Logger = logger
            instance.State = state
            instance.Config = config
            instance.Security = security
            instance.Cache = cache
            instance.Analyzer = analyzer
            instance.RobloxKB = robloxKB
            instance.Intelligence = intelligence
            instance.MultiModule = multiModule
            instance.SmartAnalyzer = smartAnalyzer
            instance.Discovery = discovery
            instance.Dependency = dependency
            instance.Updater = updater
            instance.UI = ui
            instance.ControlFactory = controlFactory
            instance.UIStudio = uiStudio
            instance.AutoUI = autoUI
            env.__MODULAR_UI_INSTANCE = instance
            _G.__MODULAR_UI_INSTANCE = instance
            ui:CreateWindow({ Title = 'Sofwan.gg', Folder = 'SofwanGG', Transparent = true, Acrylic = true, HideSearchBar = false, Size = UDim2.fromOffset(600, 440) })
            local loader = Loader.new({
                FetchRaw = fetchRaw,
                FetchIndex = fetchIndex,
                HttpGet = httpGetWithRetry,
                SourceMode = 'Bundle',
                Maid = rootMaid,
                Logger = logger,
                State = state,
                Config = config,
                Security = security,
                Cache = cache,
                Analyzer = analyzer,
                SmartAnalyzer = smartAnalyzer,
                Discovery = discovery,
                Dependency = dependency,
                Updater = updater,
                UI = ui,
                AutoUI = autoUI,
                Intelligence = intelligence,
                MultiModule = multiModule,
                ControlFactory = controlFactory,
                UIStudio = uiStudio,
                UnloadCallback = cleanupInstance,
                ReloadCallback = function()
                    if isReloading then return end
                    isReloading = true
                    local updateUrl = decodeBytes(UPDATE_URL_BYTES) .. '?v=' .. tostring(os.time()) .. '-' .. tostring(math.random(1000, 9999))
                    local okNet, remoteBundle = httpGetOnce(updateUrl)
                    if okNet and type(remoteBundle) == 'string' and #remoteBundle > 500 then
                        local remoteFn = loadstring(remoteBundle, '@Sofwan.gg')
                        if remoteFn then
                            cleanupInstance()
                            task.wait(0.1)
                            local okRun, runErr = xpcall(remoteFn, debug.traceback)
                            if not okRun then notifyFatal(runErr) end
                            return
                        end
                    end
                    local nextCore, err = compileCoreCache(BUNDLE_MODULES)
                    if not nextCore then
                        isReloading = false
                        ui:Notify('Reload Failed', tostring(err), 4)
                        logger:Error('reload', tostring(err))
                        return
                    end
                    cleanupInstance()
                    task.wait(0.1)
                    runEntry(nextCore)
                end,
            })
            activeLoader = loader
            instance.Loader = loader
            local okLoaded = loader:LoadAll()
            if not okLoaded or (type(ui.IsReady) == 'function' and not ui:IsReady()) then return true end
            local stats = state:GetStats()
            local totalLoaded = stats.universal + stats.games + stats.external
            local summary = string.format('Ready (Bundle) | %d loaded', totalLoaded)
            if stats.failed > 0 then summary = summary .. string.format(' | %d failed', stats.failed) end
            if stats.quarantined > 0 then summary = summary .. string.format(' | %d quarantined', stats.quarantined) end
            ui:Notify('Sofwan.gg', summary, 3)
        end, debug.traceback)
        if not okBoot then
            notifyFatal(bootErr)
            return false
        end
        return true
    end
    runEntry()
end
