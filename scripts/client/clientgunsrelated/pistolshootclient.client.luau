local event = script.Parent.NetworkEvent
local AmmoMax = script.Parent.Ammo.Value
local Ammo = script.Parent.Ammo
local GUI = PlayerGUI.AmmoGUI.UILabel
local pause = false
Input.KeyDown:Connect(function(key, gameFocused)
	if pause == false then
	if gameFocused == false then return end
	if key == Enums.KeyCode.MouseLeft then
	if script.Parent.Holder ~= nil then
	if Ammo.Value > 0 then
		local message = NetMessage.New()
		message:AddVector3("pos", Input.GetMouseWorldPosition())
		event:InvokeServer(message)
		Ammo.Value = Ammo.Value - 1
		GUI.Text = (Ammo.Value.."/"..AmmoMax)
		wait(script.Parent.Cooldown.Value)
			end
	if Ammo.Value <=0 then
	pause = true
	GUI.Text = ("Reloading")
	print("reloading")
	script.Parent.ReloadSound:Play()
	wait(script.Parent.Reload.Value)
	Ammo.Value = AmmoMax
	print("reloaded")
	print(Ammo.Value)
	GUI.Text = (Ammo.Value.."/"..AmmoMax)
	pause = false
			end
			end
			end
			end
			end)
			
Input.KeyDown:Connect(function(key, gameFocused)
	if pause == false then
	if gameFocused == false then return end
	if key == Enums.KeyCode.R then
	if script.Parent.Holder ~= nil then
	pause = true
	GUI.Text = ("Reloading")
	print("reloading")
	script.Parent.ReloadSound:Play()
	wait(script.Parent.Reload.Value)
	Ammo.Value = AmmoMax
	print("reloaded")
	print(Ammo.Value)
	GUI.Text = (Ammo.Value.."/"..AmmoMax)
	pause = false
end
end
end
end)
script.Parent.Equipped:Connect(function()
    GUI.Parent.Visible = true
		GUI.Text = (Ammo.Value.."/"..AmmoMax)
end)
script.Parent.Unequipped:Connect(function()
    GUI.Parent.Visible = false
end)