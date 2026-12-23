local event = game["ScriptService"]["NetworkEvent"]
local siz = script.Parent.Sizes
Input.KeyDown:Connect(function(key, gameFocused)
	if gameFocused == false then return end
	if key == Enums.KeyCode.R then
	if siz.Value ~= Vector3.New(1.1,2,1) then
	if Players.LocalPlayer.Wood.Value > 15 then
	if world["PlayerGUI"]["Building"].Visible == true then
		local message = NetMessage.New()
		message:AddVector3("siz",siz.Value)
		event:InvokeServer(message)
end
		end
		end
		end
		end)