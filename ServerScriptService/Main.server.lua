-- Studio location: ServerScriptService > Main (Script — NOT ModuleScript)
local Players        = game:GetService("Players")
local RunService     = game:GetService("RunService")
local Constants      = require(game.ReplicatedStorage.SharedModules.Constants)
local DataManager    = require(script.Parent.Modules.DataManager)
local EconomyManager = require(script.Parent.Modules.EconomyManager)
local CarManager     = require(script.Parent.Modules.CarManager)

-- Give every player a leaderboard entry and load their saved data.
Players.PlayerAdded:Connect(function(player)
    -- Create leaderstats folder (Roblox reads this for the scoreboard tab)
    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"
    leaderstats.Parent = player

    local pointsValue = Instance.new("IntValue")
    pointsValue.Name = "Points"
    pointsValue.Value = 0
    pointsValue.Parent = leaderstats

    -- Load from DataStore and initialise economy
    local data = DataManager.load(player)
    EconomyManager.init(player, data)
end)

-- Save data and clean up when a player leaves.
Players.PlayerRemoving:Connect(function(player)
    local data = EconomyManager.getData(player)
    if data then
        DataManager.save(player, data)
    end
    EconomyManager.cleanup(player)
    CarManager.cleanup(player)
end)

-- Award 1 point per second to every player currently sitting in a car.
local ticker = 0
RunService.Heartbeat:Connect(function(dt)
    ticker = ticker + dt
    if ticker < 1 then return end
    ticker = 0

    for _, player in ipairs(Players:GetPlayers()) do
        local char = player.Character
        if char then
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if humanoid and humanoid.SeatPart and
               humanoid.SeatPart:IsA("VehicleSeat") then
                EconomyManager.addPoints(player, Constants.POINTS_PER_SECOND)
            end
        end
    end
end)
