-- this code deals with breaking trees. so yea. i should put this in blocks so u can get rid of walls and such
local function outside(wood)
		local STOP = true
		if STOP == true then
			wood.Clicked:Connect(function(player)
			if player.HoldingTool == nil then return end
			if player.HoldingTool.Name ~= "Axe" then return end
			if wood["Health"].Value == nil then return end
			if Vector3.Distance(wood.Position, player.Position) > 20 then return end
			STOP = false
			wood["Health"].Value = wood.Health.Value - 25
			print("bluh")
			script.Parent["Sound"].Position = wood.Position
			script.Parent["Sound"]:Play()
			print(wood["Health"].Value)
				if wood.Health.Value < 1 then
				if wood.Parent.Name == "Trees" then
				player.Wood.Value = player.Wood.Value + 50
				end
				wood:Destroy()
				end
			wait(1)
			STOP = true
				end)
				end
				end
	for i, wood in script.Parent:GetChildrenOfClass("Part") do
outside(wood)
end
script.Parent.ChildAdded:Connect(outside)
