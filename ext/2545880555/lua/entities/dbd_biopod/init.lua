AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.Enabled = false
ENT.Recovering = false
ENT.PVSCD = 0
ENT.RenableDur = 0
ENT.RenableTime = 20
ENT.UseCD = 0

ENT.SpawnOrder = 1 ------ for when the singularity places too many pods, it will delete the one with the lowest order

ENT.InfectBar = 0
ENT.RecoverTime = 0

ENT.PodFireSound = nil

function ENT:Initialize()
	self:SetModel( "models/dbd/bio_pod.mdl" ) 
	ParticleEffectAttach( "singularity_goop", 4, self,0 )
	self:SetSolid(6)
	self:SetCollisionGroup(2)
	self:RemoveNearbyPods()
	self:SetModelScale(0,0)
	self:SetModelScale(1,0.25)
	timer.Simple(0.05,function() if IsValid(self) then self:SetUpTendrils()	 self:SetCustomStats() end end)

end
------------------------------------------------   
function ENT:RemoveNearbyPods()

	for k,v in pairs(ents.FindByClass("dbd_biopod")) do

		if self:GetPos():Distance(v:GetPos()) <= 75 and v!= self and v:GetOwner() == self:GetOwner() then

			v:DoRemoveSequence(true)
			if IsValid(self:GetOwner()) then
				if self:GetOwner():IsPossessed() then
					self:DoRemoveSequence(true)
				end
			end
		end

	end

end
------------------------------------------------   
function ENT:DoRemoveSequence(refund)
	self:SetModelScale(1.5,0.25)
	self:EmitSound("dbd/singularity/pods/destroy_"..math.random(1,3)..".mp3",80,math.random(95,110))
	ParticleEffectAttach( "singularity_goop", 4, self,0 )
	if refund then

		if IsValid(self:GetOwner()) then
			local owner = self:GetOwner()
			owner.Pods = math.min(owner.MaxPods + 1, owner.Pods + 1)

		end

	end

	timer.Simple(0.25,function() if IsValid(self) then self:Remove() end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetUpTendrils()
	local atup = self:GetAttachment(3)
	local atdown = self:GetAttachment(4)
	local atleft = self:GetAttachment(1)
	local atright = self:GetAttachment(2)

	local toptrace = util.QuickTrace(self:GetPos(),self:GetUp()*45,self)
	local uptrace = util.QuickTrace(atup.Pos,self:GetForward()*-80 + self:GetUp()*25,self)
	local downtrace = util.QuickTrace(atdown.Pos,self:GetForward()*-80,self)
	local bottomtrace = util.QuickTrace(atdown.Pos,self:GetUp()*-80,self)
	local lefttrace = util.QuickTrace(atleft.Pos,self:GetForward()*-80 + self:GetUp()*25 + self:GetRight()*math.random(0,33),self)
	local righttrace = util.QuickTrace(atright.Pos,self:GetForward()*-80 + self:GetUp()*25 + self:GetRight()*-math.random(0,33)  ,self)
	
	if toptrace.HitWorld then self:SetNWVector('DBDPOD_TopTendrilEnd',toptrace.HitPos) else self:SetNWVector('DBDPOD_TopTendrilEnd',self:GetPos()) end
	if uptrace.HitWorld then self:SetNWVector('DBDPOD_UpTendrilEnd',uptrace.HitPos) else self:SetNWVector('DBDPOD_UpTendrilEnd',self:GetPos()) end
	if downtrace.HitWorld then self:SetNWVector('DBDPOD_DownTendrilEnd',downtrace.HitPos) else self:SetNWVector('DBDPOD_DownTendrilEnd',self:GetPos()) end
	if bottomtrace.HitWorld then self:SetNWVector('DBDPOD_BottomTendrilEnd',bottomtrace.HitPos) else self:SetNWVector('DBDPOD_BottomTendrilEnd',self:GetPos()) end
	if lefttrace.HitWorld then self:SetNWVector('DBDPOD_LeftTendrilEnd',lefttrace.HitPos) else self:SetNWVector('DBDPOD_LeftTendrilEnd',self:GetPos()) end
	if righttrace.HitWorld then self:SetNWVector('DBDPOD_RightTendrilEnd',righttrace.HitPos) else self:SetNWVector('DBDPOD_RightTendrilEnd',self:GetPos()) end
	
	
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCustomStats()

	if IsValid(self:GetCreator()) then
	
	local Creator = self:GetCreator()

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	self:SetNWInt('DBDPod_Order',self.SpawnOrder)
	self:AICommunicateTarget()
	self:RecoverSelf()
	if IsValid(self:GetOwner()) then
		local Owner = self:GetOwner()
		local curpod = Owner:GetNWEntity('DBDSingu_CurPod',nil)
		if IsValid(curpod) then
		Owner:SetNWBool('DBDPod_Recovering',curpod.Recovering)
		end
	else
		self.InfectBar = math.max(0,self.InfectBar - 25)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:RecoverSelf()
	if self.Recovering and CurTime() > self.RenableDur then
	self.Recovering = false
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:AICommunicateTarget()
	if IsValid(self:GetOwner()) then
		local Owner = self:GetOwner()
		self:DetectTarget(Owner)
		self:DetectTargetPoss(Owner)
	end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DetectTargetPoss(own)
	if own:IsPossessed() and own:GetNWEntity('DBDSingu_CurPod',nil) == self and !self.Recovering then
		startpos =  own:GetPossessor():EyeAngles():Forward()*100000
		endpos1 = self:GetPos() + self:GetUp()*50

		local excludetbl = {

			dbd_biopod = true,
			prop_dynamic = true,
			prop_static = true,
			prop_physics = true,
			prop_ragdoll = true

		}

		local trace = util.TraceHull({
			start = startpos,
			endpos = endpos1,
			ignoreworld = true,
			filter = function( ent ) return ( !excludetbl[ent:GetClass()] ) end,
			mins = Vector( -115, -115, -75 ),
			maxs = Vector( 115, 115, 75 )
			})
			
			if trace.Entity != nil then
				local ent = trace.Entity
				if self:IsViableEntity(trace.Entity) and self:GetPos():Distance(ent:GetPos()) < 5000 and self:Visible(ent) and self:HasDirectSight(ent) and self:HasDirectSight(ent) and own:Disposition(ent) == D_HT then
				own:SetNWEntity('DBDPod_Target',ent)
				self:IncreaseInfectBar(ent,own)
				ent:DBDStartDetectEffect()
				
				else
				own:SetNWEntity('DBDPod_Target','')
				self.InfectBar = 0
				own:SetNWInt('DBDPod_InfectCharges',0)
				end



			end 
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DetectTarget(Owner)
	if !Owner:IsPossessed() and !self.Recovering then

	for k,v in ipairs(ents.GetAll()) do
		if !Owner:IsPossessed() and self:IsViableEntity(v) and Owner:Disposition(v) == D_HT and self:Visible(v) and self:Visible(v) then
			
				if self:HasDirectSight(v) then

				local scouting = Owner:GetNWBool('DBDSing_Scouting',false)

					if scouting then

						if !self.Recovering then end

						Owner:SpotEntity(v)
		
						if !Owner:IsPossessed() then

						v:DBDStartDetectEffect()
						self:IncreaseInfectBar(v,Owner)
						Owner.AIAimCD = CurTime() + math.random(2,3)
						end


					--elseif self:AIOwnerEnterScout(Owner,v) then

					--Owner:EnterScout()


					end

				end


		end
	end

end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:IncreaseInfectBar(v,Owner)
	if !self.Recovering and CurTime() > Owner.TeleportCD and CurTime() > self.RenableDur then

		if Owner:IsPossessed() then
			self.InfectBar = math.min(150,self.InfectBar + 13)
			Owner:SetNWInt('DBDPod_InfectCharges',math.min(150,self.InfectBar + 15))
		else
			self.InfectBar = math.min(150,self.InfectBar + 35)
			Owner:SetNWInt('DBDPod_InfectCharges',math.min(150,self.InfectBar + 35))
		end


		if self.InfectBar >= 110 then
			self.RenableDur = CurTime() + 2
			self.Recovering = true
			self.InfectBar = 0
			Owner:SetNWInt('DBDPod_InfectCharges',0)
			self:ResetNearbyPods()

			self:EmitSound("dbd/singularity/pods/shoot_"..math.random(1,5)..".mp3",90,math.random(98,102))


			if v:GetNWBool('DBDSingu_Infected',false) == false then

				self:InfectEnemy(v)
				Owner.TeleportCD = CurTime() + 1
				
				
			else

				Owner:DoProxyTeleport(v)
				self.RenableDur = CurTime() + 2
				self.Recovering = true
				self:RecoverSelf()		

			end
			
		end


	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ResetNearbyPods()
	for k,v in pairs(ents.FindByClass("dbd_biopod")) do
		if v != self and v:Visible(self) then
		v.RenableDur = CurTime() + 2
		v.Recovering = true
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:InfectEnemy(v)
	self.RenableDur = CurTime() + 2
	self.Recovering = true
	v:SetNWBool('DBDSingu_Infected',true)

	local proj = ents.Create("dbd_biopod_projectile")
	proj:SetPos(self:GetPos())
	proj.Infector = true
	 proj:SetAngles((v:GetPos() - self:GetPos() ):Angle())
	proj:SetOwner(self) 
	self:DeleteOnRemove(proj)
	proj:Spawn() 
	proj:Activate() 

	local assim = ents.Create("dbd_assimilation")
	assim:SetPos(v:GetPos() + v:GetUp()*50 + v:GetForward()*-25)
	assim:SetAngles(v:GetAngles())
	assim:SetOwner(v)
	assim:SetParent(v,-1)
	assim.Target = v
	assim:Spawn() 
	assim:Activate()

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:AIOwnerEnterScout(Owner,ent)

	if !Owner:IsPossessed() and !Owner:IsMeleeBusy() and Owner:ShouldScoutEnemy()  then
		return true
	else
		return false
	end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:HasDirectSight(v)
	local endpos = self:GetPos() - v:GetPos()
	local trace = { start = self:GetPos(), endpos = v:GetPos() }
	local tr = util.TraceEntity( trace, v ) 
	local exludetbl = {prop_dynamic = true,prop_physics = true, prop_ragdoll = true}
	if ( tr.Hit ) then
		return true
		else
		return false
	   end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:IsViableEntity(v)
	if v:IsPlayer() || v:IsNPC() || v:IsNextBot() then
		return true
	else
	return false
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:TendrilStartPoses()
end	
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()
	if IsValid(self:GetOwner()) then

		self:GetOwner():ExitScout()
	end

end
 