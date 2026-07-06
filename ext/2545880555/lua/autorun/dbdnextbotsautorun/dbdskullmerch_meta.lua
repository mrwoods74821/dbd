-------- Adding sound here too ------

sound.Add( {
	name = "dbd_tracker",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 80,
	pitch = 100,
	sound = "dbd/skullmerchant/power/trap_add.mp3"
} )

sound.Add( {
	name = "dbd_drone_loop",
	channel = CHAN_STATIC,
	volume = 0.33,
	level = 80,
	pitch = 100,
	sound = "dbd/skullmerchant/loop/active_loop.wav"
} )

local meta = FindMetaTable( "Entity" )

	function meta:DBDStartTrackerTimer(timervalue) 
		self:SetNWBool('DBD_BeingTracked',true)
		self:SetNWInt('DBD_BeingTrackedDur',timervalue)
				
		local enttimercountdown = "DBDEntity_Tracker"..self:EntIndex().."TimerCountdown"
				timer.Create(enttimercountdown, 1, timervalue*2, function()
					if IsValid(self) then
					self:SetNWInt('DBD_BeingTrackedDur',self:GetNWInt('DBD_BeingTrackedDur',0) - 1)
					else
						timer.Remove(enttimercountdown)
						self:SetNWBool('DBD_BeingTracked',false)
					end
				end)
end

function meta:SetDetectedStateSM() 
	self:SetNWBool('DBDSM_Detected',true)

	timer.Simple(0.1,function() if IsValid(self) then 	self:SetNWBool('DBDSM_Detected',false) end end)
end

hook.Add("PlayerDeathThink", "DBDSkullmerch_RemoveExposedStatusIfDead" ,function(ply) ----------------- Extra checks
	if ply:GetNWBool('DBD_BeingTracked',false) == true then
		ply.Exposed = false 
		ply:SetNWBool('DBD_BeingTracked',false)
		ply:SetNWInt('DBD_BeingTrackedDur',timervalue)
	end
end)

local nextRun = 0
local cooldown = 0.65

hook.Add("Think", "DBDSkullmerch_RemoveExposedStatusIfTimerIsDone" ,function() ----------------- Remove Exposed status if meter is 0
	
	if ( CurTime() < nextRun ) then return end
	
	for k,v in pairs(ents.GetAll()) do
		local kicd = 0

		if CurTime() > kicd then
		kicd = CurTime() + 0.1
		v:SetNWBool('DBD_KillerInstinctDrone',false)
		end



	if v:GetNWInt('DBDNB_ExposeMeter',0) != 0 then
		v:SetNWInt('DBDNB_ExposeMeter',math.max(0,v:GetNWInt('DBDNB_ExposeMeter') - 0.1))
	end

	if v:GetNWBool('DBD_BeingTracked',false) == true and v:GetNWInt('DBD_BeingTrackedDur',0) == 0 then
	v:SetNWBool('DBD_BeingTracked',false)
	end
	end 
	
	nextRun = CurTime() + cooldown
end)