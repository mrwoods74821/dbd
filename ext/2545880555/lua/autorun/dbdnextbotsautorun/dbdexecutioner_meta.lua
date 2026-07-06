local meta = FindMetaTable( "Entity" )

	-------------- Trail Damage (Triggers regardless of torment) --------------
	function meta:DoTrailDamage(timervalue)
		self:SetNWBool('DBDTrail_Damaged',true)
		timer.Simple(timervalue,function() if IsValid(self) and self:GetNWBool('DBDTrail_Damaged',false) == true then
		self:SetNWBool('DBDTrail_Damaged',false)
		end end)
end

	------------------ Torment Effects (Only triggered if victim isnt tormented yet) ----------------------
	function meta:TrailTorment(timervalue,ownertormenttime)
		if self:GetNWBool('DBDTrail_Tormented',false) == false then
		self:EmitSound("dbd/executioner/tormented.wav",100,100)
		self:SetNWBool('DBDTrail_Tormented',true)
		self:SetNWInt('DBDTorment_Duration',timervalue)
		local enttimertorment = "Entity_DBDTrailTormentReset"..self:EntIndex().."Timer"
				timer.Create(enttimertorment, timervalue, 1, function()
					if IsValid(self) then
						self:SetNWBool('DBDTrail_Tormented',false)
					else 
						self:SetNWBool('DBDTrail_Tormented',false)
						timer.Remove(enttimertorment)
					end					
				 end)
				 
		---------------- Particles + checks ---------------		
		local enttimer2 = "Entity_DBDTrailTormentResetCheck"..self:EntIndex().."Timer"
				timer.Create(enttimer2, 0.5, timervalue*2, function()
					if IsValid(self) and self:GetNWBool('DBDTrail_Tormented',false) == true then
					ParticleEffectAttach("executioner_barbedwire",PATTACH_ABSORIGIN_FOLLOW,self,0)
					else 
						timer.Remove(enttimertorment)
						timer.Remove(enttimer2)
					end		


				if self:IsPlayer() and !self:Alive() then
						self:SetNWBool('DBDTrail_Tormented',false)
						timer.Remove(enttimertorment)
						timer.Remove(enttimer2)
				end
				 end)
		---------------- count down ---------------
		local enttimer3 = "Entity_DBDTrailTormentTimerCount"..self:EntIndex().."Timer"
				timer.Create(enttimer3, 1, timervalue*2, function()
				if IsValid(self) and self:GetNWBool('DBDTrail_Tormented',false) == true then
				self:SetNWInt('DBDTorment_Duration',self:GetNWInt('DBDTorment_Duration',0) - 1)

				else
				timer.Remove(enttimertorment)
				timer.Remove(enttimer2)
				timer.Remove(enttimer3)
				end
		end)				 
				 
		end

end