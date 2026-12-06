local keys = ServerHidden.Keys
while true do
	wait(10)
	local keysspawn = keys:Clone()
	keysspawn:SetParent(Environment.Folder)
	print(keysspawn.Parent)
	keysspawn.Position = Vector3.New((math.random(-800,800)), 10 ,(math.random(-800,800)))
	print("keys")
	end