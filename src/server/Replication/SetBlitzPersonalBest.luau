local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

local Net = require(ReplicatedStorage.Packages.Net)
local ProfilesManager = require(ServerStorage.Modules.Data.Profiles.ProfilesManager)

local SetBlitzPersonalBestRE = Net:RemoteEvent("SetBlitzPersonalBest")

SetBlitzPersonalBestRE.OnServerEvent:Connect(function(player, pbTime)
	local proxy = ProfilesManager.GetProxy(player)
	if not proxy then return end

	proxy.__root.Gamemodes.Blitz.PersonalBest = pbTime
end)

return 0
