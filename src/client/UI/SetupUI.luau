local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local FramesRegistry = require(ReplicatedStorage.Modules.UI.FramesRegistry)
local LightingManager = require(ReplicatedStorage.Modules.Lighting.LightingManager)
local Schedules = require(ReplicatedStorage.Shared.Schedules)
local TabManager = require(ReplicatedStorage.Modules.UI.Utils.TabManager)
local UIInterface = require(ReplicatedStorage.Modules.UI.UIInterface)

local Assets = ReplicatedStorage.Assets

local localPlayer = Players.LocalPlayer

local PlayerGui = localPlayer:WaitForChild("PlayerGui")

local function init()
	local UI = Assets.UI.Main:Clone()

	UIInterface.UI = UI

	for frameName, fn in FramesRegistry.GetFrames() do
		local frame = UI[frameName]

		fn(frame)
	end

	UI.Parent = PlayerGui

	LightingManager.SetPreset("Lobby")

	TabManager.OpenTab(UI.Lobby)
end

return Schedules.Boot.job(init)
