local event = script.Parent.NetworkEvent
local Ammo = script.Parent.Ammo
event.InvokedServer:Connect(function(player, message)
	local hit = Environment:Raycast(script.Parent.Muzzle.Position,(message:GetVector3("pos") - script.Parent.Muzzle.Position):Normalize(),10000,{player})
	local shot = hit.Instance
	local laser = Instance.New("Part",Environment)
	if hit == nil then return end
	laser.Size = Vector3.New(0.1,0.1,hit.Distance)
	laser.Quaternion = Quaternion.LookRotation((message:GetVector3("pos") - script.Parent.Muzzle.Position):Normalize())
	laser.Position = script.Parent.Position + laser.Forward * laser.Size.Z * 0.5
	laser.Material = Enums.PartMaterial.Neon
	laser.Color = script.Parent.BulletColour.Value
	laser.CanCollide = false
	script.Parent.Sound:Play()
	print("test")
	if not hit then return end
	print("shooting")
	if shot.Parent == Environment.Folder then
	if shot.IsA("Part") then
		shot.Health.Value = shot.Health.Value - script.Parent.Damage.Value
	end
	if shot.IsA("NPC") then
	if shot.IsA("Player") then return end
		shot.Health = shot.Health - script.Parent.Damage.Value
	end
	end
	wait(0.1)
	laser:Destroy()
end)