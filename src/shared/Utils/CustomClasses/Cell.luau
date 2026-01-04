local ReplicatedStorage = game:GetService("ReplicatedStorage")

local CellContents = require(ReplicatedStorage.Shared.Config.CellContents)
local CellStates = require(ReplicatedStorage.Shared.Config.CellStates)

local Cell = {}
Cell.__index = Cell

function Cell.new(x, y)
	return setmetatable({
		x = x,
		y = y,

		state = CellStates.Closed,
		content = CellContents.Empty,
		adjacentMines = 0,
	}, Cell)
end

function Cell:isMine()
	return self.content == CellContents.Mine
end

return Cell
