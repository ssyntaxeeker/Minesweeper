return function(board)
	for y = 1, board.height do
		for x = 1, board.width do
			local cell = board.grid[y][x]
			if cell:isMine() then continue end

			local count = 0
			for dy = -1, 1 do
				for dx = -1, 1 do
					local row = board.grid[y + dy]
					local neighbor = row and row[x + dx]
					if neighbor and neighbor:isMine() then
						count += 1
					end
				end
			end

			cell.adjacentMines = count
		end
	end
end
