Input.KeyDown:Connect(function(key,game_input)
	if not game_input then return end
		if nil then return end
	    if key == Enums.KeyCode.E then
				if script.Parent.Visible == true then
					script.Parent.Visible = false
					ScriptService.Sizes.Value = Vector3.New(1.1,2,1)
				else
					script.Parent.UILabel.Text = (Players.LocalPlayer.Wood.Value)
					script.Parent.Visible = true
				end
			end
end)