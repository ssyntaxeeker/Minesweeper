return function(elapsed)
	local minutes = math.floor(elapsed / 60)

	local secondsFloat = elapsed % 60
	local seconds = math.floor(secondsFloat)
	local decimals = math.floor((secondsFloat - seconds) * 100)

	return string.format("%02d:%02d,%02d", minutes, seconds, decimals)
end
