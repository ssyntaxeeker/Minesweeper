local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local GameInterface = require(ReplicatedStorage.Modules.Minesweeper.GameInterface)

local LivesSoundAssets = ReplicatedStorage.Assets.Sounds.Lives

local lifeTweenInfo = TweenInfo.new(0.25, Enum.EasingStyle.Elastic)
local strokeTweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)

return function()
	local LivesUI = GameInterface.rootUI.Lives

	local lifeUI

	for _, frame in LivesUI:GetChildren() do
		if frame.Name ~= "Life" or frame:GetAttribute("Fake") then continue end

		lifeUI = frame
		break
	end

	if not lifeUI then return end

	lifeUI:SetAttribute("Fake", true)

	local tween = TweenService:Create(lifeUI, lifeTweenInfo, { TextTransparency = 1 })
	tween:Play()

	local strokeTween = TweenService:Create(lifeUI.Stroke, strokeTweenInfo, { Transparency = 1 })
	strokeTween:Play()

	LivesSoundAssets.TakeDamage:Play()

	tween.Completed:Connect(function()
		lifeUI:Destroy()

		tween:Destroy()
		strokeTween:Destroy()
	end)
end
