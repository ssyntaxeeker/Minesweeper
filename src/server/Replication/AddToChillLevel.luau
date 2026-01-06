local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

local Net = require(ReplicatedStorage.Packages.Net)
local ProfilesManager = require(ServerStorage.Modules.Data.Profiles.ProfilesManager)

local AddToChillLevelRE = Net:RemoteEvent("AddToChillLevel")

AddToChillLevelRE.OnServerEvent:Connect(function(player)
	local proxy = ProfilesManager.GetProxy(player)
	if not proxy then return end

	proxy.__root.Gamemodes.Chill.Level += 1
end)

return 0
