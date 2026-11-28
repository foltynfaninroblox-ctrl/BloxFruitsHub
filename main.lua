--[[
    BloxFruitsHub V2.0
    Mobile Tracking Edition
    Roblox LocalScript
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Remove previous GUI
local old = PlayerGui:FindFirstChild("BloxFruitsHub")
if old then
    old:Destroy()
end

-- COLORS
local Purple = Color3.fromRGB(145, 85, 255)
local Dark = Color3.fromRGB(18, 16, 27)
local Panel = Color3.fromRGB(29, 25, 42)
local White = Color3.fromRGB(245, 240, 255)

-- SCREEN GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "BloxFruitsHub"
Gui.ResetOnSpawn = false
Gui.Parent = PlayerGui

-- MAIN WINDOW
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0.88, 0, 0.72, 0)
Main.Position = UDim2.new(0.06, 0, 0.14, 0)
Main.BackgroundColor3 = Dark
Main.BorderSizePixel = 0
Main.Parent = Gui

local function Corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

Corner(Main, 14)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Purple
Stroke.Thickness = 2
Stroke.Parent = Main

-- HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 48)
Header.BackgroundColor3 = Panel
Header.BorderSizePixel = 0
Header.Parent = Main

Corner(Header, 12)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0.65, 0, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "BLOX FRUITS HUB"
Title.TextColor3 = White
Title.TextSize = 17
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Min = Instance.new("TextButton")
Min.Size = UDim2.new(0, 38, 0, 35)
Min.Position = UDim2.new(1, -82, 0, 6)
Min.Text = "-"
Min.TextSize = 24
Min.TextColor3 = White
Min.BackgroundColor3 = Purple
Min.Parent = Header
Corner(Min, 8)

local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 38, 0, 35)
Close.Position = UDim2.new(1, -40, 0, 6)
Close.Text = "X"
Close.TextColor3 = White
Close.BackgroundColor3 = Color3.fromRGB(180, 55, 75)
Close.Parent = Header
Corner(Close, 8)

-- DRAGGING
local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then

        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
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

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- MINIMIZE
local minimized = false

Min.MouseButton1Click:Connect(function()
    minimized = not minimized

    Main.Size = minimized
        and UDim2.new(0.88, 0, 0, 48)
        or UDim2.new(0.88, 0, 0.72, 0)
end)

-- CLOSE
Close.MouseButton1Click:Connect(function()
    Gui:Destroy()
end)

-- CONTENT
local Content = Instance.new("Frame")
Content.Position = UDim2.new(0, 0, 0, 50)
Content.Size = UDim2.new(1, 0, 1, -50)
Content.BackgroundTransparency = 1
Content.Parent = Main

-- TAB BAR
local Tabs = Instance.new("Frame")
Tabs.Size = UDim2.new(1, -12, 0, 42)
Tabs.Position = UDim2.new(0, 6, 0, 5)
Tabs.BackgroundTransparency = 1
Tabs.Parent = Content

local TabLayout = Instance.new("UIListLayout")
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0, 5)
TabLayout.Parent = Tabs

-- PAGE
local Page = Instance.new("ScrollingFrame")
Page.Position = UDim2.new(0, 8, 0, 53)
Page.Size = UDim2.new(1, -16, 1, -60)
Page.BackgroundColor3 = Panel
Page.BorderSizePixel = 0
Page.ScrollBarThickness = 3
Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
Page.CanvasSize = UDim2.new(0, 0, 0, 0)
Page.Parent = Content

Corner(Page, 10)

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 8)
Layout.Parent = Page

local Padding = Instance.new("UIPadding")
Padding.PaddingTop = UDim.new(0, 10)
Padding.PaddingLeft = UDim.new(0, 10)
Padding.PaddingRight = UDim.new(0, 10)
Padding.Parent = Page

-- PAGE FUNCTIONS
local function ClearPage()
    for _, child in ipairs(Page:GetChildren()) do
        if child:IsA("TextLabel")
        or child:IsA("TextButton") then
            child:Destroy()
        end
    end
end

local function Label(text)
    local item = Instance.new("TextLabel")
    item.Size = UDim2.new(1, -5, 0, 38)
    item.BackgroundColor3 = Dark
    item.Text = "  " .. text
    item.TextColor3 = White
    item.TextSize = 14
    item.Font = Enum.Font.Gotham
    item.TextXAlignment = Enum.TextXAlignment.Left
    item.Parent = Page
    Corner(item, 7)
    return item
end

local function Button(text, callback)
    local item = Instance.new("TextButton")
    item.Size = UDim2.new(1, -5, 0, 40)
    item.BackgroundColor3 = Dark
    item.Text = "  " .. text
    item.TextColor3 = White
    item.TextSize = 14
    item.Font = Enum.Font.GothamMedium
    item.TextXAlignment = Enum.TextXAlignment.Left
    item.Parent = Page

    Corner(item, 7)

    item.MouseButton1Click:Connect(callback)

    return item
end

-- CHECKLIST
local checked = {}

local function Checklist(name)
    Button("[ ] " .. name, function()
        checked[name] = not checked[name]
    end).MouseButton1Click:Connect(function()
        -- Checklist state is stored for this session.
    end)
end

-- DASHBOARD
local function Dashboard()
    ClearPage()

    Label("WELCOME TO BLOX FRUITS HUB")
    Label("Player: " .. Player.Name)
    Label("User ID: " .. Player.UserId)

    Label("PLAYER STATUS")

    local stats = Player:FindFirstChild("leaderstats")

    if stats then
        for _, value in ipairs(stats:GetChildren()) do
            Label(value.Name .. ": " .. tostring(value.Value))
        end
    else
        Label("Leaderstats unavailable")
    end

    Label("Version 2.0")
    Label("Mobile Tracking Edition")
end

-- PLAYER STATS
local function Statistics()
    ClearPage()

    Label("PLAYER STATISTICS")

    local function Update()
        for _, child in ipairs(Page:GetChildren()) do
            if child:IsA("TextLabel") then
                child:Destroy()
            end
        end

        Label("Player: " .. Player.Name)

        local stats = Player:FindFirstChild("leaderstats")

        if stats then
            for _, value in ipairs(stats:GetChildren()) do
                Label(value.Name .. ": " .. tostring(value.Value))
            end
        else
            Label("No leaderstats found")
        end
    end

    Update()
end

-- ISLAND TRACKER
local function Islands()
    ClearPage()

    Label("ISLAND CHECKLIST")

    local locations = {
        "Starter Island",
        "Jungle",
        "Desert",
        "Frozen Village",
        "Marine Fortress",
        "Skylands",
        "Prison",
        "Colosseum",
        "Magma Village",
        "Underwater City",
        "Fountain City",
        "Kingdom of Rose",
        "Green Zone",
        "Graveyard",
        "Snow Mountain",
        "Hot and Cold",
        "Cursed Ship",
        "Ice Castle",
        "Forgotten Island",
        "Castle on the Sea",
        "Hydra Island",
        "Great Tree",
        "Floating Turtle",
        "Haunted Castle",
        "Sea of Treats"
    }

    for _, name in ipairs(locations) do
        Checklist(name)
    end
end

-- BOSS TRACKER
local function Bosses()
    ClearPage()

    Label("BOSS CHECKLIST")

    local bosses = {
        "Gorilla King",
        "Bobby",
        "Yeti",
        "Mob Leader",
        "Vice Admiral",
        "Warden",
        "Chief Warden",
        "Swan",
        "Magma Admiral",
        "Fishman Lord",
        "Wysper",
        "Thunder God",
        "Cyborg",
        "Diamond",
        "Jeremy",
        "Fajita",
        "Don Swan",
        "Smoke Admiral",
        "Awakened Ice Admiral",
        "Tide Keeper",
        "Cake Queen",
        "Dough King",
        "Cake Prince",
        "rip_indra",
        "Longma",
        "Soul Reaper"
    }

    for _, name in ipairs(bosses) do
        Checklist(name)
    end
end

-- SETTINGS
local function Settings()
    ClearPage()

    Label("HUB SETTINGS")

    Button("Reset Checklist", function()
        checked = {}
        Settings()
    end)

    Label("Interface: Mobile")
    Label("Theme: Purple / Black")
    Label("Version: 2.0")
    Label("Tracking: Manual checklist")
end

-- TABS
local pages = {
    {"Home", Dashboard},
    {"Stats", Statistics},
    {"Islands", Islands},
    {"Bosses", Bosses},
    {"Settings", Settings}
}

for _, data in ipairs(pages) do
    local tab = Instance.new("TextButton")

    tab.Size = UDim2.new(0, 66, 0, 36)
    tab.BackgroundColor3 = Purple
    tab.Text = data[1]
    tab.TextColor3 = White
    tab.TextSize = 11
    tab.Font = Enum.Font.GothamBold
    tab.Parent = Tabs

    Corner(tab, 7)

    tab.MouseButton1Click:Connect(data[2])
end

-- INITIAL PAGE
Dashboard()

print("BloxFruitsHub V2.0 Loaded")