local Players = world["Players"]
Position = script.Parent.Position
local function GetNearestPlayer(point)
	local ClosestPlayer = nil
	local ClosestDistance = 0
	
	local PlayerList = Players:GetPlayers()
	if #PlayerList == 1 then return PlayerList[1] end
	
	for _, Player in ipairs(PlayerList) do
		local Distance = Vector3.Distance(Player.Position, script.Parent.Position)
		if Distance < ClosestDistance or ClosestPlayer == nil then
			ClosestDistance = Distance
			ClosestPlayer = Player
		end
	end
	
	return ClosestPlayer
end

while true do
wait(1)
  for _, player in Players:GetPlayers() do
    if Vector3.Distance(player.Position, script.Parent.Position) < 60 then
			if player == GetNearestPlayer() then
      	script.Parent.MoveTarget = player
			end
		else
			script.Parent.MoveTarget = script.Parent
    end
	hit = world["Environment"]:Raycast(script.Parent.Position, script.Parent.Forward, 2)
		if hit ~= nil then
				script.Parent:Jump()
		end
  end
	if script.Parent.Position.Y < -1000 then
		script.Parent.Position = Position
	end
end

