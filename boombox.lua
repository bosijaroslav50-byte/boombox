-- [[ BUMBOX SCRIPT FOR VELOCITY ]]
-- Введи ID музыки и наслаждайся!

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

-- Создаём GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 350, 0, 150)
frame.Position = UDim2.new(0.5, -175, 0.5, -75)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BackgroundTransparency = 0.1
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.Position = UDim2.new(0, 0, 0, 5)
title.Text = "🎵 BOOMBOX"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundTransparency = 1
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

local textBox = Instance.new("TextBox")
textBox.Size = UDim2.new(0.8, 0, 0, 40)
textBox.Position = UDim2.new(0.1, 0, 0.3, 0)
textBox.PlaceholderText = "Введи ID музыки..."
textBox.Text = ""
textBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
textBox.TextColor3 = Color3.fromRGB(255, 255, 255)
textBox.TextScaled = true
textBox.Font = Enum.Font.Gotham
textBox.Parent = frame

local corner2 = Instance.new("UICorner")
corner2.CornerRadius = UDim.new(0, 8)
corner2.Parent = textBox

local playButton = Instance.new("TextButton")
playButton.Size = UDim2.new(0.4, 0, 0, 40)
playButton.Position = UDim2.new(0.05, 0, 0.7, 0)
playButton.Text = "▶ ВКЛЮЧИТЬ"
playButton.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
playButton.TextColor3 = Color3.fromRGB(255, 255, 255)
playButton.TextScaled = true
playButton.Font = Enum.Font.GothamBold
playButton.Parent = frame

local corner3 = Instance.new("UICorner")
corner3.CornerRadius = UDim.new(0, 8)
corner3.Parent = playButton

local stopButton = Instance.new("TextButton")
stopButton.Size = UDim2.new(0.4, 0, 0, 40)
stopButton.Position = UDim2.new(0.55, 0, 0.7, 0)
stopButton.Text = "⏹ СТОП"
stopButton.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
stopButton.TextColor3 = Color3.fromRGB(255, 255, 255)
stopButton.TextScaled = true
stopButton.Font = Enum.Font.GothamBold
stopButton.Parent = frame

local corner4 = Instance.new("UICorner")
corner4.CornerRadius = UDim.new(0, 8)
corner4.Parent = stopButton

-- Переменные для звука
local currentSound = nil
local soundId = ""

-- Функция остановки музыки
local function stopMusic()
    if currentSound and currentSound.Parent then
        currentSound:Stop()
        currentSound:Destroy()
        currentSound = nil
    end
end

-- Функция воспроизведения
local function playMusic(id)
    stopMusic()
    
    if id == "" or not tonumber(id) then
        return
    end
    
    soundId = "rbxassetid://" .. tostring(id)
    
    local sound = Instance.new("Sound")
    sound.SoundId = soundId
    sound.Volume = 1
    sound.Looped = true
    sound.PlayOnRemove = false
    sound.Parent = rootPart
    
    sound:Play()
    currentSound = sound
    
    -- Если звук остановился по ошибке, пробуем снова
    sound.Stopped:Connect(function()
        if currentSound and currentSound.Parent then
            sound:Play()
        end
    end)
end

-- Обработчики
playButton.MouseButton1Click:Connect(function()
    local id = textBox.Text
    if id ~= "" then
        playMusic(id)
    end
end)

stopButton.MouseButton1Click:Connect(function()
    stopMusic()
end)

-- Ввод по Enter
textBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        local id = textBox.Text
        if id ~= "" then
            playMusic(id)
        end
    end
end)

print("🎵 БУМБОКС ЗАГРУЖЕН! Вводи ID и качай!")
