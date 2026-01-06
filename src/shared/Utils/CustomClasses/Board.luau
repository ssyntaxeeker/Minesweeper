local ReplicatedStorage = game:GetService("ReplicatedStorage")

local CalculateCellNumbers = require(ReplicatedStorage.Modules.Minesweeper.Logic.CalculateCellNumbers)
local Cell = require(ReplicatedStorage.Shared.Utils.CustomClasses.Cell)
local CellStates = require(ReplicatedStorage.Shared.Config.CellStates)
local MinePlacementStrategies = require(ReplicatedStorage.Shared.Utils.MinePlacementStrategies)
local PlaceMines = require(ReplicatedStorage.Modules.Minesweeper.Logic.PlaceMines)
local Signal = require(ReplicatedStorage.Packages.Signal)

local Board = {}
Board.__index = Board

function Board.new(boardSettings)
	local self = table.clone(boardSettings)

	local grid = {}

	for y = 1, self.height do
		grid[y] = {}
		for x = 1, self.width do
			grid[y][x] = Cell.new(x, y)
		end
	end

	self.grid = grid
	self.initialized = false

	self.CellOpened = Signal.new()
	self.LifeLost = Signal.new()

	self.GameStarted = Signal.new()
	self.GameLost = Signal.new()
	self.GameWon = Signal.new()

	return setmetatable(self, Board)
end

function Board:getCell(x, y)
	local row = self.grid[y]
	return row and row[x]
end

function Board:attachCombo(combo)
	self.ComboData = combo
end

function Board:attachClock(clock)
	self.ClockData = clock
end

function Board:initialize(safeX, safeY)
	local candidates = MinePlacementStrategies.ConstraintAwareRingSafe(self, safeX, safeY, self.safeRadius)
	PlaceMines(self, candidates)

	CalculateCellNumbers(self)

	local count = 0
	for y = 1, self.height do
		for x = 1, self.width do
			if not self.grid[y][x]:isMine() then
				count += 1
			end
		end
	end

	self.totalSafeCells = count
	self.remainingSafeCells = count

	self.initialized = true

	self.GameStarted:Fire()
end

function Board:openCell(x, y)
	if not self.initialized then self:initialize(x, y) end

	local cell = self:getCell(x, y)
	if not cell or cell.state ~= CellStates.Closed then return end

	if cell:isMine() then
		cell.state = "Mine"
		self.CellOpened:Fire(cell)

		self.lives -= 1

		if self.lives <= 0 then
			self.GameLost:Fire(cell)
		else
			self.LifeLost:Fire(cell)
		end
		return
	end

	self:floodFill(cell)
end

function Board:solveCell(x, y)
	if not self.initialized then self:initialize(x, y) end

	local cell = self:getCell(x, y)
	if not cell or cell.state ~= CellStates.Closed then return end

	if cell:isMine() then
		cell.state = CellStates.Flagged
		self.CellOpened:Fire(cell)
		return
	end

	self:floodFill(cell)
end

function Board:toggleFlag(x, y)
	local cell = self:getCell(x, y)
	if not cell then return end

	if cell.state == CellStates.Closed then
		cell.state = CellStates.Flagged
	elseif cell.state == CellStates.Flagged then
		cell.state = CellStates.Closed
	else
		return
	end

	self.CellOpened:Fire(cell)
end

function Board:floodFill(cell, notFirstTimeRunning)
	if (cell.state ~= CellStates.Closed and cell.state ~= CellStates.Flagged) or cell:isMine() then return end

	cell.state = CellStates.Open
	self.remainingSafeCells -= 1

	self.CellOpened:Fire(cell)

	if self.remainingSafeCells == 0 then
		self.GameWon:Fire(cell)
		return
	end

	if self.ComboData and not notFirstTimeRunning then self.ComboData:onSuccessfulAction() end

	if cell.adjacentMines ~= 0 then return end

	for dy = -1, 1 do
		for dx = -1, 1 do
			if dx == 0 and dy == 0 then continue end
			local neighbor = self:getCell(cell.x + dx, cell.y + dy)
			if neighbor then self:floodFill(neighbor, true) end
		end
	end
end

function Board:Destroy()
	if self.CellOpened then self.CellOpened:Destroy() end
	if self.LifeLost then self.LifeLost:Destroy() end
	if self.GameLost then self.GameLost:Destroy() end
	if self.GameWon then self.GameWon:Destroy() end

	self.grid = nil
	self.ComboData = nil
	self.ClockData = nil
end

return Board
