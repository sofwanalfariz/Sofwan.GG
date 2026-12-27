--[[
    core/maid.lua
    Lightweight resource & lifecycle manager for Sofwan.gg.
    Tracks RBXScriptConnections, Instances, functions, threads, and child Maids.
]]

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
