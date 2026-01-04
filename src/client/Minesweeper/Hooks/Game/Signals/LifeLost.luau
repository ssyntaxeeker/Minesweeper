local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LifeLost = require(ReplicatedStorage.Modules.Minesweeper.Visuals.LifeLost)

return function()
	LifeLost()
end
