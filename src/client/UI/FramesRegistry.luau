local FramesRegistry = {}

local registry = {}

function FramesRegistry.RegisterFrame(frameName, fn)
	registry[frameName] = fn

	return 0
end

function FramesRegistry.GetFrames()
	return registry
end

return FramesRegistry
