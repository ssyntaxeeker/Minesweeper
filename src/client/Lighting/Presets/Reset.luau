local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local PresetsManager = require(ReplicatedStorage.Modules.Lighting.PresetsManager)

return PresetsManager.AddPreset("Reset", function()
	Lighting.Color.Enabled = false
	Lighting.Blur.Enabled = false
end)
