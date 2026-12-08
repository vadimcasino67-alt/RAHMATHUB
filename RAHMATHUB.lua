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
		BackgroundTransparency = 0.85,
	}):Play()
end
 
for _ = 1, 6 do
	createShape()
end
 
-- 中央卡片
local card = Instance.new("Frame")
card.Size = UDim2.new(0, 460, 0, 240)
card.Position = UDim2.new(0.5, 0, 0.5, 0)
card.AnchorPoint = Vector2.new(0.5, 0.5)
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
cardStroke.Color = Color3.fromRGB(255, 0, 0)
cardStroke.Transparency = 0.2
cardStroke.Parent = card
 
-- 标题
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 0, 70)
titleLabel.Position = UDim2.new(0, 0, 0, 20)
titleLabel.BackgroundTransparency = 1
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextStrokeTransparency = 0.4
titleLabel.TextStrokeColor3 = Color3.fromRGB(255, 0, 0)
titleLabel.TextSize = 40
titleLabel.Font = Enum.Font.GothamBlack
titleLabel.Text = "RAHMATHUB"
titleLabel.ZIndex = 3
titleLabel.Parent = card
 
local subtitleLabel = Instance.new("TextLabel")
subtitleLabel.Size = UDim2.new(1, 0, 0, 24)
subtitleLabel.Position = UDim2.new(0, 0, 0, 88)
subtitleLabel.BackgroundTransparency = 1
subtitleLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
subtitleLabel.TextSize = 18
subtitleLabel.Font = Enum.Font.Gotham
subtitleLabel.Text = "by RAHMAT"
subtitleLabel.ZIndex = 3
subtitleLabel.Parent = card
 
-- 状态文字
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -40, 0, 44)
statusLabel.Position = UDim2.new(0, 20, 0, 124)
statusLabel.BackgroundTransparency = 1
statusLabel.TextColor3 = COLORS.TextDefault
statusLabel.TextSize = 20
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextWrapped = true
statusLabel.Text = "Проверка версии..."
statusLabel.TextTransparency = 1
statusLabel.ZIndex = 3
statusLabel.Parent = card
 
-- 进度条
local barBack = Instance.new("Frame")
barBack.Size = UDim2.new(1, -80, 0, 8)
barBack.Position = UDim2.new(0, 40, 0, 186)
barBack.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
barBack.BorderSizePixel = 0
barBack.ZIndex = 3
barBack.Parent = card
 
local barBackCorner = Instance.new("UICorner")
barBackCorner.CornerRadius = UDim.new(1, 0)
barBackCorner.Parent = barBack
 
local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
barFill.BorderSizePixel = 0
barFill.ZIndex = 3
barFill.Parent = barBack
 
local barFillCorner = Instance.new("UICorner")
barFillCorner.CornerRadius = UDim.new(1, 0)
barFillCorner.Parent = barFill
 
local function setStatus(msg)
	statusLabel.Text = msg
end
 
statusLabel.Text = "Проверка версии..."
 
-- 彩虹流光：标题、描边、进度条一起循环变色
local rainbowConnection = RunService.RenderStepped:Connect(function()
	local hue = (tick() * 0.35) % 1
	local color = Color3.fromHSV(hue, 1, 1)
	titleLabel.TextColor3 = color
	titleLabel.TextStrokeColor3 = color
	cardStroke.Color = color
	barFill.BackgroundColor3 = color
end)
 
-- 进度条循环动画（纯装饰，加载完成后随界面销毁）
task.spawn(function()
	while barFill.Parent do
		local grow = TweenService:Create(barFill, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = UDim2.new(1, 0, 1, 0) })
		grow:Play()
		grow.Completed:Wait()
		local shrink = TweenService:Create(barFill, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Size = UDim2.new(0, 0, 1, 0) })
		shrink:Play()
		shrink.Completed:Wait()
	end
end)
 
TweenService:Create(mainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 0.15 }):Play()
TweenService:Create(statusLabel, TweenInfo.new(0.2), { TextTransparency = 0 }):Play()
 
local BASE_DIR = "RAHMATHUB"
local LOCAL_SCRIPT = BASE_DIR .. "/rahmathub.lua"
local LOCAL_VERSION = BASE_DIR .. "/version.txt"
-- 如需指向你自己的仓库，改下面两行即可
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
end
 
local hasFS = isfolder and makefolder and isfile and readfile and writefile
 
local success, result = pcall(function()
	setStatus("Проверка версии...")
 
	local remoteRaw = fetchUrl(VERSION_URL)
	local remoteVer = trimVersion(remoteRaw)
 
	if hasFS then
		if not isfolder(BASE_DIR) then
			pcall(makefolder, BASE_DIR)
		end
 
		local hasLocalScript = isfile(LOCAL_SCRIPT)
		local localVer = nil
		if isfile(LOCAL_VERSION) then
			local okVer, rawVer = pcall(readfile, LOCAL_VERSION)
			if okVer then
				localVer = trimVersion(rawVer)
			end
		end
 
		if remoteVer and hasLocalScript and localVer == remoteVer then
			local okRead, cachedCode = pcall(readfile, LOCAL_SCRIPT)
			local cachedFn = okRead and compileScript(cachedCode) or nil
			if cachedFn then
				setStatus("Запуск (" .. remoteVer .. ")...")
				return cachedFn()
			end
		end
 
		if remoteVer then
			if hasLocalScript then
				if localVer and localVer ~= "" then
					setStatus("Обновление (" .. localVer .. " -> " .. remoteVer .. ")...")
				else
					setStatus("Обновление (" .. remoteVer .. ")...")
				end
			else
				setStatus("Скачивание (" .. remoteVer .. ")...")
			end
 
			local newCode = fetchUrl(SCRIPT_URL, remoteVer)
			local compiledFn, compileErr = compileScript(newCode)
			if compiledFn then
				if hasLocalScript and delfile then
					pcall(delfile, LOCAL_SCRIPT)
				end
				pcall(writefile, LOCAL_SCRIPT, newCode)
				pcall(writefile, LOCAL_VERSION, remoteVer)
				setStatus("Запуск...")
				return compiledFn()
			elseif hasLocalScript then
				local okRead, cachedCode = pcall(readfile, LOCAL_SCRIPT)
				local fallbackFn = okRead and compileScript(cachedCode) or nil
				if fallbackFn then
					setStatus("Ошибка обновления, запуск кэша...")
					return fallbackFn()
				end
				error(compileErr or "Не удалось загрузить обновление")
			else
				error(compileErr or "Не удалось скачать скрипт")
			end
		else
			if hasLocalScript then
				local okRead, cachedCode = pcall(readfile, LOCAL_SCRIPT)
				local cachedFn = okRead and compileScript(cachedCode) or nil
				if cachedFn then
					setStatus("Офлайн-запуск" .. (localVer and (" (" .. localVer .. ")") or "") .. "...")
					return cachedFn()
				end
			end
 
			setStatus("Загрузка...")
			local directCode = fetchUrl(SCRIPT_URL)
			local directFn, directErr = compileScript(directCode)
			if not directFn then
				error(directErr or "Не удалось подключиться к GitHub")
			end
			pcall(writefile, LOCAL_SCRIPT, directCode)
			return directFn()
		end
	else
		setStatus("Загрузка" .. (remoteVer and (" (" .. remoteVer .. ")") or "") .. "...")
		local content = fetchUrl(SCRIPT_URL, remoteVer)
		local fn, compileErr = compileScript(content)
		if not fn then
			error(directErr or "Не удалось загрузить скрипт")
		end
		return fn()
	end
end)
 
if success then
	setStatus("Загружено успешно!")
else
	setStatus("Ошибка загрузки скрипта!")
	cardStroke.Color = Color3.fromRGB(255, 0, 0)
	warn("RahmatHub Loader Ошибка: " .. tostring(result))
end
 
task.wait(success and 0.45 or 1.8)
 
TweenService:Create(statusLabel, TweenInfo.new(0.25), { TextTransparency = 1 }):Play()
local fadeOut = TweenService:Create(mainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { BackgroundTransparency = 1 })
fadeOut:Play()
fadeOut.Completed:Connect(function()
	rainbowConnection:Disconnect()
	screenGui:Destroy()
end)
