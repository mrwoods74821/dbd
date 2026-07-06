-------- Particles/Effects ---------

game.AddParticles( "particles/dbdunknown_fx.pcf" )

PrecacheParticleSystem( "unknown_goop" )
PrecacheParticleSystem( "unknown_ball" )
PrecacheParticleSystem( "unknown_goop_drip" )
PrecacheParticleSystem( "unknown_dust_mori" )
PrecacheParticleSystem( "unknown_dust_mori_B" )
PrecacheParticleSystem( "unknown_impact" )
PrecacheParticleSystem( "unknown_impact_B" )
PrecacheParticleSystem( "unknown_impact_C" )

-------- Sounds --------

sound.Add( {
	name = "dbdunknown_aimloop",
	channel = CHAN_ITEM,
	volume = 0.2,
	level = 80,
	pitch = 80,
	sound = "dbd/unknown/power/projectile_gore_loop.wav"
} )

sound.Add( {
	name = "dbdunknown_stalkloop",
	channel = CHAN_ITEM,
	volume = 0.5,
	level = 65,
	pitch = 100,
	sound = "dbd/unknown/power/husk_stalk_loop.wav"
} )

sound.Add( {
	name = "dbdunknown_recoverweakness",
	channel = CHAN_ITEM,
	volume = 0.25,
	level = 120,
	pitch = 100,
	sound = "dbd/unknown/power/recover.mp3"
} )


-------- Meta Functions ------------

local meta = FindMetaTable("Player") 
local metaent = FindMetaTable("Entity")
---------------------------------
function metaent:ApplyUVX(inflictor,charges,drainrate)

    self:SetNWInt('DBDPlayer_EffectCD',CurTime() + 0.7)
    self:SetNW2Int('DBDPlayer_UVXCharges',0)
    self:SetNW2Bool('DBDPlayer_Weakened',true)
    self:SetNW2Int('DBDPlayer_MaxUVXCharges',charges)
    self:SetNW2Int('DBDPlayer_UVXDrainRate',drainrate)

end
---------------------------------
function metaent:RemoveUVX()
  
    self:SetNW2Bool('DBDPlayer_Weakened',false)
    self:SetNW2Int('DBDPlayer_UVXCharges',0)

    if SERVER then
    if self:Alive() then self:EmitSound("dbdunknown_recoverweakness") end
    
    end
     
    if IsValid(self:GetNW2Entity('DBDEnt_WeakenedMdl',nil)) then
       
        if SERVER then
            self:GetNW2Entity('DBDEnt_WeakenedMdl',nil):Remove()
        end
    end
end
---------------------------------
function metaent:DBD_DoStareDownTrace()
    -------- drain charges if no unknowns -----
        if table.IsEmpty(ents.FindByClass("npc_drg_dbdunknown")) then
            local maxcharges = self:GetNW2Int('DBDPlayer_MaxUVXCharges',1000)
            local drainrate = self:GetNW2Int('DBDPlayer_UVXDrainRate',5)*2

            self:SetNW2Int('DBDPlayer_UVXCharges',math.min(maxcharges,self:GetNW2Int('DBDPlayer_UVXCharges',0) + drainrate))

            if self:GetNW2Int('DBDPlayer_UVXCharges',0) == maxcharges then
                self:RemoveUVX()
            end
        end


    if CurTime() > self:GetNWInt('DBDPlayer_EffectCD',0) then
    local num = 8
    local mins = Vector(-num,-num,-num)
    local maxs = Vector(num,num,num)
 	local tr = util.TraceHull( {
		start = self:GetShootPos() + self:GetAimVector() * 15,
		endpos = self:GetShootPos() + self:GetAimVector() * 1500,
        maxs = maxs,
        mins = mins,
		filter = self
	} )

    if IsValid(tr.Entity) and tr.Entity:GetClass() == "npc_drg_dbdunknown"  then
    local maxcharges = self:GetNW2Int('DBDPlayer_MaxUVXCharges',1000)
    local drainrate = self:GetNW2Int('DBDPlayer_UVXDrainRate',5)

    if self:GetPos():Distance(tr.Entity:GetPos()) <= 500 then self:SetNW2Int('DBDPlayer_UVXCharges',math.min(maxcharges,self:GetNW2Int('DBDPlayer_UVXCharges',0) + (drainrate*0.33))) end

    self:SetNW2Int('DBDPlayer_UVXCharges',math.min(maxcharges,self:GetNW2Int('DBDPlayer_UVXCharges',0) + drainrate))

    if self:GetNW2Int('DBDPlayer_UVXCharges',0) == maxcharges then
        self:RemoveUVX()
    end
    end
end
end


hook.Add("Think", "DBDUnknown_PlayerStareDown", function()
    

    for k,ply in pairs(player.GetAll()) do
	    if ply:GetNW2Bool('DBDPlayer_Weakened',false) == true then
            ply:DBD_DoStareDownTrace()
	    end
    end

	for k,v in ents.Iterator() do
		if v:IsNPC() || v:IsNextBot() then
            if (v:Health() == 0 || v:GetNW2Bool('DBDPlayer_Weakened',false) == false) and IsValid(v:GetNW2Entity('DBDEnt_WeakenedMdl',nil)) then
                if SERVER then
                v:GetNW2Entity('DBDEnt_WeakenedMdl',nil):Remove()
                end
                v:SetNW2Entity('DBDEnt_WeakenedMdl',nil)
                v:SetNW2Bool('DBDPlayer_Weakened',false)
            end
        end
    end

    for k,v in pairs(ents.FindByClass("npc_drg_dbd_s*")) do if v.HealthState == "dying" and IsValid(v:GetNW2Entity('DBDEnt_WeakenedMdl',nil)) then 
                v:GetNW2Entity('DBDEnt_WeakenedMdl',nil):Remove()
                v:SetNW2Entity('DBDEnt_WeakenedMdl',nil)
                v:SetNW2Bool('DBDPlayer_Weakened',false) 
    end
end

end)

hook.Add("PlayerDeathThink", "DBDUnknown_ResetPlayerDeath", function(ply)
    if ply:GetNW2Bool('DBDPlayer_Weakened',false) == true then
      ply:RemoveUVX()
    end
   
end)

hook.Add("Move", "DBDUnknown_DispelMovement", function(ply, mv)
    if (ply:GetNWBool("DBDPlayer_Dispelling")) then
        mv:SetVelocity(Vector(0, 0, 0))
        return true -- Prevents default movement
    end
end)

