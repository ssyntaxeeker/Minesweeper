local ReplicatedStorage = game:GetService("ReplicatedStorage")

local FormatTimeForRecord = require(ReplicatedStorage.Shared.Utils.FormatTimeForRecord)

return function(clock, RecordsUI)
	clock.Tick:Connect(function()
		RecordsUI.PBLabel.Text = FormatTimeForRecord(clock:GetTime())
	end)
end
