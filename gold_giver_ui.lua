-- Build a Boat for Treasure - 200K Gold Script with UI (Delta Executor Compatible)

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "GoldGiverGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Create Background Frame
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 350, 0, 200)
mainFrame.Position = UDim2.new(0.5, -175, 0.5, -100)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

-- Add corner radius
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = mainFrame

-- Create Title Label
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, 0, 0, 50)
titleLabel.Position = UDim2.new(0, 0, 0, 0)
titleLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
titleLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
titleLabel.TextSize = 24
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Text = "🪙 Gold Giver"
titleLabel.Parent = mainFrame

-- Add title corner radius
local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 10)
titleCorner.Parent = titleLabel

-- Create Info Label
local infoLabel = Instance.new("TextLabel")
infoLabel.Name = "InfoLabel"
infoLabel.Size = UDim2.new(1, -20, 0, 60)
infoLabel.Position = UDim2.new(0, 10, 0, 60)
infoLabel.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
infoLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
infoLabel.TextSize = 16
infoLabel.Font = Enum.Font.Gotham
infoLabel.Text = "Ready to give you 200,000 Gold!\nClick the button below to proceed."
infoLabel.TextWrapped = true
infoLabel.Parent = mainFrame

-- Create Give Gold Button
local giveButton = Instance.new("TextButton")
giveButton.Name = "GiveButton"
giveButton.Size = UDim2.new(0, 150, 0, 40)
giveButton.Position = UDim2.new(0.5, -75, 1, -50)
giveButton.BackgroundColor3 = Color3.fromRGB(0, 180, 100)
giveButton.TextColor3 = Color3.fromRGB(255, 255, 255)
giveButton.TextSize = 18
giveButton.Font = Enum.Font.GothamBold
giveButton.Text = "Give 200K Gold"
giveButton.Parent = mainFrame

-- Add button corner radius
local buttonCorner = Instance.new("UICorner")
buttonCorner.CornerRadius = UDim.new(0, 8)
buttonCorner.Parent = giveButton

-- Create Close Button (X)
local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.new(0, 30, 0, 30)
closeButton.Position = UDim2.new(1, -40, 0, 10)
closeButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextSize = 18
closeButton.Font = Enum.Font.GothamBold
closeButton.Text = "✕"
closeButton.Parent = mainFrame

-- Add close button corner radius
local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 5)
closeCorner.Parent = closeButton

-- Function to give gold
local function giveGold()
    local success = pcall(function()
        local leaderstats = player:WaitForChild("leaderstats")
        local goldLabel = leaderstats:WaitForChild("Gold")
        goldLabel.Value = 200000
    end)
    
    if success then
        infoLabel.Text = "✓ Gold set to 200,000!\nSuccess!"
        infoLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
        giveButton.BackgroundColor3 = Color3.fromRGB(0, 150, 80)
        giveButton.Text = "Complete!"
        giveButton.Interactable = false
    else
        infoLabel.Text = "✗ Failed to give gold.\nTry again or check game."
        infoLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
    end
end

-- Button connections
giveButton.MouseButton1Click:Connect(giveGold)

closeButton.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- Hover effects
giveButton.MouseEnter:Connect(function()
    giveButton.BackgroundColor3 = Color3.fromRGB(0, 200, 120)
end)

giveButton.MouseLeave:Connect(function()
    giveButton.BackgroundColor3 = Color3.fromRGB(0, 180, 100)
end)

closeButton.MouseEnter:Connect(function()
    closeButton.BackgroundColor3 = Color3.fromRGB(220, 70, 70)
end)

closeButton.MouseLeave:Connect(function()
    closeButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
end)

print("✓ Gold Giver UI Loaded!")
