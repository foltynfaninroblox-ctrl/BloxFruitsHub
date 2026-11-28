--[[
    BloxFruitsHub
    Version 1.0
    Mobile Tracking Edition
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Remove previous GUI
local old = PlayerGui:FindFirstChild("BloxFruitsHub")
if old then
    old:Destroy()
end

-- Main GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BloxFruitsHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 320, 0, 390)
Main.Position = UDim2.new(0.5, -160, 0.5, -195)
Main.BackgroundColor3 = Color3.fromRGB(19, 15, 30)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(135, 75, 220)
Stroke.Thickness = 2
Stroke.Parent = Main

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 48)
Header.BackgroundColor3 = Color3.fromRGB(48, 27, 75)
Header.BorderSizePixel = 0
Header.Parent = Main

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 12)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -100, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Blox Fruits Hub"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

-- Minimize
local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.new(0, 35, 0, 30)
Minimize.Position = UDim2.new(1, -78, 0, 9)
Minimize.Text = "-"
Minimize.TextSize = 22
Minimize.TextColor3 = Color3.new(1, 1, 1)
Minimize.BackgroundColor3 = Color3.fromRGB(85, 55, 125)
Minimize.Parent = Header

-- Close
local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 35, 0, 30)
Close.Position = UDim2.new(1, -39, 0, 9)
Close.Text = "X"
Close.TextColor3 = Color3.new(1, 1, 1)
Close.BackgroundColor3 = Color3.fromRGB(150, 45, 65)
Close.Parent = Header

-- Dragging
local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then

        local delta = input.Position - dragStart

        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- Content
local Content = Instance.new("ScrollingFrame")
Content.Position = UDim2.new(0, 10, 0, 105)
Content.Size = UDim2.new(1, -20, 1, -115)
Content.BackgroundTransparency = 1
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 4
Content.AutomaticCanvasSize = Enum.AutomaticSize.Y
Content.CanvasSize = UDim2.new(0, 0, 0, 0)
Content.Parent = Main

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 7)
Layout.Parent = Content

-- Categories
local Categories = {
    Farming = {
        "Quest Progress",
        "Fruit Mastery",
        "Sword Mastery",
        "Gun Mastery",
        "Melee Mastery",
        "Chest Collection"
    },

    Bosses = {
        "Boss Progress",
        "Dough King",
        "Cake Prince",
        "Indra",
        "Soul Reaper",
        "Elite Hunters"
    },

    Exploration = {
        "Mirage Island",
        "Blue Gear",
        "Advanced Fruit Dealer",
        "Third Sea Exploration"
    },

    RaceV4 = {
        "Race V4 Trial",
        "Mirror Fractal",
        "Blue Gear Collection",
        "Temple of Time",
        "Race Awakening"
    }
}

local Completed = {}

-- Status
local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -20, 0, 25)
Status.Position = UDim2.new(0, 10, 0, 75)
Status.BackgroundTransparency = 1
Status.Text = "Select a category"
Status.TextColor3 = Color3.fromRGB(190, 160, 255)
Status.TextSize = 13
Status.Font = Enum.Font.Gotham
Status.Parent = Main

-- Create tracker
local function CreateTracker(name)

    local Button = Instance.new("TextButton")

    Button.Size = UDim2.new(1, -5, 0, 42)
    Button.BackgroundColor3 = Color3.fromRGB(42, 32, 58)
    Button.TextColor3 = Color3.new(1, 1, 1)
    Button.TextSize = 13
    Button.Font = Enum.Font.GothamMedium
    Button.Text = "○  " .. name
    Button.Parent = Content

    local Round = Instance.new("UICorner")
    Round.CornerRadius = UDim.new(0, 8)
    Round.Parent = Button

    Button.MouseButton1Click:Connect(function()

        Completed[name] = not Completed[name]

        if Completed[name] then
            Button.Text = "✓  " .. name
            Button.BackgroundColor3 =
                Color3.fromRGB(65, 115, 80)
        else
            Button.Text = "○  " .. name
            Button.BackgroundColor3 =
                Color3.fromRGB(42, 32, 58)
        end

    end)
end

-- Category display
local function ShowCategory(category)

    for _, item in ipairs(Content:GetChildren()) do
        if item:IsA("TextButton") then
            item:Destroy()
        end
    end

    Status.Text = category .. " Tracker"

    for _, name in ipairs(Categories[category]) do
        CreateTracker(name)
    end
end

-- Category buttons
local Tabs = {
    "Farming",
    "Bosses",
    "Exploration",
    "RaceV4"
}

for i, category in ipairs(Tabs) do

    local Button = Instance.new("TextButton")

    Button.Size = UDim2.new(0, 73, 0, 30)
    Button.Position = UDim2.new(0, 9 + ((i-1) * 77), 0, 50)
    Button.BackgroundColor3 = Color3.fromRGB(65, 40, 95)
    Button.TextColor3 = Color3.new(1, 1, 1)
    Button.TextSize = 10
    Button.Font = Enum.Font.GothamBold
    Button.Text = category
    Button.Parent = Main

    Button.MouseButton1Click:Connect(function()
        ShowCategory(category)
    end)

end

-- Minimize functionality
local minimized = false

Minimize.MouseButton1Click:Connect(function()

    minimized = not minimized

    Content.Visible = not minimized
    Status.Visible = not minimized

    for _, item in ipairs(Main:GetChildren()) do
        if item:IsA("TextButton") and item ~= Minimize
        and item ~= Close then
            item.Visible = not minimized
        end
    end

    Main.Size = minimized
        and UDim2.new(0, 320, 0, 48)
        or UDim2.new(0, 320, 0, 390)

end)

-- Close functionality
Close.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Default category
ShowCategory("Farming")

print("Blox Fruits Hub loaded successfully!")
