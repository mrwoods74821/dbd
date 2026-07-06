hook.Add("SetupMove", "DBDSkullmerch_SetupMovementTrap", function(ply, mvd, cmd)
	if ply:GetNWBool('DBDNB_HackingDrone',false) == true then
	mvd:SetMaxSpeed(2)
	mvd:SetMaxClientSpeed(2)
	end 
end)

hook.Add("PlayerPostThink", "DBDSkullmerch_ResetMoveSpeed", function(ply, mvd, cmd)
	if !ply:Alive() then
	ply:SetNWBool('DBDNB_HackingDrone',false)
	end 
end)

hook.Add( "KeyPress", "DBDSkullMerch_DetectHackInput", function( ply, key )
	if  ply:GetNWBool('DBDNB_HackingDrone') == false then return end

	if ply:GetNWBool('DBDNB_HackingDrone') == true then
		local curkey = ply:GetNWInt('DBDNB_CurKey')
		local drone = ply:GetNWEntity('DBDNB_Drone',nil)
		local points = drone:GetNWInt('DBDDrone_Points',1)

			if (key == curkey ) then
				drone:SetNWInt('DBDDrone_Points',points + 1)
			else
				ply:SetNWBool('DBDNB_FailedHack',true)
			end

	end
end )

