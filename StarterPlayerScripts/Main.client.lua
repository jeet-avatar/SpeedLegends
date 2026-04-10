-- Studio location: StarterPlayerScripts > Main (LocalScript — NOT ModuleScript)
local Players       = game:GetService("Players")
local CarController = require(script.Parent.Modules.CarController)

local player    = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

local function wireHumanoid(char)
    local humanoid = char:WaitForChild("Humanoid")
    humanoid.Seated:Connect(function(isSeated, seat)
        if isSeated and seat and seat:IsA("VehicleSeat") then
            CarController.enterCar(seat)
        else
            CarController.exitCar()
        end
    end)
end

wireHumanoid(character)
player.CharacterAdded:Connect(wireHumanoid)
