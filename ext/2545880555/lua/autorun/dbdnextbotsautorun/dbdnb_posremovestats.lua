local meta = FindMetaTable( "Entity" )

hook.Add("PlayerPostThink", "DBD_RemoveStatusControl" ,function(ply) ----------------- Reset contamination status after death.
	if ply:DrG_IsPossessing() then
	ply:SetNWBool('DBDNem_Contaminated',false)
	ply:SetNWBool('DBDDreamWorld',false) 
	ply:SetNWBool('DBDTrail_Tormented',false)
	ply:SetNWInt( 'docmadness',0)
	ply:SetNWBool('hasdocmadness',false)
	ply:SetNWBool('docinsane',false)
	ply:SetNWBool('hasmadnessicon',false)
	end
end)