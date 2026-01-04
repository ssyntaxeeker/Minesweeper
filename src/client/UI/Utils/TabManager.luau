local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local ButtonLinking = require(ReplicatedStorage.Modules.UI.Utils.ButtonLinking)
local FramesRegistry = require(ReplicatedStorage.Modules.UI.FramesRegistry)
local UIInterface = require(ReplicatedStorage.Modules.UI.UIInterface)

local TabManager = {}

local buttonTweenInfo = TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut)

local function PlayAndDestroyTween(tween, fn)
	tween:Play()

	tween.Completed:Once(function()
		if fn then fn() end

		tween:Destroy()
	end)
end

local function getClosePosition(originalPosition)
	local side = originalPosition.X.Scale >= 0 and 1 or -1

	return originalPosition + UDim2.fromScale(side * 1.5, 0)
end

function TabManager.OpenTab(frame)
	UIInterface.currentTab = frame

	for _, button in frame:GetChildren() do
		if not button:IsA("ImageButton") and not button:IsA("Frame") then continue end

		button.Position = getClosePosition(button:GetAttribute("OriginalPosition"))
	end

	frame.Visible = true

	for _, button in frame:GetChildren() do
		if not button:IsA("ImageButton") and not button:IsA("Frame") then continue end

		local originalPosition = button:GetAttribute("OriginalPosition")
		local buttonTween = TweenService:Create(button, buttonTweenInfo, { Position = originalPosition })

		PlayAndDestroyTween(buttonTween)
		task.wait(0.1)
	end

	task.wait(buttonTweenInfo.Time / 1.5)

	for frameName, fn in FramesRegistry.GetFrames() do
		if frameName ~= frame.Name then continue end

		fn(frame)
	end
end

function TabManager.CloseTab(frame)
	UIInterface.currentTab = nil

	for _, button in frame:GetChildren() do
		if not button:IsA("ImageButton") and not button:IsA("Frame") then continue end

		ButtonLinking.UnlinkInstance(button)

		local originalPosition = button:GetAttribute("OriginalPosition")
		local buttonTween = TweenService:Create(button, buttonTweenInfo, { Position = getClosePosition(originalPosition) })

		PlayAndDestroyTween(buttonTween)
		task.wait(0.1)
	end

	task.wait(buttonTweenInfo.Time / 1.5)

	frame.Visible = false
end

function TabManager.SwitchTab(newTab)
	TabManager.CloseTab(UIInterface.currentTab)
	TabManager.OpenTab(newTab)
end

return TabManager
