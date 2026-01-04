local PresetsManager = {}

local presets = {}

function PresetsManager.AddPreset(presetName, fn)
	presets[presetName] = fn

	return 0
end

function PresetsManager.GetPreset(presetName)
	return presets[presetName]
end

return PresetsManager
