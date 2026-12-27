--[[
    features/universal/noclip.lua
    Upgraded Stepped Noclip system:
    - Caches character BaseParts via DescendantAdded / DescendantRemoving
    - Restores CanCollide = true on unequipped tools and when disabled / unloaded
    - Runs on RunService.Stepped before physics simulation
]]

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
            Section = "Physics & Collision",
            Title = "Noclip (Stepped)",
            Desc = "Walk through solid objects while preserving tool collisions on unequip",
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
