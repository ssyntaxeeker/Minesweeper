local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local BlinkTextWithPattern = require(ReplicatedStorage.Shared.Utils.BlinkTextWithPattern)
local ComboColors = require(ReplicatedStorage.Shared.Settings.ComboColors)
local DecorationsConfig = require(ReplicatedStorage.Shared.Config.DecorationsConfig)

local Assets = ReplicatedStorage.Assets

local tweenInfoShort = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local tweenInfoLevel = TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

return function(combo, comboFrame, janitor)
	local timeBar = comboFrame:FindFirstChild("ComboTimeBar")
	local levelLabel = comboFrame:FindFirstChild("Level")

	if not timeBar or not levelLabel then
		warn("ComboUI.Bind failed: missing UI elements")
		return janitor
	end

	local fill = timeBar:FindFirstChild("Fill")
	if not fill then
		warn("ComboUI.Bind failed: ComboTimeBar.Fill missing")
		return janitor
	end

	levelLabel.Text = "X" .. combo.level
	levelLabel.Rotation = 0

	fill.Size = UDim2.fromScale(0, 1)

	local function getColorsForLevel(level)
		return ComboColors.LevelColors[level] or ComboColors.Default
	end

	local blinkConn = true
	task.spawn(function()
		while blinkConn do
			comboFrame.FrameTitle.Text = BlinkTextWithPattern("COMBO")
			task.wait(DecorationsConfig.defaultTimeBetweenBlinks / math.clamp(combo.level / 1.5, 1, 3))
		end
	end)

	janitor:Add(function()
		blinkConn = false
	end)

	janitor:Add(combo.CounterChanged:Connect(function(value, max)
		local ratio = max > 0 and value / max or 0
		ratio = math.clamp(ratio, 0, 1)

		local colors = getColorsForLevel(combo.level)

		TweenService:Create(fill, tweenInfoShort, {
			Size = UDim2.fromScale(ratio, 1),
			BackgroundColor3 = colors.BarFull:Lerp(colors.BarEmpty, 1 - ratio),
		}):Play()
	end))

	local originalLevelLabelSize = levelLabel.Size
	janitor:Add(combo.LevelChanged:Connect(function(level, previousLevel)
		levelLabel.Text = "X" .. level

		local colors = getColorsForLevel(level)
		levelLabel.TextColor3 = colors.Text

		levelLabel.Size = UDim2.fromScale(1, 1)
		levelLabel.Rotation = 0

		local tweenUp = TweenService:Create(levelLabel, tweenInfoLevel, {
			Size = UDim2.fromScale(originalLevelLabelSize.X.Scale * 1.2, originalLevelLabelSize.Y.Scale * 1.2),
			Rotation = 15,
		})
		local tweenBack = TweenService:Create(levelLabel, tweenInfoLevel, {
			Size = originalLevelLabelSize,
			Rotation = 0,
		})

		local comboSound = level > previousLevel and Assets.Sounds.Combo.LevelUp or Assets.Sounds.Combo.LevelDown
		comboSound:Play()

		tweenUp:Play()
		tweenUp.Completed:Connect(function()
			tweenBack:Play()
		end)
	end))

	return janitor
end
