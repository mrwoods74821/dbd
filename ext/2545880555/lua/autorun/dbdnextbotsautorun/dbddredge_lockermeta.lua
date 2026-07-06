------------ Particles --------------

game.AddParticles( "particles/dbddredge_fx.pcf" )
PrecacheParticleSystem( "remnant_puff" )
PrecacheParticleSystem( "remnant_puffb" )
PrecacheParticleSystem( "dredge_smoke" )
PrecacheParticleSystem( "dredge_smoke2" )


---------------- Killer Interaction ---------------

local vmeta = FindMetaTable( "Vehicle" )

function vmeta:DoDredgeEnter(bot)
	self:SetNWBool('DBDLock_HasDredge',true)
	self:ResetSequence(8) 
end

function vmeta:DoDredgeExit(bot)
self:ResetSequence("Closet_K28_Locker_Out")
	self:SetNWBool('DBDLock_HasDredge',false)
end

function vmeta:DoDredgeVictim(bot)
	self:SetThirdPersonMode(true)
	local driver = self:GetDriver()
	self:SetNWBool('DBDLock_HasDredge',false)
	self:ResetSequence(7) 
	self:SetSequence(7)
	driver:Freeze(true)
	
	timer.Simple(2,function() 
	
	if IsValid(self) then
	self:SetThirdPersonMode(false)
	end
	
	if IsValid(driver) then
	driver:Freeze(false)
		
		if driver:Alive() then
		driver:TakeDamage(driver:Health()*10,bot)
		end
	
	end end)

end
