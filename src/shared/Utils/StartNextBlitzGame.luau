local ReplicatedStorage = game:GetService("ReplicatedStorage")

local GamesManager = require(ReplicatedStorage.Modules.Minesweeper.GamesManager)
local SingleplayerUIFunctions = require(ReplicatedStorage.Modules.UI.Minesweeper.SingleplayerUIFunctions)

local Assets = ReplicatedStorage.Assets

return function()
	local gameTemplate = Assets.UI.Minesweeper.Blitz:Clone()
	local UI = SingleplayerUIFunctions.CreateUI(gameTemplate)

	GamesManager.Start(UI, { minePercent = 0.5 })
	SingleplayerUIFunctions.PlayStartAnimation(UI)
end
