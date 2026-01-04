local ReplicatedStorage = game:GetService("ReplicatedStorage")

local TextColorPatterns = require(ReplicatedStorage.Shared.Settings.TextColorPatterns)

local currentPatterns = TextColorPatterns.Winter
local lastPattern = 0

local function getNextPattern(text)
	lastPattern += 1
	if lastPattern > #currentPatterns then lastPattern = 1 end

	local pattern = currentPatterns[lastPattern]
	local result = ""

	for i = 1, #text do
		local char = text:sub(i, i)
		if char ~= " " then
			local color = pattern[((i - 1) % #pattern) + 1]
			result ..= string.format(
				'<font color="rgb(%d,%d,%d)">%s</font>',
				math.floor(color.R * 255),
				math.floor(color.G * 255),
				math.floor(color.B * 255),
				char
			)
		else
			result ..= char
		end
	end

	return result
end

return getNextPattern
