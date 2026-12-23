local db = true
local dmg = 20
local cd = 3

--local sound = script.Parent.Sound

script.Parent.Touched:Connect(function(hit)
    if db == true and hit:IsA("Player") then
        db = false

        hit.Health = hit.Health - dmg
--        Sound:Play()
        
--[[        local img = UI:CreateImage()
        img.ImageID = 14043
        img.ApplyAnchorPreset(AnchorPreset.TopLeft)
        img.Size = Vector2.New(1920,1080)
]]
        print("Damage part Touched by ".. hit.Name)
        wait(cd)
--        img:Destroy()
        db = true
    end
end)