repeat task.wait() until game:IsLoaded()

local on_tp = queue_on_teleport or syn.queue_on_teleport or queueonteleport or nil
local cloneref = cloneref or clonereference or syn.clonereference or function(instance) return instance end
local services = setmetatable({}, {__index = function(self, service) return cloneref(game:GetService(service)) end})
local player = services.Players.LocalPlayer

if on_tp then
    function auto_load()
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("isInArena") then -- yeah case specific WOW
            firetouchinterest(workspace:WaitForChild("Lobby", 10):WaitForChild("Teleport2", 10), player.Character.HumanoidRootPart, 0)
            firetouchinterest(workspace:WaitForChild("Lobby", 10):WaitForChild("Teleport2", 10), player.Character.HumanoidRootPart, 1)
            repeat task.wait() until player.Character.isInArena.Value
            for i,v in workspace:WaitForChild("Arena", 10):WaitForChild("island5", 10):WaitForChild("Slapples", 10):GetChildren() do
                if v:FindFirstChild("Glove") then
                    firetouchinterest(v.Glove, player.Character.HumanoidRootPart, 0)
                    firetouchinterest(v.Glove, player.Character.HumanoidRootPart, 1)
                end
            end
        end
        on_tp([[

        ]])
    end
else
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("isInArena") then -- yeah case specific WOW
        firetouchinterest(workspace:WaitForChild("Lobby", 10):WaitForChild("Teleport2", 10), player.Character.HumanoidRootPart, 0)
        firetouchinterest(workspace:WaitForChild("Lobby", 10):WaitForChild("Teleport2", 10), player.Character.HumanoidRootPart, 1)
        repeat task.wait() until player.Character.isInArena.Value
        for i,v in workspace:WaitForChild("Arena", 10):WaitForChild("island5", 10):WaitForChild("Slapples", 10):GetChildren() do
            if v:FindFirstChild("Glove") then
                firetouchinterest(v.Glove, player.Character.HumanoidRootPart, 0)
                firetouchinterest(v.Glove, player.Character.HumanoidRootPart, 1)
            end
        end
    end
end