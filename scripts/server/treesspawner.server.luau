local Tree = ServerHidden.Tree
while true do
	wait(60)
	for count = 1, 20 do
	local TreeSpawn = Tree:Clone()
	TreeSpawn:SetParent(Environment.Folder)
	print(TreeSpawn.Parent)
	TreeSpawn.Position = Vector3.New((math.random(-1000,1000)), 8.5 ,(math.random(-1000,1000)))
	print("tree")
	end
end