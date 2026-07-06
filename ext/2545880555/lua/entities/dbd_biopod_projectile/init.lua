AddCSLuaFile( "shared.lua" )
include('shared.lua') 

ENT.InstaKill = false
ENT.SpawnOrder = 1
ENT.SpawnCD = 0
ENT.Infector = false --- using the same entity as the visual effect when a biopod infects an enemy

ENT.MoveSound = nil 



function ENT:Initialize()
			
	self:SetModel("models/hunter/blocks/cube025x025x025.mdl")
	self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)
	self:SetMoveCollide(MOVECOLLIDE_FLY_BOUNCE)
	self:SetNoDraw(true)
	self:SetGravity(0.1)
	self.SpawnCD = CurTime() + 0.015
    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
      phys:Wake()
      phys:EnableDrag(false)
      phys:EnableGravity(false)
	  phys:SetMass(1)
	
    end
	
	util.SpriteTrail( self, 0, Color( 255, 255, 255 ), false, 1, 0.25, 0.1, 1 / ( 5 + 1 ) * 0.5, "effects/beam_generic01" )
	phys:SetVelocity(self:GetForward()*1450)

	timer.Simple(3,function() if IsValid(self) and self.Infector then self:Remove() end end)

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()


	ParticleEffectAttach( "singularity_goop", 4, self,0 )
end
------------------------------------------------   
function ENT:AINotNearBioPod(pos,dist)

	if table.Count(ents.FindByClass("dbd_biopod")) == 0 then return true end


	for k,v in pairs(ents.FindByClass("dbd_biopod")) do

		if pos:Distance(v:GetPos()) > dist then

		return true

		else
			
		return false

		end

	end

end
function ENT:PhysicsCollide(qtr)

	local ctrace = util.TraceLine( {
		start = self:GetPos(),
		endpos = self:GetPos() + self:GetAngles():Forward() * 10000,
		filter = self
	} )

	if CurTime() > self.SpawnCD and !ctrace.HitSky and !IsValid(qtr.HitEntity) and !qtr.HitSky and qtr.HitTexture != "TOOLS/TOOLSSKYBOX" and !self.Infector then
		

		self.SpawnCD = CurTime() + 1
		local pod = ents.Create("dbd_biopod")
		local ang = self:GetAngles()
		pod:SetModel( "models/dbd/bio_pod.mdl" ) 
		pod:SetPos(self:GetPos() + self:GetForward()*-6)
		pod:SetAngles(self:GetAngles() + Angle(0,180))
		if IsValid(self:GetOwner()) then self:GetOwner():DeleteOnRemove(pod) pod:SetOwner(self:GetOwner()) end
		pod.SpawnOrder = self.SpawnOrder
		pod:Spawn()

		self:Remove()

		if IsValid(self:GetOwner()) then
			local own = self:GetOwner()
			own:RemoveOldestPod()
			own.Pods = math.max(0,own.Pods - 1)
		end
	else

		self:Remove() 

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:IsViable(ent)
	if ent:IsPlayer() || ent:IsNPC() || ent:IsNextBot() then
	return true
	else
	return false
	end
end