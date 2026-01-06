local Players = game:GetService("Players")
local ServerStorage = game:GetService("ServerStorage")

local ProxyHelpers = require(ServerStorage.Modules.Data.Profiles.Utils.ProxyHelpers)

local ProfilesManager = {}

local profiles = {}
local proxies = {}

local function onProfileLoadFail(player)
	player:Kick("Profile did not load properly, please rejoin.")
end

local function onSessionEnd(player)
	profiles[player] = nil
	player:Kick("Profile session ended, please rejoin.")
end

local function setUpProxy(player, profile)
	proxies[player] = ProxyHelpers.CreateProxy(profile.Data)
end

function ProfilesManager.CreateProfile(player, playerStore)
	local profile = playerStore:StartSessionAsync(`{player.UserId}`, {
		Cancel = function()
			return player.Parent ~= Players
		end,
	})

	if not profile then
		onProfileLoadFail(player)
		return
	end

	profile:AddUserId(player.UserId)
	profile:Reconcile()

	profile.OnSessionEnd:Connect(function()
		onSessionEnd(player)
	end)

	if not player or not player.Parent then profile:EndSession() end

	profiles[player] = profile

	setUpProxy(player, profile)

	return profile
end

function ProfilesManager.CloseProfile(player)
	local profile = profiles[player]
	if not profile then return end

	profile:EndSession()
end

function ProfilesManager.GetProxy(player)
	return proxies[player]
end

function ProfilesManager.GetProfile(player)
	return profiles[player]
end

return ProfilesManager
