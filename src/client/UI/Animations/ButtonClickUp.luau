local TweenService = game:GetService("TweenService")

local buttonTweenInfo = TweenInfo.new(0.1, Enum.EasingStyle.Linear)

return function(button)
	TweenService:Create(button, buttonTweenInfo, { BackgroundColor3 = button:GetAttribute("OriginalColor") }):Play()
end
