local function outside(wood)
	PlayerGUI.MEGAKEYSHEALTH.UILabel.Text = (script.Parent.Health.Value)
	if script.Parent.Health.Value < 1 then
	PlayerGUI.MEGAKEYSHEALTH.Visible = false
	end
end
if script.Parent.Parent ~= ServerHidden then
PlayerGUI.MEGAKEYSHEALTH.Visible = true
end
script.Parent.Health.Changed:Connect(outside)