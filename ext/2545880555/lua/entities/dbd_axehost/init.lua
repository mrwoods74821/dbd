AddCSLuaFile( "shared.lua" )
include('shared.lua')

-- Misc --
ENT.PrintName = "AxeHost_Animatronic"
ENT.AutomaticFrameAdvance = true
ENT.ThrowDamageCD = 0
ENT.MoveCD = 0
ENT.SafePos = Vector(0,0,0)
ENT.ExpireTime = 0

ENT.OnWorld = false
ENT.Target = nil
ENT.Owner = nil
ENT.AnimM = nil

ENT.HasteTime = 5
ENT.InstinctDur = 5

ENT.Bubble = nil
ENT.BubbleMaxScale = 1
ENT.BubbleScaleTime = 1


function ENT:Initialize()
	self:SetModel("models/dbd/wepmodels/animatronic_fireaxe.mdl")
	self:SetBodygroup(0,1)

	if self.OnWorld then
	self:EmitSound("dbdfireaxe_fireloop")
	self:EmitSound("dbdfireaxe_bubbleloop")

	self.Bubble = ents.Create("prop_dynamic")
	local bubble = self.Bubble
	local attach = self:GetAttachment(1)
	bubble:SetModel("models/dbd/wepmodels/animatronic_axebubble.mdl")
	bubble:SetParent(self)
	bubble:SetPos(attach.Pos)
	bubble:SetColor( Color( 25, 25, 25, 75 ) ) 
	bubble:SetRenderMode( RENDERMODE_TRANSCOLOR )
	bubble:SetModelScale(0.5,0)
	bubble:SetModelScale(self.BubbleMaxScale + 0.5,self.BubbleScaleTime)

	
	self:SetSkin(2)
	self:SetColor( Color( 25, 25, 25, 150 ) ) 
	self:SetRenderMode( RENDERMODE_TRANSCOLOR )
	
	else


	self:SetModel("models/dbd/wepmodels/animatronic_fireaxe_survivor.mdl")
	self:SetBodygroup(0,1)
	
	end
end
------------------------------------------------
function ENT:Think()
	self:VictimChecks()
	self:BubbleDetection()
	
	self:NextThink(CurTime())
	return true
end
------------------------------------------------
function ENT:BubbleDetection()
	if self.OnWorld and IsValid(self:GetOwner()) then
		local owner = self:GetOwner()
		local scale = self.Bubble:GetModelScale()

		for k,v in pairs(ents.FindInSphere(self:GetPos(),77*scale)) do
			if (v:IsNPC() || v:IsPlayer() || v:IsNextBot()) and owner:Disposition(v) == D_HT then
				v:CreateKillerInstinct(self.InstinctDur)
			end

			if v == owner then
				v.Haste = true
				v.HasteDur = CurTime() + self.HasteTime
			end

		end

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:HasPelvisBone(ent)
	if ent:GetBoneName(0) == "ValveBiped.Bip01_Pelvis" || "joint_Char" then return true end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:HasSpineBone(ent)
	if ent:LookupBone("ValveBiped.Bip01_Spine1") != nil then return true end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:LookupSpine(ent)
	if ent:LookupBone("ValveBiped.Bip01_Spine1") != nil then 
	return ent:LookupBone("ValveBiped.Bip01_Spine2")		
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:VictimChecks()
	if !self.OnWorld then

	local target = self.Target

	if IsValid(target) then
	self:SetNWEntity('DBDHost_Target',target) 
	end

	if IsValid(target) and target:IsPlayer() and !target:Alive() then self:Remove() end
	if !IsValid(target) then self:Remove() end

	end
end

function ENT:OnRemove()
	if IsValid(self.Target) then
		self.Target:SetNWBool('DBDAxe_Attached',false)
	end

	self:StopSound("dbdfireaxe_fireloop")
	self:StopSound("dbdfireaxe_bubbleloop")
end

