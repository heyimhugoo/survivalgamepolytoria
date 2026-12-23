local function ray(player)
	player.RayPassthrough = 1
	valu = Instance.New("NumberValue")
	valu.Name = "Wood"
	valu.SetParent(player)
	valu.Value = 1000
	print("yeah this works")
end

for _, player in Players:GetPlayers() do
	ray(player)
end
Players.ChildAdded:Connect(ray)