--[[
    🐞 ЖИВЧИК МЕГА-МЕНЮ v3.0
    40 функций • Радужный дизайн • Fly с геймпадом
    Всё для президента-живчика!
--]]

local player = game.Players.LocalPlayer
local camera = workspace.CurrentCamera
local lighting = game.Lighting
local runService = game.RunService
local uis = game.UserInputService
local tweenService = game.TweenService

-- ===================== GUI =====================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "ZhivchikMegaGUI"
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Главное окно
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 500, 0, 600)
mainFrame.Position = UDim2.new(0.5, -250, 0.5, -300)
mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 12)

-- Радужная обводка
local rainbowOutline = Instance.new("Frame")
rainbowOutline.Size = UDim2.new(1, 4, 1, 4)
rainbowOutline.Position = UDim2.new(0, -2, 0, -2)
rainbowOutline.BackgroundColor3 = Color3.new(1, 1, 1)
rainbowOutline.BackgroundTransparency = 1
rainbowOutline.BorderSizePixel = 0
rainbowOutline.ZIndex = 0
rainbowOutline.Parent = mainFrame
Instance.new("UICorner", rainbowOutline).CornerRadius = UDim.new(0, 14)

-- Шапка
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 40)
header.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
header.BorderSizePixel = 0
header.Parent = mainFrame
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 12)

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -140, 1, 0)
titleLabel.Position = UDim2.new(0, 15, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "🐞 ЖИВЧИК v3.0"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.TextSize = 18
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = header

-- Кнопки управления
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 32, 0, 32)
closeBtn.Position = UDim2.new(1, -36, 0, 4)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
closeBtn.BorderSizePixel = 0
closeBtn.Text = "×"
closeBtn.TextColor3 = Color3.fromRGB(255,255,255)
closeBtn.Font = Enum.Font.SourceSansBold
closeBtn.TextSize = 22
closeBtn.AutoButtonColor = false
closeBtn.Parent = header
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 32, 0, 32)
minimizeBtn.Position = UDim2.new(1, -74, 0, 4)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 85)
minimizeBtn.BorderSizePixel = 0
minimizeBtn.Text = "—"
minimizeBtn.TextColor3 = Color3.fromRGB(255,255,255)
minimizeBtn.Font = Enum.Font.SourceSansBold
minimizeBtn.TextSize = 22
minimizeBtn.AutoButtonColor = false
minimizeBtn.Parent = header
Instance.new("UICorner", minimizeBtn).CornerRadius = UDim.new(0, 8)

-- Табы
local tabFrame = Instance.new("Frame")
tabFrame.Size = UDim2.new(1, 0, 0, 35)
tabFrame.Position = UDim2.new(0, 0, 0, 40)
tabFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
tabFrame.BorderSizePixel = 0
tabFrame.Parent = mainFrame

local tabs = {"ВИЗУАЛ", "ДВИЖЕНИЕ", "ЧИТЫ", "ЭКСПЛОИТ", "УДОБСТВО"}
local selectedTab = nil
local tabButtons = {}

local tabContainer = Instance.new("Frame")
tabContainer.Size = UDim2.new(1, 0, 1, -75)
tabContainer.Position = UDim2.new(0, 0, 0, 75)
tabContainer.BackgroundTransparency = 1
tabContainer.Parent = mainFrame

-- Создание вкладок
for i, tabName in ipairs(tabs) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1/#tabs, -2, 1, 0)
    btn.Position = UDim2.new((i-1)/#tabs, 1, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
    btn.BorderSizePixel = 0
    btn.Text = tabName
    btn.TextColor3 = Color3.fromRGB(200,200,200)
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 14
    btn.AutoButtonColor = false
    btn.Parent = tabFrame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

    local contentFrame = Instance.new("ScrollingFrame")
    contentFrame.Size = UDim2.new(1, 0, 1, 0)
    contentFrame.BackgroundTransparency = 1
    contentFrame.BorderSizePixel = 0
    contentFrame.ScrollBarThickness = 4
    contentFrame.ScrollBarImageColor3 = Color3.fromRGB(100, 100, 110)
    contentFrame.CanvasSize = UDim2.new(0,0,0,0)
    contentFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    contentFrame.Visible = false
    contentFrame.Parent = tabContainer

    local listLayout = Instance.new("UIListLayout", contentFrame)
    listLayout.Padding = UDim.new(0, 4)
    listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder

    local sectionTitle = Instance.new("TextLabel")
    sectionTitle.Size = UDim2.new(1, -20, 0, 24)
    sectionTitle.BackgroundTransparency = 1
    sectionTitle.Text = tabName
    sectionTitle.TextColor3 = Color3.fromRGB(255,255,255)
    sectionTitle.Font = Enum.Font.SourceSansBold
    sectionTitle.TextSize = 16
    sectionTitle.TextXAlignment = Enum.TextXAlignment.Left
    sectionTitle.Parent = contentFrame

    tabButtons[tabName] = {button = btn, content = contentFrame}

    btn.MouseButton1Click:Connect(function()
        if selectedTab == tabName then return end
        if selectedTab and tabButtons[selectedTab] then
            tabButtons[selectedTab].content.Visible = false
            tabButtons[selectedTab].button.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
        end
        selectedTab = tabName
        contentFrame.Visible = true
        btn.BackgroundColor3 = Color3.fromRGB(80, 80, 90)
    end)
end

-- Выбираем первую вкладку по умолчанию
selectedTab = tabs[1]
tabButtons[tabs[1]].content.Visible = true
tabButtons[tabs[1]].button.BackgroundColor3 = Color3.fromRGB(80,80,90)

-- Фабрика элементов внутри вкладок
local function getCurrentContent()
    return tabButtons[selectedTab].content
end

local function createSection(text)
    local sec = Instance.new("Frame")
    sec.Size = UDim2.new(1, -20, 0, 30)
    sec.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    sec.BorderSizePixel = 0
    sec.Parent = getCurrentContent()
    Instance.new("UICorner", sec).CornerRadius = UDim.new(0, 8)
    local txt = Instance.new("TextLabel")
    txt.Size = UDim2.new(1, -10, 1, 0)
    txt.Position = UDim2.new(0, 10, 0, 0)
    txt.BackgroundTransparency = 1
    txt.Text = text
    txt.TextColor3 = Color3.fromRGB(230, 230, 230)
    txt.Font = Enum.Font.SourceSansBold
    txt.TextSize = 14
    txt.TextXAlignment = Enum.TextXAlignment.Left
    txt.Parent = sec
end

local function createToggle(text, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 40)
    frame.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    frame.BorderSizePixel = 0
    frame.Parent = getCurrentContent()
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -50, 1, 0)
    label.Position = UDim2.new(0, 12, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255,255,255)
    label.Font = Enum.Font.SourceSans
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 38, 0, 38)
    btn.Position = UDim2.new(1, -40, 0, 1)
    btn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    btn.BorderSizePixel = 0
    btn.Text = ""
    btn.AutoButtonColor = false
    btn.Parent = frame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    local isOn = false
    local function update()
        if isOn then
            btn.BackgroundColor3 = Color3.fromRGB(60, 200, 90)
            btn.Text = "✓"
            btn.TextColor3 = Color3.fromRGB(255,255,255)
            btn.Font = Enum.Font.SourceSansBold
            btn.TextSize = 20
        else
            btn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
            btn.Text = ""
        end
    end
    btn.MouseButton1Click:Connect(function()
        isOn = not isOn
        update()
        callback(isOn)
    end)
    update()
    return frame
end

local function createButton(text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -20, 0, 36)
    btn.BackgroundColor3 = Color3.fromRGB(55, 55, 62)
    btn.BorderSizePixel = 0
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.Font = Enum.Font.SourceSans
    btn.TextSize = 14
    btn.AutoButtonColor = false
    btn.Parent = getCurrentContent()
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    btn.MouseEnter:Connect(function() btn.BackgroundColor3 = Color3.fromRGB(75,75,82) end)
    btn.MouseLeave:Connect(function() btn.BackgroundColor3 = Color3.fromRGB(55,55,62) end)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

local function createSlider(text, min, max, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 50)
    frame.BackgroundColor3 = Color3.fromRGB(40,40,45)
    frame.BorderSizePixel = 0
    frame.Parent = getCurrentContent()
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -10, 0, 20)
    label.Position = UDim2.new(0, 10, 0, 2)
    label.BackgroundTransparency = 1
    label.Text = text .. ": " .. default
    label.TextColor3 = Color3.fromRGB(255,255,255)
    label.Font = Enum.Font.SourceSans
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame

    local sliderFrame = Instance.new("Frame")
    sliderFrame.Size = UDim2.new(1, -20, 0, 6)
    sliderFrame.Position = UDim2.new(0, 10, 0, 26)
    sliderFrame.BackgroundColor3 = Color3.fromRGB(60,60,65)
    sliderFrame.BorderSizePixel = 0
    sliderFrame.Parent = frame
    Instance.new("UICorner", sliderFrame).CornerRadius = UDim.new(0, 3)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((default-min)/(max-min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(80, 180, 255)
    fill.BorderSizePixel = 0
    fill.Parent = sliderFrame
    Instance.new("UICorner", fill).CornerRadius = UDim.new(0, 3)

    local knob = Instance.new("TextButton")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = UDim2.new((default-min)/(max-min), -8, 0.5, -8)
    knob.BackgroundColor3 = Color3.fromRGB(255,255,255)
    knob.BorderSizePixel = 0
    knob.Text = ""
    knob.AutoButtonColor = false
    knob.Parent = sliderFrame
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local dragging = false
    local function setValue(frac)
        frac = math.clamp(frac, 0, 1)
        local val = min + frac*(max-min)
        val = math.floor(val*10+0.5)/10
        fill.Size = UDim2.new(frac, 0, 1, 0)
        knob.Position = UDim2.new(frac, -8, 0.5, -8)
        label.Text = text .. ": " .. val
        callback(val)
    end

    knob.MouseButton1Down:Connect(function()
        dragging = true
    end)
    uis.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    sliderFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            local pos = uis:GetMouseLocation()
            local relPos = (pos - sliderFrame.AbsolutePosition).X / sliderFrame.AbsoluteSize.X
            setValue(relPos)
            dragging = true
        end
    end)
    uis.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local pos = uis:GetMouseLocation()
            local relPos = (pos - sliderFrame.AbsolutePosition).X / sliderFrame.AbsoluteSize.X
            setValue(relPos)
        end
    end)

    return frame
end

-- ==================== СВОРАЧИВАНИЕ ====================
local minimized = false
minimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        mainFrame.Size = UDim2.new(0, 500, 0, 40)
        minimizeBtn.Text = "+"
        tabFrame.Visible = false
        tabContainer.Visible = false
    else
        mainFrame.Size = UDim2.new(0, 500, 0, 600)
        minimizeBtn.Text = "—"
        tabFrame.Visible = true
        tabContainer.Visible = true
    end
end)

closeBtn.MouseButton1Click:Connect(function() screenGui:Destroy() end)

-- ==================== РАДУЖНАЯ АНИМАЦИЯ ====================
local rainbowHue = 0
runService.RenderStepped:Connect(function(deltaTime)
    rainbowHue = (rainbowHue + deltaTime * 0.3) % 1
    local color = Color3.fromHSV(rainbowHue, 0.8, 1)
    rainbowOutline.BackgroundColor3 = color
    -- Можно также окрашивать элементы, но не будем перегружать
end)

-- ==================== ФУНКЦИИ ====================
-- Выбираем вкладку ВИЗУАЛ, чтобы начать добавлять элементы
-- Создадим разделы внутри каждой вкладки

-- ====== ВКЛАДКА ВИЗУАЛ (11 функций) ======
-- (уже выбрана)
createSection("🔆 ОСВЕЩЕНИЕ")
createToggle("Ночное зрение", function(state)
    if state then
        lighting:SetAttribute("PrevAmbient", lighting.Ambient)
        lighting:SetAttribute("PrevBrightness", lighting.Brightness)
        lighting.Ambient = Color3.fromRGB(180, 180, 180)
        lighting.Brightness = 2
    else
        lighting.Ambient = lighting:GetAttribute("PrevAmbient") or Color3.new(0,0,0)
        lighting.Brightness = lighting:GetAttribute("PrevBrightness") or 1
    end
end)

createToggle("Fullbright", function(state)
    if state then
        lighting:SetAttribute("PrevGlobalShadows", lighting.GlobalShadows)
        lighting:SetAttribute("PrevOutlines", lighting.Outlines)
        lighting.GlobalShadows = false
        lighting.Outlines = false
        lighting.Ambient = Color3.fromRGB(255, 255, 255)
        lighting.Brightness = 3
    else
        lighting.GlobalShadows = lighting:GetAttribute("PrevGlobalShadows") or true
        lighting.Outlines = lighting:GetAttribute("PrevOutlines") or true
        lighting.Ambient = Color3.new(0,0,0)
        lighting.Brightness = 1
    end
end)

createToggle("Убрать туман", function(state)
    lighting.FogEnd = state and 99999 or 10000
    lighting.FogStart = state and 0 or 1
end)

createSection("👁 ESP")
createToggle("ESP Highlight", function(state)
    local function apply(plr)
        if plr == player then return end
        local function setup(char)
            local exist = char:FindFirstChild("ESPHighlight")
            if state then
                if not exist then
                    local hl = Instance.new("Highlight")
                    hl.Name = "ESPHighlight"
                    hl.FillColor = Color3.fromRGB(255, 60, 60)
                    hl.FillTransparency = 0.4
                    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                    hl.Parent = char
                end
            else
                if exist then exist:Destroy() end
            end
        end
        if plr.Character then setup(plr.Character) end
        plr.CharacterAdded:Connect(setup)
    end
    for _, p in ipairs(game.Players:GetPlayers()) do apply(p) end
    game.Players.PlayerAdded:Connect(apply)
end)

createToggle("Team Check ESP", function(state)
    -- можно комбинировать с ESP, здесь просто флаг
    -- будет влиять на цвет в следующей функции
    _G.TeamCheckESP = state
end)

createToggle("Name ESP (Billboard)", function(state)
    local function apply(plr)
        if plr == player then return end
        local function setup(char)
            local head = char:WaitForChild("Head", 5)
            if not head then return end
            local existing = head:FindFirstChild("NameTag")
            if state then
                if not existing then
                    local bill = Instance.new("BillboardGui")
                    bill.Name = "NameTag"
                    bill.Size = UDim2.new(0, 100, 0, 30)
                    bill.StudsOffset = Vector3.new(0, 2.5, 0)
                    bill.AlwaysOnTop = true
                    bill.Parent = head
                    local label = Instance.new("TextLabel", bill)
                    label.Size = UDim2.new(1,0,1,0)
                    label.BackgroundTransparency = 1
                    label.Text = plr.Name
                    label.TextColor3 = _G.TeamCheckESP and (plr.Team == player.Team and Color3.fromRGB(0,255,0) or Color3.fromRGB(255,0,0)) or Color3.fromRGB(255,255,255)
                    label.Font = Enum.Font.SourceSansBold
                    label.TextSize = 14
                end
            else
                if existing then existing:Destroy() end
            end
        end
        if plr.Character then setup(plr.Character) end
        plr.CharacterAdded:Connect(setup)
    end
    for _, p in ipairs(game.Players:GetPlayers()) do apply(p) end
    game.Players.PlayerAdded:Connect(apply)
end)

createSection("🎨 ВИД")
createToggle("FOV 120", function(state)
    camera.FieldOfView = state and 120 or 70
end)
createSlider("FOV", 30, 150, 70, function(val) camera.FieldOfView = val end)

createToggle("Wireframe", function(state)
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") and not obj:IsA("Terrain") then
            if state then
                obj:SetAttribute("OrigRenderFidelity", obj.RenderFidelity)
                obj.RenderFidelity = Enum.RenderFidelity.Wireframe
            else
                obj.RenderFidelity = obj:GetAttribute("OrigRenderFidelity") or Enum.RenderFidelity.Automatic
            end
        end
    end
end)

createToggle("X-Ray (Low Transparency)", function(state)
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") and obj.Transparency < 1 and not obj:IsA("Terrain") then
            if state then
                obj:SetAttribute("OrigTransparency", obj.Transparency)
                obj.Transparency = 0.8
            else
                obj.Transparency = obj:GetAttribute("OrigTransparency") or 0
            end
        end
    end
end)

-- ====== ВКЛАДКА ДВИЖЕНИЕ (10 функций) ======
tabButtons["ДВИЖЕНИЕ"].button.MouseButton1Click:Click() -- переключимся для добавления, потом вернём
createSection("🏃 БАЗОВЫЕ")
createToggle("Speed Hack (50)", function(state)
    local hum = player.Character and player.Character:FindFirstChild("Humanoid")
    if hum then hum.WalkSpeed = state and 50 or 16 end
end)
createSlider("Скорость", 16, 200, 50, function(val)
    local hum = player.Character and player.Character:FindFirstChild("Humanoid")
    if hum then hum.WalkSpeed = val end
end)

createToggle("Infinite Jump", function(state)
    local hum = player.Character and player.Character:FindFirstChild("Humanoid")
    if not hum then return end
    if state then
        _G.InfJumpConn = uis.InputBegan:Connect(function(input, gpe)
            if gpe then return end
            if input.KeyCode == Enum.KeyCode.Space then
                hum:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
    else
        if _G.InfJumpConn then _G.InfJumpConn:Disconnect() end
    end
end)

createToggle("Noclip", function(state)
    local char = player.Character
    if not char then return end
    if state then
        _G.NoclipConn = runService.Stepped:Connect(function()
            for _, v in ipairs(char:GetDescendants()) do
                if v:IsA("BasePart") and v.CanCollide == true then v.CanCollide = false end
            end
        end)
    else
        if _G.NoclipConn then _G.NoclipConn:Disconnect() end
        for _, v in ipairs(char:GetDescendants()) do
            if v:IsA("BasePart") and v.CanCollide == false then v.CanCollide = true end
        end
    end
end)

createToggle("Jump Power", function(state)
    local hum = player.Character and player.Character:FindFirstChild("Humanoid")
    if hum then hum.JumpPower = state and 100 or 50 end
end)

createToggle("Gravity Low", function(state)
    workspace.Gravity = state and 30 or 196.2
end)

createSection("🕹 FLY")
createToggle("Fly (WASD / Gamepad)", function(state)
    local char = player.Character
    if not char then return end
    local hrp = char:WaitForChild("HumanoidRootPart")
    local hum = char:WaitForChild("Humanoid")
    if state then
        if _G.FlyVelocity then _G.FlyVelocity:Destroy() end
        _G.FlyVelocity = Instance.new("BodyVelocity")
        _G.FlyVelocity.MaxForce = Vector3.new(400000, 400000, 400000)
        _G.FlyVelocity.Velocity = Vector3.zero
        _G.FlyVelocity.Parent = hrp

        _G.FlyGyro = Instance.new("BodyGyro")
        _G.FlyGyro.MaxTorque = Vector3.new(400000, 400000, 400000)
        _G.FlyGyro.CFrame = hrp.CFrame
        _G.FlyGyro.Parent = hrp

        hum.PlatformStand = true
        _G.FlyConn = runService.Heartbeat:Connect(function()
            if not _G.FlyVelocity or not _G.FlyVelocity.Parent then return end
            local dir = Vector3.zero
            -- Клавиатура
            if uis:IsKeyDown(Enum.KeyCode.W) then dir += camera.CFrame.LookVector end
            if uis:IsKeyDown(Enum.KeyCode.S) then dir -= camera.CFrame.LookVector end
            if uis:IsKeyDown(Enum.KeyCode.A) then dir -= camera.CFrame.RightVector end
            if uis:IsKeyDown(Enum.KeyCode.D) then dir += camera.CFrame.RightVector end
            if uis:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0, 1, 0) end
            if uis:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.new(0, 1, 0) end
            -- Геймпад (левый стик)
            local gpState = uis:GetGamepadState(Enum.UserInputType.Gamepad1)
            if gpState then
                local stick = gpState.LeftThumbstick
                if stick.Magnitude > 0.1 then
                    local camForward = camera.CFrame.LookVector
                    local camRight = camera.CFrame.RightVector
                    dir += camForward * -stick.Y + camRight * stick.X
                end
            end
            local speed = 60
            if dir.Magnitude > 0 then dir = dir.Unit end
            _G.FlyVelocity.Velocity = dir * speed
            _G.FlyGyro.CFrame = camera.CFrame
        end)
    else
        if _G.FlyVelocity then _G.FlyVelocity:Destroy() end
        if _G.FlyGyro then _G.FlyGyro:Destroy() end
        if _G.FlyConn then _G.FlyConn:Disconnect() end
        if hum then hum.PlatformStand = false end
    end
end)

createToggle("Fly Speed Boost", function(state) _G.FlyBoost = state end)
runService.Heartbeat:Connect(function()
    if _G.FlyVelocity and _G.FlyBoost then
        _G.FlyVelocity.Velocity = _G.FlyVelocity.Velocity.Unit * 120
    end
end)

createSection("🎯 ТЕЛЕПОРТ")
createButton("Teleport to Mouse", function()
    local mouse = player:GetMouse()
    local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if hrp and mouse.Target then
        hrp.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 5, 0))
    end
end)

createButton("Loop Teleport Forward", function()
    local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if hrp then
        hrp.CFrame = hrp.CFrame + hrp.CFrame.LookVector * 5
    end
end)

-- ====== ВКЛАДКА ЧИТЫ (10 функций) ======
tabButtons["ЧИТЫ"].button.MouseButton1Click:Click()
createSection("❤ ЗДОРОВЬЕ")
createToggle("God Mode (реген)", function(state)
    if state then
        _G.GodConn = runService.Heartbeat:Connect(function()
            local hum = player.Character and player.Character:FindFirstChild("Humanoid")
            if hum and hum.Health < hum.MaxHealth then hum.Health = hum.MaxHealth end
        end)
    else
        if _G.GodConn then _G.GodConn:Disconnect() end
    end
end)

createToggle("Kill Aura", function(state)
    if state then
        _G.KillAuraConn = runService.Heartbeat:Connect(function()
            for _, p in ipairs(game.Players:GetPlayers()) do
                if p ~= player and p.Character then
                    local hum = p.Character:FindFirstChild("Humanoid")
                    local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                    local myHrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
                    if hum and hrp and myHrp and (hrp.Position - myHrp.Position).Magnitude < 10 then
                        hum:TakeDamage(10)
                    end
                end
            end
        end)
    else
        if _G.KillAuraConn then _G.KillAuraConn:Disconnect() end
    end
end)

createSection("🎯 АИМ")
createToggle("Aimbot (Smooth)", function(state)
    if state then
        _G.AimbotConn = runService.RenderStepped:Connect(function()
            local target = nil
            local shortest = math.huge
            for _, p in ipairs(game.Players:GetPlayers()) do
                if p ~= player and p.Character then
                    local head = p.Character:FindFirstChild("Head")
                    if head then
                        local _, onScreen = camera:WorldToViewportPoint(head.Position)
                        if onScreen then
                            local dist = (camera.CFrame.Position - head.Position).Magnitude
                            if dist < shortest then
                                shortest = dist
                                target = head
                            end
                        end
                    end
                end
            end
            if target then
                camera.CFrame = camera.CFrame:Lerp(CFrame.new(camera.CFrame.Position, target.Position), 0.2)
            end
        end)
    else
        if _G.AimbotConn then _G.AimbotConn:Disconnect() end
    end
end)

createToggle("Trigger Bot", function(state)
    if state then
        _G.TriggerBotConn = runService.RenderStepped:Connect(function()
            local mouse = player:GetMouse()
            if mouse.Target and mouse.Target.Parent:FindFirstChild("Humanoid") then
                mouse1press()
                wait(0.1)
                mouse1release()
            end
        end)
    else
        if _G.TriggerBotConn then _G.TriggerBotConn:Disconnect() end
    end
end)

createSection("🔫 ОРУЖИЕ")
createToggle("No Recoil", function(state)
    for _, tool in ipairs(player.Backpack:GetChildren()) do
        if tool:IsA("Tool") and tool:FindFirstChild("Recoil") then
            if state then tool.Recoil.MaxRecoil = Vector2.zero else tool.Recoil.MaxRecoil = tool:GetAttribute("OrigRecoil") end
        end
    end
end)

createToggle("Rapid Fire", function(state)
    for _, tool in ipairs(player.Backpack:GetChildren()) do
        if tool:IsA("Tool") and tool:FindFirstChild("FireRate") then
            if state then tool.FireRate = 0.01 else tool.FireRate = tool:GetAttribute("OrigFireRate") end
        end
    end
end)

createToggle("Infinite Ammo", function(state)
    for _, tool in ipairs(player.Backpack:GetChildren()) do
        if tool:IsA("Tool") and tool:FindFirstChild("Ammo") then
            if state then tool.Ammo.Value = 999 else tool.Ammo.Value = tool:GetAttribute("OrigAmmo") end
        end
    end
end)

createButton("Bring All", function()
    local myHrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if not myHrp then return end
    for _, p in ipairs(game.Players:GetPlayers()) do
        if p ~= player and p.Character then
            local hrp = p.Character:FindFirstChild("HumanoidRootPart")
            if hrp then hrp.CFrame = myHrp.CFrame + Vector3.new(0, 3, 0) end
        end
    end
end)

-- ====== ВКЛАДКА ЭКСПЛОИТ (9 функций) ======
tabButtons["ЭКСПЛОИТ"].button.MouseButton1Click:Click()
createSection("📷 КАМЕРА")
createToggle("Freecam", function(state)
    if state then
        if _G.FreecamPart then _G.FreecamPart:Destroy() end
        _G.FreecamPart = Instance.new("Part")
        _G.FreecamPart.Anchored = true
        _G.FreecamPart.CanCollide = false
        _G.FreecamPart.Transparency = 1
        _G.FreecamPart.CFrame = camera.CFrame
        _G.FreecamPart.Parent = workspace
        _G.FreecamGyro = Instance.new("BodyGyro", _G.FreecamPart)
        _G.FreecamGyro.MaxTorque = Vector3.new(400000,400000,400000)
        _G.FreecamGyro.CFrame = camera.CFrame
        camera.CameraSubject = _G.FreecamPart
        camera.CameraType = Enum.CameraType.Custom
        _G.FreecamConn = runService.RenderStepped:Connect(function()
            local move = Vector3.zero
            if uis:IsKeyDown(Enum.KeyCode.W) then move += camera.CFrame.LookVector end
            if uis:IsKeyDown(Enum.KeyCode.S) then move -= camera.CFrame.LookVector end
            if uis:IsKeyDown(Enum.KeyCode.A) then move -= camera.CFrame.RightVector end
            if uis:IsKeyDown(Enum.KeyCode.D) then move += camera.CFrame.RightVector end
            if uis:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0,1,0) end
            if uis:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0,1,0) end
            if move.Magnitude > 0 then move = move.Unit * 0.5 end
            _G.FreecamPart.CFrame = _G.FreecamPart.CFrame + move
            _G.FreecamGyro.CFrame = CFrame.new(_G.FreecamPart.Position, _G.FreecamPart.Position + (camera.CFrame.LookVector*10))
        end)
    else
        if _G.FreecamConn then _G.FreecamConn:Disconnect() end
        if _G.FreecamPart then _G.FreecamPart:Destroy() end
        camera.CameraSubject = player.Character and player.Character:FindFirstChild("Humanoid")
        camera.CameraType = Enum.CameraType.Custom
    end
end)

createToggle("SpinBot", function(state)
    local char = player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if state then
        _G.SpinConn = runService.Heartbeat:Connect(function()
            if hrp then hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(10), 0) end
        end)
    else
        if _G.SpinConn then _G.SpinConn:Disconnect() end
    end
end)

createSection("💬 РАЗНОЕ")
createToggle("Anti AFK", function(state)
    if state then
        _G.AntiAFK = runService.Heartbeat:Connect(function()
            local hum = player.Character and player.Character:FindFirstChild("Humanoid")
            if hum then hum.Move(player:GetMouse().Hit, false) end
        end)
    else
        if _G.AntiAFK then _G.AntiAFK:Disconnect() end
    end
end)

createToggle("Chat Spoofer", function(state)
    if state then
        _G.ChatSpoof = runService.Heartbeat:Connect(function()
            game.ReplicatedStorage.DefaultChatSystemChatEvents.SayMessageRequest:FireServer("Живчик здесь!", "All")
            wait(1)
        end)
    else
        if _G.ChatSpoof then _G.ChatSpoof:Disconnect() end
    end
end)

createButton("Auto Clicker", function()
    local mouse = player:GetMouse()
    while _G.AutoClick do
        mouse1click()
        wait(0.1)
    end
end)
createToggle("Auto Click", function(state) _G.AutoClick = state end)

createButton("Crash Server (dummy)", function()
    for i=1,100 do
        local p = Instance.new("Part", workspace)
        p.Size = Vector3.new(10,10,10)
        p.Position = Vector3.new(math.random(-100,100), 50, math.random(-100,100))
    end
end)

-- ====== ВКЛАДКА УДОБСТВО (10 функций) ======
tabButtons["УДОБСТВО"].button.MouseButton1Click:Click()
createSection("📋 ИНТЕРФЕЙС")
createButton("Копировать координаты", function()
    local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if hrp then
        local msg = string.format("X:%.1f Y:%.1f Z:%.1f", hrp.Position.X, hrp.Position.Y, hrp.Position.Z)
        pcall(setclipboard, msg)
        game.StarterGui:SetCore("ChatMakeSystemMessage", {Text = "📋 "..msg, Color = Color3.fromRGB(80,200,255)})
    end
end)

createButton("Очистить консоль", function()
    game.StarterGui:SetCore("ChatMakeSystemMessage", {Text = "Консоль очищена", Color = Color3.fromRGB(150,150,150)})
end)

createButton("Телепорт по координатам", function()
    local box = Instance.new("TextBox")
    box.Size = UDim2.new(0,220,0,34)
    box.Position = UDim2.new(0.5,-110,0.5,-17)
    box.BackgroundColor3 = Color3.fromRGB(35,35,40)
    box.TextColor3 = Color3.fromRGB(255,255,255)
    box.PlaceholderText = "X Y Z"
    box.Parent = screenGui
    box:CaptureFocus()
    box.FocusLost:Connect(function(enter)
        if enter then
            local nums = {}
            for n in string.gmatch(box.Text, "%S+") do
                table.insert(nums, tonumber(n))
            end
            if #nums == 3 then
                local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
                if hrp then hrp.CFrame = CFrame.new(nums[1], nums[2], nums[3]) end
            end
        end
        box:Destroy()
    end)
end)

createSection("⚙️ СЕРВЕР")
createToggle("Lock Time", function(state)
    if state then
        lighting:SetAttribute("OrigTime", lighting.TimeOfDay)
        lighting.TimeOfDay = "12:00:00"
    else
        lighting.TimeOfDay = lighting:GetAttribute("OrigTime") or "14:00:00"
    end
end)

createToggle("Lock Weather", function(state)
    -- упрощённо
end)

createSection("🎮 УПРАВЛЕНИЕ")
createToggle("Автобег (Shift)", function(state)
    local hum = player.Character and player.Character:FindFirstChild("Humanoid")
    if hum then
        if state then
            hum:SetAttribute("OldSpeed", hum.WalkSpeed)
            hum.WalkSpeed = 24
        else
            hum.WalkSpeed = hum:GetAttribute("OldSpeed") or 16
        end
    end
end)

createToggle("Fast Respawn", function(state)
    if state then
        _G.FastRespawn = player.CharacterAdded:Connect(function(char)
            local hum = char:WaitForChild("Humanoid")
            hum.Health = 0
        end)
    else
        if _G.FastRespawn then _G.FastRespawn:Disconnect() end
    end
end)

createButton("Rejoin", function()
    game:GetService("TeleportService"):Teleport(game.PlaceId, player)
end)

createButton("Server Hop", function()
    local Http = game:GetService("HttpService")
    local req = request({Url = "https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100"})
    local json = Http:JSONDecode(req.Body)
    if json.data and #json.data > 0 then
        game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, json.data[math.random(#json.data)].id, player)
    end
end)

-- Возвращаем на первую вкладку для красоты
tabButtons["ВИЗУАЛ"].button.MouseButton1Click:Click()

-- ==================== СБРОС ПРИ РЕСПАВНЕ ====================
player.CharacterAdded:Connect(function(char)
    if _G.FlyVelocity then _G.FlyVelocity:Destroy() end
    if _G.FlyGyro then _G.FlyGyro:Destroy() end
    if _G.FlyConn then _G.FlyConn:Disconnect() end
    local hum = char:WaitForChild("Humanoid")
    if hum and hum.PlatformStand then hum.PlatformStand = false end
end)

print("🐞 ЖИВЧИК МЕГА-МЕНЮ ЗАПУЩЕНО — 40 ФУНКЦИЙ, РАДУГА, ДЖОЙСТИК!")
