local COLORS = {
	Background = Color3.fromRGB(15, 15, 15),
	Card = Color3.fromRGB(25, 25, 25),
	Shape = Color3.fromRGB(200, 200, 200),
	TextDefault = Color3.fromRGB(240, 240, 240),
}
 
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
 
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
 
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "RahmatHubLoader"
screenGui.Parent = playerGui
screenGui.IgnoreGuiInset = true
screenGui.ResetOnSpawn = false
 
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(1, 0, 1, 0)
mainFrame.BackgroundColor3 = COLORS.Background
mainFrame.BackgroundTransparency = 1
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Visible = true
mainFrame.Parent = screenGui
 
local backgroundAnimFrame = Instance.new("Frame")
backgroundAnimFrame.Size = UDim2.new(1, 0, 1, 0)
backgroundAnimFrame.BackgroundTransparency = 1
backgroundAnimFrame.ZIndex = 1
backgroundAnimFrame.Parent = mainFrame
 
local function createShape()
	local shape = Instance.new("Frame")
	local size = math.random(50, 150)
	shape.Size = UDim2.new(0, size, 0, size)
	local side = math.random(1, 4)
	if side == 1 then
		shape.Position = UDim2.new(-0.2, 0, math.random(), 0)
	elseif side == 2 then
		shape.Position = UDim2.new(1.2, 0, math.random(), 0)
	elseif side == 3 then
		shape.Position = UDim2.new(math.random(), 0, -0.2, 0)
	else
		shape.Position = UDim2.new(math.random(), 0, 1.2, 0)
	end
	shape.BackgroundColor3 = COLORS.Shape
	shape.BackgroundTransparency = 0.9
	shape.BorderSizePixel = 0
	shape.Rotation = math.random(0, 360)
	local uiCorner = Instance.new("UICorner")
	uiCorner.CornerRadius = UDim.new(0, math.random(5, 30))
	uiCorner.Parent = shape
	shape.Parent = backgroundAnimFrame
	local randomTargetX = math.random(20, 80) / 100
	local randomTargetY = math.random(20, 80) / 100
	local tweenInfo = TweenInfo.new(math.random(10, 20), Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true)
	TweenService:Create(shape, tweenInfo, {
		Position = UDim2.new(randomTargetX, 0, randomTargetY, 0),
		Rotation = shape.Rotation + math.random(90, 360),
		BackgroundTransparency = 0.8,
	}):Play()
end
 
for _ = 1, 5 do
	createShape()
end
 
-- 新界面：圆角卡片 + 字母 Р + 状态文字 + 进度条
local card = Instance.new("Frame")
card.Size = UDim2.new(0, 420, 0, 260)
card.Position = UDim2.new(0.5, -210, 0.5, -130)
card.BackgroundColor3 = COLORS.Card
card.BackgroundTransparency = 0.25
card.BorderSizePixel = 0
card.ZIndex = 2
card.Parent = mainFrame
 
local cardCorner = Instance.new("UICorner")
cardCorner.CornerRadius = UDim.new(0, 18)
cardCorner.Parent = card
 
local cardStroke = Instance.new("UIStroke")
cardStroke.Thickness = 2
cardStroke.Transparency = 0.2
cardStroke.Parent = card
 
local letterR = Instance.new("TextLabel")
letterR.Size = UDim2.new(0, 120, 0, 120)
letterR.Position = UDim2.new(0.5, -60, 0, 15)
letterR.BackgroundTransparency = 1
letterR.Text = "Р"
letterR.TextSize = 84
letterR.Font = Enum.Font.SourceSansBold
letterR.ZIndex = 3
letterR.Parent = card
 
local versionLabel = Instance.new("TextLabel")
versionLabel.Size = UDim2.new(1, 0, 0, 24)
versionLabel.Position = UDim2.new(0, 0, 0, 135)
versionLabel.BackgroundTransparency = 1
versionLabel.Text = "RAHMATHUB — v15 rahmat"
versionLabel.TextColor3 = COLORS.TextDefault
versionLabel.TextSize = 20
versionLabel.Font = Enum.Font.SourceSansBold
versionLabel.ZIndex = 3
versionLabel.Parent = card
 
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -40, 0, 24)
statusLabel.Position = UDim2.new(0, 20, 0, 165)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Проверка версии..."
statusLabel.TextColor3 = COLORS.TextDefault
statusLabel.TextSize = 18
statusLabel.Font = Enum.Font.SourceSans
statusLabel.TextTransparency = 1
statusLabel.ZIndex = 3
statusLabel.Parent = card
 
local barBack = Instance.new("Frame")
barBack.Size = UDim2.new(1, -60, 0, 8)
barBack.Position = UDim2.new(0, 30, 0, 210)
barBack.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
barBack.BorderSizePixel = 0
barBack.ZIndex = 3
barBack.Parent = card
 
local barBackCorner = Instance.new("UICorner")
barBackCorner.CornerRadius = UDim.new(1, 0)
barBackCorner.Parent = barBack
 
local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
barFill.BorderSizePixel = 0
barFill.ZIndex = 3
barFill.Parent = barBack
 
local barFillCorner = Instance.new("UICorner")
barFillCorner.CornerRadius = UDim.new(1, 0)
barFillCorner.Parent = barFill
 
local function setStatus(msg)
	statusLabel.Text = msg
	local grow = TweenService:Create(barFill, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = UDim2.new(math.min(1, barFill.Size.X.Scale + 0.15), 0, 1, 0) })
	grow:Play()
end
 
-- 彩虹流光：字母 Р、描边、进度条同步变色
local rainbowConnection = RunService.RenderStepped:Connect(function()
	local hue = (tick() * 0.25) % 1
	local color = Color3.fromHSV(hue, 1, 1)
	letterR.TextColor3 = color
	letterR.TextStrokeColor3 = color
	letterR.TextStrokeTransparency = 0.3
	cardStroke.Color = color
	barFill.BackgroundColor3 = color
end)
 
letterR.TextTransparency = 1
TweenService:Create(mainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 0.15 }):Play()
TweenService:Create(letterR, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()
TweenService:Create(statusLabel, TweenInfo.new(0.3), { TextTransparency = 0 }):Play()
 
local BASE_DIR = "RahmatHub"
local LOCAL_SCRIPT = BASE_DIR .. "/rahmat.lua"
local LOCAL_VERSION = BASE_DIR .. "/version.txt"
local VERSION_URL = "https://raw.githubusercontent.com/mopsibog/MOPSI-Hub/refs/heads/main/version.txt"
local SCRIPT_URL = "https://raw.githubusercontent.com/mopsibog/MOPSI-Hub/refs/heads/main/mopsi.lua"
 
local function trimVersion(raw)
	if type(raw) ~= "string" then
		return nil
	end
	local clean = raw:gsub("^\239\187\191", ""):gsub("%s+", "")
	if clean == "" or #clean > 64 then
		return nil
	end
	local lower = clean:lower()
	if lower:sub(1, 1) == "<" or lower:find("^404:") then
		return nil
	end
	if not clean:match("^[%w%.%-_]+$") then
		return nil
	end
	return clean
end
 
local function fetchUrl(url, cacheTag)
	local sep = url:find("?", 1, true) and "&" or "?"
	local fullUrl = url .. sep .. "t=" .. tostring(os.time()) .. (cacheTag and ("&v=" .. tostring(cacheTag)) or "")
	local ok, body = pcall(function()
		return game:HttpGet(fullUrl)
	end)
	if ok and type(body) == "string" and body ~= "" then
		return body
	end
	local req = request or http_request or (syn and syn.request)
	if req then
		local rOk, res = pcall(req, { Url = fullUrl, Method = "GET" })
		if rOk and type(res) == "table" and (res.StatusCode == nil or (res.StatusCode >= 200 and res.StatusCode < 300)) and type(res.Body) == "string" and res.Body ~= "" then
			return res.Body
		end
	end
	return nil
end
 
local function compileScript(code)
	if type(code) ~= "string" or #code < 200 then
		return nil, "Пустой или слишком короткий файл скрипта"
	end
	local low = code:sub(1, 64):lower()
	if low:find("^%s*<") or low:find("^%s*404:") then
		return nil, "Получена страница ошибки вместо скрипта"
	end
	return loadstring(code)
