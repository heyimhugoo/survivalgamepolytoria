local Players = game["Players"]
local Keis = script.Parent
local bodyPosition = script.Parent["movement"]
--[[ Returns the player who is the closest to the specified Vector3 point. ]]--
local function GetNearestPlayer(point)
	local ClosestPlayer = nil
	local ClosestDistance = 0
	
	local PlayerList = Players:GetPlayers()
	if #PlayerList == nil then return end
	if #PlayerList == 1 then return PlayerList[1] end
	
	for _, Player in ipairs(PlayerList) do
		local Distance = Vector3.Distance(Player.Position, Keis.Position)
		if Distance < ClosestDistance or ClosestPlayer == nil then
			ClosestDistance = Distance
			ClosestPlayer = Player
		end
	end
	
	return ClosestPlayer
end
--[[ If you want to change the force, change the number on the end of line 25. The less it is, the more strong it is. ]]--
wait(5)
Keis.Sound:Play()
Keis.Sound.Loop = true
while true do
	wait(0.1)
	if bodyPosition ~= nil then
	bodyPosition.TargetPosition = GetNearestPlayer().Position
	if Keis.Velocity.Magnitude > 20 then
	Keis.Velocity = Keis.Velocity / 2
	end
	if script.Parent.Health.Value <= 0 then
	print(script.Parent.Health.Value)
	bodyPosition:Destroy()
	Keis.GravityScale = 2
	Keis.Drag = 0
	Keis.Mass = 5
	wait(5)
	Keis:Destroy()
end
end
end
