local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

local Net = require(ReplicatedStorage.Packages.Net)
local ProfilesManager = require(ServerStorage.Modules.Data.Profiles.ProfilesManager)

local GetChillLevelRF = Net:RemoteFunction("GetChillLevel")

GetChillLevelRF.OnServerInvoke = function(player)
	local proxy = ProfilesManager.GetProxy(player)
	if not proxy then return 1 end

	return proxy.__root.Gamemodes.Chill.Level
end

return 0
