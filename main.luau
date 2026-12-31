repeat task.wait() until game:IsLoaded()

local services = setmetatable({}, {__index = function(self, service) return cloneref(game:GetService(service)) end})
local on_tp = queue_on_teleport or syn.queue_on_teleport or queueonteleport or nil
local cloneref = cloneref or clonereference or syn.clonereference or function(instance) return instance end
local tp_module = loadstring(game:HttpGet("https://raw.githubusercontent.com/water5202/slapple-farm/refs/heads/main/tp_module.luau"))()
local player = services.Players.LocalPlayer

if game.GameId ~= 2380077519 then
    services.StarterGui:SetCore("SendNotification", {
        Title = "slapple-farm",
        Text = "incorrect game",
        Duration = 10,
    })
    return 
end

if on_tp then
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
        loadstring(game:HttpGet("https://raw.githubusercontent.com/water5202/slapple-farm/refs/heads/main/main.luau"))()
    ]])
    task.wait(10)
    tp_module:Teleport(game.PlaceId)
else
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("isInArena") then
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
    task.wait(10)
    tp_module:Teleport(game.PlaceId)
end
