local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ChillConfig = require(ReplicatedStorage.Shared.Config.ChillConfig)
local GameInterface = require(ReplicatedStorage.Modules.Minesweeper.GameInterface)
local GameWon = require(ReplicatedStorage.Modules.Minesweeper.Visuals.GameWon)
local StartNextChillGame = require(ReplicatedStorage.Shared.Utils.StartNextChillGame)

return function(board, UIMap, cell)
	task.spawn(function()
		GameWon(UIMap, cell)

		if board.gameType == "Chill" then
			local currentLevel = ChillConfig.getLevelFromMinePercent(board.minePercent)
			local newMinePercent = ChillConfig.calculateMinePercent(currentLevel + 1)

			StartNextChillGame(newMinePercent)
		end
	end)

	if GameInterface.currentJanitor then GameInterface.currentJanitor:Cleanup() end
end
