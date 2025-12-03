local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local SpeedMultiplier = 10 -- Во сколько раз увеличивается скорость
local ToggleKey = Enum.KeyCode.L -- Клавиша для включения/выключения

local IsSpeedBoostActive = false -- Состояние тумблера: false (выключено) по умолчанию
local OriginalWalkSpeed = 16 -- Стандартная скорость ходьбы в Roblox (можно изменить, если она другая)

-- Функция для получения Humanoid
local function getHumanoid()
    local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    return character:FindFirstChild("Humanoid")
end

-- Функция переключения скорости
local function toggleSpeedBoost()
    local humanoid = getHumanoid()
    if not humanoid then return end

    if IsSpeedBoostActive then
        -- ВЫКЛЮЧЕНИЕ: Восстанавливаем оригинальную скорость
        humanoid.WalkSpeed = OriginalWalkSpeed
        IsSpeedBoostActive = false
        print("Speed Boost: OFF")
    else
        -- ВКЛЮЧЕНИЕ: Устанавливаем увеличенную скорость
        OriginalWalkSpeed = humanoid.WalkSpeed -- Сохраняем текущую скорость перед изменением
        humanoid.WalkSpeed = OriginalWalkSpeed * SpeedMultiplier
        IsSpeedBoostActive = true
        print("Speed Boost: ON")
    end
end

-- Подключение к событию ввода
UserInputService.InputBegan:Connect(function(input, gameProcessedEvent)
    -- Проверяем, что ввод не был обработан игрой (например, чатом)
    if gameProcessedEvent then return end

    -- Проверяем, что нажата нужная клавиша
    if input.KeyCode == ToggleKey then
        toggleSpeedBoost()
    end
end)

