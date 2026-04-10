-- Studio location: ReplicatedStorage > SharedModules > CarData (ModuleScript)
return {
    {
        id        = "car_starter",
        name      = "Starter Hatchback",
        price     = 0,            -- free, everyone starts with this
        topSpeed  = 80,
        modelName = "StarterCar", -- must match model name inside ServerStorage > Cars
    },
    {
        id        = "car_sedan",
        name      = "Street Sedan",
        price     = 5000,
        topSpeed  = 110,
        modelName = "StreetSedan",
    },
    {
        id        = "car_sport",
        name      = "Sport Coupe",
        price     = 15000,
        topSpeed  = 150,
        modelName = "SportCoupe",
    },
}
