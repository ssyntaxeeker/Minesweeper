local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ButtonLinkAnimationsWrapper = require(ReplicatedStorage.Modules.UI.Utils.ButtonLinkAnimationsWrapper)
local FramesRegistry = require(ReplicatedStorage.Modules.UI.FramesRegistry)
local SetButtonDefaultAttributes = require(ReplicatedStorage.Modules.UI.Utils.SetButtonDefaultAttributes)
local TabManager = require(ReplicatedStorage.Modules.UI.Utils.TabManager)
local UIInterface = require(ReplicatedStorage.Modules.UI.UIInterface)

return FramesRegistry.RegisterFrame("Singleplayer", function(frame)
	local ChillButton = frame.Chill
	local BlitzButton = frame.Blitz
	local BackButton = frame.Back

	SetButtonDefaultAttributes(ChillButton)
	SetButtonDefaultAttributes(BlitzButton)
	SetButtonDefaultAttributes(BackButton)

	ButtonLinkAnimationsWrapper(ChillButton, {
		MouseButton1Up = function()
			TabManager.SwitchTab(UIInterface.UI.Chill)
		end,
	})

	ButtonLinkAnimationsWrapper(BlitzButton, {
		MouseButton1Up = function()
			TabManager.SwitchTab(UIInterface.UI.Blitz)
		end,
	})

	ButtonLinkAnimationsWrapper(BackButton, {
		MouseButton1Up = function()
			TabManager.SwitchTab(UIInterface.UI.Lobby)
		end,
	})
end)
