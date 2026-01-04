local Strategies = {}

-- 1. Classic: square safe zone (standard Minesweeper)
function Strategies.SquareSafe(board, safeX, safeY, radius)
	local out = {}

	for y = 1, board.height do
		for x = 1, board.width do
			if math.abs(x - safeX) > radius or math.abs(y - safeY) > radius then table.insert(out, board.grid[y][x]) end
		end
	end

	return out
end

-- 2. RingSafe: no mines close, but allowed shortly after
function Strategies.RingSafe(board, safeX, safeY, innerRadius)
	local out = {}

	for y = 1, board.height do
		for x = 1, board.width do
			local d = math.max(math.abs(x - safeX), math.abs(y - safeY))

			if d > innerRadius then table.insert(out, board.grid[y][x]) end
		end
	end

	return out
end

-- 6. ConstraintAwareRingSafe: ring-safe + reduces 50/50s
function Strategies.ConstraintAwareRingSafe(board, safeX, safeY, innerRadius)
	local out = {}

	for y = 1, board.height do
		for x = 1, board.width do
			local dx = math.abs(x - safeX)
			local dy = math.abs(y - safeY)

			if dx > innerRadius or dy > innerRadius then table.insert(out, board.grid[y][x]) end
		end
	end

	-- Second pass: bias toward clustered placements
	-- (duplicate candidates that already have nearby candidates)
	local clustered = {}

	for _, cell in out do
		local neighbors = 0

		for dy = -1, 1 do
			for dx = -1, 1 do
				if dx == 0 and dy == 0 then continue end

				local n = board:getCell(cell.x + dx, cell.y + dy)
				if n then
					local ndx = math.abs(n.x - safeX)
					local ndy = math.abs(n.y - safeY)

					if ndx > innerRadius or ndy > innerRadius then
						neighbors += 1
					end
				end
			end
		end

		-- More neighbors = more weight
		for _ = 1, math.max(1, neighbors - 1) do
			table.insert(clustered, cell)
		end
	end

	return #clustered > 0 and clustered or out
end

-- 3. NoFloodStart: guarantees first cell is safe but neighbors are NOT
function Strategies.NoFloodStart(board, safeX, safeY)
	local out = {}

	for y = 1, board.height do
		for x = 1, board.width do
			if not (x == safeX and y == safeY) then table.insert(out, board.grid[y][x]) end
		end
	end

	return out
end

-- 4. DistanceWeighted: mines prefer being close to start
function Strategies.DistanceWeighted(board, safeX, safeY)
	local out = {}

	for y = 1, board.height do
		for x = 1, board.width do
			local d = math.abs(x - safeX) + math.abs(y - safeY)
			local weight = math.max(1, d)

			for _ = 1, weight do
				table.insert(out, board.grid[y][x])
			end
		end
	end

	return out
end

-- 5. Chunked: encourages small safe patches everywhere
function Strategies.Chunked(board)
	local out = {}

	for y = 1, board.height do
		for x = 1, board.width do
			if math.random() < 0.8 then table.insert(out, board.grid[y][x]) end
		end
	end

	return out
end

return Strategies
