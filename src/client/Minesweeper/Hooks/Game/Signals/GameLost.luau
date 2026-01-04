local ReplicatedStorage = game:GetService("ReplicatedStorage")

local GameInterface = require(ReplicatedStorage.Modules.Minesweeper.GameInterface)
local GameLost = require(ReplicatedStorage.Modules.Minesweeper.Visuals.GameLost)
local TabManager = require(ReplicatedStorage.Modules.UI.Utils.TabManager)
local UIInterface = require(ReplicatedStorage.Modules.UI.UIInterface)

return function(_board, UIMap, cell)
	task.spawn(function()
		GameLost(UIMap, cell)

		TabManager.OpenTab(UIInterface.UI.Lobby)
	end)

	if GameInterface.currentJanitor then GameInterface.currentJanitor:Cleanup() end
end
