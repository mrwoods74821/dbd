---------------- Meta -------------------
local meta = FindMetaTable( "Entity" )

function meta:AddCondemned(num)
	local cd = self:GetNWInt('DBDOnryo_CondemnedCD',0)
	if CurTime() > self:GetNWInt('DBDOnryo_CondemnedCD',0) then
	local amnt = self:GetNWInt('DBDOnryo_CondemnedProgress',0)
	self:SetNWInt('DBDOnryo_CondemnedCD',CurTime() + 2)
	self:SetNWInt('DBDOnryo_CondemnedProgress',math.min(100,amnt + num))
	end
end

function meta:RemoveCondemned(num)
	local amnt = self:GetNWInt('DBDOnryo_CondemnedProgress',0)
	self:SetNWInt('DBDOnryo_CondemnedProgress',math.max(0,amnt - num))
end

function meta:StareReaction(onryo)


	---------- Players --------------
	if self:IsPlayer() and IsValid(onryo) then
	self:SetNWBool('DBD_BeingMoried',true)
	self:SetNWEntity('DBD_MoriCaller',onryo)
	self:SetFOV( 5)
	
	timer.Simple(1,function() if IsValid(self) then
	self:SetNWEntity('DBD_MoriCaller',nil)
	self:SetFOV( 0, 0.1)
	
		if self:Alive() then
		self:Kill()
		end
		
	end end)
	end
	
	---------- Others --------------
	
	if self:IsNPC() || self:IsNextBot() then
	self:SetNWBool('DBD_BeingMoried',true)
	self:SetNWEntity('DBD_MoriCaller',onryo)
	timer.Simple(1,function() if IsValid(self) then
	self:SetNWEntity('DBD_MoriCaller',nil)
	
		if IsValid(self) then
			
			
			if IsValid(onryo) then
			self:TakeDamage(self:Health()*10,onryo)
			else
			self:TakeDamage(self:Health()*10)
			end
			
		end
		
	end end)
	
 
	end
	
end

hook.Add("PlayerDeathThink", "DBDOnryo_ResetTapeOnDeath" ,function(ply)
	ply:SetNWBool('DBDOnryo_HasTape',false)
	ply:SetNWBool('DBD_BeingMoried',false)
		if ply:GetNWInt('DBDOnryo_CondemnedProgress',0) != 0 then
		ply:RemoveCondemned(100)
		end

end)

hook.Add("PlayerPostThink", "DBDOnryo_PlayerThink" ,function(ply)
	if ply:DrG_IsPossessing() then
	ply:SetNWBool('DBDOnryo_HasTape',false)
	
		if ply:GetNWInt('DBDOnryo_CondemnedProgress',0) != 0 then
		ply:RemoveCondemned(100)
		end
	
	
	end
	 
	local onryo = ply:GetNWEntity('DBD_MoriCaller',nil)
	local moried = ply:GetNWBool('DBD_BeingMoried',false)
	
	if IsValid(onryo) and moried == true then 
	local vec1 = onryo:GetPos() + onryo:GetUp()*55 + onryo:GetRight()*-2
	local vec2 = ply:GetShootPos()
	
	ply:SetEyeAngles(( vec1 - vec2 ):Angle())
	
	end
end)

	
hook.Add("Move", "DBD_OnryoLockMovement", function(ply) 
	if ply:GetNWBool('DBD_BeingMoried',false) == true then
	return true 
	end
end)


--------- Sounds ------------
sound.Add( {
	name = "dbdtv_staticloop",
	channel = CHAN_STATIC,
	volume = 0.6,
	level = 80,
	pitch = 100,
	sound = "dbd/onryo/tv/staticloop.wav"
} )

sound.Add( {
	name = "dbdonryo_stare",
	channel = CHAN_STATIC,
	volume = 0.65,
	level = 90,
	pitch = {90, 110},
	sound = "dbd/onryo/mori.mp3"
} )

for count = 1, 4, 1 do
sound.Add( {
	name = "dbdonryo_teleport"..count,
	channel = CHAN_ITEM,
	volume = 0.8,
	level = 80,
	pitch = {90, 115},
	sound = "dbd/onryo/teleport"..count..".mp3"
} )

end