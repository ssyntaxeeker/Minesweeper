local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local localPlayer = Players.LocalPlayer
local PlayerGui = localPlayer:WaitForChild("PlayerGui")

local SingleplayerUIFunctions = {}

local gameTweenInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut)

function SingleplayerUIFunctions.CreateUI(gameTemplate, parent)
	local gameUI = gameTemplate:Clone()

	gameUI.Size = UDim2.fromScale(0, 0)

	gameUI.Parent = parent or PlayerGui.Minesweeper

	return gameUI
end

function SingleplayerUIFunctions.PlayStartAnimation(UI)
	TweenService:Create(UI, gameTweenInfo, { Size = UDim2.fromScale(1, 1), Rotation = 360 }):Play()
end

function SingleplayerUIFunctions.PlayEndAnimation(UI)
	TweenService:Create(UI, gameTweenInfo, { Size = UDim2.fromScale(0, 0), Rotation = 0 }):Play()
end

return SingleplayerUIFunctions
