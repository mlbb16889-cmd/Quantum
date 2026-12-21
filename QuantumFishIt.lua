--[[
    QUANTUM FISH IT - BLACK PURPLE EDITION
    UI template for Roblox LocalScript environments.
    Note: Buttons are UI toggles only; they do not automate game actions.
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local parent = (gethui and gethui()) or CoreGui

-- Remove an older copy
local old = parent:FindFirstChild("QuantumFishIt")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "QuantumFishIt"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = parent

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(320, 390)
main.Position = UDim2.new(0.5, -160, 0.5, -195)
main.BackgroundColor3 = Color3.fromRGB(16, 10, 28)
main.BorderSizePixel = 0
main.Parent = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(130, 65, 220)
stroke.Thickness = 2
stroke.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -55, 0, 38)
title.Position = UDim2.fromOffset(12, 5)
title.BackgroundTransparency = 1
title.Text = "QUANTUM FISH IT"
title.TextColor3 = Color3.fromRGB(205, 165, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -24, 0, 18)
subtitle.Position = UDim2.fromOffset(12, 42)
subtitle.BackgroundTransparency = 1
subtitle.Text = "BLACK PURPLE EDITION"
subtitle.TextColor3 = Color3.fromRGB(150, 120, 180)
subtitle.Font = Enum.Font.Gotham
subtitle.TextSize = 10
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = main

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(32, 30)
minimize.Position = UDim2.new(1, -42, 0, 10)
minimize.BackgroundColor3 = Color3.fromRGB(90, 45, 150)
minimize.Text = "–"
minimize.TextColor3 = Color3.new(1, 1, 1)
minimize.Font = Enum.Font.GothamBold
minimize.TextSize = 20
minimize.Parent = main
Instance.new("UICorner", minimize).CornerRadius = UDim.new(0, 7)

local container = Instance.new("Frame")
container.Size = UDim2.new(1, -24, 1, -92)
container.Position = UDim2.fromOffset(12, 76)
container.BackgroundTransparency = 1
container.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 8)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = container

local states = {}

local function addToggle(label, order)
    local enabled = false

    local button = Instance.new("TextButton")
    button.Name = label:gsub("%s+", "") .. "Toggle"
    button.Size = UDim2.new(1, 0, 0, 43)
    button.LayoutOrder = order
    button.BackgroundColor3 = Color3.fromRGB(35, 22, 55)
    button.BorderSizePixel = 0
    button.Text = ""
    button.AutoButtonColor = true
    button.Parent = container
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    local text = Instance.new("TextLabel")
    text.Size = UDim2.new(1, -90, 1, 0)
    text.Position = UDim2.fromOffset(12, 0)
    text.BackgroundTransparency = 1
    text.Text = label
    text.TextColor3 = Color3.fromRGB(240, 230, 255)
    text.Font = Enum.Font.GothamSemibold
    text.TextSize = 13
    text.TextXAlignment = Enum.TextXAlignment.Left
    text.Parent = button

    local state = Instance.new("TextLabel")
    state.Size = UDim2.fromOffset(62, 26)
    state.Position = UDim2.new(1, -72, 0.5, -13)
    state.BackgroundColor3 = Color3.fromRGB(75, 55, 90)
    state.Text = "OFF"
    state.TextColor3 = Color3.new(1, 1, 1)
    state.Font = Enum.Font.GothamBold
    state.TextSize = 11
    state.Parent = button
    Instance.new("UICorner", state).CornerRadius = UDim.new(0, 6)

    states[label] = false

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        states[label] = enabled
        state.Text = enabled and "ON" or "OFF"
        state.BackgroundColor3 = enabled
            and Color3.fromRGB(125, 65, 210)
            or Color3.fromRGB(75, 55, 90)
    end)
end

addToggle("Auto Fish", 1)
addToggle("Auto Cast", 2)
addToggle("Auto Shake", 3)
addToggle("Auto Sell", 4)
addToggle("Teleport", 5)

local minimized = false
minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    container.Visible = not minimized
    subtitle.Visible = not minimized
    main.Size = minimized and UDim2.fromOffset(320, 52) or UDim2.fromOffset(320, 390)
    minimize.Text = minimized and "+" or "–"
end)

-- Drag support (mouse and touch)
local dragging = false
local dragInput, dragStart, startPosition

main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

main.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale, startPosition.X.Offset + delta.X,
            startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
        )
    end
end)

print("[QUANTUM] Black Purple UI loaded.")
