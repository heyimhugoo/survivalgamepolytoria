local function outside(wood)
		STOP = true
			if STOP == true then
				wood.Touched:Connect(function(hit)
				if hit == nil then return end
				if wood["NumberValue"].Value == nil then return end
				if hit.IsA("Player") then return end
				if hit.IsA("NPC") then
					STOP = false
					wood["NumberValue"].Value = wood.NumberValue.Value - 25
					print("bluh")
					script.Parent["Sound"].Position = wood.Position
					script.Parent["Sound"]:Play()
					print(wood["NumberValue"].Value)
					wait(1)
					STOP = true
				end
			end)
		end
	end
	for i, wood in script.Parent:GetChildrenOfClass("Part") do
outside(wood)
end
script.Parent.ChildAdded:Connect(outside)
