AddCSLuaFile()
DEFINE_BASECLASS( "base_anim" )

ENT.Spawnable = false

function ENT:Initialize()

	if ( SERVER ) then 

		-- Basic set up - a model with animations and physics mode so it doesn't fall over for demonstration
		self:SetModel( "models/alyx.mdl" )
		self:PhysicsInit( SOLID_OBB )

		self:ResetSequence( "walk_all" ) -- Base sequence, walking
		self:SetPoseParameter( "move_yaw", 90 ) -- Affects how the base sequence looks

		-- Overlayed sequence on top of base animation, move the head
		-- false at the end to not kill the animation after it plays once.
		self.LayerID = self:AddGestureSequence( self:LookupSequence( "a_bg_lookupright" ), false )
		self:SetLayerLooping( self.LayerID, true ) -- Loop the layer



	end

end

function ENT:Think()
	if (CLIENT) then
    local parent = self:GetParent() -- Replace with your parent entity
    local child = self  -- Replace with your child entity

    if IsValid(parent) and IsValid(child) then
        -- Get the current sequence name of the parent
        local seq = parent:GetSequenceName(parent:GetSequence())
        local childSeq = child:LookupSequence(seq)

        -- Sync main sequence only if the FPV model has it.
        -- Do NOT return early — gesture and pose sync below must still run
        -- even when the main sequence is missing from the FPV model.
        if childSeq != -1 then
            if child:GetSequence() != childSeq then
                child:ResetSequence(childSeq)
            end
            child:SetCycle(parent:GetCycle())
            child:SetPlaybackRate(parent:GetPlaybackRate())
        end
    end

    local parent = self:GetParent()
    if not IsValid(parent) then return end

    -- Sync gesture/overlay layers from parent to child.
    -- Use NAME-based lookup (not raw sequence IDs) because the bot and FPV
    -- model have different sequence tables. If the FPV model lacks the
    -- sequence, skip that layer instead of clobbering it — PlayFPVGesture
    -- may have added a valid activity-based gesture there.
    --
    -- Only zero out layers that were PREVIOUSLY synced from the parent.
    -- Layers set by PlayFPVGesture directly must be left alone so they
    -- can play to completion without being killed by the sync loop.
    if not self._SyncedLayers then self._SyncedLayers = {} end
    for i = 0, 15 do
        local parentSeq = parent:GetLayerSequence(i)
        
        if parentSeq != -1 then
            local seqName = parent:GetSequenceName(parentSeq)
            local childSeq = self:LookupSequence(seqName)
            if childSeq != -1 then
                self:SetLayerSequence(i, childSeq)
                self:SetLayerCycle(i, parent:GetLayerCycle(i))
                self:SetLayerWeight(i, parent:GetLayerWeight(i))
                self:SetLayerPlaybackRate(i, parent:GetLayerPlaybackRate(i))
                self._SyncedLayers[i] = true
            end
        elseif self._SyncedLayers[i] then
            self:SetLayerWeight(i, 0)
            self._SyncedLayers[i] = nil
        end
    end

	if IsValid(self:GetParent()) then
	local parent = self:GetParent()
	if (SERVER) then
		
		
		for i = 0, parent:GetNumPoseParameters() - 1 do
			local sPose = parent:GetPoseParameterName(i)
			self:SetPoseParameter(sPose, parent:GetPoseParameter(sPose))
		end
	else
		for i = 0, parent:GetNumPoseParameters() - 1 do
			local flMin, flMax = parent:GetPoseParameterRange(i)
			local sPose = parent:GetPoseParameterName(i)
			self:SetPoseParameter(sPose, math.Remap(parent:GetPoseParameter(sPose), 0, 1, flMin, flMax))
		end
	end

end

	self:NextThink(CurTime())
	return true
end
end

function ENT:ForceAnimation(ACT)
	self:AddGesture(ACT)
end

function ENT:ForceAnimationLoop(ACT)
	self:AddGesture(ACT,false)
end