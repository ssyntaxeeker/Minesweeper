local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local BoardColors = require(ReplicatedStorage.Shared.Settings.BoardColors)

local MinesweeperSoundAssets = ReplicatedStorage.Assets.Sounds.Minesweeper

local tweenInfo = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

return function(cell, ui)
	ui.TextTransparency = 1

	local x, y = cell.x, cell.y
	local isDarkTile = (y % 2 == 0 and x % 2 == 0) or (y % 2 ~= 0 and x % 2 ~= 0)

	TweenService:Create(ui, tweenInfo, {
		BackgroundColor3 = isDarkTile and BoardColors.Cell.ClosedColor1 or BoardColors.Cell.ClosedColor2,
		Size = UDim2.fromScale(1, 1),
	}):Play()

	MinesweeperSoundAssets.ClosedCell:Play()
end
