local ButtonLinking = {}

local links = {}

function ButtonLinking.LinkFunctions(instance, fns)
	if not links[instance] then links[instance] = {} end

	for name, fn in fns do
		if links[instance][name] then links[instance][name]:Disconnect() end

		links[instance][name] = instance[name]:Connect(fn)
	end
end

function ButtonLinking.UnlinkInstance(instance)
	local instanceLinks = links[instance]
	if not instanceLinks then return end

	for index, fn in instanceLinks do
		fn:Disconnect()
		instanceLinks[index] = nil
	end
end

return ButtonLinking
