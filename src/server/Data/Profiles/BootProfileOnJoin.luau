local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

local DataInterface = require(ServerStorage.Modules.Data.DataInterface)
local DataTemplates = require(ServerStorage.Modules.Data.DataTemplates)
local ProfileStore = require(ServerStorage.Packages.ProfileStore)
local ProfilesManager = require(ServerStorage.Modules.Data.Profiles.ProfilesManager)
local Schedules = require(ReplicatedStorage.Shared.Schedules)

local function bootProfile(player)
	local PlayerDataTemplate = DataTemplates.PlayerData
	local ProfileDataStore = ProfileStore.New("PlayerData" .. DataInterface.profileDataVersion, PlayerDataTemplate)

	ProfilesManager.CreateProfile(player, ProfileDataStore)
end

local function shutdownProfile(player)
	ProfilesManager.CloseProfile(player)
end

local function init()
	for _, player in Players:GetPlayers() do
		task.spawn(function()
			bootProfile(player)
		end)
	end

	Players.PlayerAdded:Connect(bootProfile)
	Players.PlayerRemoving:Connect(shutdownProfile)
end

return Schedules.Boot.job(init)
