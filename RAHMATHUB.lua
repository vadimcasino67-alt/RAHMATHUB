-- MM2 Mode Script: Menu + ESP + Aim Highlight
-- LocalScript в StarterGui -> MM2Gui
 
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
 
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
 
-- ============ НАСТРОЙКИ ============
local SETTINGS = {
	ESP_MURDERER = true,      -- ESP на убийцу
	ESP_SHERIFF = true,       -- ESP на шерифа
	ESP_COLOR_MURDERER = Color3.fromRGB(255, 40, 40),
	ESP_COLOR_SHERIFF = Color3.fromRGB(40, 120, 255),
	ESP_COLOR_INNOCENT = Color3.fromRGB(255, 255, 255),
	AIM_ON_SHOOT = true,      -- подсветка/аим при выстреле
	AIM_FOV = 200,            -- радиус поиска цели (пиксели)
	TOGGLE_KEY = Enum.KeyCode.M, -- клавиша открытия/закрытия меню
}
 
-- ============ СОСТОЯНИЕ ============
local espEnabled = true
local aimEnabled = true
local menuVisible = true
local highlights = {}
 
-- ============ УТИЛИТЫ ============
local function getRole(player)
	-- Роль задаётся атрибутом Role: "Murderer" / "Sheriff" / "Innocent"
	return player:GetAttribute("Role") or "Innocent"
end
 
local function getCharacterParts(player)
	local char = player.Character
	if not char then return nil end
	local root = char:FindFirstChild("HumanoidRootPart")
	local head = char:FindFirstChild("Head")
	if not root or not head then return nil end
	return char, root, head
end
 
local function removeHighlight(player)
	if highlights[player] then
		highlights[player]:Destroy()
		highlights[player] = nil
	end
end
 
local function applyHighlight(player)
	removeHighlight(player)
	if not espEnabled then return end
	if player == LocalPlayer then return end
 
	local char = getCharacterParts(player)
	if not char then return end
 
	local role = getRole(player)
	local color
	if role == "Murderer" and SETTINGS.ESP_MURDERER then
		color = SETTINGS.ESP_COLOR_MURDERER
	elseif role == "Sheriff" and SETTINGS.ESP_SHERIFF then
		color = SETTINGS.ESP_COLOR_SHERIFF
	else
		color = SETTINGS.ESP_COLOR_INNOCENT
	end
 
	local h = Instance.new("Highlight")
	h.Name = "MM2_ESP"
	h.FillColor = color
	h.OutlineColor = color
	h.FillTransparency = 0.6
	h.OutlineTransparency = 0
	h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	h.Parent = char
	highlights[player] = h
end
 
local function refreshAll()
	for _, p in ipairs(Players:GetPlayers()) do
		applyHighlight(p)
	end
end
 
-- ============ AIM: ближайшая цель на экране ============
local function getAimTarget()
	local best, bestDist = nil, SETTINGS.AIM_FOV
	local center = Camera.ViewportSize / 2
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer then
			local char, root = getCharacterParts(p)
			if root then
				local pos, onScreen = Camera:WorldToViewportPoint(root.Position)
				if onScreen then
					local d = (Vector2.new(pos.X, pos.Y) - center).Magnitude
					if d < bestDist then
						bestDist = d
						best = p
					end
				end
			end
		end
	end
	return best
end
 
-- Мягкий аим: камера плавно доводится на цель, пока зажата ПКМ
local aiming = false
UserInputService.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.UserInputType == Enum.UserInputType.MouseButton2 then
		aiming = true
	end
end)
UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton2 then
		aiming = false
	end
end)
 
RunService.RenderStepped:Connect(function(dt)
	if SETTINGS.AIM_ON_SHOOT and aimEnabled and aiming then
		local target = getAimTarget()
		if target then
			local char, root, head = getCharacterParts(target)
			if head then
				local targetPos = head.Position
				local camPos = Camera.CFrame.Position
				local dir = (targetPos - camPos).Unit
				local current = Camera.CFrame.LookVector
				local smooth = CFrame.lookAt(camPos, camPos + current:Lerp(dir, math.clamp(dt * 12, 0, 1)))
				Camera.CFrame = smooth
			end
		end
	end
end)
 
-- ============ МЕНЮ ============
local gui = script.Parent
gui.ResetOnSpawn = false
 
local frame = Instance.new("Frame")
frame.Name = "Menu"
frame.Size = UDim2.fromOffset(280, 240)
frame.Position = UDim2.new(0.5, -140, 0.5, -120)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
frame.BackgroundTransparency = 0.05
frame.Active = true
frame.Draggable = true -- перетаскивание меню
frame.Visible = menuVisible
frame.Parent = gui
 
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame
 
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(120, 120, 255)
stroke.Thickness = 2
stroke.Parent = frame
 
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 0, 40)
title.BackgroundTransparency = 1
title.Text = "🔪 MM2 MENU"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.Parent = frame
 
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(32, 32)
closeBtn.Position = UDim2.new(1, -36, 0, 4)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 80, 80)
closeBtn.BackgroundTransparency = 1
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 18
closeBtn.Parent = frame
 
local function makeToggle(text, yPos, startState, callback)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -24, 0, 38)
	btn.Position = UDim2.new(0, 12, 0, yPos)
	btn.Text = text .. ": " .. (startState and "ON" or "OFF")
	btn.TextColor3 = startState and Color3.fromRGB(80, 255, 120) or Color3.fromRGB(255, 90, 90)
	btn.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
	btn.Font = Enum.Font.Gotham
	btn.TextSize = 16
	btn.Parent = frame
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, 8)
	c.Parent = btn
	local state = startState
	btn.MouseButton1Click:Connect(function()
		state = not state
		btn.Text = text .. ": " .. (state and "ON" or "OFF")
		btn.TextColor3 = state and Color3.fromRGB(80, 255, 120) or Color3.fromRGB(255, 90, 90)
		callback(state)
	end)
end
 
makeToggle("ESP", 52, espEnabled, function(state)
	espEnabled = state
	refreshAll()
end)
 
makeToggle("Aim (зажми ПКМ)", 98, aimEnabled, function(state)
	aimEnabled = state
end)
 
local hint = Instance.new("TextLabel")
hint.Size = UDim2.new(1, -24, 0, 60)
hint.Position = UDim2.new(0, 12, 1, -70)
hint.BackgroundTransparency = 1
hint.Text = "Роли: атрибут Role у игрока\n(Murderer / Sheriff / Innocent)\nКлавиша M — показать/скрыть меню"
hint.TextColor3 = Color3.fromRGB(160, 160, 180)
hint.Font = Enum.Font.Gotham
hint.TextSize = 13
hint.TextWrapped = true
hint.Parent = frame
 
closeBtn.MouseButton1Click:Connect(function()
	frame.Visible = false
end)
 
UserInputService.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode == SETTINGS.TOGGLE_KEY then
		frame.Visible = not frame.Visible
	end
end)
 
-- ============ СОБЫТИЯ ИГРОКОВ ============
Players.PlayerAdded:Connect(function(p)
	p:GetAttributeChangedSignal("Role"):Connect(applyHighlight, p)
	p.CharacterAdded:Connect(function()
		task.wait(0.5)
		applyHighlight(p)
	end)
end)
 
for _, p in ipairs(Players:GetPlayers()) do
	p:GetAttributeChangedSignal("Role"):Connect(function()
		applyHighlight(p)
	end)
	p.CharacterAdded:Connect(function()
		task.wait(0.5)
		applyHighlight(p)
	end)
end
 
refreshAll()
