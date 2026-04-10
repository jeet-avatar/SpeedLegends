-- Studio location: ServerScriptService > Modules > DataManager (ModuleScript)
local DataStoreService = game:GetService("DataStoreService")
local PlayerStore = DataStoreService:GetDataStore("PlayerData_v1")

local DataManager = {}

local function defaultData()
    return {
        points         = 500,
        ownedCars      = {"car_starter"}, -- everyone starts with the free car
        customizations = {},
        gamePasses     = {},
    }
end

-- Load player data from the cloud. Returns default data if nothing saved yet.
function DataManager.load(player)
    local ok, result = pcall(function()
        return PlayerStore:GetAsync("p_" .. player.UserId)
    end)
    if ok and result then
        return result
    end
    return defaultData()
end

-- Save player data to the cloud.
function DataManager.save(player, data)
    pcall(function()
        PlayerStore:SetAsync("p_" .. player.UserId, data)
    end)
end

return DataManager
