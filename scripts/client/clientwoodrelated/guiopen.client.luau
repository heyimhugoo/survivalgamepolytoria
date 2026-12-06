 
Input.KeyDown:Connect(function(key,game_input)
	if not game_input then return end
		if nil then return end
	    if key == Enums.KeyCode.E then
				if script.Parent["GUI"].Visible == true then
					script.Parent["GUI"].Visible = false
					ScriptService.Sizes.Value = Vector3.New(1,2,1)
				else
					script.Parent["GUI"].Visible = true
				end
			end
end)