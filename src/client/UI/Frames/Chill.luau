local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ButtonClickDown = require(ReplicatedStorage.Modules.UI.Animations.ButtonClickDown)
local ButtonClickUp = require(ReplicatedStorage.Modules.UI.Animations.ButtonClickUp)
local ButtonHoverEnterSize = require(ReplicatedStorage.Modules.UI.Animations.ButtonHoverEnterSize)
local ButtonHoverLeaveSize = require(ReplicatedStorage.Modules.UI.Animations.ButtonHoverLeaveSize)
local ButtonLinkAnimationsWrapper = require(ReplicatedStorage.Modules.UI.Utils.ButtonLinkAnimationsWrapper)
local ButtonLinking = require(ReplicatedStorage.Modules.UI.Utils.ButtonLinking)
local ChillConfig = require(ReplicatedStorage.Shared.Config.ChillConfig)
local FramesRegistry = require(ReplicatedStorage.Modules.UI.FramesRegistry)
local Net = require(ReplicatedStorage.Packages.Net)
local SetButtonDefaultAttributes = require(ReplicatedStorage.Modules.UI.Utils.SetButtonDefaultAttributes)
local StartNextChillGame = require(ReplicatedStorage.Shared.Utils.StartNextChillGame)
local TabManager = require(ReplicatedStorage.Modules.UI.Utils.TabManager)
local UIInterface = require(ReplicatedStorage.Modules.UI.UIInterface)

local GetChillLevelRF = Net:RemoteFunction("GetChillLevel")

local chillLevel = 1

local function setLevelText(bottomFrame)
	local level = GetChillLevelRF:InvokeServer()

	bottomFrame.Level.Text = `LV. {level}`
	chillLevel = level
end

return FramesRegistry.RegisterFrame("Chill", function(frame)
	local TopFrame = frame.Top
	local BottomFrame = frame.Bottom
	local BackButton = frame.Back
	local StartButton = BottomFrame.Start

	SetButtonDefaultAttributes(TopFrame)
	SetButtonDefaultAttributes(BottomFrame)
	SetButtonDefaultAttributes(BackButton)
	SetButtonDefaultAttributes(StartButton)

	task.spawn(function()
		setLevelText(BottomFrame)
	end)

	ButtonLinking.LinkFunctions(StartButton, {
		MouseButton1Down = function()
			ButtonClickDown(StartButton)
		end,
		MouseButton1Up = function()
			ButtonClickUp(StartButton)

			TabManager.CloseTab(frame)
			StartNextChillGame(ChillConfig.calculateMinePercent(chillLevel))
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
