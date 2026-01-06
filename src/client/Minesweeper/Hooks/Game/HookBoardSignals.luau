local ReplicatedStorage = game:GetService("ReplicatedStorage")

local CellOpened = require(ReplicatedStorage.Modules.Minesweeper.Hooks.Game.Signals.CellOpened)
local GameInterface = require(ReplicatedStorage.Modules.Minesweeper.GameInterface)
local GameLost = require(ReplicatedStorage.Modules.Minesweeper.Hooks.Game.Signals.GameLost)
local GameStarted = require(ReplicatedStorage.Modules.Minesweeper.Hooks.Game.Signals.GameStarted)
local GameWon = require(ReplicatedStorage.Modules.Minesweeper.Hooks.Game.Signals.GameWon)
local LifeLost = require(ReplicatedStorage.Modules.Minesweeper.Hooks.Game.Signals.LifeLost)

GameInterface.Signals.HookBoardSignals:Connect(function(board, UIMap)
	board.CellOpened:Connect(function(cell)
		CellOpened(board, cell, UIMap)
	end)

	board.LifeLost:Connect(LifeLost)

	board.GameStarted:Connect(function()
		GameStarted(board, UIMap)
	end)

	board.GameWon:Connect(function(cell)
		GameWon(board, UIMap, cell)
	end)

	board.GameLost:Connect(function(cell)
		GameLost(board, UIMap, cell)
	end)
end)

return 0
