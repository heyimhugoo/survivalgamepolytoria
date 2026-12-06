-- this code deals with breaking trees. so yea. i should put this in blocks so u can get rid of walls and such
local function outside(wood)
		STOP = true
		if STOP == true then
			wood.Clicked:Connect(function(player)
			if player == nil then return end
			if wood["NumberValue"].Value == nil then return end
			if Vector3.Distance(player.Position, wood.Position) > 40 then return end
			STOP = false
			wood["NumberValue"].Value = wood.NumberValue.Value - 25
			print("bluh")
			script.Parent["Sound"].Position = wood.Position
			script.Parent["Sound"]:Play()
			print(wood["NumberValue"].Value)
				if wood.NumberValue.Value < 1 then
				player.NumberValue.Value = player.NumberValue.Value + 50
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