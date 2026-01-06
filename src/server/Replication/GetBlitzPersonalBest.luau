local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

local Net = require(ReplicatedStorage.Packages.Net)
local ProfilesManager = require(ServerStorage.Modules.Data.Profiles.ProfilesManager)

local GetBlitzPersonalBestRF = Net:RemoteFunction("GetBlitzPersonalBest")

GetBlitzPersonalBestRF.OnServerInvoke = function(player)
	local proxy = ProfilesManager.GetProxy(player)
	if not proxy then return 0 end

	return proxy.__root.Gamemodes.Blitz.PersonalBest
end

return 0
