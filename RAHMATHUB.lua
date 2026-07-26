local player = game.Players.LocalPlayer
local screenGui = script.Parent

-- === Кнопка открытия меню ===
local openButton = Instance.new("TextButton")
openButton.Name = "OpenButton"
openButton.Size = UDim2.new(0, 50, 0, 50)
openButton.Position = UDim2.new(0, 10, 0, 10)
openButton.Text = "☰"
openButton.TextScaled = true
openButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
openButton.TextColor3 = Color3.fromRGB(255, 255, 255)
openButton.Parent = screenGui

-- === Рамка меню ===
local menuFrame = Instance.new("Frame")
menuFrame.Name = "MenuFrame"
menuFrame.Size = UDim2.new(0, 220, 0, 300)
menuFrame.Position = UDim2.new(0, 10, 0, 70)
menuFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
menuFrame.Visible = false
menuFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = menuFrame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 8)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.Parent = menuFrame

local uiPadding = Instance.new("UIPadding")
uiPadding.PaddingTop = UDim.new(0, 10)
uiPadding.Parent = menuFrame

-- === Заголовок ===
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 30)
title.BackgroundTransparency = 1
title.Text = "Меню"
title.TextScaled = true
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.Parent = menuFrame

-- === Функция создания кнопки ===
local function createButton(name, callback)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -20, 0, 40)
	btn.BackgroundColor3 = Color3.fromRGB(50, 120, 220)
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Text = name
	btn.Font = Enum.Font.Gotham
	btn.TextScaled = true
	btn.Parent = menuFrame

	local btnCorner = Instance.new("UICorner")
	btnCorner.CornerRadius = UDim.new(0, 8)
	btnCorner.Parent = btn

	btn.MouseButton1Click:Connect(callback)
	return btn
end

-- === Функции меню (свои добавляй сюда) ===
createButton("Прыжок x2", function()
	local hum = player.Character and player.Character:FindFirstChild("Humanoid")
	if hum then
		hum.JumpPower = hum.JumpPower == 50 and 100 or 50
	end
end)

createButton("Ускорение", function()
	local hum = player.Character and player.Character:FindFirstChild("Humanoid")
	if hum then
		hum.WalkSpeed = hum.WalkSpeed == 16 and 32 or 16
	end
end)

createButton("Закрыть", function()
	menuFrame.Visible = false
end)

-- === Открытие/закрытие меню ===
openButton.MouseButton1Click:Connect(function()
	menuFrame.Visible = not menuFrame.Visible
end)
