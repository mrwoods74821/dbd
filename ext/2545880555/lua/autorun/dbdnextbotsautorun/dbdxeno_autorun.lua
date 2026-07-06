--------------- Particles ---------------
game.AddParticles( "particles/dbdxeno_effects.pcf" )
PrecacheParticleSystem( "dbdxeno_flame" )
PrecacheParticleSystem( "dbdxeno_smoke" )
PrecacheParticleSystem( "dbdxeno_explosion" )
--------------- Sounds -----------------
sound.Add( {
	name = "dbdxeno_chargealert",
	channel = CHAN_STATIC,
	volume = 0.4,
	level = 0,
	pitch = {100, 100},
	sound = "dbd/xenomorph/pwr/power_chargeup.wav"
} )

sound.Add( {
	name = "dbdxeno_enterpower",
	channel = CHAN_STATIC,
	volume = 0.4,
	level = 0,
	pitch = {100, 100},
	sound = "dbd/xenomorph/pwr/power_activated_2d.mp3"
} )

sound.Add( {
	name = "dbdxeno_exitpower",
	channel = CHAN_STATIC,
	volume = 0.4,
	level = 0,
	pitch = {100, 100},
	sound = "dbd/xenomorph/pwr/power_disable_2d.mp3"
} )

sound.Add( {
	name = "dbdturret_overheat_1",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 70,
	pitch = {100, 100},
	sound = "dbd/xenomorph/turret/turret_overheat_1.mp3"
} )

sound.Add( {
	name = "dbdturret_overheat_2",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 70,
	pitch = {100, 100},
	sound = "dbd/xenomorph/turret/turret_overheat_2.mp3"
} )

--------------- Meta -------------------
local meta = FindMetaTable( "Entity" )
local metanb = FindMetaTable( "NextBot" )



function meta:DBDFlame_DealDamageAndMove()

    ---- make flame bigger over time ----
    self:SetNWInt('DBDFlame_Size',self:GetNWInt('DBDFlame_Size',33) + 0.65)
    debugoverlay.Sphere( self:GetPos(), self:GetNWInt('DBDFlame_Size',10), 0.1, Color( 255,255,255 ),true )


    ------ collision trace ------

    local ftr = util.TraceLine( {
        start = self:GetPos(),
        endpos = self:GetPos() + self:GetUp()*3 + self:GetForward()*12,
        mask = MASK_PLAYERSOLID
    } )

    if !ftr.Hit then
    self:SetPos(self:GetPos() + self:GetForward()*8)
    end

    ---------- life span -----------

    local cd = self:GetNWInt('DBDFlame_LifeSpan')
    if CurTime() > cd then
        self:Remove()
    end

    ------- Damage ---------
    if IsValid(self:GetOwner()) then
        local Owner = self:GetOwner()
        local size = self:GetNWInt('DBDFlame_Size',28)
         for k,v in pairs(ents.FindInSphere(self:GetPos(),size)) do

            if v:IsPlayer() || v:IsNPC() || v:IsNextBot() || v:GetClass() == "prop_physics" then

                if v:GetClass() == "prop_physics" then
                  
                    v:Ignite(2.5)

                else

                   if Owner:Disposition(v) == D_HT then
                    local inflictor = Owner

                    if IsValid(Owner:GetCreator()) then inflictor = Owner:GetCreator() end
                    print(Owner:GetNWInt('DBDFlame_Damage',1))
                    local Dmg = DamageInfo()
                    Dmg:SetAttacker(inflictor)
                    Dmg:SetInflictor(inflictor)
                    Dmg:SetDamage(Owner:GetNWInt('DBDFlame_Damage',1))
                    Dmg:SetDamageType(DMG_BURN)
                    if CurTime() > v:GetNWInt('DBDFlame_DmgCD'..self:EntIndex(),0) then
                    v:SetNWInt('DBDFlame_DmgCD'..self:EntIndex(),CurTime() + 1)
                    v:TakeDamageInfo(Dmg)
                    v:Ignite(2.5)
                        ---- apply slowdown to nextbots ----
                        if v:IsNextBot() then
                            print(Owner:GetNWInt('DBDTurret_SlowMulti',0.5))
                            v:SlowdownFlameDBDTurret_Nextbot(Owner:GetNWInt('DBDTurret_SlowMulti',0.5))
                        end

                    end

                   end
                end

            end
        end
end

end

function metanb:SlowdownFlameDBDTurret_Nextbot(value)

    if timer.Exists("DBDTurret_SDPenalty"..self:EntIndex()) then
        timer.Adjust("DBDTurret_SDPenalty"..self:EntIndex(),0.1,33,function() if IsValid(self) then 
            self:SetDesiredSpeed(self:GetDesiredSpeed()*value)
          
        end end)
    else

    timer.Create("DBDTurret_SDPenalty"..self:EntIndex(),0.1,33,function() if IsValid(self) then 
        self:SetDesiredSpeed(self:GetDesiredSpeed()*0.5)
    end end)
end
end


function meta:DBDFlame_DeleteTimer()
    
end

hook.Add("Think", "DBDXeno_FlameChecksss" ,function()

    if next(ents.FindByClass("npc_drg_dbdflameturret")) == nil then return end

    for k,v in pairs(ents.FindByClass("prop_dynamic")) do
        if v:GetNWBool('DBDNB_Flame',false) == true then
           
            v:DBDFlame_DealDamageAndMove()

        end
    end
end)

hook.Add("SetupMove", "DBDTurretPlace_DisableMove", function(ply, mvd, cmd)
    if ply:GetNWBool('DBDTurret_Placing',false) == true then
        mvd:SetMaxSpeed(2)
        mvd:SetMaxClientSpeed(2)
        mvd:SetVelocity(Vector(0,0,0))
    end
end)

hook.Add("SetupPlayerVisibility", "DBDNem_AddFlameTurretToPVS", function(pPlayer, pViewEntity)

    if next(ents.FindByClass("dbd_turretstation")) == nil then return end

	for k,v in pairs( ents.FindByClass("dbd_turretstation") ) do
		AddOriginToPVS(v:GetPos())
	end
end)