local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local rng = Random.new()

local DEFAULTS = {
	Duration = 0.35,
	PositionIntensity = 6,
	RotationIntensity = 12,
	ScaleIntensity = 0.06,
	Frequency = 1 / 60,
	SnapBackTime = 0.08,
}

return function(ui, config)
	if not ui or not ui.Parent then return end

	config = config or {}
	for k, v in DEFAULTS do
		if config[k] == nil then config[k] = v end
	end

	local startPos = ui.Position
	local startRot = ui.Rotation
	local startSize = ui.Size

	ui.AnchorPoint = Vector2.new(0.5, 0.5)

	local elapsed = 0
	local lastUpdate = 0

	local conn
	conn = RunService.RenderStepped:Connect(function(dt)
		elapsed += dt
		lastUpdate += dt

		if elapsed >= config.Duration then
			conn:Disconnect()

			TweenService:Create(ui, TweenInfo.new(config.SnapBackTime), {
				Position = startPos,
				Rotation = startRot,
				Size = startSize,
			}):Play()

			task.delay(config.SnapBackTime, function()
				if ui then ui:Destroy() end
			end)

			return
		end

		if lastUpdate >= config.Frequency then
			lastUpdate = 0

			local px = rng:NextNumber(-config.PositionIntensity, config.PositionIntensity)
			local py = rng:NextNumber(-config.PositionIntensity, config.PositionIntensity)
			local rot = rng:NextNumber(-config.RotationIntensity, config.RotationIntensity)
			local scale = 1 + rng:NextNumber(-config.ScaleIntensity, config.ScaleIntensity)

			ui.Position = startPos + UDim2.fromOffset(px, py)
			ui.Rotation = startRot + rot
			ui.Size = UDim2.fromScale(startSize.X.Scale * scale, startSize.Y.Scale * scale)
		end
	end)
end
