local ReplicatedStorage = game:GetService("ReplicatedStorage")

local GamesManager = require(ReplicatedStorage.Modules.Minesweeper.GamesManager)
local SingleplayerUIFunctions = require(ReplicatedStorage.Modules.UI.Minesweeper.SingleplayerUIFunctions)

local Assets = ReplicatedStorage.Assets

return function(newMinePercent)
	local gameTemplate = Assets.UI.Minesweeper.Chill:Clone()
	local UI = SingleplayerUIFunctions.CreateUI(gameTemplate)

	GamesManager.Start(UI, { minePercent = newMinePercent })
	SingleplayerUIFunctions.PlayStartAnimation(UI)
end
