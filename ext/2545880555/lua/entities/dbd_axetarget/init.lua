AddCSLuaFile( "shared.lua" )
include('shared.lua')

-- Misc --
ENT.PrintName = "AnimRef_Animatronic"
ENT.AutomaticFrameAdvance = true
ENT.Merged = nil
ENT.ThrowDamageCD = 0
ENT.MoveCD = 0
ENT.SafePos = Vector(0,0,0)
ENT.ExpireTime = 0

ENT.PlayingSeq = false
ENT.Target = nil
ENT.Owner = nil
ENT.MaxCharges = 12
ENT.Charges = 0

ENT.OldRenderMode = RENDERMODE_TRANSCOLOR

ENT.UpdateCD = 0

function ENT:Initialize()
	self:SetModel("models/dbd/animatronic_playergestures.mdl")
	
	self:SetRenderMode(RENDERMODE_NONE)
	self.Merged = ents.Create("prop_dynamic")
	local merged = self.Merged
	
	merged:SetParent(self)
	merged:AddEffects(EF_BONEMERGE)
	merged:SetPos(self:GetPos())
	merged:SetRenderMode(RENDERMODE_NONE)
	self:DrawShadow(false)
	merged:DrawShadow(false)
	
	self:SetNWEntity('DBDAxe_Merged',merged)

	if IsValid(self.Target) then 
	self.OldRenderMode = self.Target:GetRenderMode()
	self.Target:SetNWEntity('DBDAxe_Ref',self)
	self:SetNWString("GB_GrabModel",self.Target:GetModel())
	merged:SetModel(self:GetNWString('GB_GrabModel',"models/breen.mdl"))
	
		self.MaxCharges = self.MaxCharges*100
	end

end
------------------------------------------------
function ENT:PlayAxeGrabSequence()
	self.PlayingSeq = true


end
------------------------------------------------
function ENT:Think()
	self:UpdateMovement()
	self:UpdatePlayerModelInfo()
	
	if IsValid(self.Target) then 
		self.Target:SetNW2Angle('DBDTarget_Angles',self.Target:GetAngles())
		self:SetNW2Angle('DBDTarget_Angles',self.Target:GetAngles()) 
		self.Target:SetNWEntity('DBDAxe_Target',self) 
	end
	
	self:NextThink(CurTime())
	return true
end

function ENT:TargetIsRemovingAxe(target)
	if IsValid(target) then
		if target:IsPlayer() then
			if target:GetActiveWeapon():GetClass() == "weapon_dbdremoveaxe" and self.Target:KeyDown(IN_ATTACK) then
			return true
			end
		end
	else return false
	end
end

function ENT:UpdatePlayerModelInfo()
	if !self.PlayingSeq then
	local ply = self.Target

	if IsValid(ply) and ply:IsPlayer() and CurTime() > self.UpdateCD then
		local color = ply:GetPlayerColor()
		self.UpdateCD = CurTime() + 0.33

	end


	if !IsValid(ply) then
		self:Remove()
	end

	if IsValid(ply) and ply:IsPlayer() and !ply:Alive() then
		self:Remove()
	end

end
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
	return ent:LookupBone("ValveBiped.Bip01_Spine2") 
	else return ent:LookupBone("Joint_TorsoB_01")		
	end
end

function ENT:SwapAxeParentA(ply)
		local axe = self:GetNWEntity('DBDAxe_Host',nil)
		if IsValid(axe) then
			
			
			local backb2 = self:LookupSpine(self)
			local pos2 = self:GetBonePosition(backb2)
			if pos2 == self:GetPos() then
			pos2 = matrix:GetTranslation()
			end
			ply:DrawShadow(false)
			self:DrawShadow(true)
			self.Merged:DrawShadow(true)
			axe:SetParent(self,backb2)
			axe:AddEffects(EF_FOLLOWBONE)
			axe:SetPos(pos2)	
			axe:SetAngles(self:GetAngles())
		end
end

function ENT:SwapAxeParentB(ply)
		local axe = self:GetNWEntity('DBDAxe_Host',nil)
		
		if IsValid(ply) and IsValid(axe) and axe:GetParent() != ply then
			local backb = self:LookupSpine(ply)
			local pos = ply:GetBonePosition(backb)
			if pos == ply:GetPos() then
			pos = matrix:GetTranslation()
			end
			ply:DrawShadow(true)
			self:DrawShadow(false)
			self.Merged:DrawShadow(false)
			axe:SetParent(ply,backb2)
			axe:AddEffects(EF_FOLLOWBONE)
			axe:SetPos(pos)	
			axe:SetAngles(ply:GetAngles())
		end
end

function ENT:UpdateMovement()
	if !self.PlayingSeq then
	local ply = self.Target
	local host = self:GetNWEntity('DBDAxe_Host',nil)
	
	if IsValid(ply) then
		ply:SetNWBool('DBDAxe_Attached',true)
		self:SetNWEntity('DBDAnim_Target',ply)
		
	end

	if IsValid(ply) and ply:IsPlayer() and ply:Alive() then

		if ply:KeyDown(IN_ATTACK) and ply:GetActiveWeapon():GetClass() == "weapon_dbdremoveaxe" then
		ply:SetRenderMode(RENDERMODE_NONE)
		ply:DrawWorldModel(false)
		ply:SetNWBool('DBDPly_RemovingAxe',true)
		self.Merged:SetRenderMode(RENDERMODE_TRANSCOLOR)
		self:SwapAxeParentA(ply)
			if IsValid(host) then
				host:DrawShadow(true)
				host:SetRenderMode(self.OldRenderMode)
			end

			-------- build remove charges ------------
			self.Charges = math.min(self.MaxCharges,self.Charges + 1.5)

			if IsValid(ply) then 
				ply:SetNW2Int('DBDPly_AxeCharges',self.Charges)
				ply:SetNW2Int('DBDPly_AxeMaxCharges',self.MaxCharges)
			end

			if self.Charges == self.MaxCharges then

				self:Remove()

				if IsValid(ply) then

				ply:SetNWBool('DBDPly_RemovingAxe',false)
				ply:SetRenderMode(self.OldRenderMode)
				ply:DrawWorldModel(true)
				end

			end

		else
		self.Charges = 0
		ply:SetRenderMode(self.OldRenderMode)
		self:SwapAxeParentB(ply)
		self.Merged:SetRenderMode(RENDERMODE_NONE)
			if IsValid(host) then
				host:DrawShadow(false)
				host:SetRenderMode(RENDERMODE_NONE)
			end
		end

	local ang = ply:GetAngles()
	self:SetAngles(Angle(ang.x,ang.y,ang.z))
		
	local plyseq = ply:GetSequenceName(ply:GetSequence())
	local seq = self:LookupSequence(plyseq)
	
	self:ResetSequenceInfo()
	self:SetSequence(seq)

	local seq2 = self:LookupSequence("DBD_Axe_Remove_Loop")
	self:AddGestureSequence(seq2,false)

	self:SetPoseParameter("move_x",ply:GetPoseParameter("move_x"))
	self:SetPoseParameter("move_y",ply:GetPoseParameter("move_y"))
	self:SetPoseParameter("aim_pitch",ply:GetPoseParameter("aim_pitch"))
	self:SetPoseParameter("aim_yaw",ply:GetPoseParameter("aim_yaw"))
end
end
end
------------------------------------------------
function ENT:OnRemove()
	local target = self.Target
	if IsValid(target) then
	target:SetNWBool('DBDAxe_Attached',false)
	target:SetNWBool('DBDPly_RemovingAxe',false)
	target:SetRenderMode(self.OldRenderMode)
		if target:IsPlayer() then
			if target:HasWeapon("weapon_dbdremoveaxe") then
				target:StripWeapon("weapon_dbdremoveaxe")
			end
		end
	end
end

