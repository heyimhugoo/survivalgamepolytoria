-- This script kills players when touched or destroys wood
script.Parent.Touched:Connect(function(hit)
if hit.IsA("Player") then
hit.TakeDamage(100000)
else
	if hit.IsA("Part") then
	pause = true
		if pause == true then
		if hit.Parent == Environment["Blocks"] then
		if hit.NumberValue ~= nil then
		pause = false
		hit["NumberValue"].Value = hit.NumberValue.Value - 25
		print("bluh")
		Environment["Blocks"]["Sound"].Position = hit.Position
		Environment["Blocks"]["Sound"]:Play()
		if hit.NumberValue.Value < 1 then
			hit:Destroy()
			end
			wait(1)
		pause = true
			end
			end
			end
			end
			end
			end)