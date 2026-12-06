local function outside(wood)
	script.Parent.Text = ("Wood: "..Players.LocalPlayer.NumberValue.Value)
end
Players.LocalPlayer.NumberValue.Changed:Connect(outside)