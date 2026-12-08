local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
 
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
 
-- Создание UI
local screenGui = Instance.new("ScreenGui")
local mainFrame = Instance.new("Frame")
local titleLabel = Instance.new("TextLabel")
local descLabel = Instance.new("TextLabel")
 
screenGui.Name = "RahmathHubGui"
screenGui.Parent = playerGui
screenGui.IgnoreGuiInset = true
screenGui.ResetOnSpawn = false
 
mainFrame.Size = UDim2.new(0, 420, 0, 260)
mainFrame.Position = UDim2.new(0.5, -210, 0.5, -130)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
mainFrame.BackgroundTransparency = 1
mainFrame.BorderSizePixel = 0
mainFrame.Visible = true
mainFrame.Parent = screenGui
 
local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = mainFrame
 
-- Заголовок
titleLabel.Size = UDim2.new(1, -20, 0, 60)
titleLabel.Position = UDim2.new(0, 10, 0, 10)
titleLabel.BackgroundTransparency = 1
titleLabel.TextStrokeTransparency = 0
titleLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
titleLabel.TextSize = 34
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.Text = "RAHMATHUB v15"
titleLabel.TextTransparency = 1
titleLabel.Parent = mainFrame
 
-- Описание
descLabel.Size = UDim2.new(1, -20, 0, 40)
descLabel.Position = UDim2.new(0, 10, 0, 70)
descLabel.BackgroundTransparency = 1
descLabel.TextStrokeTransparency = 0
descLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
descLabel.TextSize = 22
descLabel.Font = Enum.Font.SourceSans
descLabel.Text = "Всім привіт хто на нас підписаний!"
descLabel.TextTransparency = 1
descLabel.Parent = mainFrame
 
-- [[ РАЗНОЦВЕТНАЯ АНИМАЦИЯ МЕНЮ ]]
-- Радужный цвет заголовка + рамки меню
local rainbowConnection = RunService.RenderStepped:Connect(function()
	local hue = (tick() % 3) / 3
	titleLabel.TextColor3 = Color3.fromHSV(hue, 1, 1)
	mainFrame.BackgroundColor3 = Color3.fromHSV(hue, 0.6, 0.15)
end)
 
-- [[ АНИМАЦИЯ ПОЯВЛЕНИЯ ]]
TweenService:Create(mainFrame, TweenInfo.new(0.5), {BackgroundTransparency = 0.1}):Play()
local fadeInTitle = TweenService:Create(titleLabel, TweenInfo.new(0.5), {TextTransparency = 0})
fadeInTitle:Play()
local fadeInDesc = TweenService:Create(descLabel, TweenInfo.new(0.5), {TextTransparency = 0})
fadeInDesc:Play()
 
fadeInDesc.Completed:Wait()
 
-- [[ КНОПКИ МЕНЮ ]]
local buttons = {
	{Name = "Start", Color = Color3.fromRGB(0, 170, 0)},
	{Name = "Settings", Color = Color3.fromRGB(0, 100, 200)},
	{Name = "Close", Color = Color3.fromRGB(200, 0, 0)}
}
 
for i, btnInfo in ipairs(buttons) do
	local btn = Instance.new("TextButton")
	btn.Name = btnInfo.Name
	btn.Size = UDim2.new(1, -40, 0, 40)
	btn.Position = UDim2.new(0, 20, 0, 120 + (i - 1) * 45)
	btn.BackgroundColor3 = btnInfo.Color
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.TextSize = 22
	btn.Font = Enum.Font.SourceSansBold
	btn.Text = btnInfo.Name
	btn.Parent = mainFrame
 
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 8)
	corner.Parent = btn
 
	btn.MouseButton1Click:Connect(function()
		if btnInfo.Name == "Close" then
			screenGui:Destroy()
		else
			-- Здесь добавь свою логику для кнопок
			print("RAHMATHUB: " .. btnInfo.Name .. " clicked")
		end
	end)
end
 
-- Меню остаётся на экране, загрузка внешнего скрипта удалена
