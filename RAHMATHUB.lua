local UIS = game:GetService("UserInputService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Player = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- STATES
local SpeedEnabled, JumpEnabled, FlyEnabled = false, false, false
local AimEnabled = false
local EspBoxEnabled, EspHealthEnabled = false, false

local SpeedValue, JumpValue, FlySpeedValue = 70, 120, 80
local AimRadiusValue = 100
local FlyBodyValue = nil

-- COLORS
local CurrentThemeColor = Color3.fromRGB(0, 120, 255)
local EspBoxColor = Color3.fromRGB(255, 40, 40) -- Дефолтный красный для ESP

local Themes = {
    ["Blue"] = Color3.fromRGB(0, 120, 255),
    ["Red"] = Color3.fromRGB(255, 40, 40),
    ["Yellow"] = Color3.fromRGB(255, 200, 0),
    ["Green"] = Color3.fromRGB(0, 220, 100)
}

-- FOV CIRCLE
local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 2
FOVCircle.Color = CurrentThemeColor
FOVCircle.Filled = false
FOVCircle.Transparency = 0.9
FOVCircle.Visible = false

-- UI MAIN FRAME
local ScreenGui = Instance.new("ScreenGui", Player:WaitForChild("PlayerGui"))
ScreenGui.Name = "RAHMATHubGui"
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 340, 0, 280)
MainFrame.Position = UDim2.new(0.5, -170, 0.5, -140)
MainFrame.BackgroundColor3 = Color3.fromRGB(11, 14, 28)
MainFrame.ClipsDescendants = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

local UIStroke = Instance.new("UIStroke", MainFrame)
UIStroke.Color = CurrentThemeColor
UIStroke.Thickness = 1.5

-- background stars
local StarsFrame = Instance.new("Frame", MainFrame)
StarsFrame.Size = UDim2.new(1, 0, 1, 0)
StarsFrame.BackgroundTransparency = 1
StarsFrame.ZIndex = 1
for i = 1, 35 do
    local Star = Instance.new("Frame", StarsFrame)
    Star.Size = UDim2.new(0, math.random(1, 2), 0, math.random(1, 2))
    Star.Position = UDim2.new(math.random(), 0, math.random(), 0)
    Star.BackgroundColor3 = Color3.fromRGB(200, 220, 255)
    Star.BackgroundTransparency = math.random(0.3, 0.6)
end

-- Top Bar
local TopBar = Instance.new("Frame", MainFrame)
TopBar.Size = UDim2.new(1, 0, 0, 40)
TopBar.BackgroundColor3 = Color3.fromRGB(15, 20, 42)
TopBar.ZIndex = 2

local Title = Instance.new("TextLabel", TopBar)
Title.Size = UDim2.new(1, -45, 1, 0)
Title.Position = UDim2.new(0, 14, 0, 0)
Title.Text = "RAHMAT HUB"
Title.TextColor3 = Color3.fromRGB(240, 245, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.BackgroundTransparency = 1
Title.ZIndex = 3

local ToggleBtn = Instance.new("TextButton", TopBar)
ToggleBtn.Size = UDim2.new(0, 26, 0, 26)
ToggleBtn.Position = UDim2.new(1, -34, 0, 7)
ToggleBtn.Text = "-"
ToggleBtn.TextColor3 = CurrentThemeColor
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 18
ToggleBtn.BackgroundColor3 = Color3.fromRGB(26, 34, 68)
ToggleBtn.ZIndex = 3
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 6)

-- Navigation
local Navigation = Instance.new("Frame", MainFrame)
Navigation.Size = UDim2.new(0, 90, 1, -40)
Navigation.Position = UDim2.new(0, 0, 0, 40)
Navigation.BackgroundColor3 = Color3.fromRGB(14, 18, 36)
Navigation.ZIndex = 2

local NavLayout = Instance.new("UIListLayout", Navigation)
NavLayout.Padding = UDim.new(0, 2)
NavLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

-- Pages Container
local ContentContainer = Instance.new("Frame", MainFrame)
ContentContainer.Size = UDim2.new(1, -95, 1, -40)
ContentContainer.Position = UDim2.new(0, 95, 0, 40)
ContentContainer.BackgroundTransparency = 1
ContentContainer.ZIndex = 2

-- Dragging UI
local dragging, dragStart, startPos
TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true; dragStart = input.Position; startPos = MainFrame.Position
    end
end)
UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)

-- Minimize UI
local minimized = false
ToggleBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    Navigation.Visible = not minimized
    ContentContainer.Visible = not minimized
    StarsFrame.Visible = not minimized
    MainFrame:TweenSize(minimized and UDim2.new(0, 340, 0, 40) or UDim2.new(0, 340, 0, 280), "Out", "Quad", 0.15, true)
    ToggleBtn.Text = minimized and "+" or "-"
end)

-- UI Theme Registries
local Registry_Toggles = {}
local Registry_Sliders = {}
local Registry_NavBtns = {}

-- Tab Manager
local Tabs = {}
local function CreateTab(name)
    local TabPage = Instance.new("ScrollingFrame", ContentContainer)
    TabPage.Size = UDim2.new(1, 0, 1, 0)
    TabPage.BackgroundTransparency = 1
    TabPage.Visible = false
    TabPage.CanvasSize = UDim2.new(0, 0, 0, 400)
    TabPage.ScrollBarThickness = 2
    TabPage.ZIndex = 2
    
    local PageLayout = Instance.new("UIListLayout", TabPage)
    PageLayout.Name = "PageLayout"
    PageLayout.Padding = UDim.new(0, 6)
    PageLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    
    local NavBtn = Instance.new("TextButton", Navigation)
    NavBtn.Size = UDim2.new(0, 80, 0, 28)
    NavBtn.BackgroundColor3 = Color3.fromRGB
