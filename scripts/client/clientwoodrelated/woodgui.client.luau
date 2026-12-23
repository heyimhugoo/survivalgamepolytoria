local function outside(wood)
	script.Parent.Text = ("Wood: "..Players.LocalPlayer.Wood.Value)
end
Players.LocalPlayer.Wood.Changed:Connect(outside)