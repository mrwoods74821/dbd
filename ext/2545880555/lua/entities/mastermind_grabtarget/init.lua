AddCSLuaFile( "shared.lua" )
include('shared.lua')

-- Misc --
ENT.PrintName = "AnimRef"
ENT.AutomaticFrameAdvance = true
ENT.Merged = nil
ENT.Thrown = false
ENT.StopRec = false
ENT.Smashed = false
ENT.ThrowDamageCD = 0
ENT.MoveCD = 0
ENT.SafePos = Vector(0,0,0)
ENT.ExpireTime = 0
ENT.ThrowSpeed = 1650
ENT.SmashDamage = 50
ENT.ThrowDamage = 50
ENT.SlapDamage = 50
ENT.ColDamage = 25

function ENT:Initialize()
	local gb = self:GetNWEntity('DBD_GrabVictim',nil)
	self:SetModel("models/dbd/mm_grabmodel.mdl")
	self:SetNoDraw(true)
	local ply = Entity(1)
	self.Merged = ents.Create("prop_dynamic_ornament")
	local merged = self.Merged
	merged:SetModel(self:GetNWString('GB_GrabModel',"models/breen.mdl"))
	
	merged:SetParent(self)
	merged:AddEffects(EF_BONEMERGE)
	merged:SetPos(self:GetPos())
	
	self:ResetSequenceInfo() self:ResetSequence(1)
	self.ExpireTime = CurTime() + 5
	
	local Owner = self:GetOwner()
	if IsValid(Owner) then
	
	
	end
	
	
end
------------------------------------------------
function ENT:MakeSolidC()
	self:PhysicsInit(SOLID_OBB)
	self:SetSolid(SOLID_OBB)
	self:SetMoveType(MOVETYPE_FLYGRAVITY)
	self:SetMoveCollide(MOVECOLLIDE_FLY_BOUNCE)
	self:SetCollisionGroup(1)
	self:SetPos(self:GetPos() + self:GetUp()*50)
	timer.Simple(0.1,function() if IsValid(self) then self:SetVelocity(self:GetForward()*self.ThrowSpeed + self:GetUp()*150) end end)
end
------------------------------------------------
function ENT:Think()

	local Owner = self:GetOwner()
	local gb = self:GetNWEntity('DBD_GrabVictim',nil)
	
	if IsValid(gb) then
		
	if gb:Health() <= 0 then
	self:Remove()
	end	
	
	
	
		if gb:IsNPC() and CurTime() > self.MoveCD then

	
			if self.Thrown then
			gb:SetPos(self:GetPos() + self:GetUp()*15)
			else
			gb:SetPos(Vector(0,0,0))
			end
		
		end
		
		
		

	end
	
	self:ThrownGroundChecks()
	self:ViabilityChecks()
	
	self:NextThink( CurTime() )

	return true
end
------------------------------------------------
function ENT:ViabilityChecks()
	local gb = self:GetNWEntity('DBD_GrabVictim',nil)
	if !IsValid(gb) then
	self:Remove()
	end
	
	if gb:IsPlayer() and !gb:Alive() then
	self:Remove()
	end
end
------------------------------------------------
function ENT:DealCollateralDamage(ent)
	local Owner = self:GetOwner()
	
	for k,v in pairs(ents.FindInSphere(self:GetPos(),150)) do
	 
	if v:IsNPC() || v:IsPlayer() || v:IsNextBot() then
	 
		if IsValid(Owner) then
		
			if Owner:Disposition(v) == D_HT and v != ent then
			
			self:DealDamage(v,self.ColDamage)
			
			end
		
		
		end
		
		
		if !IsValid(Owner) and v != ent then
		
		self:DealDamage(v,self.ColDamage)
		
		end
	
	
	
	
	end
	
	end


end
------------------------------------------------
function ENT:ThrownGroundChecks()

	local tbl = {}
	local ent = self:GetNWEntity('DBD_GrabVictim',nil)
	local startpos = self:GetPos() + self:GetUp()*33
	local startpos2 = self:GetPos() + self:GetUp()*33 + self:GetRight()*33
	local startpos3 = self:GetPos() + self:GetUp()*33 + self:GetRight()*-33
	local endpos1 = self:GetPos() + self:GetForward()*55 
	table.insert(tbl,self)
	table.insert(tbl,ent)

	


	if self.Thrown and CurTime() > self.ThrowDamageCD then
	
	
	if self:IsOnGround() || CurTime() > self.ExpireTime then
	
	self:ResetSequenceInfo() self:ResetSequence(3)
	self.Thrown = false
	ent:SetPos(self:GetPos())
	
	timer.Simple(3,function() if IsValid(self) and IsValid(ent) then self:Remove() end end)
	
	end
	
	if CurTime() > self.MoveCD then
	
	ent:SetPos(self:GetPos())

	end
	
		local trace = util.TraceLine( {
			start = startpos,
			endpos = endpos1,
			filter = tbl,
			ignoreworld = false,
			mask = MASK_SOLID })	
			
		local trace2 = util.TraceLine( {
			start = startpos2,
			endpos = endpos1,
			filter = tbl,
			ignoreworld = false,
			mask = MASK_SOLID })	

		local trace3 = util.TraceLine( {
			start = startpos3,
			endpos = endpos1,
			filter = tbl,
			ignoreworld = false,
			mask = MASK_SOLID })	
	
	if trace.Hit || trace2.Hit || trace3.Hit then 
	if CurTime() > self.ThrowDamageCD then
	self.ThrowDamageCD = CurTime() + 5
	self:EmitSound("dbd/mastermind/power/smash_"..math.random(1,4)..".mp3",75,math.random(90,110))
	
	
	self:DealCollateralDamage(ent)
	
	
	
	
	if IsValid(ent) then
	
		if ent:IsNPC() then
		ent:SetPos(self:GetPos())
		end
	
		self:DealDamage(ent,self.ThrowDamage)
	
	end
	
	self:ResetSequenceInfo() self:ResetSequence(4)
	timer.Simple(2,function() if IsValid(self) then self:Remove() end end)
	end
	end
	
	
	end
end
function ENT:FixRagdoll()
	local Owner = self:GetOwner()
	local ent = self:GetNWEntity('DBD_GrabVictim',nil)
	ent:SetPos(Owner:GetPos())
	self:ResetGrabVictim(ent)
end
function ENT:DealDamage(ent,dmga)
	local Owner = self:GetOwner()
	local dmg = DamageInfo()
	dmg:SetDamage(dmga)
	
		if IsValid(Owner) then
			dmg:SetAttacker(Owner)
			dmg:SetInflictor(Owner)
		end	
	
	dmg:SetDamageType(DMG_CRUSH)
	
	if ent:Health() <= dmg:GetDamage() then
	self:ResetGrabVictim(ent)
	ent:TakeDamageInfo(dmg)
	ent:SetPos(Owner:GetPos())
	else
	ent:TakeDamageInfo(dmg)
	end

end
------------------------------------------------
function ENT:DoExtraSlamFuncs()
	if !self.Thrown and CurTime() > self.ThrowDamageCD then
	local ent = self:GetNWEntity('DBD_GrabVictim',nil)
	
	timer.Simple(0.1,function() if IsValid(ent) then
	self.ThrowDamageCD = CurTime() + 5
	self.Thrown = true
	self:DealDamage(ent,self.SmashDamage)
	self:DealCollateralDamage(ent)
	
	
	if IsValid(ent) then
	ent:SetPos(self:GetPos() + self:GetForward()*50)
	end
	
	end end)
	end
end
------------------------------------------------
function ENT:ResetGrabVictim(ent)

	if IsValid(ent) then
	
	local Owner = self:GetOwner()
	
	ent:SetNoDraw(false)

	if ent:IsPlayer() then
		
		ent:SetCollisionGroup(COLLISION_GROUP_PLAYER)

		ent:AllowFlashlight(true)
		ent:DrawViewModel(true)

		ent:SetPos(self:GetPos() + self:GetUp()*5 + self:GetForward()*-15)	
		ent:SetPos(ent:DrG_RandomPos(8,100) + Vector(0,0,25))


		else
	
		local wep = ent:GetActiveWeapon()
		
		if IsValid(wep) then
		wep:SetNoDraw(false)
		end
		
		ent:SetSolid(SOLID_NONE)
		ent:SetNotSolid(false)
		ent:ClearSchedule()
		ent:SetCollisionGroup(COLLISION_GROUP_NPC)
		ent:SetNotSolid(false)
		ent:RemoveSolidFlags(FSOLID_NOT_SOLID)
		ent:ClearCondition(67)
		
		
		if self.Smashed then
		ent:SetPos(Owner:GetPos() + Owner:GetUp()*5 )
		ent:SetPos(ent:DrG_RandomPos(8,24) + Vector(0,0,25))
		else
		ent:SetPos(self:GetPos())
		end
		
		
		
	end
	
	end
end
------------------------------------------------
function ENT:OnRemove()
	local gb = self:GetNWEntity('DBD_GrabVictim',nil)
	local Owner = self:GetOwner()
		if IsValid(gb) then
		
			self:ResetGrabVictim(gb)
			
		end
		
	if IsValid(Owner) then
	Owner.Grabbed = false
	Owner.GrabEnt = nil
	end
end

