AddCSLuaFile( "shared.lua" )
include('shared.lua')

-- Misc --
ENT.PrintName = "Merchants Drone"
ENT.AutomaticFrameAdvance = true
ENT.IsDBDItem = true
ENT.ReadyA = false
ENT.Activated = false
ENT.Scouting = false
ENT.Scouting = false
ENT.MaxHealth = 300
ENT.DroneLight = nil
ENT.GroundPos = Vector(0,0,0)
ENT.AlignCD = 0
ENT.DetectCD = 0
ENT.HackCD = 0 


--- Sounds ---

ENT.AlertSnd = nil
ENT.AlertSndCD = 0

ENT.AlarmSnd = nil
ENT.AlarmSndCD = 0

--- Sounds ---


ENT.DetectScale = 1
ENT.TrackerDuration = 45
ENT.ActiveTime = 0
ENT.ActiveDuration = 20
ENT.ExposeDur = 30
ENT.BuildRate = 4


ENT.CanExpire = false
ENT.AIExpireTime = 0
ENT.AIExpireDur = 180

ENT.RotateCD = 0

------ Hack Options -----

ENT.BeingHacked = false
ENT.Hacker = nil
ENT.ButtonCD = 0
ENT.HackPoints = 1
ENT.Order = {"UP","DOWN","LEFT","RIGHT"}

----- effect props -----

ENT.DroneBorder = nil
ENT.DroneScanner = nil
function ENT:Initialize()
	self:SetModel("models/dbd/sm_dronenb_01.mdl")
	self:SetSolid(1)
	self:SetModelScale(1 + 0.25)
	self:SetCollisionGroup(1)

	self:EmitSound("dbd_drone_loop")

	self:SetHealth(self.MaxHealth)
	self:AddFlags(FL_NOTARGET)

	timer.Simple(0.25,function() if IsValid(self) then self:SetCollisionBounds(Vector(-50,-50,-50),Vector(50,50,50)) self:ActivateSelf(15) end end)

	------------- Drone Effects -------------------

	self.DroneBorder = ents.Create("prop_dynamic")
	local dborder = self.DroneBorder
	dborder:SetModel("models/dbd/skullmerchant_drone_borders.mdl")
	dborder:SetPos(self:GetPos())
	dborder:SetModelScale(self.DetectScale)
	self:DeleteOnRemove(dborder)
	dborder:SetNoDraw(true)
	dborder:Spawn()

	self.DroneScanner = ents.Create("prop_dynamic")
	local dscanner = self.DroneScanner
	dscanner:SetModel("models/dbd/skullmerchant_drone_scanner.mdl")
	dscanner:SetPos(self:GetPos())
	dscanner:SetModelScale(self.DetectScale)
	dscanner:SetParent(self)
	dscanner:SetAngles(self:GetAngles())
	self:DeleteOnRemove(dscanner)
	dscanner:SetNoDraw(true)
	dscanner:Spawn()


	------------- light effect -------------------

	self.DroneLight = ents.Create("light_dynamic")
	self.DroneLight:SetKeyValue("distance", "60")
	self.DroneLight:SetKeyValue("brightness", "0.015")
	self.DroneLight:SetLocalPos(self:GetPos() + self:GetUp()*-5)
	self.DroneLight:Fire("Color", "255 0 0")
	self.DroneLight:SetParent(self)
	self.DroneLight:Spawn()
	self.DroneLight:Activate()
	self.DroneLight:Fire("TurnOn", "", 0)
	self:DeleteOnRemove(self.DroneLight)

	self:DecideHackOrder()


end

function ENT:DoExpireTime()
	self.CanExpire = true
	self.AIExpireTime = CurTime() + self.AIExpireDur

end
-----------------------------------------------------------
function ENT:DecideHackOrder(ent)
		---- 1 = UP 2 = DOWN 3 = LEFT 4 = RIGHT
	self.Order = {}
	for count = 1, 5, 1 do
		table.insert(self.Order,math.random(1,4))
	end

	if IsValid(ent) then 
		local order = self.Order
		local curdir = order[count]
		local dirtbl = {8,16,512,1024}
	ent:SetNWInt('DBDNB_HackOrder1',self:SetDBDNWText(dirtbl[order[1]]))
	ent:SetNWInt('DBDNB_HackOrder2',self:SetDBDNWText(dirtbl[order[2]]))
	ent:SetNWInt('DBDNB_HackOrder3',self:SetDBDNWText(dirtbl[order[3]]))
	ent:SetNWInt('DBDNB_HackOrder4',self:SetDBDNWText(dirtbl[order[4]]))

	

	end
end
-----------------------------------------------------------
function ENT:SetDBDNWText(value)
	if value == 8 then return "+forward" end
	if value == 16 then return "+back" end
	if value == 512 then return "+moveleft" end
	if value == 1024 then return "+moveright" end
end
-----------------------------------------------------------
function ENT:PlayCSequence(anim)
		self:ResetSequence(anim)
		self:SetSequence(anim)
end
-----------------------------------------------------------
function ENT:FlyUp(delay,reps)
	local flyupreps = -1
	timer.Create( "DBD_FlyUpFunc"..self:EntIndex(), delay, reps, function()
		if IsValid(self) then
		flyupreps = flyupreps + 1
 
		local utr = util.TraceLine( {
			start = self:GetPos() + Vector(0,0,5),
			endpos = self:GetPos() + Vector(0,0,12),
			filter = function( ent ) return ( ent:GetClass() == "worldspawn" ) end
		} )

		if !utr.Hit then
		self:SetPos(self:GetPos() + self:GetUp()*4)
		end
		
		if flyupreps == (reps - 1) then
			self:SetVelocity(Vector(0,0,-5))
			self:SetMoveType(MOVETYPE_NONE)
			if IsValid(self.DroneBorder) and self.ReadyA then
				self.DroneBorder:SetNoDraw(false) 
				self.ReadyA = false
				self.ActiveTime = CurTime() + self.ActiveDuration
				self.Activated = true
				timer.Remove("DBD_FlyUpFunc"..self:EntIndex())
			end
		end
		

	end
	end )
end
-----------------------------------------------------------
function ENT:FlyDown(delay,reps)
	local flydownreps = -1
	timer.Create( "DBD_FlyDownFunc"..self:EntIndex(), delay, reps, function()
		if IsValid(self) then
		flydownreps = flydownreps + 1

		local dtr = util.TraceLine( {
			start = self:GetPos() - Vector(0,0,25),
			endpos = self:GetPos() - Vector(0,0,12),
			filter = function( ent ) return ( ent:GetClass() == "worldspawn" ) end
		} )

		if !dtr.Hit then
		self:SetPos(self:GetPos() + self:GetUp()*-4)
		end


		if flydownreps == (reps - 1) then
			self:SetMoveType(MOVETYPE_NONE)

			if IsValid(self.DroneScanner) and self.ReadyA then
				self.DroneScanner:SetNoDraw(false) 
				self.ReadyA = false
				self.Scouting = true
				timer.Remove("DBD_FlyDownFunc"..self:EntIndex())
			end
		end
		

	end
	end )
end
-----------------------------------------------------------
function ENT:ActivateSelf()
	self.DetectCD = CurTime() + 1
	self.ReadyA = true
	self.Scouting = false
	self.BeingHacked = false
	self:PlayCSequence("Idle_Activated")
	self:SetMoveType(MOVETYPE_FLY)
	self:EmitSound("dbd/skullmerchant/power/drone_ascend.mp3",70,math.random(90,115))

	self:FlyUp(0.015,20)
	self.DroneBorder:SetNoDraw(true)
	self.DroneScanner:SetNoDraw(true)
	self.ActiveTime = CurTime() + 5
end
-----------------------------------------------------------
function ENT:ActivateScout()
	self.HackCD = CurTime() + 0.5
	self.ReadyA = true
	self.Activated = false
	self:PlayCSequence("Idle_Scout")
	self:EmitSound("dbd/skullmerchant/power/drone_descend.mp3",70,math.random(90,115))
	self:SetMoveType(MOVETYPE_FLY)
	self:SetVelocity(Vector(0,0,0))
	self:FlyDown(0.015,20)
	self.DroneBorder:SetNoDraw(true)
	self.DroneScanner:SetNoDraw(true)
end

-----------------------------------------------------------
function ENT:ScannerLine(trace)

	if trace.Hit and IsValid(trace.Entity) then
	local Owner = self:GetOwner()		
	local ent = trace.Entity

		if ent:IsPlayer() || ent:IsNPC() || ent:IsNextBot() then
			if Owner:Disposition(ent) == D_HT then
			self:ActivateSelf()
			self.DetectCD = CurTime() + 1
			end
	end

	end

end
-----------------------------------------------------------
function ENT:DetectEnemiesScout()
	
	if CurTime() > self.DetectCD and self.Scouting and !self.Activated then  
	local Owner = self:GetOwner()
	local scanner = self.DroneScanner
	local scale = scanner:GetModelScale()
	local startpos = scanner:GetPos() + scanner:GetUp()*5
	local rightpos = scanner:GetPos() + scanner:GetUp()*(105*scale) + scanner:GetRight()*(375*scale)
	local leftpos = scanner:GetPos() + scanner:GetUp()*(105*scale) + scanner:GetRight()*-(375*scale)
	local degrees = 0


	for count = 1, 20, 1 do
		degrees = degrees + 10

		local trace1 = util.TraceLine( {
			start = startpos,
			endpos = rightpos + scanner:GetUp()*-degrees,
			filter = self
		} ) 

		self:ScannerLine(trace1)

		local trace2 = util.TraceLine( {
			start = startpos,
			endpos = leftpos + scanner:GetUp()*-degrees,
			filter = self
		} ) 

		self:ScannerLine(trace1)
		self:ScannerLine(trace2)
	end
	end
end
-----------------------------------------------------------
function ENT:AlertOwner(ent)
	if IsValid(self:GetOwner()) then
		local own = self:GetOwner()

		if !own:HasEnemy() then
		self:GetOwner():SpotEntity(ent)
		end
	
	end

end
-----------------------------------------------------------
function ENT:DetectEnemiesActive()
	local dt = GetConVarNumber("ai_disabled")
	local size = 350
	local Owner = self:GetOwner()
	--debugoverlay.Sphere( self.DroneBorder:GetPos(), size, 0.5,Color( 255, 0, 255 ), true )

	if IsValid(Owner) and dt != 1 and IsValid(self.DroneBorder) and self.Activated then

	local dborder = self.DroneBorder
	local scale = dborder:GetModelScale()
		for k,v in pairs(ents.FindInSphere(dborder:GetPos(),size*scale)) do
		
			if v:IsNPC() || v:IsNextBot() then
				if Owner:Disposition(v) == D_HT then
					self:AlertOwner(v)
					local vzcord = math.Round(v:GetPos().z,0)
					local selfzcorddown = math.Round(dborder:GetPos().z - (215*scale),0)
					local selfzcordup = math.Round(dborder:GetPos().z + (250*scale),0)

					local vmeter = v:GetNWInt('DBDNB_ExposeMeter')
					if vzcord >= selfzcorddown and vzcord <= selfzcordup then
						self:DoAlarmSound(v)
						v:SetDetectedStateSM()
					v:SetNWInt('DBDNB_ExposeMeter',math.min(100,vmeter + (self.BuildRate + 0.5)))
					
						if v:GetNWInt('DBDNB_ExposeMeter') >= 100 and v:GetNWBool('DBDGhostface_Exposed',false) == false then
							v:DBDStalkTimerCode(self.ExposeDur)
						end
					end	
				end
			end
			if v:IsPlayer() and !v:KeyDown(IN_DUCK) then
				if Owner:Disposition(v) == D_HT then
					self:AlertOwner(v)
					local vzcord = math.Round(v:GetPos().z,0)
					local selfzcorddown = math.Round(dborder:GetPos().z - (215*scale),0)
					local selfzcordup = math.Round(dborder:GetPos().z + (250*scale),0)

					local vmeter = v:GetNWInt('DBDNB_ExposeMeter')
					if vzcord >= selfzcorddown and vzcord <= selfzcordup then
						self:DoAlarmSound(v)
						v:SetDetectedStateSM()
					v:SetNWInt('DBDNB_ExposeMeter',math.min(100,vmeter + (self.BuildRate + 0.5)))
					
						if v:GetNWInt('DBDNB_ExposeMeter') >= 100 and v:GetNWBool('DBDGhostface_Exposed',false) == false then
							v:DBDStalkTimerCode(self.ExposeDur)
						end
					end	
				end
			end
		end
	end
end
-----------------------------------------------------------
function ENT:DoAlarmSound(ent)
	if CurTime() > self.AlarmSndCD then
	local dbdalsndfilter = RecipientFilter()
	local owner = self:GetOwner()
		if ent:IsPlayer() then
			dbdalsndfilter:AddPlayer(ent)
		end

		if IsValid(owner) and owner:IsPossessed() then
			dbdalsndfilter:AddPlayer(owner:GetPossessor())
		end


	self.AlarmSndCD = CurTime() + 5

	self.AlarmSnd = CreateSound( self, "dbd/skullmerchant/power/radar_alert.mp3", dbdalsndfilter )
	self.AlarmSnd:SetSoundLevel(0)
	self.AlarmSnd:PlayEx(0.75,100)
	end
end

-----------------------------------------------------------
function ENT:DoAlertSound(ent)
	if CurTime() > self.AlertSndCD then
	local dbdalertsndfilter = RecipientFilter()
	local owner = self:GetOwner()
		if ent:IsPlayer() then
			dbdalertsndfilter:AddPlayer(ent)
		end

		if IsValid(owner) and owner:IsPossessed() then
			dbdalertsndfilter:AddPlayer(owner:GetPossessor())
		end


	self.AlertSndCD = CurTime() + 2

	self.AlertSnd = CreateSound( self, "dbd/skullmerchant/power/radar_detected.mp3", dbdalertsndfilter )
	self.AlertSnd:SetSoundLevel(0)
	self.AlertSnd:PlayEx(0.65,100)
	end
end
-----------------------------------------------------------
function ENT:Think()
	local scanner = self.DroneScanner
	self:SetCollisionGroup(2)
	self:SetSolid(2)
	
	self:ExpireActiveMode()
	self:DetectEnemiesActive()
	self:DetectEnemiesScout()
	self:RotateScanner()
	self:AlignBorder()
	self:DetectHackInput()
	self:NetworkValues()


	if self.CanExpire and CurTime() > self.AIExpireTime then
	self.AIExpireTime = CurTime() + 5
	self.CanExpire = false
	self:DoRecall()
	end


	if !IsValid(self:GetOwner()) then
		self:Remove()
	else

		if self:GetOwner():IsPossessed() then
			self.CanExpire = false
		end


	end
end
function ENT:NetworkValues()
		self:SetNWBool('DBDDrone_Activated',self.Activated)
end
-----------------------------------------------------------
function ENT:DetectHackInput()
		if self.BeingHacked and IsValid(self.Hacker) then
			
			local ent = self.Hacker

			self:DetectIncorrectInput(ent)
			local count = self:GetNWInt('DBDDrone_Points',1)
			local order = self.Order
			local curdir = order[(count)]
			local dirtbl = {8,16,512,1024}
			
			ent:SetNWInt('DBDNB_Count',count - 1 )
			ent:SetNWInt('DBDNB_CurKey',dirtbl[curdir])

			if count > 4  then
				self:GiveTracker(ent)
				
				self:Remove()
			end

		end
end
-----------------------------------------------------------
function ENT:GiveTracker(ent)
	ent:DBDStartTrackerTimer(self.TrackerDuration)
	self:DoAlertSound(ent)
	ent:EmitSound("dbd_tracker")
end
-----------------------------------------------------------
function ENT:ResetHacker(ent)
	ent:SetNWBool('DBDNB_HackingDrone',false)
	ent:SetNWInt('DBDNB_HackOrder1',nil)
	ent:SetNWInt('DBDNB_HackOrder2',nil)
	ent:SetNWInt('DBDNB_HackOrder3',nil)
	ent:SetNWInt('DBDNB_HackOrder4',nil)

	self.Hacker = nil
	self.BeingHacked = false
	self.HackPoints = 1
	
end
-----------------------------------------------------------
function ENT:DetectIncorrectInput(ent)
	if ent:GetNWBool('DBDNB_FailedHack',false) == true then
	self:ResetHacker(ent)
	self:ActivateSelf()
	self:EmitSound("dbd_drone_loop")
	end
end
-----------------------------------------------------------
function ENT:Deactivateself()
	self.Scouting = false
	self.Activated = false

	self.DroneBorder:SetNoDraw(true)
	self.DroneScanner:SetNoDraw(true)
	self:PlayCSequence("Idle_Hacked")
	self.DroneLight:Fire("TurnOff", "", 0)
end
-----------------------------------------------------------
function ENT:Use(ent)

	if self.Scouting and !self.Activated and CurTime() > self.HackCD then
		self.ButtonCD = CurTime() + 0.07
		self.HackPoints = 1
		self:DecideHackOrder(ent)
		self.BeingHacked = true
		self.HackCD = CurTime() + 1
		self.Hacker = ent
		self:StopSound("dbd_drone_loop")
		if ent:GetNWBool('DBD_BeingTracked',false) == true then
		self:ActivateSelf()
		self:EmitSound("dbd_drone_loop")
		else

		self:Deactivateself()
		self:SetNWInt('DBDDrone_Points',1)
		ent:SetNWInt('DBDNB_HackPoints',1)
		ent:SetNWBool('DBDNB_FailedHack',false)
		self:SetNWEntity('DBDDrone_Hacker',ent)
		ent:SetNWBool('DBDNB_HackingDrone',true)
		ent:SetNWEntity('DBDNB_Drone',self)
		end
	end

end
-----------------------------------------------------------
function ENT:OnRemove()
	self:EmitSound("dbd/skullmerchant/power/drone_destroy"..math.random(1,5)..".mp3",70,math.random(90,115))
	self:StopSound("dbd_drone_loop")
	if IsValid(self:GetOwner()) then
	local Owner = self:GetOwner()
	Owner.Drones = math.min(Owner.MaxDrones, Owner.Drones + 1)
	end

	if IsValid(self:GetNWEntity('DBDDrone_Hacker')) then
		self:ResetHacker(self:GetNWEntity('DBDDrone_Hacker'))
	end
end
-----------------------------------------------------------
function ENT:ExpireActiveMode()
	if self.Activated and CurTime() > self.ActiveTime and CurTime() > self.DetectCD then
	self:ActivateScout()
	end
end
-----------------------------------------------------------
function ENT:RotateScanner()
	if CurTime() > self.RotateCD and self.Scouting then
		self.RotateCD = CurTime() + 3.6
		timer.Create( "DBD_RotateDroneFunc"..self:EntIndex(), 0.01, 360, function()
			if IsValid(self.DroneScanner) then
				local dscanner = self.DroneScanner
				dscanner:SetAngles(dscanner:GetAngles() + Angle(0,1.25))
			end
		end)
	
	end

end
-----------------------------------------------------------
function ENT:DoRecall()
	self:PlayCSequence("Recall")
	self.DetectCD = CurTime() + 1
	self:SetModelScale(0,1.5)
	timer.Simple(1,function() if IsValid(self) then self:Remove() end end) 
end
-----------------------------------------------------------
function ENT:AlignBorder()
	if CurTime() > self.AlignCD then

	self.AlignCD = CurTime() + 0.25
	local tr = util.TraceLine( {
		start = self:GetPos() - Vector(0,0,25),
		endpos = self:GetPos() - Vector(0,0,1000),
		filter = function( ent ) return ( ent:GetClass() == "worldspawn" ) end
	} )

	
	
	if IsValid(self.DroneBorder) then
	local dborder = self.DroneBorder
	self.GroundPos = tr.HitPos
	dborder:SetPos(tr.HitPos)
	
	end

end

end