local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ButtonLinkAnimationsWrapper = require(ReplicatedStorage.Modules.UI.Utils.ButtonLinkAnimationsWrapper)
local FramesRegistry = require(ReplicatedStorage.Modules.UI.FramesRegistry)
local SetButtonDefaultAttributes = require(ReplicatedStorage.Modules.UI.Utils.SetButtonDefaultAttributes)
local TabManager = require(ReplicatedStorage.Modules.UI.Utils.TabManager)
local UIInterface = require(ReplicatedStorage.Modules.UI.UIInterface)

return FramesRegistry.RegisterFrame("Lobby", function(frame)
	local SingleplayerButton = frame.Singleplayer
	local AboutButton = frame.About

	SetButtonDefaultAttributes(SingleplayerButton)
	SetButtonDefaultAttributes(AboutButton)

	ButtonLinkAnimationsWrapper(SingleplayerButton, {
		MouseButton1Up = function()
			TabManager.SwitchTab(UIInterface.UI.Singleplayer)
		end,
	})
	ButtonLinkAnimationsWrapper(AboutButton)
end)
