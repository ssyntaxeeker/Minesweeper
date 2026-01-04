local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UpdateRemainingTilesBar = require(ReplicatedStorage.Modules.Minesweeper.Visuals.UpdateRemainingTilesBar)

local Animations = {
	Open = require(ReplicatedStorage.Modules.Minesweeper.Visuals.Open),
	Flagged = require(ReplicatedStorage.Modules.Minesweeper.Visuals.Flagged),
	Mine = require(ReplicatedStorage.Modules.Minesweeper.Visuals.Mine),
	Closed = require(ReplicatedStorage.Modules.Minesweeper.Visuals.Closed),
}

return function(board, cell, UIMap)
	local state = cell.state
	local cellUI = UIMap[cell]

	if cell:isMine() and state == "Open" then state = "Mine" end

	UpdateRemainingTilesBar(board)

	if Animations[state] then Animations[state](cell, cellUI) end
end
