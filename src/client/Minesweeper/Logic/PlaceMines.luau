local ReplicatedStorage = game:GetService("ReplicatedStorage")

local CellContents = require(ReplicatedStorage.Shared.Config.CellContents)

return function(board, candidates)
	local total = math.floor(board.width * board.height * board.minePercent)
	total = math.min(total, #candidates)

	for i = #candidates, 2, -1 do
		local j = math.random(i)
		candidates[i], candidates[j] = candidates[j], candidates[i]
	end

	for i = 1, total do
		candidates[i].content = CellContents.Mine
	end
end
