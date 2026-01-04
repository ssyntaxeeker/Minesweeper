return function(livesUI, board)
	local lifeTemplate = livesUI.LifeTemplate

	for _ = 1, board.lives do
		local newLife = lifeTemplate:Clone()
		newLife.Visible = true
		newLife.Name = "Life"
		newLife.Parent = livesUI
	end
end
