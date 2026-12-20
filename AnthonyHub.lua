-- ANTHONY HUB V1.0

local gui = Instance.new("ScreenGui")
gui.Name = "AnthonyHub"
gui.Parent = game:GetService("CoreGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0,260,0,340)
frame.Position = UDim2.new(0.5,-130,0.5,-170)
frame.BackgroundColor3 = Color3.fromRGB(20,12,30)
frame.Parent = gui

Instance.new("UICorner",frame).CornerRadius =
    UDim.new(0,12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,50)
title.BackgroundTransparency = 1
title.Text = "ANTHONY HUB"
title.TextColor3 = Color3.fromRGB(190,100,255)
title.TextSize = 23
title.Font = Enum.Font.GothamBold
title.Parent = frame

local options = {
    "AUTO FISH",
    "INSTANT FISH",
    "AUTO FARM",
    "AUTO SELL",
    "TELEPORT",
    "SPEED"
}

for i,name in ipairs(options) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.85,0,0,38)
    b.Position = UDim2.new(0.075,0,0,55+(i-1)*45)
    b.BackgroundColor3 = Color3.fromRGB(65,35,95)
    b.TextColor3 = Color3.new(1,1,1)
    b.Text = name.." [OFF]"
    b.Parent = frame

    local active = false
    b.MouseButton1Click:Connect(function()
        active = not active
        b.Text = name..(active and " [ON]" or " [OFF]")
    end)
end
