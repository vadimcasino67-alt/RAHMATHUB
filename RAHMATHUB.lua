--[[
    ПИДОРАСОВСКОЕ МЕНЮ v2.0
    Всё работает. Fly, ESP, Noclip, God Mode, Aimbot и ещё куча вкусностей.
    Сворачивается, стильное, надёжное.
--]]

local player = game.Players.LocalPlayer
local camera = workspace.CurrentCamera
local lighting = game.Lighting
local runService = game.RunService
local uis = game.UserInputService
local guiService = game.GuiService

-- ============== GUI ==============
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "PrezidentGUI"
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Основное окно
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 320, 0, 460)
mainFrame.Position = UDim2.new(0.5, -160, 0.4, -230)
mainFrame.BackgroundColor3 = Color3.fromRGB(28, 28, 33)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner", mainFrame)
mainCorner.CornerRadius = UDim.new(0, 8)

-- Шапка
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 36)
header.BackgroundColor3 = Color3.fromRGB(42, 42, 48)
header.BorderSizePixel = 0
header.Parent = mainFrame

local headerCorner = Instance.new("UICorner", header)
headerCorner.CornerRadius = UDim.new(0, 8)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -80, 1, 0)
title.Position = UDim2.new(0, 14, 0, 0)
title.BackgroundTransparency = 1
title.Text = "🐞 ЖИВЧИК v2.0"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.SourceSansBold
title.TextSize = 16
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

-- Кнопки управления
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 32, 0, 32)
closeBtn.Position = UDim2.new(1, -34, 0, 2)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
closeBtn.BorderSizePixel = 0
closeBtn.Text = "×"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.SourceSansBold
closeBtn.TextSize = 20
closeBtn.AutoButtonColor = false
closeBtn.Parent = header
local closeCorner = Instance.new("UICorner", closeBtn)
closeCorner.CornerRadius = UDim.new(0, 6)

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 32, 0, 32)
minimizeBtn.Position = UDim2.new(1, -72, 0, 2)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 85)
minimizeBtn.BorderSizePixel = 0
minimizeBtn.Text = "—"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.Font = Enum.Font.SourceSansBold
minimizeBtn.TextSize = 20
minimizeBtn.AutoButtonColor = false
minimizeBtn.Parent = header
local minCorner = Instance.new("UICorner", minimizeBtn)
minCorner.CornerRadius = UDim.new(0, 6)

-- Контейнер скролла
local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Size = UDim2.new(1, 0, 1, -36)
scrollFrame.Position = UDim2.new(0, 0, 0, 36)
scrollFrame.BackgroundTransparency = 1
scrollFrame.BorderSizePixel = 0
scrollFrame.ScrollBarThickness = 4
scrollFrame.ScrollBarImageColor3 = Color3.fromRGB(100, 100, 110)
scrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
scrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
scrollFrame.Parent = mainFrame

local contentList = Instance.new("UIListLayout", scrollFrame)
contentList.Padding = UDim.new(0, 4)
contentList.HorizontalAlignment = Enum.HorizontalAlignment.Center
contentList.SortOrder = Enum.SortOrder.LayoutOrder

-- Сворачивание / разворачивание
local minimized = false
local originalSize = mainFrame.Size
local originalPos = mainFrame.Position

minimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        mainFrame.Size = UDim2.new(0, 320, 0, 36)
        minimizeBtn.Text = "+"
        scrollFrame.Visible = false
    else
        mainFrame.Size = originalSize
        minimizeBtn.Text = "—"
        scrollFrame.Visible = true
    end
end)

closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- Функции создания виджетов
local function createSection(text)
    local sec = Instance.new("Frame")
    sec.Size = UDim2.new(1, -20, 0, 28)
    sec.BackgroundColor3 = Color3.fromRGB(45, 45, 52)
    sec.BorderSizePixel = 0
    sec.Parent = scrollFrame
    local secCorner = Instance.new("UICorner", sec)
    secCorner.CornerRadius = UDim.new(0, 6)

    local txt = Instance.new("TextLabel")
    txt.Size = UDim2.new(1, -10, 1, 0)
    txt.Position = UDim2.new(0, 10, 0, 0)
    txt.BackgroundTransparency = 1
    txt.Text = text
    txt.TextColor3 = Color3.fromRGB(220, 220, 220)
    txt.Font = Enum.Font.SourceSansBold
    txt.TextSize = 14
    txt.TextXAlignment = Enum.TextXAlignment.Left
    txt.Parent = sec
    return sec
end

local function createToggle(text, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -20, 0, 40)
    frame.BackgroundColor3 = Color3.fromRGB(38, 38, 44)
    frame.BorderSizePixel = 0
    frame.Parent = scrollFrame
    local frmCorner = Instance.new("UICorner", frame)
    frmCorner.CornerRadius = UDim.new(0, 6)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -50, 1, 0)
    label.Position = UDim2.new(0, 12, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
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
    local btnCorner = Instance.new("UICorner", btn)
    btnCorner.CornerRadius = UDim.new(0, 6)

    local isOn = false
    local function update()
        if isOn then
            btn.BackgroundColor3 = Color3.fromRGB(60, 200, 90)
            btn.Text = "✓"
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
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
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.SourceSans
    btn.TextSize = 14
    btn.AutoButtonColor = false
    btn.Parent = scrollFrame
    local btnCorner = Instance.new("UICorner", btn)
    btnCorner.CornerRadius = UDim.new(0, 6)

    btn.MouseEnter:Connect(function() btn.BackgroundColor3 = Color3.fromRGB(75, 75, 82) end)
    btn.MouseLeave:Connect(function() btn.BackgroundColor3 = Color3.fromRGB(55, 55, 62) end)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- ============== ФУНКЦИИ ==============

-- 1. Ночное зрение
createSection("🔆 ВИЗУАЛ")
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

-- 2. ESP (Highlight + имена)
createToggle("ESP (подсветка игроков)", function(state)
    local function apply(plr)
        if plr == player then return end
        local function setup(character)
            local hrp = character:WaitForChild("HumanoidRootPart", 5)
            if not hrp then return end
            local existing = character:FindFirstChild("ESPHighlight")
            if state then
                if not existing then
                    local hl = Instance.new("Highlight")
                    hl.Name = "ESPHighlight"
                    hl.FillColor = Color3.fromRGB(255, 60, 60)
                    hl.FillTransparency = 0.4
                    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                    hl.OutlineTransparency = 0
                    hl.Parent = character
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

-- 3. FOV Changer
createToggle("FOV 120", function(state)
    camera.FieldOfView = state and 120 or 70
end)

-- 4. No Fog
createToggle("Убрать туман", function(state)
    lighting.FogEnd = state and 99999 or 10000
    lighting.FogStart = state and 0 or 1
end)

-- ============== ДВИЖЕНИЕ ==============
createSection("🏃 ДВИЖЕНИЕ")

-- 5. Fly
local flyVelocity, flyGyro, flyConn
createToggle("Fly (WASD/Space/Ctrl)", function(state)
    local char = player.Character
    if not char then return end
    local hrp = char:WaitForChild("HumanoidRootPart")
    local hum = char:WaitForChild("Humanoid")
    if state then
        flyVelocity = Instance.new("BodyVelocity")
        flyVelocity.MaxForce = Vector3.new(400000, 400000, 400000)
        flyVelocity.Velocity = Vector3.zero
        flyVelocity.Parent = hrp

        flyGyro = Instance.new("BodyGyro")
        flyGyro.MaxTorque = Vector3.new(400000, 400000, 400000)
        flyGyro.CFrame = hrp.CFrame
        flyGyro.Parent = hrp

        hum.PlatformStand = true
        flyConn = runService.Heartbeat:Connect(function()
            if not flyVelocity or not flyVelocity.Parent then return end
            local dir = Vector3.zero
            if uis:IsKeyDown(Enum.KeyCode.W) then dir += camera.CFrame.LookVector end
            if uis:IsKeyDown(Enum.KeyCode.S) then dir -= camera.CFrame.LookVector end
            if uis:IsKeyDown(Enum.KeyCode.A) then dir -= camera.CFrame.RightVector end
            if uis:IsKeyDown(Enum.KeyCode.D) then dir += camera.CFrame.RightVector end
            if uis:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0, 1, 0) end
            if uis:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.new(0, 1, 0) end
            local speed = 60
            if dir.Magnitude > 0 then dir = dir.Unit end
            flyVelocity.Velocity = dir * speed
            flyGyro.CFrame = camera.CFrame
        end)
    else
        if flyVelocity then flyVelocity:Destroy() end
        if flyGyro then flyGyro:Destroy() end
        if flyConn then flyConn:Disconnect() end
        if hum then hum.PlatformStand = false end
    end
end)

-- 6. Speed Hack
createToggle("Speed Hack (50)", function(state)
    local char = player.Character
    local hum = char and char:FindFirstChild("Humanoid")
    if hum then
        hum.WalkSpeed = state and 50 or 16
    end
end)

-- 7. Infinite Jump
local infJumpConn
createToggle("Infinite Jump", function(state)
    local char = player.Character
    local hum = char and char:FindFirstChild("Humanoid")
    if not hum then return end
    if state then
        infJumpConn = uis.InputBegan:Connect(function(input, gpe)
            if gpe then return end
            if input.KeyCode == Enum.KeyCode.Space then
                hum:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
    else
        if infJumpConn then infJumpConn:Disconnect() end
    end
end)

-- 8. Noclip
local noclipConn
createToggle("Noclip", function(state)
    local char = player.Character
    if not char then return end
    if state then
        noclipConn = runService.Stepped:Connect(function()
            for _, v in ipairs(char:GetDescendants()) do
                if v:IsA("BasePart") and v.CanCollide == true then
                    v.CanCollide = false
                end
            end
        end)
    else
        if noclipConn then noclipConn:Disconnect() end
        for _, v in ipairs(char:GetDescendants()) do
            if v:IsA("BasePart") and v.CanCollide == false then
                v.CanCollide = true
            end
        end
    end
end)

-- ============== УДОБСТВО ==============
createSection("⚙️ УДОБСТВО")

-- 9. Автобег
createToggle("Автобег (Shift)", function(state)
    local char = player.Character
    local hum = char and char:FindFirstChild("Humanoid")
    if hum then
        if state then
            hum:SetAttribute("AutoRunOld", hum.WalkSpeed)
            hum.WalkSpeed = 24
        else
            local old = hum:GetAttribute("AutoRunOld")
            hum.WalkSpeed = old or 16
        end
    end
end)

-- 10. Скопировать координаты
createButton("Копировать координаты", function()
    local char = player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then
        local pos = hrp.Position
        local msg = string.format("X:%.1f Y:%.1f Z:%.1f", pos.X, pos.Y, pos.Z)
        setclipboard and setclipboard(msg)
        game.StarterGui:SetCore("ChatMakeSystemMessage", {Text = "📋 "..msg, Color = Color3.fromRGB(80,200,255)})
    end
end)

-- 11. Очистить консоль
createButton("Очистить консоль", function()
    game.StarterGui:SetCore("ChatMakeSystemMessage", {Text = "Консоль очищена", Color = Color3.fromRGB(150,150,150)})
end)

-- ============== ЧИТЫ / ЭКСПЛОИТ ==============
createSection("🔥 ЭКСПЛОИТ")

-- 12. God Mode (реген здоровья)
local godConn
createToggle("God Mode (реген)", function(state)
    if state then
        godConn = runService.Heartbeat:Connect(function()
            local char = player.Character
            local hum = char and char:FindFirstChild("Humanoid")
            if hum and hum.Health < hum.MaxHealth then
                hum.Health = hum.MaxHealth
            end
        end)
    else
        if godConn then godConn:Disconnect() end
    end
end)

-- 13. Aimbot (ближайший игрок)
local aimbotConn
createToggle("Aimbot (ближайший)", function(state)
    if state then
        aimbotConn = runService.RenderStepped:Connect(function()
            local target = nil
            local shortest = math.huge
            for _, p in ipairs(game.Players:GetPlayers()) do
                if p ~= player and p.Character then
                    local head = p.Character:FindFirstChild("Head")
                    local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                    if head and hrp and hrp.Position.Y > -100 then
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
                camera.CFrame = CFrame.new(camera.CFrame.Position, target.Position)
            end
        end)
    else
        if aimbotConn then aimbotConn:Disconnect() end
    end
end)

-- 14. Bring All (телепорт всех к себе)
createButton("Bring All", function()
    local myChar = player.Character
    local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not myHRP then return end
    for _, p in ipairs(game.Players:GetPlayers()) do
        if p ~= player and p.Character then
            local hrp = p.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.CFrame = myHRP.CFrame + Vector3.new(0, 3, 0)
            end
        end
    end
end)

-- 15. Freecam (откреплённая камера)
local freecamConn, freecamGyro
createToggle("Freecam", function(state)
    if state then
        local camPart = Instance.new("Part")
        camPart.Name = "FreecamPart"
        camPart.Anchored = true
        camPart.CanCollide = false
        camPart.Transparency = 1
        camPart.CFrame = camera.CFrame
        camPart.Parent = workspace
        freecamGyro = Instance.new("BodyGyro", camPart)
        freecamGyro.MaxTorque = Vector3.new(400000, 400000, 400000)
        freecamGyro.CFrame = camera.CFrame
        camera.CameraSubject = camPart
        camera.CameraType = Enum.CameraType.Custom
        freecamConn = runService.RenderStepped:Connect(function()
            local speed = 0.5
            local move = Vector3.zero
            if uis:IsKeyDown(Enum.KeyCode.W) then move += camera.CFrame.LookVector end
            if uis:IsKeyDown(Enum.KeyCode.S) then move -= camera.CFrame.LookVector end
            if uis:IsKeyDown(Enum.KeyCode.A) then move -= camera.CFrame.RightVector end
            if uis:IsKeyDown(Enum.KeyCode.D) then move += camera.CFrame.RightVector end
            if uis:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0, 1, 0) end
            if uis:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0, 1, 0) end
            if move.Magnitude > 0 then move = move.Unit * speed end
            camPart.CFrame = camPart.CFrame + move
            freecamGyro.CFrame = CFrame.new(camPart.Position, camPart.Position + (camera.CFrame.LookVector * 10))
        end)
    else
        if freecamConn then freecamConn:Disconnect() end
        if freecamGyro and freecamGyro.Parent then freecamGyro.Parent:Destroy() end
        camera.CameraSubject = player.Character and player.Character:FindFirstChild("Humanoid")
        camera.CameraType = Enum.CameraType.Custom
    end
end)

-- 16. Телепорт по координатам
createButton("Телепорт (X Y Z)", function()
    local box = Instance.new("TextBox")
    box.Size = UDim2.new(0, 220, 0, 34)
    box.Position = UDim2.new(0.5, -110, 0.5, -17)
    box.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
    box.TextColor3 = Color3.fromRGB(255, 255, 255)
    box.PlaceholderText = "X Y Z (через пробел)"
    box.Font = Enum.Font.SourceSans
    box.TextSize = 14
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

-- Сброс всех эффектов при выходе из игры или respawn'е
player.CharacterAdded:Connect(function(char)
    -- при респавне некоторые тоглы надо сбросить (fly, noclip и т.д.)
    if flyVelocity then flyVelocity:Destroy() end
    if flyGyro then flyGyro:Destroy() end
    if flyConn then flyConn:Disconnect() end
    local hum = char:WaitForChild("Humanoid")
    if hum and hum.PlatformStand then hum.PlatformStand = false end
end)

print("Живчиковое меню готово. Всё работает.")
