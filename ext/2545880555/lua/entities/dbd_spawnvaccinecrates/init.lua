AddCSLuaFile( "shared.lua" )
include('shared.lua')

-- Misc --
ENT.PrintName = "Vaccine Crate Populator"

ENT.DoClose = true ----- swap back and forth between picking a nearby spot and the farthest spot 
ENT.SpawnCharges = 5
ENT.MaxCharges = 5
ENT.SpawnCD = 0
ENT.LatestPos = nil

ENT.SpawnEntity = "nemesis_vaccinecratedbd"

function ENT:Initialize()
	self.SpawnCD = CurTime() + 0.1
	self.LatestPos = self:GetPos()

	for k,v in pairs(ents.FindByClass(self:GetClass())) do
		if v != self then
		v:Remove()
		end
	end
	timer.Simple(0.05,function() if IsValid(self) and IsValid(self:GetCreator()) then self:SetCustomStats() end end)
end

function ENT:SetCustomStats()

	local Creator = self:GetCreator()


	self.SpawnCharges = Creator:GetInfoNum("dbd_nemesis_cratepopulatoramnt",5)

end

function ENT:Think()
	if navmesh.IsLoaded and CurTime() > self.SpawnCD and self.SpawnCharges != 0 then ----- a better way for patrolling which encourages the bot to go across the map rather than back and forth within a small area most of the time
			local allnavs = navmesh.GetAllNavAreas()
			local ncount1 = navmesh.GetNavAreaCount()*0.5
			local navtbl = {}

			for k,v in SortedPairs(allnavs,true) do -- start sorting all nav areas by distance from current position
				if !v:IsUnderwater() and v:IsFlat() and v:GetSizeY() > 100 and v:GetSizeX() > 100 and self:GetPos():Distance(v:GetCenter()) > 1000 then
				table.insert(navtbl,{Pos = v:GetCenter(), Distance = self.LatestPos:Distance(v:GetCenter())})
				end
			end


			table.SortByMember( navtbl, "Distance") ---- sort table to farthest points are at the top of the list


			local tcount = table.Count(navtbl) ----- count how many nav areas there are so the math.random doesnt go over
			local tcountround = math.Round(tcount*0.7,0)

			local finalpos = navtbl[math.min(tcount,math.random(1,tcountround))] --- pick randomly between the 250 farthest nav points
			self.LatestPos = finalpos.Pos
			self.SpawnCharges = math.max(0,self.SpawnCharges - 1)
			local crate = ents.Create(self.SpawnEntity)
			if IsValid(self:GetCreator()) then crate:SetCreator(self:GetCreator()) end
			crate:SetPos(finalpos.Pos)
			crate:SetOwner(self)
			crate:Spawn()

			------------------ remove crate if spawned near certain entities ---------------
			local spawnent = self.SpawnEntity
			local excludeclasses = {
				nemesis_vaccinecratedbd = true,
				prop_physics = true,
				prop_door_rotating = true,
				func_door = true,
				func_door_rotating = true,
			}

			for k,v in pairs(ents.FindInSphere(crate:GetPos(),250)) do
				if CurTime() > self.SpawnCD and excludeclasses[v:GetClass()] and v != crate then
					crate:Remove()
					self.SpawnCD = CurTime() + 0.01
					self.SpawnCharges = math.min(self.MaxCharges, self.SpawnCharges + 1)
				end
			end

			timer.Simple(0.5,function() if IsValid(crate) then
			---------------- Organize spawned entities ----------------

			local tracelines = self:TraceLineRadialC(crate,15000,16,{start = crate:GetPos() + crate:GetUp()*33 })


			for i,x in ipairs(tracelines,false) do
		
				if tracelines[i].HitWorld and !tracelines[i].HitSky and CurTime() > self.SpawnCD then
				
					self.SpawnCD = CurTime() + 0.01
					if isvector(tracelines[i].HitPos) then
						crate:SetPos(tracelines[i].HitPos + self:GetUp()*-33)
						local vec2 = tracelines[i].HitPos
						local nearestnav = navmesh.GetNearestNavArea( vec2,true,15000, false,true,TEAM_ANY)
						if nearestnav == nil then return end
						if nearestnav and nearestnav:IsFlat() then
						local vec1 = nearestnav:GetClosestPointOnArea(vec2)
						local finalangle = ( vec1 - vec2 ):Angle()
						crate:SetAngles(Angle(0,finalangle.y,finalangle.z))
						end
						crate:SetPos(crate:GetPos() + crate:GetForward()*14 )
						self.LastPos = crate:GetPos()

						local tr = util.TraceHull( {
							start = crate:GetPos() + crate:GetForward()*10,
							endpos = crate:GetPos() + crate:GetUp()*25,
							filter = crate,
							mins = Vector( -8, -8, 5 ),
							maxs = Vector( 8, 8, 15 ),
							mask = MASK_PLAYERSOLID
						} ) 
								if tr.Hit || !nearestnav:IsFlat() then
								crate:Remove()
								self.SpawnCharges = math.min(self.MaxCharges, self.SpawnCharges + 1)
								debugoverlay.Sphere( crate:GetPos(), 33, 8, Color( 255,0,0 ), true)
								else debugoverlay.Sphere( crate:GetPos(), 33, 8, Color( 0,0,255 ), true)
									local tr = util.TraceLine( {
										start = crate:GetPos(),
										endpos = crate:GetPos() +crate:GetUp()*-100,
										filter = crate
									} )

									crate:SetPos(tr.HitPos)
								end						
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