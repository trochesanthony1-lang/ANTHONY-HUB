
-- ANTHONY HUB V2
-- Fisch | Delta

local CoreGui = game:GetService("CoreGui")

if CoreGui:FindFirstChild("AnthonyHub") then
    CoreGui.AnthonyHub:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "AnthonyHub"
gui.ResetOnSpawn = false
gui.Parent = CoreGui

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(270, 380)
frame.Position = UDim2.new(0.5, -135, 0.5, -190)
frame.BackgroundColor3 = Color3.fromRGB(18, 12, 28)
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 14)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundTransparency = 1
title.Text = "ANTHONY HUB V2"
title.TextColor3 = Color3.fromRGB(200, 120, 255)
title.TextSize = 21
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

for i, name in ipairs(options) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.86, 0, 0, 40)
    button.Position = UDim2.new(0.07, 0, 0, 55 + (i-1)*46)
    button.BackgroundColor3 = Color3.fromRGB(65, 35, 95)
    button.TextColor3 = Color3.new(1,1,1)
    button.Text = name .. " [OFF]"
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.Parent = frame

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    local active = false

    button.MouseButton1Click:Connect(function()
        active = not active
        button.Text = name .. (active and " [ON]" or " [OFF]")
        button.BackgroundColor3 = active
            and Color3.fromRGB(145, 70, 210)
            or Color3.fromRGB(65, 35, 95)
    end)
end

local close = Instance.new("TextButton")
close.Size = UDim2.new(0.86, 0, 0, 32)
close.Position = UDim2.new(0.07, 0, 0, 337)
close.Text = "CERRAR MENU"
close.BackgroundColor3 = Color3.fromRGB(110, 35, 55)
close.TextColor3 = Color3.new(1,1,1)
close.Parent = frame

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

