-- Build a Boat for Treasure - 200K Gold Script (Delta Executor Compatible)

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local goldLabel = player:WaitForChild("leaderstats"):WaitForChild("Gold")
goldLabel.Value = 200000

print("✓ Gold set to 200,000!")
