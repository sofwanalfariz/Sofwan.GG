--[[
    features/universal/movement_hub.lua
    Hybrid WalkSpeed System (v3.2) refactored into modular Sofwan.gg controls:
    - WalkSpeed Lock (CORE v3.1 + SmartCheck)
    - Optional MetaHook (__newindex fallback with executor guard)
    - Infinite Jump (JumpRequest)
    - Anti-AFK (Player.Idled + VirtualUser)
]]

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
            Section = "WalkSpeed (Hybrid v3.2)",
            Title = "Enable WalkSpeed Lock",
            Desc = "Locks Humanoid WalkSpeed with automatic SmartCheck & MetaHook fallback",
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
            Section = "WalkSpeed (Hybrid v3.2)",
            Title = "WalkSpeed",
            Desc = "Target character walk speed",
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
            Section = "WalkSpeed (Hybrid v3.2)",
            Title = "Force MetaHook Mode",
            Desc = "Force __newindex WalkSpeed hook if supported by your executor",
            Order = 30,
            Default = false,
            Callback = function(enabled, ctx)
                SpeedConfig.ForceMetaHook = enabled
                if enabled then
                    local ok = installMetaHook(ctx.Logger)
                    if not ok then
                        ctx.Notify("WalkSpeed", "MetaHook is unsupported in this environment.", 3)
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
            Section = "Movement Utilities",
            Title = "Infinite Jump",
            Desc = "Allows jumping repeatedly mid-air via JumpRequest",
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
            Section = "Movement Utilities",
            Title = "Anti-AFK",
            Desc = "Prevents idle kick using VirtualUser on LocalPlayer.Idled",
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
