AddCSLuaFile( "shared.lua" )
include('shared.lua') 

ENT.AxeDamage = 50
ENT.InstaKill = false
ENT.HasteTime = 5
ENT.BubbleMaxScale = 1
ENT.BubbleScaleTime = 1

ENT.DamageCD = 0
ENT.FallOffC = 0

ENT.VelFallOff = 55
ENT.MoveSound = nil
ENT.Owner = nil

function ENT:Initialize()
	self.FallOffC = CurTime() + 0.28
	self:SetModel("models/dbd/wepmodels/animatronic_fireaxe.mdl")
	self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)
	self:SetMoveCollide(MOVECOLLIDE_FLY_BOUNCE)
	self:SetGravity(25)
	self:SetCollisionGroup(1)
    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
      phys:Wake()
      phys:EnableDrag(false)
      phys:EnableGravity(true)
	  phys:SetMass(1)
    end
	
	util.SpriteTrail( self, 0, Color( 255, 255, 255 ), false, 1, 0.25, 0.1, 1 / ( 5 + 1 ) * 0.5, "effects/beam_generic01" )
	
	self.MoveSound = CreateSound(self,"dbd/animatronic/axe_throw_loop.wav")
	self.MoveSound:PlayEx(1,100)
	self.MoveSound:SetSoundLevel(100)
	timer.Create("DBDAnimatronic_BackupDamageDetection"..self:EntIndex(),0,55,function() if IsValid(self) then self:DamageDetection() end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	
	 local phys = self:GetPhysicsObject()
	 local falloff = self.VelFallOff
	 local multi = self.VelFallOff

	if !game.SinglePlayer() then
		multi = self.VelFallOff*7
	end

	self.VelFallOff = math.min(800,self.VelFallOff + multi)
    if IsValid(phys) and CurTime() > self.FallOffC then
		self.FallOffC = CurTime() + 0.08
		local vel = phys:GetVelocity()
		phys:SetVelocity(vel + Vector(0,0,-falloff))
	end
	
	self:NextThink(CurTime())
	return true
	
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DamageDetection()
	debugoverlay.Sphere(self:GetPos() + self:GetUp()*10 + self:GetForward()*-15, 25, 5, Color( 125, 255, 255 ),true )
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetUp()*10 + self:GetForward()*-15,25)) do
	if v:Visible(self) then
	self:DoDamageCodeOwner(v)
	end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PhysicsCollide(data)
	 local ent = data.HitEntity
	
	if !self:IsViable(ent) and CurTime() > self.DamageCD then self:CreateWorldAxe(data) self:CollideSound(data) end
	self:Remove()
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:HasPelvisBone(ent)
	if ent:GetBoneName(0) == "ValveBiped.Bip01_Pelvis" || "joint_Char" then return true end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:HasSpineBone(ent)
	if ent:LookupBone("ValveBiped.Bip01_Spine1") != nil || ent:LookupBone("Joint_TorsoB_01") != nil then return true end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:LookupSpine(ent)
	if ent:LookupBone("ValveBiped.Bip01_Spine1") != nil then 
	return ent:LookupBone("ValveBiped.Bip01_Spine1") 
	else return ent:LookupBone("Joint_TorsoB_01")		
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:AttachAxe(ent)
	if IsValid(ent) then

		----- if victim has valve or dbd bones then attach to back directly -----
		if self:HasPelvisBone(ent) and self:HasSpineBone(ent) then
		local backb = self:LookupSpine(ent)
		local pos = ent:GetBonePosition( backb )
		local matrix = ent:GetBoneMatrix(backb)

		local pos = ent:GetBonePosition(backb)
		if pos == ent:GetPos() then
			pos = matrix:GetTranslation()
		end

		local axe = ents.Create("dbd_axehost")
		local ang = ent:GetAngles()

		axe.Target = ent
		
		axe:SetPos(pos)
		axe:AddEffects(EF_FOLLOWBONE)
		axe:SetParent(ent,backb)
		axe:SetPos(pos)	
		axe:SetAngles(ent:GetAngles())
		axe:Spawn()
		ent:SetNWEntity('DBDAxe_Attached',true)

			if IsValid(self.Owner) then 
			self.Owner:SetNWEntity('DBDAnimatronic_Fireaxe',axe)
			end

		if ent:IsPlayer() then

			if ent:GetNWBool('DBDPlayer_UsingCam',false) == true then
				for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do
					if v.User == ent then
					v:ExitMainCam(ent,false)
					end
				end
			end

			ent:Give("weapon_dbdremoveaxe",false)
			ent:SelectWeapon(ent:GetWeapon( "weapon_dbdremoveaxe" ))

			local ref = ents.Create("dbd_axetarget")
			ref:SetPos(ent:GetPos())
			ref.Target = ent
			ref:Spawn()
			ref:SetNWEntity('DBDAxe_Host',axe)
			ref:SetParent(ent)
			ref:SetPos(ent:GetPos())
			axe:DeleteOnRemove(ref)
			ref:DeleteOnRemove(axe)
			axe:SetRenderMode(RENDERMODE_NONE)

			if IsValid(self.Owner) then 
			self.Owner:SetNWEntity('DBDAnimatronic_Fireaxe',axe)
			self.Owner:DeleteOnRemove(axe) 
			self.Owner:DeleteOnRemove(ref) 
			end

		end		

		if ent:LookupBone("Joint_TorsoB_01") != nil then axe:SetAngles((axe:GetRight()*-50):Angle()) end
		else

		local axe = ents.Create("dbd_axehost")
		local pos = ent:GetPos() + ent:GetUp()*45
		local ang = ent:GetAngles()
		axe:SetPos(pos)
		axe:AddEffects(EF_FOLLOWBONE)
		axe:SetParent(ent,0)
		axe:SetPos(pos + ent:GetForward()*-15)	
		axe:SetAngles(ent:GetAngles())
		axe:Spawn()
		ent:SetNWEntity('DBDAxe_Attached',true)
		axe:SetAngles((ent:GetForward()*50):Angle())
		axe:SetModel("models/dbd/wepmodels/animatronic_fireaxe.mdl")

			if IsValid(self.Owner) then 
			self.Owner:SetNWEntity('DBDAnimatronic_Fireaxe',axe)
			self.Owner:DeleteOnRemove(axe)
			end

		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CreateWorldAxe(data)
	if CurTime() > self.DamageCD then
	self.DamageCD = CurTime() + 1
	local pos = data.HitPos
	local pos2 = self:GetPos()

	local axe = ents.Create("dbd_axehost")
	axe:SetPos(self:GetPos())
	axe:SetAngles( data.HitNormal:Angle() )
	axe:SetPos(pos)
	axe.OnWorld = true
	axe.HasteTime = self.HasteTime
	axe.BubbleMaxScale = self.BubbleMaxScale
	axe.BubbleScaleTime = self.BubbleScaleTime
	axe:Spawn()
	axe:SetPos(axe:GetPos() + axe:GetForward()*-6 + axe:GetUp()*-8)
	axe:SetOwner(self:GetOwner())


	if IsValid(self.Owner) then self.Owner.ExtraDistTolerance = 500 self.Owner:SetNWEntity('DBDAnimatronic_Fireaxe',axe) self.Owner:DeleteOnRemove(axe) end

	self:Remove()
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CollideSound(data)
	if !IsValid(data.HitEntity) then
		self:EmitSound("dbd/animatronic/axe_impact_world_"..math.random(1,3)..".mp3",100,100)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoDamageCodeOwner(ent)
	if CurTime() > self.DamageCD and IsValid(self:GetOwner()) then
	
	local Owner = self:GetOwner()
	
	if Owner:Disposition(ent) == D_HT and self:IsViable(ent) then
	self.DamageCD = CurTime() + 1 
	self:EmitSound("dbd/animatronic/axe_impact_world_"..math.random(1,3)..".mp3",100,100)
	self:EmitSound("dbd/animatronic/axe_impact_"..math.random(1,3)..".mp3",100,100)

	if ent:GetNWBool('DBDAxe_Attached',false) == false and ent:GetNWBool('DBDPlayer_InitiatingTP',false) == false and ent:Health() > self.AxeDamage then
	self.DamageCD = CurTime() + 1
	self:AttachAxe(ent)
	end
	
	if self.InstaKill == true then
	local dmg = DamageInfo()

	dmg:SetDamage(ent:GetMaxHealth())
	dmg:SetAttacker(Owner)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(Owner)
	ent:TakeDamageInfo(dmg)
	
	else
	
	local dmg = DamageInfo()

	dmg:SetDamage(self.AxeDamage)
	dmg:SetAttacker(Owner)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(Owner)
	ent:TakeDamageInfo(dmg)
	
	end

	timer.Simple(0.65,function() if IsValid(Owner) and IsValid(ent) then
	
		if ent.HealthState == "dying" || ent:Health() <= 0 then
				Owner:DoDownedDialogue()
		end
	
	end end)

	end
	

	
	end
end

function ENT:OnRemove()
	if self.MoveSound then
	self.MoveSound:Stop()
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:IsViable(ent)
	if ent:IsPlayer() || ent:IsNPC() || ent:IsNextBot() then
	return true
	else
	return false
	end
end