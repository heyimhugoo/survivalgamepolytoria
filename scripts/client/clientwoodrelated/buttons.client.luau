value = world.ScriptService.Sizes
local sizes = {
	Vector3.New(1,14,1),
	Vector3.New(6,14,1),
	Vector3.New(6,1,6),
	Vector3.New(2,6,2),
}

script.Parent.bn1.Clicked:Connect(function()
	value.Value = sizes[1]
	print(sizes)
end)
script.Parent.bn2.Clicked:Connect(function()
	value.Value = sizes[2]
end)
script.Parent.bn3.Clicked:Connect(function()
	value.Value = sizes[3]
end)
script.Parent.bn4.Clicked:Connect(function()
	value.Value = sizes[4]
end)