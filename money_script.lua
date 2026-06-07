-- Build a Boat for Treasure - 2M Gold Script (Delta Executor Compatible)

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local goldLabel = player:WaitForChild("leaderstats"):WaitForChild("Gold")
goldLabel.Value = 2000000

print("✓ Gold set to 2,000,000!")
