local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local BoardColors = require(ReplicatedStorage.Shared.Settings.BoardColors)

local MinesweeperSoundAssets = ReplicatedStorage.Assets.Sounds.Minesweeper

local popDown = TweenInfo.new(0.06, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local popUp = TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

return function(cell, ui)
	ui.Text = cell.adjacentMines > 0 and tostring(cell.adjacentMines) or ""
	ui.TextTransparency = 1

	local originalSize = ui.Size
	ui.Size = originalSize - UDim2.fromOffset(6, 6)

	local x, y = cell.x, cell.y
	local isDarkTile = (y % 2 == 0 and x % 2 == 0) or (y % 2 ~= 0 and x % 2 ~= 0)

	TweenService:Create(ui, popDown, {
		BackgroundColor3 = isDarkTile and BoardColors.Cell.OpenColor1 or BoardColors.Cell.OpenColor2,
		TextColor3 = BoardColors.Text.NumberColors[cell.adjacentMines > 0 and cell.adjacentMines or 1],
		TextTransparency = 0,
	}):Play()

	TweenService:Create(ui, popUp, {
		Size = originalSize,
	}):Play()

	if not MinesweeperSoundAssets.OpenCell.IsPlaying then MinesweeperSoundAssets.OpenCell:Play() end
end
