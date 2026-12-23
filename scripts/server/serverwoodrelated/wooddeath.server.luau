while true do
wait(0.2)
	for _, wood in script.Parent.GetChildren() do
		if wood ~= nil then
			if wood.NumberValue ~= nil then
				if wood.IsA("Part") then
					if wood.NumberValue.Value < 1 then
						wood:Destroy()
					end
				end
			end
		end
	end
end
	