local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local BoardColors = require(ReplicatedStorage.Shared.Settings.BoardColors)

local _MinesweeperSoundAssets = ReplicatedStorage.Assets.Sounds.Minesweeper

local flashInfo = TweenInfo.new(0.08, Enum.EasingStyle.Linear)
local shakeInfo = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

return function(cell, ui)
	ui.Text = "💣"
	ui.TextTransparency = 0

	local originalPos = ui.Position

	local x, y = cell.x, cell.y
	local isDarkTile = (y % 2 == 0 and x % 2 == 0) or (y % 2 ~= 0 and x % 2 ~= 0)

	TweenService:Create(ui, flashInfo, {
		BackgroundColor3 = isDarkTile and BoardColors.Cell.MineColor1 or BoardColors.Cell.MineColor2,
		TextColor3 = BoardColors.Text.MineColor,
	}):Play()

	TweenService:Create(ui, shakeInfo, {
		Position = originalPos + UDim2.fromOffset(4, 0),
	}):Play()

	task.delay(0.1, function()
		TweenService:Create(ui, shakeInfo, {
			Position = originalPos,
		}):Play()
	end)

	-- MinesweeperSoundAssets.Mine:Play()
end
