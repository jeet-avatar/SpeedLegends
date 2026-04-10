-- Studio location: StarterPlayerScripts > Modules > CarController (ModuleScript)
local UserInputService = game:GetService("UserInputService")
local RunService       = game:GetService("RunService")

local CarController = {}
local _seat = nil -- the VehicleSeat we are currently in

-- Called by Main.client when the humanoid sits down.
function CarController.enterCar(seat)
    _seat = seat
end

-- Called by Main.client when the humanoid stands up.
function CarController.exitCar()
    if _seat then
        _seat.Throttle = 0
        _seat.Steer    = 0
    end
    _seat = nil
end

-- Every frame: apply WASD input to the seat.
RunService.Heartbeat:Connect(function()
    if not _seat then return end

    -- Throttle: W = forward, S = reverse/brake
    if UserInputService:IsKeyDown(Enum.KeyCode.W) then
        _seat.Throttle = 1
    elseif UserInputService:IsKeyDown(Enum.KeyCode.S) then
        _seat.Throttle = -1
    else
        _seat.Throttle = 0
    end

    -- Steer: A = left, D = right
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then
        _seat.Steer = -1
    elseif UserInputService:IsKeyDown(Enum.KeyCode.D) then
        _seat.Steer = 1
    else
        _seat.Steer = 0
    end
end)

return CarController
