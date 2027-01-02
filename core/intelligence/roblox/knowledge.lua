local RobloxKnowledge = {}
RobloxKnowledge.__index = RobloxKnowledge

-- Authoritative, Versioned Roblox Semantic Knowledge Engine:
-- Queries class inheritance, property types/read-write/deprecation, methods,
-- events, and semantic object paths offline from compiled API metadata.

local CATEGORY_NAMES = {
    P = "Primitive",
    C = "Class",
    D = "DataType",
    E = "Enum",
}

-- Minimal embedded offline fallback if api_data is not supplied (never crashes offline)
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
    -- 1. Authoritative property type returning a Roblox Class (e.g. Player.Character -> Model, Workspace.CurrentCamera -> Camera)
    local prop = self:GetProperty(parentClass, childName)
    if prop and prop.valueClass then
        return prop.valueClass
    end
    -- 2. Explicit semantic path table along inheritance chain
    local semPaths = self._data.semanticPaths or {}
    local chain = self:GetInheritanceChain(parentClass)
    for _, c in ipairs(chain) do
        local map = semPaths[c]
        if map and map[childName] then
            return map[childName]
        end
    end
    -- 3. Direct child named after a known class (e.g. Character.Humanoid -> Humanoid)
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
