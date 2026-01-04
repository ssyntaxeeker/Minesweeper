local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local BoardColors = require(ReplicatedStorage.Shared.Settings.BoardColors)

local MinesweeperSoundAssets = ReplicatedStorage.Assets.Sounds.Minesweeper

local popInfo = TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

return function(cell, ui)
	ui.Text = "🚩"
	ui.TextTransparency = 1

	ui.Position = ui.Position + UDim2.fromOffset(0, 4)

	local x, y = cell.x, cell.y
	local isDarkTile = (y % 2 == 0 and x % 2 == 0) or (y % 2 ~= 0 and x % 2 ~= 0)

	TweenService:Create(ui, popInfo, {
		BackgroundColor3 = isDarkTile and BoardColors.Cell.FlagColor1 or BoardColors.Cell.FlagColor2,
		TextColor3 = BoardColors.Text.FlagColor,
		TextTransparency = 0,
		Position = ui.Position - UDim2.fromOffset(0, 4),
	}):Play()

	MinesweeperSoundAssets.Flagged:Play()
end
