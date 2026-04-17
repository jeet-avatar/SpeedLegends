-- ONE-TIME SETUP SCRIPT — delete this file after running once
local ServerStorage = game:GetService("ServerStorage")
local workspace = game:GetService("Workspace")

-- ── CARS ─────────────────────────────────────────────────────────────────────
local cars = ServerStorage:FindFirstChild("Cars")
if not cars then
	cars = Instance.new("Folder")
	cars.Name = "Cars"
	cars.Parent = ServerStorage
end

local function makeCar(name, maxSpeed, torque, color)
	if cars:FindFirstChild(name) then
		cars:FindFirstChild(name):Destroy()
	end
	local model = Instance.new("Model")
	model.Name = name

	local body = Instance.new("Part")
	body.Name = "Body"
	body.Size = Vector3.new(8, 2, 4)
	body.BrickColor = BrickColor.new(color)
	body.Position = Vector3.new(0, 5, 0)
	body.Anchored = true
	body.Parent = model

	local seat = Instance.new("VehicleSeat")
	seat.Size = Vector3.new(2, 1, 2)
	seat.Position = Vector3.new(0, 6.5, 0)
	seat.MaxSpeed = maxSpeed
	seat.Torque = torque
	seat.TurnSpeed = 1
	seat.BrickColor = BrickColor.new("Black")
	seat.Parent = model

	model.PrimaryPart = body
	model.Parent = cars
	print("[Setup] Created car: " .. name)
end

makeCar("StarterCar",  80,  30, "Bright red")
makeCar("StreetSedan", 110, 40, "Bright blue")
makeCar("SportCoupe",  150, 50, "Bright yellow")

-- ── MAP ──────────────────────────────────────────────────────────────────────
local baseplate = workspace:FindFirstChild("Baseplate")
if baseplate then
	baseplate.Size = Vector3.new(2000, 20, 2000)
	baseplate.Position = Vector3.new(0, -10, 0)
	baseplate.BrickColor = BrickColor.new("Medium stone grey")
end

local function makeWorld()
	local world = workspace:FindFirstChild("World")
	if not world then
		world = Instance.new("Folder")
		world.Name = "World"
		world.Parent = workspace
	end

	local road = Instance.new("Part")
	road.Name = "Road"
	road.Size = Vector3.new(20, 0.5, 800)
	road.Position = Vector3.new(0, 0.25, 0)
	road.Anchored = true
	road.BrickColor = BrickColor.new("Dark grey")
	road.Material = Enum.Material.SmoothPlastic
	road.Parent = world
	print("[Setup] Road created")
end

local function makeSpawnHub()
	local hub = workspace:FindFirstChild("SpawnHub")
	if not hub then
		hub = Instance.new("Folder")
		hub.Name = "SpawnHub"
		hub.Parent = workspace
	end

	local platform = Instance.new("Part")
	platform.Name = "SpawnPlatform"
	platform.Size = Vector3.new(30, 1, 30)
	platform.Position = Vector3.new(0, 0.5, -60)
	platform.Anchored = true
	platform.BrickColor = BrickColor.new("Bright green")
	platform.Material = Enum.Material.SmoothPlastic
	platform.Parent = hub

	local spawnLoc = Instance.new("SpawnLocation")
	spawnLoc.Size = Vector3.new(6, 1, 6)
	spawnLoc.Position = Vector3.new(0, 1.5, -60)
	spawnLoc.Anchored = true
	spawnLoc.BrickColor = BrickColor.new("Bright yellow")
	spawnLoc.Parent = hub
	print("[Setup] SpawnHub created")
end

local function makeCarLot()
	local lot = workspace:FindFirstChild("CarLot")
	if not lot then
		lot = Instance.new("Folder")
		lot.Name = "CarLot"
		lot.Parent = workspace
	end

	local sp = lot:FindFirstChild("SpawnPoint")
	if not sp then
		sp = Instance.new("Part")
		sp.Name = "SpawnPoint"
		sp.Parent = lot
	end
	sp.Size = Vector3.new(4, 1, 4)
	sp.Position = Vector3.new(0, 1, 20)
	sp.Anchored = true
	sp.Transparency = 1
	sp.CanCollide = false
	print("[Setup] CarLot SpawnPoint set")
end

makeWorld()
makeSpawnHub()
makeCarLot()

print("✅ SETUP COMPLETE — cars + map ready. Delete Setup.server.lua now!")
