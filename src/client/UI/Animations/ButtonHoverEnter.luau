local TweenService = game:GetService("TweenService")

local buttonTweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)

local function getHoverPosition(originalPosition)
	local side = originalPosition.X.Scale >= 0 and 1 or -1

	return originalPosition - UDim2.fromOffset(side * 10, 0)
end

return function(button)
	TweenService:Create(button, buttonTweenInfo, { Position = getHoverPosition(button:GetAttribute("OriginalPosition")) }):Play()
end
