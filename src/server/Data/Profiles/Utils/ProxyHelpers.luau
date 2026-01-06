local ProxyHelpers = {}

local ProxyMT = {}
ProxyMT.__metatable = "Locked Proxy"

local function resolve(root, path)
	local current = root
	for i = 1, #path do
		current = current[path[i]]
		if current == nil then return nil end
	end
	return current
end

local function ensurePath(root, path)
	local current = root
	for i = 1, #path do
		local key = path[i]
		if type(current[key]) ~= "table" then current[key] = {} end
		current = current[key]
	end
	return current
end

local function extendPath(path, key)
	local new = table.create(#path + 1)
	for i = 1, #path do
		new[i] = path[i]
	end
	new[#new + 1] = key
	return new
end

function ProxyMT.__index(self, key)
	if key == "__isProxy" then return true end

	local root = rawget(self, "__root")
	local path = rawget(self, "__path")
	local cache = rawget(self, "__cache")

	if cache[key] then return cache[key] end

	local newPath = extendPath(path, key)
	local value = resolve(root, newPath)

	if type(value) == "table" then
		local proxy = ProxyHelpers.CreateProxy(root, newPath)
		cache[key] = proxy
		return proxy
	end

	return value
end

function ProxyMT.__newindex(self, key, value)
	local root = rawget(self, "__root")

	local parent = ensurePath(root, rawget(self, "__path"))
	parent[key] = value
end

function ProxyMT.__iter(self)
	local root = rawget(self, "__root")
	local path = rawget(self, "__path")
	local tbl = resolve(root, path)

	if type(tbl) ~= "table" then
		return function() end
	end

	return next, tbl
end

function ProxyMT.__len(self)
	local root = rawget(self, "__root")
	local path = rawget(self, "__path")
	local tbl = resolve(root, path)

	if type(tbl) ~= "table" then return 0 end

	return #tbl
end

function ProxyHelpers.CreateProxy(root, path)
	return setmetatable({
		__root = root,
		__path = path or {},
		__cache = {},
	}, ProxyMT)
end

function ProxyHelpers.insert(proxy, value)
	assert(proxy.__isProxy, "Expected proxy")
	local root = rawget(proxy, "__root")
	local path = rawget(proxy, "__path")

	local tbl = ensurePath(root, path)
	table.insert(tbl, value)
end

function ProxyHelpers.remove(proxy, index)
	assert(proxy.__isProxy, "Expected proxy")
	local root = rawget(proxy, "__root")
	local path = rawget(proxy, "__path")

	local tbl = resolve(root, path)
	return table.remove(tbl, index)
end

return ProxyHelpers
