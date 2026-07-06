AddCSLuaFile( "shared.lua" )
include('shared.lua')

-- Misc --
ENT.PrintName = "Turret Station Populator"

ENT.DoClose = true ----- swap back and forth between picking a nearby spot and the farthest spot 
ENT.SpawnCharges = 5
ENT.MaxCharges = 5
ENT.SpawnCD = 0
ENT.LatestPos = nil

ENT.SpawnEntity = "dbd_turretstation"

function ENT:Initialize()
	self.SpawnCD = CurTime() + 0.25
	self:SetPos(Vector(0,0,0))
	self.LatestPos = Vector(0,0,0)

	for k,v in pairs(ents.FindByClass(self:GetClass())) do
		if v != self then
		v:Remove()
		end
	end
	timer.Simple(0.05,function() if IsValid(self) and IsValid(self:GetCreator()) then self:SetCustomStats() end end)
end

function ENT:SetCustomStats()

	local Creator = self:GetCreator()

	self.SpawnCharges = math.Round(Creator:GetInfoNum("dbd_xeno_stationpopulatoramnt",7),0)
	self.MaxCharges = math.Round(Creator:GetInfoNum("dbd_xeno_stationpopulatoramnt",7),0)

end
function ENT:RemoveCrate(crate)
	self.LatestPos = crate:GetPos()
	crate:Remove()
	
end

function ENT:Think()
	local enttbl = {}
	
	for k,v in pairs(ents.FindByClass("dbd_turretstation")) do
		if v:IsSolid() then 
		debugoverlay.Sphere(v:GetPos(), 25,0.5, Color( 255, 255, 255 ), true )
		table.insert(enttbl,1)
		end
	end
	if navmesh.IsLoaded and CurTime() > self.SpawnCD and table.Count(enttbl) <= self.MaxCharges then ----- a better way for patrolling which encourages the bot to go across the map rather than back and forth within a small area most of the time
			local allnavs = navmesh.GetAllNavAreas()
			local ncount1 = navmesh.GetNavAreaCount()*0.5
			local navtbl = {}

			for k,v in SortedPairs(allnavs,true) do -- start sorting all nav areas by distance from current position
				if !v:IsUnderwater() and v:GetSizeY() > 15 and v:GetSizeX() > 15 then
				table.insert(navtbl,{Pos = v:GetRandomPoint(), Distance = self.LatestPos:Distance(v:GetCenter())})
				end
			end

			local rndmbool = false
			local num = math.random(0,250)
			if num >= 125 then
				num = true
			end
			table.SortByMember( navtbl, "Distance",rndmbool) ---- sort table to farthest points are at the top of the list


			local tcount = table.Count(navtbl) ----- count how many nav areas there are so the math.random doesnt go over

			local maxminvalue = math.min(tcount,math.random(1,2555))
			local finalpos = navtbl[math.min(tcount,maxminvalue)] 
			self.LatestPos = finalpos.Pos
			self.SpawnCharges = math.max(0,self.SpawnCharges - 1)
			local crate = ents.Create(self.SpawnEntity)
			if IsValid(self:GetCreator()) then crate:SetCreator(self:GetCreator()) end
			crate:SetPos(finalpos.Pos)
			crate:SetOwner(self)

			timer.Simple(0.06,function() if IsValid(crate) then
			---------------- Organize spawned entities ----------------

			local tracelines = self:TraceLineRadialC(crate,15000,64,{start = crate:GetPos() + crate:GetUp()*33 })


			for i,x in ipairs(tracelines,false) do
		
				if (tracelines[i].HitWorld || tracelines[i].HitTexture == "**displacement**") and !tracelines[i].HitSky and CurTime() > self.SpawnCD then
				  
					self.SpawnCD = CurTime() + 0.025
					if isvector(tracelines[i].HitPos) then
						
						crate:SetPos(tracelines[i].HitPos + self:GetUp()*45)
						local vec2 = tracelines[i].HitPos
						local nearestnav = navmesh.GetNearestNavArea( vec2,true,15000, false,true,TEAM_ANY)
						if nearestnav == nil then return end
						if nearestnav and nearestnav:IsFlat() then
						local vec1 = nearestnav:GetClosestPointOnArea(vec2)
						local finalangle = ( vec1 - vec2 ):Angle()
						crate:SetAngles(Angle(0,finalangle.y,finalangle.z))
						end
						crate:SetPos(crate:GetPos() + crate:GetForward()*14 + crate:GetUp()*55 )
						self.LastPos = crate:GetPos()
						
						local trh = util.TraceHull( {
							start = crate:GetPos() + crate:GetForward()*10,
							endpos = crate:GetPos() + crate:GetUp()*25,
							filter = crate,
							mins = Vector( -9, -9, 3 ),
							maxs = Vector( 9, 9, 10 ),
							mask = MASK_SHOT_HULL
						} ) 

						local decide = math.random(0,100)
						local randomright = math.random(0,25)
						if decide <= 50 then 
						randomright = math.random(-1,-25)
						end
						

						local tr = util.TraceLine( {
							start = crate:GetPos() + crate:GetUp()*-100,
							endpos = crate:GetPos() + self:GetRight()*randomright +crate:GetUp()*-500,
							filter = crate
						} )

									if tr.HitWorld and tr.HitTexture != "**studio**" then



									local nearestnav = navmesh.GetNearestNavArea( tr.HitPos, true,10000,false,false )
									crate:Spawn()



									if tr.HitPos:Distance(nearestnav:GetCenter()) >= 50 then
									crate:SetPos(tr.HitPos)
									
									self.LatestPos = crate:GetPos() 
									else
										self:RemoveCrate(crate)
									end 
								end
												
								if trh.Hit then
									crate:Remove()
								end  

						


					end

					local deltbl = {}

					for k,v in pairs(ents.FindByClass("dbd_turretstation")) do
						if v:GetPos():Distance(crate:GetPos()) <= 250 and v:EntIndex() != crate:EntIndex() then crate:Remove() end
					end
				end
			end
		end end)
	end			
end
------------------------------------------------
function ENT:TraceLineRadialC(ent,distance, precision, data)
	local traces = {}
	for i = 1, precision do
		local normal = self:GetForward()*distance
		normal:Rotate(Angle(0, i*(360/precision), 0))
		table.insert(traces, self:DrG_TraceLine(normal, data))
	end
	table.sort(traces, function(tr1, tr2)
		return self:GetRangeSquaredTo(tr1.HitPos) < self:GetRangeSquaredTo(tr2.HitPos)
	end)
	return traces
end
------------------------------------------------
function ENT:GetRangeSquaredTo(pos)
	if isentity(pos) then pos = pos:GetPos() end
	return self:GetPos():DistToSqr(pos)
end
------------------------------------------------
function ENT:OnRemove()

for k,v in pairs(ents.FindByClass(self.SpawnEntity))

	do 
		if v:GetOwner() == self then
		v:Remove()
		end
	end
end