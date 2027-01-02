local CallbackFactory = {}
CallbackFactory.__index = CallbackFactory

-- Safe Callback Generator (Phase 6):
-- Generates xpcall-isolated, child-Maid-aware, approval-gated callbacks that
-- connect generated UI controls to verified script bindings without violating
-- script semantics or executing unapproved code silently.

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
        -- Fallback to direct Roblox property write if target was statically verified writable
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
        -- UIAdapter passes (ctx) for Button, and (value, ctx) for value controls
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

        -- Security gate: never silently execute untrusted source on first interaction!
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
