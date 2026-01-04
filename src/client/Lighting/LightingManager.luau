local ReplicatedStorage = game:GetService("ReplicatedStorage")

local PresetsManager = require(ReplicatedStorage.Modules.Lighting.PresetsManager)

local LightingManager = {}

function LightingManager.SetPreset(preset)
	local presetFn = PresetsManager.GetPreset(preset)
	if not presetFn then return end

	presetFn()
end

return LightingManager
