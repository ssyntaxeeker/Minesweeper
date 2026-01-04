return function(button)
	if button:GetAttribute("OriginalColor") then return end

	button:SetAttribute("OriginalColor", button.BackgroundColor3)
	button:SetAttribute("OriginalPosition", button.Position)
	button:SetAttribute("OriginalSize", button.Size)
end
