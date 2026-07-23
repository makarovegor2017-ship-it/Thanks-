local trap = script.Parent
local isActivated = false -- Флаг, чтобы ловушка сработала только 1 раз

local function onTouch(hit)
	-- Проверяем, не была ли ловушка уже активирована
	if isActivated then return end
	
	local character = hit.Parent
	local humanoid = character:FindFirstChild("Humanoid")
	
	-- Проверяем, что наступил именно живой игрок
	if humanoid and humanoid.Health > 0 then
		isActivated = true -- Блокируем повторные нажатия
		
		-- Визуальный эффект: ловушка загорается красным
		trap.BrickColor = BrickColor.new("Bright red")
		trap.Material = Enum.Material.Neon
		
		-- Убиваем игрока, который активировал ловушку
		humanoid.Health = 0
		
		-- Ловушка остается опасной еще 3 секунды для остальных игроков
		local connection
		connection = trap.Touched:Connect(function(otherHit)
			local otherHumanoid = otherHit.Parent:FindFirstChild("Humanoid")
			if otherHumanoid then
				otherHumanoid.Health = 0
			end
		end)
		
		-- Ждем 3 секунды и выключаем смертоносность
		task.wait(3)
		connection:Disconnect() -- Отключаем урон
		
		-- Возвращаем ловушке исходный вид (опционально)
		trap.BrickColor = BrickColor.new("Medium stone grey")
		trap.Material = Enum.Material.Plastic
	end
end

trap.Touched:Connect(onTouch)
