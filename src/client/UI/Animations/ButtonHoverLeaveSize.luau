local TweenService = game:GetService("TweenService")

local buttonTweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)

return function(button)
	TweenService:Create(button, buttonTweenInfo, { Size = button:GetAttribute("OriginalSize") }):Play()
end
