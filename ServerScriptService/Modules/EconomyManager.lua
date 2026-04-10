-- Studio location: ServerScriptService > Modules > EconomyManager (ModuleScript)
local EconomyManager = {}
local _data = {} -- { [player] = dataTable }

-- Call this right after loading data for a player.
function EconomyManager.init(player, data)
    _data[player] = data
    local stats = player:FindFirstChild("leaderstats")
    if stats then
        stats.Points.Value = data.points
    end
end

-- Returns the live data table for this player (same table DataManager will save).
function EconomyManager.getData(player)
    return _data[player]
end

-- Add (or subtract) points. Pass a negative number to deduct.
function EconomyManager.addPoints(player, amount)
    local data = _data[player]
    if not data then return end
    data.points = math.max(0, data.points + amount)
    local stats = player:FindFirstChild("leaderstats")
    if stats then
        stats.Points.Value = data.points
    end
end

-- Call on PlayerRemoving.
function EconomyManager.cleanup(player)
    _data[player] = nil
end

return EconomyManager
