-- Delta Executor - Kill on Touch GUI
-- Работает с Delta Executor для Roblox

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- Переменные скрипта
local isEnabled = false
local killRadius = 5
local targetPlayers = {}
local guiFrame = nil
local toggleButton = nil
local radiusSlider = nil
local statusLabel = nil

-- Функция убийства при касании
local function KillOnTouch()
    if not isEnabled then return end
    
    local char = player.Character
    if not char or not char.PrimaryPart then return end
    
    local rootPart = char.PrimaryPart
    local charPosition = rootPart.Position
    
    for _, otherPlayer in pairs(Players:GetPlayers()) do
        if otherPlayer ~= player then
            local otherChar = otherPlayer.Character
            if otherChar and otherChar.PrimaryPart then
                local otherPos = otherChar.PrimaryPart.Position
                local distance = (charPosition - otherPos).Magnitude
                
                -- Проверка касания в радиусе
                if distance <= killRadius then
                    local otherHumanoid = otherChar:FindFirstChild("Humanoid")
                    if otherHumanoid and otherHumanoid.Health > 0 then
                        otherHumanoid.Health = 0
                        print("Убит игрок: " .. otherPlayer.Name)
                    end
                end
            end
        end
    end
end

-- Создание GUI
local function CreateKillGUI()
    -- Создаём ScreenGui
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "KillTouchGUI"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = player.PlayerGui
    
    -- Основной фрейм
    guiFrame = Instance.new("Frame")
    guiFrame.Size = UDim2.new(0, 280, 0, 320)
    guiFrame.Position = UDim2.new(0.5, -140, 0.5, -160)
    guiFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    guiFrame.BackgroundTransparency = 0.1
    guiFrame.BorderSizePixel = 0
    guiFrame.Parent = screenGui
    
    -- Скругление
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = guiFrame
    
    -- Тень
    local shadow = Instance.new("Frame")
    shadow.Size = UDim2.new(1, 0, 1, 0)
    shadow.Position = UDim2.new(0, 0, 0, 0)
    shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    shadow.BackgroundTransparency = 0.5
    shadow.BorderSizePixel = 0
    shadow.Parent = guiFrame
    
    -- Заголовок
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 40)
    title.Position = UDim2.new(0, 0, 0, 0)
    title.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    title.BackgroundTransparency = 0.3
    title.Text = "🔥 KILL ON TOUCH 🔥"
    title.TextColor3 = Color3.fromRGB(255, 50, 50)
    title.TextScaled = true
    title.Font = Enum.Font.GothamBold
    title.BorderSizePixel = 0
    title.Parent = guiFrame
    
    -- Статус
    statusLabel = Instance.new("TextLabel")
    statusLabel.Size = UDim2.new(1, 0, 0, 30)
    statusLabel.Position = UDim2.new(0, 0, 0, 45)
    statusLabel.BackgroundTransparency = 1
    statusLabel.Text = "❌ ВЫКЛЮЧЕН"
    statusLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
    statusLabel.TextScaled = true
    statusLabel.Font = Enum.Font.Gotham
    statusLabel.Parent = guiFrame
    
    -- Кнопка включения/выключения
    toggleButton = Instance.new("TextButton")
    toggleButton.Size = UDim2.new(0.8, 0, 0, 50)
    toggleButton.Position = UDim2.new(0.1, 0, 0, 85)
    toggleButton.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    toggleButton.Text = "ВКЛЮЧИТЬ"
    toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggleButton.TextScaled = true
    toggleButton.Font = Enum.Font.GothamBold
    toggleButton.BorderSizePixel = 0
    toggleButton.Parent = guiFrame
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = toggleButton
    
    -- Радиус убийства
    local radiusLabel = Instance.new("TextLabel")
    radiusLabel.Size = UDim2.new(0.8, 0, 0, 25)
    radiusLabel.Position = UDim2.new(0.1, 0, 0, 145)
    radiusLabel.BackgroundTransparency = 1
    radiusLabel.Text = "Радиус: 5"
    radiusLabel.TextColor3 = Color3.fromRGB(200, 200, 255)
    radiusLabel.TextScaled = true
    radiusLabel.Font = Enum.Font.Gotham
    radiusLabel.Parent = guiFrame
    
    radiusSlider = Instance.new("Slider")
    radiusSlider.Size = UDim2.new(0.8, 0, 0, 20)
    radiusSlider.Position = UDim2.new(0.1, 0, 0, 175)
    radiusSlider.Min = 1
    radiusSlider.Max = 20
    radiusSlider.Value = 5
    radiusSlider.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    radiusSlider.BorderSizePixel = 0
    radiusSlider.Parent = guiFrame
    
    local sliderCorner = Instance.new("UICorner")
    sliderCorner.CornerRadius = UDim.new(0, 5)
    sliderCorner.Parent = radiusSlider
    
    -- Количество убийств
    local killsLabel = Instance.new("TextLabel")
    killsLabel.Size = UDim2.new(1, 0, 0, 30)
    killsLabel.Position = UDim2.new(0, 0, 0, 210)
    killsLabel.BackgroundTransparency = 1
    killsLabel.Text = "Убийств: 0"
    killsLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    killsLabel.TextScaled = true
    killsLabel.Font = Enum.Font.Gotham
    killsLabel.Parent = guiFrame
    
    -- Информация
    local info = Instance.new("TextLabel")
    info.Size = UDim2.new(1, 0, 0, 50)
    info.Position = UDim2.new(0, 0, 0, 250)
    info.BackgroundTransparency = 1
    info.Text = "📌 При касании в радиусе\nигрок умирает мгновенно"
    info.TextColor3 = Color3.fromRGB(150, 150, 180)
    info.TextScaled = true
    info.Font = Enum.Font.Gotham
    info.Parent = guiFrame
    
    -- Перетаскивание GUI
    local dragging = false
    local dragInput = nil
    local dragStart = nil
    local startPos = nil
    
    title.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = guiFrame.Position
            
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    
    title.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = input
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            guiFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    
    -- Обработка кнопки
    toggleButton.MouseButton1Click:Connect(function()
        isEnabled = not isEnabled
        if isEnabled then
            toggleButton.Text = "ВЫКЛЮЧИТЬ"
            toggleButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
            statusLabel.Text = "✅ ВКЛЮЧЕН"
            statusLabel.TextColor3 = Color3.fromRGB(50, 255, 50)
        else
            toggleButton.Text = "ВКЛЮЧИТЬ"
            toggleButton.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
            statusLabel.Text = "❌ ВЫКЛЮЧЕН"
            statusLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
        end
    end)
    
    -- Обработка слайдера
    radiusSlider:GetPropertyChangedSignal("Value"):Connect(function()
        killRadius = radiusSlider.Value
        radiusLabel.Text = "Радиус: " .. math.floor(killRadius)
    end)
    
    -- Счётчик убийств
    local kills = 0
    
    -- Основной цикл убийства
    RunService.Heartbeat:Connect(function()
        if not isEnabled then return end
        
        local char = player.Character
        if not char or not char.PrimaryPart then return end
        
        local rootPart = char.PrimaryPart
        local charPosition = rootPart.Position
        
        for _, otherPlayer in pairs(Players:GetPlayers()) do
            if otherPlayer ~= player then
                local otherChar = otherPlayer.Character
                if otherChar and otherChar.PrimaryPart then
                    local otherPos = otherChar.PrimaryPart.Position
                    local distance = (charPosition - otherPos).Magnitude
                    
                    if distance <= killRadius then
                        local otherHumanoid = otherChar:FindFirstChild("Humanoid")
                        if otherHumanoid and otherHumanoid.Health > 0 then
                            otherHumanoid.Health = 0
                            kills = kills + 1
                            killsLabel.Text = "Убийств: " .. kills
                            
                            -- Визуальный эффект при убийстве
                            local effect = Instance.new("Part")
                            effect.Size = Vector3.new(3, 3, 3)
                            effect.Position = otherPos
                            effect.Anchored = true
                            effect.CanCollide = false
                            effect.Material = Enum.Material.Neon
                            effect.BrickColor = BrickColor.new("Bright red")
                            effect.Transparency = 0.5
                            effect.Parent = Workspace
                            
                            game:GetService("Debris"):AddItem(effect, 0.5)
                        end
                    end
                end
            end
        end
    end)
    
    return screenGui
end

-- Запуск GUI
CreateKillGUI()

-- Уведомление
print("✅ KILL ON TOUCH GUI загружен!")
print("📌 Используй кнопку для включения/выключения")
print("📌 Настрой радиус убийства слайдером")
