local event = script.Parent.NetworkEvent
Input.KeyDown:Connect(function(key, gameFocused)
	if gameFocused == false then return end
	if key == Enums.KeyCode.MouseLeft then
	if script.Parent.Holder ~= nil then
		local message = NetMessage.New()
		message:AddVector3("pos", Input.GetMouseWorldPosition())
		event:InvokeServer(message)
			end
			end
			end)