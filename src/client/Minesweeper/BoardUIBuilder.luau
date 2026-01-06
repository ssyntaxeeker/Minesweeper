local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local Closed = require(ReplicatedStorage.Modules.Minesweeper.Visuals.Closed)

return function(board, rootFrame, janitor)
	local uiByCell = {}

	local grid = rootFrame:FindFirstChildOfClass("UIGridLayout")
	local template = rootFrame:FindFirstChild("CellTemplate")

	assert(grid, "UIGridLayout missing")
	assert(template, "CellTemplate missing")

	local function updateCellSize()
		local frameSize = rootFrame.AbsoluteSize

		local size = math.clamp(math.min(frameSize.X / board.width, frameSize.Y / board.height), 7, 999)

		grid.CellSize = UDim2.fromOffset(size, size)
	end

	grid.FillDirection = Enum.FillDirection.Horizontal
	grid.FillDirectionMaxCells = board.width

	updateCellSize()
	rootFrame:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateCellSize)

	for y = 1, board.height do
		for x = 1, board.width do
			local cell = board:getCell(x, y)

			local button = template:Clone()
			button.Visible = true
			button.Name = `{x}-{y}`
			button.Parent = rootFrame

			Closed(cell, button)

			janitor:Add(button.MouseButton1Down:Connect(function()
				if UserInputService:IsKeyDown(Enum.KeyCode.B) then
					board:solveCell(x, y)
				else
					board:openCell(x, y)
				end
			end))

			janitor:Add(button.MouseButton2Down:Connect(function()
				board:toggleFlag(x, y)
			end))

			uiByCell[cell] = button
		end
	end

	return uiByCell
end
