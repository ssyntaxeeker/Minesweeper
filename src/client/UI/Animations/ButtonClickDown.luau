local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local ChangeColorBrightness = require(ReplicatedStorage.Shared.Utils.ChangeColorBrightness)

local Assets = ReplicatedStorage.Assets

local buttonTweenInfo = TweenInfo.new(0.1, Enum.EasingStyle.Linear)

return function(button)
	TweenService:Create(button, buttonTweenInfo, { BackgroundColor3 = ChangeColorBrightness(button:GetAttribute("OriginalColor"), 0.35) }):Play()

	Assets.Sounds.UI.ButtonClick:Play()
end
