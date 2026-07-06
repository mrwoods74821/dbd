hook.Add( "PlayerUse", "VictorDisableUse", function( ply, ent )
if ply:GetNWBool('VictorLatchedDBD',false) == true then
	return false
	end
end )
---------------------------------------------------------------------
hook.Add( "PlayerNoClip", "VictorDisableNoclip", function( ply, desiredNoClipState )
	if ply:GetNWBool('VictorLatchedDBD',false) == true then
	return false
	end 
end )
---------------------------------------------------------------------
hook.Add( "PlayerPostThink", "VictorDetectJumpInput", function( ply )
	if ply:GetNWBool('VictorLatchedDBD',false) == false then return end
	if ply:KeyPressed(IN_ATTACK) and ply:GetNWBool('VictorLatchedDBD',false) == true then
	ply:SetNWInt('VictorLatchCharges',math.min(100,ply:GetNWInt('VictorLatchCharges',0) + ply:GetNWInt('DBDVic_JumpCharges',0)))
	end
end)
---------------------------------------------------------------------
hook.Add( "PlayerFootstep", "VictorDisableFootsteps", function( ply, pos, foot, sound, volume, rf )
	if ply:GetNWBool('VictorLatchedDBD',false) == true then
	return true 
	end
end )

