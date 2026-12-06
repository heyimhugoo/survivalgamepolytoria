local keys = ServerHidden.MegaKeys
while true do
	wait(600)
	local keysspawn = keys:Clone()
	keysspawn:SetParent(Environment.Folder)
	print(keysspawn.Parent)
	keysspawn.Position = Vector3.New((math.random(-800,800)), 10 ,(math.random(-800,800)))
	print("megakeys")
	end