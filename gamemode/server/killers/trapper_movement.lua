hook.Add("SetupMove", "DBDTrapper_SetupMovementTrap", function(ply, mvd, cmd)
	if ply:GetNWBool('dbdtrapper_trapped',false) == true then
	mvd:SetMaxSpeed(2)
	mvd:SetMaxClientSpeed(2)
	end 
end)

hook.Add("PlayerPostThink", "DBDTrapper_ResetMoveSpeed", function(ply, mvd, cmd)
	if !ply:Alive() then
	ply:SetNWBool('dbdtrapper_trapped',false)
	end
end)