local button = script.Parent
local player = game:GetService("Players").LocalPlayer

-- Флаг для отслеживания состояния (включено/выключено)
local isSuperMode = false

-- Настройки стандартного и ускоренного режимов
local NORMAL_SPEED = 16
local SUPER_SPEED = 100

local NORMAL_JUMP = 50
local SUPER_JUMP = 150

-- Функция, которая срабатывает при нажатии на кнопку
local function onClick()
	local character = player.Character
	if not character then return end
	
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not humanoid then return end
	
	-- Переключаем состояние
	isSuperMode = not isSuperMode
	
	if isSuperMode then
		-- Включаем супер-режим
		humanoid.WalkSpeed = SUPER_SPEED
		
		-- Включаем использование JumpPower (в новых версиях Roblox это нужно активировать)
		humanoid.UseJumpPower = true
		humanoid.JumpPower = SUPER_JUMP
		
		-- Изменяем внешний вид кнопки
		button.Text = "Режим: СУПЕР"
		button.BackgroundColor3 = Color3.fromRGB(255, 85, 85) -- Красный цвет
	else
		-- Возвращаем стандартные настройки
		humanoid.WalkSpeed = NORMAL_SPEED
		humanoid.JumpPower = NORMAL_JUMP
		
		button.Text = "Режим: ОБЫЧНЫЙ"
		button.BackgroundColor3 = Color3.fromRGB(85, 255, 85) -- Зеленый цвет
	end
end

-- Привязываем функцию к клику по кнопке
button.MouseButton1Click:Connect(onClick)
