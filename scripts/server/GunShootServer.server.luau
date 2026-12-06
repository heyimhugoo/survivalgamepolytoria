local event = script.Parent.NetworkEvent

event.InvokedServer:Connect(function(player, message)
	local hit = Environment:Raycast(script.Parent.Position,(message:GetVector3("pos") - script.Parent.Position):Normalize(),10000,{player})
	script.Parent.Sound:Play()
	if not hit then return end
	print("shooting")
	if hit.Instance.Parent == Environment.Folder then
	hit.Instance.Health.Value = hit.Instance.Health.Value - 40
	print(hit.Instance.Name)
	print("shot")
end
end)