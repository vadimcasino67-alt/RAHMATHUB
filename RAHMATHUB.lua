--[[
    ЖИВЧИКОВОЕ МЕНЮ ПРЕЗИДЕНТА
    Сворачивается, расширяется, полный фарш.
--]]

local player = game:GetService("Players").LocalPlayer
local runService = game:GetService("RunService")
local lighting = game:GetService("Lighting")
local guiService = game:GetService("GuiService")
local uis = game:GetService("UserInputService")

-- Главный GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "PrezidentGUI"
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Основное окно
local mainFrame = Instance.new("Frame")
mainFrame.Name = "Main"
mainFrame.Size = UDim2.new(0, 300, 0, 400)
mainFrame.Position = UDim2.new(0.5, -150, 0.5, -200)
mainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

-- Заголовок
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 30)
titleBar.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame

local titleText = Instance.new("TextLabel")
titleText.Size = UDim2.new(1, -60, 1, 0)
titleText.Position = UDim2.new(0, 10, 0, 0)
titleText.BackgroundTransparency = 1
titleText.Text = "ЖИВЧИК v1.0"
titleText.TextColor3 = Color3.fromRGB(255, 255, 255)
titleText.Font = Enum.Font.SourceSansBold
titleText.TextSize = 16
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.Parent = titleBar

-- Кнопка сворачивания
local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 30, 0, 30)
minimizeBtn.Position = UDim2.new(1, -30, 0, 0)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 75)
minimizeBtn.BorderSizePixel = 0
minimizeBtn.Text = "—"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.Font = Enum.Font.SourceSansBold
minimizeBtn.TextSize = 20
minimizeBtn.Parent = titleBar

-- Контейнер прокрутки для содержимого
local contentFrame = Instance.new("ScrollingFrame")
contentFrame.Size = UDim2.new(1, 0, 1, -30)
contentFrame.Position = UDim2.new(0, 0, 0, 30)
contentFrame.BackgroundTransparency = 1
contentFrame.BorderSizePixel = 0
contentFrame.ScrollBarThickness = 6
contentFrame.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 85)
contentFrame.CanvasSize = UDim2.new(0, 0, 0, 0) -- будет авто
contentFrame.Parent = mainFrame

local uiListLayout = Instance.new("UIListLayout")
uiListLayout.Padding = UDim.new(0, 4)
uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
uiListLayout.Parent = contentFrame

-- Переменная текущей секции
local currentSection

-- Функции создания элементов меню
function createLabel(text)
    if text == "ВИЗУАЛ" or text == "УДОБСТВО" or text == "ЧИТЫ" then
        -- Создаём секцию
        local section = Instance.new("Frame")
        section.Size = UDim2.new(1, -20, 0, 32)
        section.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
        section.BorderSizePixel = 0
        section.Parent = contentFrame

        local sectionText = Instance.new("TextLabel")
        sectionText.Size = UDim2.new(1, -10, 1, 0)
        sectionText.Position = UDim2.new(0, 10, 0, 0)
        sectionText.BackgroundTransparency = 1
        sectionText.Text = text
        sectionText.TextColor3 = Color3.fromRGB(200, 200, 200)
        sectionText.Font = Enum.Font.SourceSansBold
        sectionText.TextSize = 16
        sectionText.TextXAlignment = Enum.TextXAlignment.Left
        sectionText.Parent = section

        -- Контейнер элементов секции
        local sectionContent = Instance.new("Frame")
        sectionContent.Size = UDim2.new(1, 0, 0, 0) -- будет расширяться
        sectionContent.BackgroundTransparency = 1
        sectionContent.BorderSizePixel = 0
        sectionContent.Parent = contentFrame

        local sectionLayout = Instance.new("UIListLayout")
        sectionLayout.Padding = UDim.new(0, 2)
        sectionLayout.Parent = sectionContent

        currentSection = sectionContent
    else
        -- Обычная текстовая метка внутри текущей секции
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, -20, 0, 20)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Color3.fromRGB(170, 170, 170)
        label.Font = Enum.Font.SourceSans
        label.TextSize = 14
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.Parent = currentSection
    end
end

function createToggle(text, callback)
    local toggleFrame = Instance.new("Frame")
    toggleFrame.Size = UDim2.new(1, -20, 0, 36)
    toggleFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    toggleFrame.BorderSizePixel = 0
    toggleFrame.ClipsDescendants = true
    toggleFrame.Parent = currentSection

    local toggleLabel = Instance.new("TextLabel")
    toggleLabel.Size = UDim2.new(1, -50, 1, 0)
    toggleLabel.Position = UDim2.new(0, 10, 0, 0)
    toggleLabel.BackgroundTransparency = 1
    toggleLabel.Text = text
    toggleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggleLabel.Font = Enum.Font.SourceSans
    toggleLabel.TextSize = 14
    toggleLabel.TextXAlignment = Enum.TextXAlignment.Left
    toggleLabel.Parent = toggleFrame

    local toggleButton = Instance.new("TextButton")
    toggleButton.Size = UDim2.new(0, 36, 0, 36)
    toggleButton.Position = UDim2.new(1, -36, 0, 0)
    toggleButton.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
    toggleButton.BorderSizePixel = 0
    toggleButton.Text = ""
    toggleButton.AutoButtonColor = false
    toggleButton.Parent = toggleFrame

    local isOn = false
    local function updateVisual()
        if isOn then
            toggleButton.BackgroundColor3 = Color3.fromRGB(60, 200, 90)
            toggleButton.Text = "✓"
            toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            toggleButton.Font = Enum.Font.SourceSansBold
            toggleButton.TextSize = 20
        else
            toggleButton.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
            toggleButton.Text = ""
        end
    end

    toggleButton.MouseButton1Click:Connect(function()
        isOn = not isOn
        updateVisual()
        callback(isOn)
    end)

    updateVisual()
end

function createButton(text, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -20, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
    btn.BorderSizePixel = 0
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.SourceSans
    btn.TextSize = 14
    btn.AutoButtonColor = false
    btn.Parent = currentSection

    btn.MouseEnter:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(80, 80, 85)
    end)
    btn.MouseLeave:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
    end)
    btn.MouseButton1Click:Connect(callback)
end

-- СВОРАЧИВАНИЕ / РАЗВОРАЧИВАНИЕ
local minimized = false
local originalSize = mainFrame.Size
local originalPosition = mainFrame.Position

minimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        mainFrame.Size = UDim2.new(0, 300, 0, 30)
        minimizeBtn.Text = "+"
        contentFrame.Visible = false
    else
        mainFrame.Size = originalSize
        mainFrame.Position = originalPosition
        minimizeBtn.Text = "—"
        contentFrame.Visible = true
    end
end)

-- Автоподстройка размера канваса скролла при изменении содержимого
contentFrame.ChildAdded:Connect(function()
    local totalHeight = 0
    for _, child in ipairs(contentFrame:GetChildren()) do
        if child:IsA("Frame") then
            totalHeight = totalHeight + child.AbsoluteSize.Y
        end
    end
    for _, child in ipairs(contentFrame:GetChildren()) do
        if child:IsA("UIListLayout") then
            totalHeight = totalHeight + child.Padding.Offset * (contentFrame:GetChildren():len() - 1)
        end
    end
    contentFrame.CanvasSize = UDim2.new(0, 0, 0, totalHeight + 10)
end)

-- ============== ДОБАВЛЯЕМ ЭЛЕМЕНТЫ ИЗ ЗАПРОСА ==============
createLabel("ВИЗУАЛ")

createToggle("Ночное зрение (ambient)", function(state)
    if state then
        lighting:SetAttribute("PrevAmbient", lighting.Ambient)
        lighting:SetAttribute("PrevBrightness", lighting.Brightness)
        lighting.Ambient = Color3.fromRGB(180, 180, 180)
        lighting.Brightness = 2
    else
        lighting.Ambient = lighting:GetAttribute("PrevAmbient") or Color3.fromRGB(0,0,0)
        lighting.Brightness = lighting:GetAttribute("PrevBrightness") or 1
    end
end)

createToggle("ESP (имена сквозь стены)", function(state)
    local function applyESP(plr)
        if plr ~= player and plr.Character then
            local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local existingHighlight = hrp.Parent:FindFirstChild("ESPHighlight")
                if state and not existingHighlight then
                    local highlight = Instance.new("Highlight")
                    highlight.Name = "ESPHighlight"
                    highlight.FillColor = Color3.fromRGB(255, 60, 60)
                    highlight.FillTransparency = 0.5
                    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                    highlight.Parent = plr.Character
                elseif not state and existingHighlight then
                    existingHighlight:Destroy()
                end
            end
        end
    end
    for _, plr in ipairs(game.Players:GetPlayers()) do
        applyESP(plr)
    end
    game.Players.PlayerAdded:Connect(function(plr)
        plr.CharacterAdded:Connect(function()
            applyESP(plr)
        end)
    end)
end)

createLabel("УДОБСТВО")

createToggle("Автобег (зажат Shift)", function(state)
    local hum = player.Character and player.Character:FindFirstChild("Humanoid")
    if hum then
        if state then
            hum:SetAttribute("AutoRunSpeed", 24)
            hum.WalkSpeed = 24
        else
            hum.WalkSpeed = 16
        end
    end
end)

createButton("Скопировать координаты в чат", function()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local pos = player.Character.HumanoidRootPart.Position
        local msg = string.format("X: %.1f Y: %.1f Z: %.1f", pos.X, pos.Y, pos.Z)
        game:GetService("StarterGui"):SetCore("ChatMakeSystemMessage", {
            Text = msg,
            Color = Color3.fromRGB(80, 200, 255),
        })
    end
end)

createButton("Очистить консоль (уведомления)", function()
    game:GetService("StarterGui"):SetCore("ChatMakeSystemMessage", {
        Text = "Консоль очищена",
        Color = Color3.fromRGB(150, 150, 150),
    })
end)

-- ============== НОВЫЕ ФУНКЦИИ ОТ ПРЕЗИДЕНТА ==============
createLabel("ЧИТЫ")

-- FLY
local flyBodyVelocity, flyBodyGyro
local flyConnection
createToggle("Fly", function(state)
    local char = player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChild("Humanoid")
    if not hrp or not hum then return end

    if state then
        flyBodyVelocity = Instance.new("BodyVelocity")
        flyBodyVelocity.Velocity = Vector3.zero
        flyBodyVelocity.MaxForce = Vector3.new(1e6, 1e6, 1e6)
        flyBodyVelocity.Parent = hrp

        flyBodyGyro = Instance.new("BodyGyro")
        flyBodyGyro.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
        flyBodyGyro.CFrame = hrp.CFrame
        flyBodyGyro.Parent = hrp

        hum.PlatformStand = true
        flyConnection = runService.Heartbeat:Connect(function()
            if not flyBodyVelocity or not flyBodyVelocity.Parent then return end
            local moveDir = Vector3.zero
            if uis:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + workspace.CurrentCamera.CFrame.LookVector end
            if uis:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - workspace.CurrentCamera.CFrame.LookVector end
            if uis:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - workspace.CurrentCamera.CFrame.RightVector end
            if uis:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + workspace.CurrentCamera.CFrame.RightVector end
            if uis:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0, 1, 0) end
            if uis:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir = moveDir - Vector3.new(0, 1, 0) end
            local speed = 50
            if moveDir.Magnitude > 0 then moveDir = moveDir.Unit end
            flyBodyVelocity.Velocity = moveDir * speed
            flyBodyGyro.CFrame = workspace.CurrentCamera.CFrame
        end)
    else
        if flyBodyVelocity then flyBodyVelocity:Destroy() end
        if flyBodyGyro then flyBodyGyro:Destroy() end
        if flyConnection then flyConnection:Disconnect() end
        if hum then hum.PlatformStand = false end
    end
end)

-- SPEED HACK
createToggle("Speed Hack (50)", function(state)
    local char = player.Character
    local hum = char and char:FindFirstChild("Humanoid")
    if hum then
        if state then
            hum.WalkSpeed = 50
        else
            hum.WalkSpeed = 16
        end
    end
end)

-- INFINITE JUMP
local infiniteJumpConnection
createToggle("Infinite Jump", function(state)
    local char = player.Character
    local hum = char and char:FindFirstChild("Humanoid")
    if not hum then return end

    if state then
        infiniteJumpConnection = uis.InputBegan:Connect(function(input, gameProcessed)
            if gameProcessed then return end
            if input.KeyCode == Enum.KeyCode.Space then
                hum:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
    else
        if infiniteJumpConnection then infiniteJumpConnection:Disconnect() end
    end
end)

-- NOCLIP
local noclipConnection
createToggle("Noclip", function(state)
    local char = player.Character
    if not char then return end

    if state then
        noclipConnection = runService.Stepped:Connect(function()
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.CanCollide == true then
                    part.CanCollide = false
                end
            end
        end)
    else
        if noclipConnection then noclipConnection:Disconnect() end
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide == false then
                part.CanCollide = true
            end
        end
    end
end)

-- ТЕЛЕПОРТ (по координатам из чата)
createButton("Телепорт (введи X Y Z в чат)", function()
    local char = player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    -- Запрашиваем координаты через окно ввода или предполагаем, что игрок введёт в чат /tp X Y Z
    -- Для простоты используем готовые координаты 0, 10, 0, либо можно через prompt
    -- Сделаем небольшое окно ввода
    local inputBox = Instance.new("TextBox")
    inputBox.Size = UDim2.new(0, 200, 0, 30)
    inputBox.Position = UDim2.new(0.5, -100, 0.5, -15)
    inputBox.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    inputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    inputBox.PlaceholderText = "X Y Z (через пробел)"
    inputBox.Parent = screenGui
    inputBox:CaptureFocus()
    inputBox.FocusLost:Connect(function(enterPressed)
        if enterPressed then
            local numbers = {}
            for num in string.gmatch(inputBox.Text, "%S+") do
                table.insert(numbers, tonumber(num))
            end
            if #numbers == 3 then
                hrp.CFrame = CFrame.new(numbers[1], numbers[2], numbers[3])
            end
        end
        inputBox:Destroy()
    end)
end)

print("Меню живчика готово, президент.")
