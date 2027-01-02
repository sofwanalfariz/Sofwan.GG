local BindingEngine = {}
BindingEngine.__index = BindingEngine

-- Verified Binding & Conflict Detection Engine (Phase 6):
-- Validates every control mapping, detects duplicate/conflicting bindings across
-- variables, functions, and Roblox properties, and constructs an approval-gated
-- runtime bridge that NEVER executes untrusted source before explicit consent.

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

    -- Enforce confidence policy: blocked (no_auto_binding) mappings cannot bind unless manually overridden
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
            -- 1. Duplicate ID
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
                -- 2. Conflicting writable Roblox property target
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

                -- 3. Conflicting variable / table field target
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

                -- 4. Conflicting function target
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
