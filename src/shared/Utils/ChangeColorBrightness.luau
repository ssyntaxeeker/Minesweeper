return function(color: Color3, brightness: number): Color3
	brightness = math.clamp(brightness, 0, 1)

	local multiplier = brightness * 2

	return Color3.new(math.clamp(color.R * multiplier, 0, 1), math.clamp(color.G * multiplier, 0, 1), math.clamp(color.B * multiplier, 0, 1))
end
