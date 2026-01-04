local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ButtonClickDown = require(ReplicatedStorage.Modules.UI.Animations.ButtonClickDown)
local ButtonClickUp = require(ReplicatedStorage.Modules.UI.Animations.ButtonClickUp)
local ButtonHoverEnterSize = require(ReplicatedStorage.Modules.UI.Animations.ButtonHoverEnterSize)
local ButtonHoverLeaveSize = require(ReplicatedStorage.Modules.UI.Animations.ButtonHoverLeaveSize)
local ButtonLinkAnimationsWrapper = require(ReplicatedStorage.Modules.UI.Utils.ButtonLinkAnimationsWrapper)
local ButtonLinking = require(ReplicatedStorage.Modules.UI.Utils.ButtonLinking)
local ChillConfig = require(ReplicatedStorage.Shared.Config.ChillConfig)
local FramesRegistry = require(ReplicatedStorage.Modules.UI.FramesRegistry)
local SetButtonDefaultAttributes = require(ReplicatedStorage.Modules.UI.Utils.SetButtonDefaultAttributes)
local StartNextChillGame = require(ReplicatedStorage.Shared.Utils.StartNextChillGame)
local TabManager = require(ReplicatedStorage.Modules.UI.Utils.TabManager)
local UIInterface = require(ReplicatedStorage.Modules.UI.UIInterface)

return FramesRegistry.RegisterFrame("Chill", function(frame)
	local TopFrame = frame.Top
	local BottomFrame = frame.Bottom
	local BackButton = frame.Back
	local StartButton = BottomFrame.Start

	SetButtonDefaultAttributes(TopFrame)
	SetButtonDefaultAttributes(BottomFrame)
	SetButtonDefaultAttributes(BackButton)
	SetButtonDefaultAttributes(StartButton)

	ButtonLinking.LinkFunctions(StartButton, {
		MouseButton1Down = function()
			ButtonClickDown(StartButton)
		end,
		MouseButton1Up = function()
			ButtonClickUp(StartButton)

			TabManager.CloseTab(frame)
			StartNextChillGame(ChillConfig.calculateMinePercent(1))
		end,
		MouseEnter = function()
			ButtonHoverEnterSize(StartButton)
		end,
		MouseLeave = function()
			ButtonHoverLeaveSize(StartButton)
		end,
	})

	ButtonLinkAnimationsWrapper(BackButton, {
		MouseButton1Up = function()
			TabManager.SwitchTab(UIInterface.UI.Singleplayer)
		end,
	})
end)
