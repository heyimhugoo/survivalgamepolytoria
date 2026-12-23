local function outside()
	print("OK")
	script.Parent.Text = (Players.LocalPlayer.HoldingTool.Ammo.Value.."/"..Players.LocalPlayer.HoldingTool.AmmoMax.Value)
end
if Players.LocalPlayer.HoldingTool == nil then return end
if Players.LocalPlayer.HoldingTool.Ammo == nil then return end
Players.LocalPlayer.HoldingTool.Ammo.Changed:Connect(outside)

