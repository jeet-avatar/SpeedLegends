-- Studio location: ServerScriptService > Modules > CarManager (ModuleScript)
local ServerStorage = game:GetService("ServerStorage")
local Constants     = require(game.ReplicatedStorage.SharedModules.Constants)

local CarManager = {}
local _activeCars = {} -- { [player] = carModel }

-- Spawn the named car model at the CarLot SpawnPoint.
-- modelName must match a Model inside ServerStorage > Cars.
function CarManager.spawnCar(player, modelName)
    CarManager.despawnCar(player) -- remove previous car first

    local template = ServerStorage.Cars:FindFirstChild(modelName)
    if not template then
        warn("[CarManager] Model not found in ServerStorage/Cars: " .. modelName)
        return
    end

    local car = template:Clone()
    local spawnPoint = workspace.CarLot.SpawnPoint
    car:SetPrimaryPartCFrame(
        spawnPoint.CFrame * CFrame.new(0, Constants.CAR_SPAWN_OFFSET_Y, 0)
    )
    car.Parent = workspace.CarLot
    _activeCars[player] = car
    return car
end

-- Remove this player's current car from the world.
function CarManager.despawnCar(player)
    if _activeCars[player] then
        _activeCars[player]:Destroy()
        _activeCars[player] = nil
    end
end

-- Call on PlayerRemoving.
function CarManager.cleanup(player)
    CarManager.despawnCar(player)
end

return CarManager
