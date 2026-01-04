local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ChillConfig = require(ReplicatedStorage.Shared.Config.ChillConfig)

return function(levelUI, board)
	local levelLabel = levelUI.LevelLabel

	levelLabel.Text = `<u>{ChillConfig.getLevelFromMinePercent(board.minePercent)}</u>`
end
