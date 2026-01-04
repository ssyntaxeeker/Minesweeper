local MIN = 0.10
local CAP = 0.65

local TARGET_LEVEL = 500
local TARGET_PERCENT = 0.40

local SCALE = (TARGET_PERCENT - MIN) / math.log(TARGET_LEVEL)

return {
	calculateMinePercent = function(level)
		level = math.max(level, 1)

		local percent = MIN + SCALE * math.log(level)

		return math.clamp(percent, MIN, CAP)
	end,

	getLevelFromMinePercent = function(minePercent)
		minePercent = math.clamp(minePercent, MIN, CAP)

		if minePercent <= MIN then return 1 end

		local level = math.exp((minePercent - MIN) / SCALE)

		return math.max(1, math.floor(level + 0.5))
	end,
}
