while true do
	wait(0.2)
		if script.Parent.Health <= 0 then
			print("uhhuh")
			script.Parent.Movement:Destroy()
			script.Parent.movement:Destroy()
			script.Parent.GravityScale = 2
			script.Parent.Mass = 5
			wait(5)
			script.Parent:Destroy()
		end
	end
