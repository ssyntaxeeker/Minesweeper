local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local GameInterface = require(ReplicatedStorage.Modules.Minesweeper.GameInterface)
local TwitchDestroyEffect = require(ReplicatedStorage.Shared.Utils.TwitchDestroyEffect)

local MinesweeperSoundAssets = ReplicatedStorage.Assets.Sounds.Minesweeper

local rng = Random.new()

local rootFallTweenInfo = TweenInfo.new(1, Enum.EasingStyle.Back, Enum.EasingDirection.In)
local backgroundTweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Cubic)
local fastBackgroundTweenInfo = TweenInfo.new(0.4, Enum.EasingStyle.Linear)

local function shake(frame, intensity, duration)
	local start = frame.Position
	task.spawn(function()
		local t = 0
		while t < duration do
			t += task.wait()
			frame.Position = start + UDim2.fromOffset(rng:NextNumber(-intensity, intensity), rng:NextNumber(-intensity, intensity))
		end
		frame.Position = start
	end)
end

return function(UIMap, losingCell)
	local rootUI = GameInterface.rootUI
	if not rootUI then return end

	local LivesUI = rootUI.Lives
	local lifeUI

	for _, frame in LivesUI:GetChildren() do
		if frame.Name ~= "Life" or frame:GetAttribute("Fake") then continue end

		lifeUI = frame
		break
	end

	MinesweeperSoundAssets.GameLost:Play()

	if lifeUI then
		LivesUI.Layout:Destroy()
		TweenService:Create(rootUI.Background, backgroundTweenInfo, { BackgroundTransparency = 0 }):Play()

		task.wait(backgroundTweenInfo.Time + 0.2)

		TwitchDestroyEffect(lifeUI, {
			Duration = 0.4,
			Frequency = 1 / 30,
			PositionIntensity = 10,
			RotationIntensity = 15,
			ScaleIntensity = 0.08,
		})

		task.wait(0.8)

		TweenService:Create(rootUI.Background, fastBackgroundTweenInfo, { BackgroundTransparency = 1 }):Play()
	end

	local losingUI = UIMap[losingCell]
	if losingUI then
		TweenService:Create(losingUI, TweenInfo.new(0.1), {
			BackgroundColor3 = Color3.fromRGB(255, 60, 60),
			Rotation = 10,
		}):Play()
	end

	shake(rootUI.Main, 0.1, 0.33)
	shake(rootUI.Combo, 0.1, 0.33)

	task.wait(0.35)

	local rootTween = TweenService:Create(rootUI, rootFallTweenInfo, {
		Rotation = rng:NextNumber(-15, 15),
		Position = rootUI.Position + UDim2.fromScale(0, 1),
	})

	rootTween:Play()

	task.wait(rootFallTweenInfo.Time)
end
