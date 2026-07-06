AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.IsDBDItem = true
ENT.Armed = false
ENT.Triggered = false
ENT.IsFading = false
ENT.HitfadeLimit = false
ENT.Owner = nil

ENT.DecayCD = 0
ENT.CheckCD = 0
ENT.DetectEnemyCD = 0
ENT.SpawnCD = 0
ENT.Opacity = 255
ENT.HuskType = nil


ENT.TriggerDist = 300
ENT.HuskLife = 6 
ENT.TrapLife = 240
ENT.MaxTPDist = 3000
ENT.DisappearTime = 4

function ENT:Initialize()
	local armtime = 0.8
	self:EmitSound("dbd/hag/trapset"..math.random(1,2)..".mp3",70,100)
	self:SetModel("models/dbd/hag_trap.mdl")
	self:SetColor( Color(255,255,255,0))
	self:SetRenderMode(9)
	self.DecayCD = CurTime() + self.TrapLife*0.08
	timer.Simple(0.1,function() if IsValid(self) then 
	self:SetColor( Color(255,255,255,self.Opacity))
	self:ResetSequence( "TrapSet" )
	timer.Simple(1.5,function() if IsValid(self) then self.Armed = true 
	if self:GetOwner() then self.Owner = self:GetOwner()	end end end)
	end end)
	
timer.Simple(self.TrapLife,function() if IsValid(self) and self.Triggered == false then
	self:EmitSound( "dbd/hag/trapend"..math.random(1,4)..".mp3", 70, 100) 
	self:Remove() end end)
end

function ENT:Think()
	self:DecayCode()
	self:FadeCode()
	self:DetectEnemyCode()
	
	if !IsValid(self:GetOwner()) then self:Remove() end
end

function ENT:DecayCode()
	if self.Armed == true and self.HitfadeLimit == false and CurTime() > self.DecayCD then 
	self.IsFading = true
	self.DecayCD = CurTime() + self.TrapLife*0.05
	end
end 

function ENT:FadeCode()
	if self.IsFading == true then
	self:SetColor( Color(255,255,255,self.Opacity))
	self.Opacity = math.max(150,self.Opacity - 0.8)
	timer.Simple(self.TrapLife*0.05,function() if IsValid(self) then self.IsFading = false end end)
end end

function ENT:IsViable(ent)
if ent:IsPlayer() || ent:IsNextBot() || ent:IsNPC() then
return true
else
return false
end
end

function ENT:IsPlayerCrouching(ent)
	if ent:IsNPC() || ent:IsNextBot() then
	return false
	end
	
	if ent:IsPlayer() and ent:Crouching() then
	return true
	end
	
	if ent:IsPlayer() and !ent:Crouching() then
	return false
	end

end

function ENT:DetectEnemyCode()
	if CurTime() > self.DetectEnemyCD and self.Armed == true and self.Triggered == false and IsValid(self:GetOwner()) and CurTime() > self.SpawnCD then

	self.DetectEnemyCD = CurTime() + 0.15
	
	for k,v in pairs(ents.FindInSphere(self:GetPos(),self.TriggerDist)) do 
	
	if 
	
	self:IsViable(v) and !self:IsPlayerCrouching(v) then
	
	if self:GetOwner():Disposition(v) == D_HT and self:Visible(v) 
	
	then 

	self:TriggerCode(v)
	self:Penalize(v)
	self:Remove()
	end
	
	
	end
	end
	
	
	end
end 

function ENT:Penalize(v)
	if v:IsPlayer() then 
	local vec1 = self:GetPos() + self:GetUp()*50
	local vec2 = v:GetShootPos()
	v:SetEyeAngles(( vec1 - vec2 ):Angle())
	end

end

function ENT:TriggerCode(v) 
	if self.Triggered == false then
	self:EmitSound("dbd/hag/trigger"..math.random(1,3)..".mp3",70,100)
	self:SpawnHuskCode(v)

	self.Triggered = true
	
	self:SetModelScale(0.5,1)
	
	end
end

function ENT:SpawnHuskCode(v)
	if IsValid(self:GetOwner()) then
	local Owner = self:GetOwner()


	if Owner:GetClass() == "npc_drg_dbdhag" then
	local husk = ents.Create( "npc_drg_dbdhaghusk" )

	husk:SetPos(self:GetPos() + self:GetUp()*10)
	husk.MaxTPDist = self.MaxTPDist
	husk.DisappearTime = self.DisappearTime
	husk:Spawn()
	husk:SetOwner(self:GetOwner())
	husk:SetNemesis(v)
	husk:SetBodygroup(0,Owner:GetBodygroup(0))
	husk:SetBodygroup(1,Owner:GetBodygroup(1))
	husk:SetWeaponOwner(Owner.WeaponEnt:GetModel())
	self:EmitSound("dbd/hag/trigger"..math.random(1,3)..".mp3",80,100)
	self:EmitSound("dbd/hag/scream"..math.random(1,5)..".mp3",80,100)
	

	end
	
	if Owner:GetClass() == "npc_drg_dbdhagteam" then
	local husk = ents.Create( "npc_drg_dbdhaghusk" )
	husk:SetPos(self:GetPos() + self:GetUp()*10)
	husk.Factions = {"FACTION_DBDHAG","FACTION_DBD"}
	husk.MaxTPDist = self.MaxTPDist
	husk.DisappearTime = self.DisappearTime
	husk:Spawn()
	husk:SetNemesis(v)
	husk:SetOwner(self:GetOwner())
	self:EmitSound("dbd/hag/trigger"..math.random(1,3)..".mp3",80,100)
	self:EmitSound("dbd/hag/scream"..math.random(1,5)..".mp3",80,100)
	end	
	
	
	end

end
