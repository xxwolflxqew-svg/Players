-- Build a Boat for Treasure - 2M Money Script (Delta Executor Compatible)

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local moneyLabel = player:WaitForChild("leaderstats"):WaitForChild("Money")
moneyLabel.Value = 2000000

print("✓ Money set to 2,000,000!")
