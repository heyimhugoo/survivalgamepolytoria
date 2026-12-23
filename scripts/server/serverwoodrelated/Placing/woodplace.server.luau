-- this script places the wood. Related to Wow
local event = game["ScriptService"]["NetworkEvent"]

event.InvokedServer:Connect(function(player, message)
	player.Wood.Value = player.Wood.Value - 15
  local wood = Instance.New("Part")
	wood.Parent = game["Environment"]["Blocks"]
	print(wood.GetParent())
	wood.Color = Color.FromRGB(199,127,76)
	wood.Size = message:GetVector3("siz")
	print(wood.Size)
	wood.Position = (player.Position + player.Forward * 5) + Vector3.New(0,(wood.Size.Y / 2) - 3, 0)
	wood.Rotation = Vector3.New(0,player.Rotation.Y,0)
	print(wood.Position)
	local Val = Instance.New("NumberValue")
	Val.Name = "Health"
	Val.Parent = wood
	print(Val.GetParent())
	Val.Value = 100
	print(Val.Value)
end)