for i, log in script.Parent do
	log.Clicked:Connect(function(player)
	if not log.IsA("RigidBody") then return end
	if player.HoldingTool == nil then return end
	if player.HoldingTool.Name ~= "Axe" then return end
	local hit = Environment:Raycast(player.HoldingTool.Position,(message:GetVector3("pos") - player.HoldingTool.Position):Normalize(),10000,{player})
	if not hit.Instance.IsA("Part") then return end
	toplog = hit.Instance
	bottomrigid = Instance.New("RigidBody",toplog.Parent.Parent)
	bottomlog = toplog:Clone(toplog.Parent)
	bottomlog.SetParent(bottomrigid)
	if bottomlog.Down ~= nil then
	local down = bottomlog.Down
	for count = 1, 10 do
	if down ~= nil then
	down.Value:SetParent(bottomrigid)
	if down.Value.Down ~= nil then
	down = down.Value.Down
	end
	end
	end
	end
end)
end