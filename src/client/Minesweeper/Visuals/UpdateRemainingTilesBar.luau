local ReplicatedStorage = game:GetService("ReplicatedStorage")

local GameInterface = require(ReplicatedStorage.Modules.Minesweeper.GameInterface)

return function(board)
	local RemainingTilesUI = GameInterface.rootUI.RemainingTiles

	if not board.remainingSafeCells then return end

	RemainingTilesUI.Bar.Size = UDim2.fromScale(1, (1 - board.remainingSafeCells / board.totalSafeCells))
end
