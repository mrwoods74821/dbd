local meta = FindMetaTable( "Entity" )
function meta:DBDTempDisableFrenzyReveal() ----------- temporarily disable feral frenzy reveal for this player
	if self:GetNWBool('DBDLegion_FrenzyDetectDisabled',false) == false then
	self:SetNWBool('DBDLegion_FrenzyDetectDisabled',true)
	timer.Simple(5,function() if IsValid(self) then self:SetNWBool('DBDLegion_FrenzyDetectDisabled',false) end end)
	end
end
