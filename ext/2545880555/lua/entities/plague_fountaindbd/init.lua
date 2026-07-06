AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.CorruptReady = false
ENT.IsOccupied = false
ENT.Occupier = nil

ENT.SearchCD = 0
ENT.BringCD = 0
ENT.DrinkCD = 0

ENT.Light = nil
ENT.LightBrightness = 5
ENT.LightDistance = 70
ENT.LightColor = Color(255, 0, 0)

ENT.CorruptDuration = 20
ENT.FountainCorruptTime = 15


function ENT:Initialize()
	self:SetModel( "models/dbd/plague_fountain.mdl" )
	self:SetSolid( 2 )
	sound.Add( {
	name = "fountainloop",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 55,
	pitch = { 100 },
	sound = "dbd/plague/waterloop.wav"
} )
	self:EmitSound("fountainloop")
	timer.Simple(0.05,function() if IsValid(self) then self:SetCustomStats() end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCustomStats()

	if IsValid(self:GetCreator()) then
	
	local Creator = self:GetCreator()


	self.FountainCorruptTime = Creator:GetInfoNum( "dbd_plague_fountaincorrupttime", 1 )
	
	timer.Simple(Creator:GetInfoNum( "dbd_plague_initfountaincorrupttime", 1 ),function() if IsValid(self) then self:CorruptCode() end end)
	else
	
	timer.Simple(math.random(1,5),function() if IsValid(self) then self:CorruptCode() end end)
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CorruptCode()
	self:SetSkin(1)
	self.CorruptReady = true
	self:SetNWBool('DBDFountain_Corrupted',true)
	self:SpawnLightCode()
	self:EmitSound("dbd/plague/fountainstinger.mp3",0,100)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SpawnLightCode()  --Using VJ Weapon light spawn code
			self.Light = ents.Create("light_dynamic")
			self.Light:SetKeyValue("brightness", self.LightBrightness)
			self.Light:SetKeyValue("distance", self.LightDistance)
			self.Light:SetLocalPos(self:GetPos() + self:GetForward()*20 + self:GetUp()*50)
			self.Light:SetLocalAngles(self:GetAngles())
			self.Light:Fire("Color", self.LightColor.r.." "..self.LightColor.g.." "..self.LightColor.b)
			self.Light:SetParent(self)
			self.Light:Spawn()
			self.Light:Activate()
			self.Light:Fire("TurnOn","",6)
			self:DeleteOnRemove(self.Light)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CleanCode()
	if self.CorruptReady == true then
	self:SetSkin(0)
	self.Light:Remove()
	self.CorruptReady = false 
	self:SetNWBool('DBDFountain_Corrupted',false)
	self:EmitSound("dbd/plague/corruptstinger.mp3",0,100)
	timer.Simple(self.FountainCorruptTime,function() if IsValid(self) then self:CorruptCode() end end)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	
	if IsValid(self:GetOwner()) then return else self:SetOwner(nil) self.IsOccupied = false end
end
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove() 
self:StopSound("fountainloop") 
end
 