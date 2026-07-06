local meta = FindMetaTable( "Entity" )

function meta:EnterDreamWorld(duration)
	
		if IsValid(self) and self:GetNWBool('DBDDreamWorld',false) != true and self:IsPlayer() then
		dbdnightmarefilter = RecipientFilter()
		dbdnightmarefilter:AddPlayer(self)
		dbdnightmaredreamworldsound = CreateSound(self,"dbd/nightmare/fallasleep.mp3",dbdnightmarefilter)
		dbdnightmaredreamworldsound:SetSoundLevel(0)
		dbdnightmaredreamworldsound:PlayEx(0.5,100)
		self:SetNWInt('DBDPlayer_DreamDuration',duration)
		end
		
	self:SetNWBool('DBDDreamWorld',false)
	self:SetNWBool('DBDDreamWorld',true)

	
	
		local enttimerdreamworld = "Entity_DBDResetDreamWorld_"..self:EntIndex().."_Timer" --- Main timer for disabling the dream status naturally
				timer.Create(enttimerdreamworld, duration, 1, function()
					if IsValid(self) then
						self:SetNWBool('DBDDreamWorld',false)
						self:EmitSound("dbd/nightmare/wakeup"..math.random(1,2)..".mp3",50,100)
					if self:IsPlayer() then
					self:ConCommand("pp_sobel 0")
					self:ConCommand("pp_colormod 0")
					end
					end
				 end)	
				 
		local enttimerplayerduration = "Entity_DBDPlayerDuration_"..self:EntIndex().."_Timer" --- Main timer for setting 
				timer.Create(enttimerdreamworld, 1, duration*2, function()
				if IsValid(self) and self:GetNWBool('DBDDreamWorld',false) == true then
				self:SetNWInt('DBDPlayer_DreamDuration',self:GetNWInt('DBDPlayer_DreamDuration',0) - 1)
				else timer.Remove(enttimerplayerduration)
				end
			end)	
				 
		local enttimer2 = "Entity_DBDDreamWorldParticleEffect"..self:EntIndex().."Timer"
				timer.Create(enttimer2, 2, duration*0.5, function()
					if IsValid(self) and self:GetNWBool('DBDDreamWorld',false) == true then
					ParticleEffectAttach("nightmare_dreamparticles",PATTACH_ABSORIGIN_FOLLOW,self,0)
					end
					if self:IsPlayer() and !self:Alive() then
					timer.Remove(enttimer2)
					self:SetNWBool('DBDDreamWorld',false)
					end
				end)
				 
		local enttimerconstantprocesseffectscheck = "Entity_DBDDestroyDreamTimer_"..self:EntIndex().."_Timer" ---- Timer to readd post processing effects if they are turned off while still in the dream world.
				timer.Create(enttimerconstantprocesseffectscheck, 0.25, duration*4, function()
					if self:IsPlayer() and self:GetNWBool('DBDDreamWorld',false) == true and self:Alive() then
					self:ConCommand("pp_sobel 1")
					self:ConCommand("pp_sobel_threshold 3")
					self:ConCommand("pp_colormod 1")
					self:ConCommand("pp_colormod_addb 0")
					self:ConCommand("pp_colormod_addg 0")
					self:ConCommand("pp_colormod_addr 0")
					self:ConCommand("pp_colormod_color 0.500000 ")
					self:ConCommand("pp_colormod_contrast 1")
					self:ConCommand("pp_colormod_brightness -0.05")
					elseif self:IsPlayer() then
					self:ConCommand("pp_sobel 0")
					self:ConCommand("pp_colormod 0")
					timer.Remove(enttimerconstantprocesseffectscheck)
					end
				 end)
				 
		if self:IsPlayer() then
		self:ConCommand("pp_sobel 1")
		self:ConCommand("pp_sobel_threshold 3")
		self:ConCommand("pp_colormod 1")
		self:ConCommand("pp_colormod_addb 0")
		self:ConCommand("pp_colormod_addg 0")
		self:ConCommand("pp_colormod_addr 0")
		self:ConCommand("pp_colormod_color 0.500000 ")
		self:ConCommand("pp_colormod_contrast 1")
		self:ConCommand("pp_colormod_brightness -0.05")

	end
end

hook.Add("PlayerPostThink", "DBDNightmare_RemovePlayerStatusIfZero" ,function(ply) ----------------- Reset Dream World if counter is at 0
	if ply:GetNWInt('DBDPlayer_DreamDuration',0) == 0 and ply:GetNWBool('DBDDreamWorld',false) == true then
	ply:SetNWBool('DBDDreamWorld',false)
	ply:ConCommand("pp_sobel 0")
	ply:ConCommand("pp_colormod 0")
	end
end)

hook.Add("PlayerDeathThink", "DBDNightmare_RemovePlayerStatusIfDead" ,function(ply) ----------------- Extra checks
	if ply:GetNWBool('DBDDreamWorld',false) == true then
	ply:SetNWBool('DBDDreamWorld',false)
	ply:ConCommand("pp_sobel 0")
	ply:ConCommand("pp_colormod 0")
	end
end)