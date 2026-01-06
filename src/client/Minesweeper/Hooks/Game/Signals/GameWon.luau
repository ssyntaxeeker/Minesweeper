local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ChillConfig = require(ReplicatedStorage.Shared.Config.ChillConfig)
local GameInterface = require(ReplicatedStorage.Modules.Minesweeper.GameInterface)
local GameWon = require(ReplicatedStorage.Modules.Minesweeper.Visuals.GameWon)
local Net = require(ReplicatedStorage.Packages.Net)
local StartNextBlitzGame = require(ReplicatedStorage.Shared.Utils.StartNextBlitzGame)
local StartNextChillGame = require(ReplicatedStorage.Shared.Utils.StartNextChillGame)

local AddToChillLevelRE = Net:RemoteEvent("AddToChillLevel")
local SetBlitzPersonalBestRE = Net:RemoteEvent("SetBlitzPersonalBest")

return function(board, UIMap, cell)
	if board.gameType == "Blitz" then
		board.ClockData:Stop()
		SetBlitzPersonalBestRE:FireServer(board.ClockData:GetTime())
	end

	task.spawn(function()
		GameWon(UIMap, cell)

		if board.gameType == "Chill" then
			local nextLevel = ChillConfig.getLevelFromMinePercent(board.minePercent) + 1
			local newMinePercent = ChillConfig.calculateMinePercent(nextLevel)

			AddToChillLevelRE:FireServer()

			StartNextChillGame(newMinePercent)
		elseif board.gameType == "Blitz" then
			StartNextBlitzGame()
		end
	end)

	if GameInterface.currentJanitor then GameInterface.currentJanitor:Cleanup() end
end
