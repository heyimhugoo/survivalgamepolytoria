local function ray(player)
	player.RayPassthrough = 00000101
	valu = Instance.New("NumberValue")
	valu.SetParent(player)
	print("yeah this works")
end

for _, player in Players:GetPlayers() do
	ray(player)
end
Players.ChildAdded:Connect(ray)