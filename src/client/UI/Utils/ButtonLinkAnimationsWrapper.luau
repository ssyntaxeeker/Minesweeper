local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ButtonClickDown = require(ReplicatedStorage.Modules.UI.Animations.ButtonClickDown)
local ButtonClickUp = require(ReplicatedStorage.Modules.UI.Animations.ButtonClickUp)
local ButtonHoverEnter = require(ReplicatedStorage.Modules.UI.Animations.ButtonHoverEnter)
local ButtonHoverLeave = require(ReplicatedStorage.Modules.UI.Animations.ButtonHoverLeave)
local ButtonLinking = require(ReplicatedStorage.Modules.UI.Utils.ButtonLinking)

return function(button, extraFunctions)
	local buttonFunctions = {
		MouseButton1Down = function()
			ButtonClickDown(button)
		end,
		MouseButton1Up = function()
			ButtonClickUp(button)
		end,
		MouseEnter = function()
			ButtonHoverEnter(button)
		end,
		MouseLeave = function()
			ButtonHoverLeave(button)
		end,
	}

	if extraFunctions then
		for name, extraFn in extraFunctions do
			local defaultFn = buttonFunctions[name]

			if defaultFn then
				buttonFunctions[name] = function(...)
					defaultFn(...)
					extraFn(...)
				end
			else
				buttonFunctions[name] = extraFn
			end
		end
	end

	ButtonLinking.LinkFunctions(button, buttonFunctions)
end
