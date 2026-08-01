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

        -- If child doesn't have the sequence, skip
        if childSeq == -1 then return end

        -- Sync main sequence
        if child:GetSequence() != childSeq then
            child:ResetSequence(childSeq)
        end
        -- Sync cycle (frame progress)
        child:SetCycle(parent:GetCycle())
        child:SetPlaybackRate(parent:GetPlaybackRate())
    end

    local parent = self:GetParent()
    if not IsValid(parent) then return end

    -- Most entities support up to 15-16 animation layers
    for i = 0, 15 do
        -- Get the sequence playing in the parent's current layer
        local parentSeq = parent:GetLayerSequence(i)
        
        -- If a valid sequence is playing (-1 means no sequence)
        if parentSeq != -1 then
            -- Sync the sequence and its progress (cycle)
            self:SetLayerSequence(i, parentSeq)
            self:SetLayerCycle(i, parent:GetLayerCycle(i))
            self:SetLayerWeight(i, parent:GetLayerWeight(i))
            self:SetLayerPlaybackRate(i, parent:GetLayerPlaybackRate(i))
        else
            -- If the parent stopped a gesture, stop it on the child too
            self:SetLayerWeight(i, 0)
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