local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local GameInterface = require(ReplicatedStorage.Modules.Minesweeper.GameInterface)
local GameWinConfig = require(ReplicatedStorage.Shared.Config.GameWinConfig)

local MinesweeperSoundAssets = ReplicatedStorage.Assets.Sounds.Minesweeper

local iconTweenInfo = TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local backgroundTweenInfo = TweenInfo.new(0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.In)
local cellTweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.In)

local rng = Random.new()

local rootFallTweenInfo = TweenInfo.new(1, Enum.EasingStyle.Back, Enum.EasingDirection.In)

return function(UIMap, cell)
	local rootUI = GameInterface.rootUI

	local cellUI = UIMap[cell]
	local iconLabel = cellUI.IconLabel

	local background = cellUI.Parent

	MinesweeperSoundAssets.GameWon:Play()

	iconLabel.Image = GameWinConfig.winIconId
	iconLabel.ImageTransparency = 1
	iconLabel.ImageColor3 = GameWinConfig.winIconColor
	iconLabel.Size = UDim2.fromScale(0.3, 0.3)
	iconLabel.Visible = true

	local cellTween = TweenService:Create(cellUI, cellTweenInfo, { BackgroundColor3 = GameWinConfig.winCellColor, BackgroundTransparency = 0 })
	cellTween:Play()

	local backgroundTween =
		TweenService:Create(background, backgroundTweenInfo, { BackgroundColor3 = GameWinConfig.backgroundColor, BackgroundTransparency = 0 })
	backgroundTween:Play()

	task.wait(0.3)

	local iconTween = TweenService:Create(iconLabel, iconTweenInfo, { ImageTransparency = 0, Size = UDim2.fromScale(1.5, 1.5) })
	iconTween:Play()

	task.wait(0.6)

	local rootTween = TweenService:Create(rootUI, rootFallTweenInfo, {
		Rotation = rng:NextNumber(-15, 15),
		Position = rootUI.Position + UDim2.fromScale(0, 1),
	})

	rootTween:Play()

	task.wait(rootFallTweenInfo.Time)
end
