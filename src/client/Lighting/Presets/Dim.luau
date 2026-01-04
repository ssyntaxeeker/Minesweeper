local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local PresetsManager = require(ReplicatedStorage.Modules.Lighting.PresetsManager)

return PresetsManager.AddPreset("Dim", function()
	Lighting.Color.Brightness = -0.2
	Lighting.Color.Contrast = -0.1
	Lighting.Color.Saturation = -0.6
	Lighting.Color.TintColor = Color3.fromRGB(68, 68, 68)

	Lighting.Blur.Size = 15

	Lighting.Color.Enabled = true
	Lighting.Blur.Enabled = true
end)
