AddCSLuaFile( "shared.lua" )
include('shared.lua')

-- Misc --
ENT.PrintName = "Door Populator"

ENT.MaxCharges = 14
ENT.Charges = 14
ENT.CoolDown = 0

ENT.Group = "A"

function ENT:Initialize()
	local Creator = self:GetCreator()
	local spcorners = 1
	local mindist = 1200
	local hardcap = 330
	local rndm = {"A","B"}
	self.Group = table.Random(rndm)
	
	--------- Remove Pre existing populated Security Doors ----------
	
	for k,v in ipairs(ents.FindByClass("dbd_spawnsecuritydoors")) do
		if v != self then
		v:Remove()
		end
	end
	
	for k,v in RandomPairs(navmesh.FindInBox(Vector(-3000,-3000,-3000),Vector(3000,3000,3000))) do
	local hidingspots = v:GetHidingSpots(1)
	if !v:IsBlocked(0,false) and v:GetSizeY() > 50 and v:GetSizeX() > 50 and table.Count(hidingspots) != 0 then
	
	for count = 1, math.max(1,math.min(spcorners,table.Count(hidingspots))),1 do
	local vec1 = v:GetCenter()
	local vec2 = hidingspots[count]
	


	local count = table.Count(ents.FindByClass("dbd_securitydoor"))

local tr = util.TraceHull( {
	start = vec2,
	endpos = vec2 + Vector(0,25,0),
	filter = self,
	mins = Vector( -15, -15, 0 ),
	maxs = Vector( 15, 15, 45 ),
	mask = MASK_PLAYERSOLID
} ) 

		if !tr.Hit then
		continue
		end


	if self.Group == "A" then
	self.Group = "B"
	else
	self.Group = "A"
	end

	local ent = ents.Create("dbd_securitydoor")
	ent.Group = self.Group

	for k,v in ipairs(ents.FindByClass("prop_door*")) do
		if vec2:Distance(v:GetPos()) >= 60 then
		continue
		end
	end

	ent:Spawn()
	ent:Activate()
	ent:SetAngles(( vec1 - vec2 ):Angle())
	ent:SetNW2Angle('DBDDoor_Angle',( vec1 - vec2 ):Angle())
	ent:SetNWInt('DBDDoor_PVSCD',CurTime() + 0.05)
	ent.IsDBDItem = true
	ent:SetPos(vec2)
	ent:SetOwner(self)
	ent:RemoveExcessDoors()
	ent:SetPos(ent:GetPos() + ent:GetForward()*-25)


	for k,v in ipairs(ents.FindByClass("prop_vehicle_prisoner_pod")) do
		if v.IsDBDItem and vec2:Distance(v:GetPos()) <= math.max(10,60) then
		v:Remove()
		end
	end

	end


	end
		end
end



function ENT:OnRemove()

for k,v in pairs(ents.FindByClass("dbd_securitydoor"))

	do 
		if v:GetOwner() == self then
		v:Remove()
		end
	end
end