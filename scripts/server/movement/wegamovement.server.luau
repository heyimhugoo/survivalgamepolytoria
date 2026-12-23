local Players = game["Players"]
local Wega = script.Parent
--[[ Returns the player who is the closest to the specified Vector3 point. ]]--
local function GetNearestPlayer(point)
	local ClosestPlayer = nil
	local ClosestDistance = 0
	
	local PlayerList = Players:GetPlayers()
	if #PlayerList == nil then return end
	if #PlayerList == 1 then return PlayerList[1] end
	
	for _, Player in ipairs(PlayerList) do
		local Distance = Vector3.Distance(Player.Position, Wega.Position)
		if Distance < ClosestDistance or ClosestPlayer == nil then
			ClosestDistance = Distance
			ClosestPlayer = Player
		end
	end
	
	return ClosestPlayer
end
--[[ If you want to change the force, change the number on the end of line 25. The less it is, the more strong it is. ]]--
wait(5)
while true do
	wait(0.1)
	Wega.LookAt(GetNearestPlayer())
	Wega.Velocity = Wega.Forward * 10
	if script.Parent.Health.Value <= 0 then
		print("uhhuh")
		script.Parent.GravityScale = 2
		script.Parent.Mass = 5
		wait(5)
		script.Parent:Destroy()
end
end