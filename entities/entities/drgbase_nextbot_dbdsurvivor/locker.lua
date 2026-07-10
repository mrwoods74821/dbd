-- Locker hiding system for survivors

local LOCKER_MODEL = "models/dbd/dbdnb_entities/dbd_locker.mdl"
local LOCKER_PROMPT_RANGE = 100

if SERVER then -- [[ SERVER SECTION ]] --

    local function isLocker(ent)
        return IsValid(ent)
            and ent:GetClass() == "prop_vehicle_prisoner_pod"
            and ent:GetModel() == LOCKER_MODEL
    end

    -- Play a named sequence on the locker model
    local function PlayLockerSequence(lock, name, playback)
        local seq = lock:LookupSequence(name)
        if not seq or seq < 0 then return 0 end
        local _, duration = lock:LookupSequence(name)
        lock:ResetSequenceInfo()
        lock:SetSequence(seq)
        lock:SetCycle(0)
        lock:SetPlaybackRate(playback or 1)
        return duration or 0
    end

    ------------------------------------------------------------
    -- Locker detection (trace forward from possessed survivor)
    ------------------------------------------------------------
    function ENT:DBD_FindLocker()
        if not self:IsPossessed() then return NULL end
        local ply = self:GetPossessor()
        if not IsValid(ply) then return NULL end

        local startpos = self:GetShootPos() + self:GetUp() * 10
        local endpos = startpos + ply:GetAimVector() * 80
        local tr = util.TraceLine({
            start = startpos,
            endpos = endpos,
            filter = self,
            mask = MASK_PLAYERSOLID,
        })

        if isLocker(tr.Entity) then return tr.Entity end
        return NULL
    end

    ------------------------------------------------------------
    -- Per-frame: update NW entity for client prompt
    ------------------------------------------------------------
    function ENT:DBD_UpdateLockerPrompt()
        if not self:IsPossessed() then return end
        if self.DBD_HidingState then
            self:SetNWEntity("DBDNB_DoorEntity", NULL)
            return
        end
        if self:IsInAction() then
            self:SetNWEntity("DBDNB_DoorEntity", NULL)
            return
        end

        local locker = self:DBD_FindLocker()
        if IsValid(locker) and self:GetPos():Distance(locker:GetPos()) < LOCKER_PROMPT_RANGE then
            self:SetNWEntity("DBDNB_DoorEntity", locker)
        else
            self:SetNWEntity("DBDNB_DoorEntity", NULL)
        end
    end

    ------------------------------------------------------------
    -- Per-frame: maintain hiding state
    ------------------------------------------------------------
    function ENT:DBD_UpdateHiding()
        if not self.DBD_HidingState then return end

        -- Validate locker still exists
        if self.HidingInLocker and not IsValid(self.HidingInLocker) then
            self:DBD_ForceUnhide()
            return
        end

        -- Keep speeds locked while entering/hiding/exiting
        self.WalkSpeed = 0
        self.RunSpeed = 0

        -- Counteract lateral drift from closethidefast root motion
        if self.DBD_HidingState == "hiding" and IsValid(self.HidingInLocker) then
            local lock = self.HidingInLocker
            local right = lock:GetRight()
            local lateral = right:Dot(self:GetPos() - lock:GetPos())
            self:SetPos(self:GetPos() - right * lateral + right * 20)
        end
    end

    ------------------------------------------------------------
    -- Try locker interaction (called from PossessionBinds IN_JUMP)
    ------------------------------------------------------------
    function ENT:DBD_TryLockerInteraction()
        if CurTime() < (self.HideCD or 0) then return false end

        -- Already hiding -> unhide
        if self.DBD_HidingState == "hiding" then
            self:DBD_UnhideFromLocker()
            return true
        end

        -- Not hiding but in a transition state -> ignore
        if self.DBD_HidingState then return false end

        -- Check for locker
        local locker = self:GetNWEntity("DBDNB_DoorEntity", NULL)
        if not isLocker(locker) then return false end
        if self:GetPos():Distance(locker:GetPos()) > LOCKER_PROMPT_RANGE then return false end
        if self:IsInAction() then return false end
        if self.HealthState == "dying" then return false end

        self:DBD_HideInLocker(locker)
        return true
    end

    ------------------------------------------------------------
    -- Hide in locker
    ------------------------------------------------------------
    function ENT:DBD_HideInLocker(locker)
        if not IsValid(locker) then return end
        if locker:GetNWBool("DBDLocker_Hidden", false) then return end

        self.HideCD = CurTime() + 1.5
        self.DBD_HidingState = "entering"
        self.HidingInLocker = locker
        self.CurrentAction = "hiding"
        self.ObjectiveEnt = NULL

        -- Determine fast vs normal hide (sprint key = fast)
        local ply = self:GetPossessor()
        local isFast = IsValid(ply) and ply:KeyDown(IN_SPEED)
        local hideAnim = isFast and "closethidefast" or "closethide"

        -- Position at locker's attachment 6 (stand point in front of locker, facing it)
        local attach = locker:GetAttachment(6)
        if attach then
            self:SetPos(attach.Pos)
            self:SetAngles(attach.Ang)
        else
            self:FaceInstant(locker:GetPos())
        end
        -- Move backward while the door opens
        self:SetPos(self:GetPos() + self:GetForward() * 5)
        self:SetVelocity(vector_origin)

        -- Lock speeds
        self.WalkSpeed = 0
        self.RunSpeed = 0

        -- Disable collision so the survivor fits inside
        self:SetCollisionGroup(COLLISION_GROUP_DEBRIS)

        -- Open locker door
        local lockerEnterSeq = "closet01_dooropenempty"
        PlayLockerSequence(locker, lockerEnterSeq, 1)
        locker:EmitSound("dbd/lockerent/open" .. math.random(1, 2) .. ".mp3", 90, 100)

        -- Play hide animation then transition to hiding state (inside coroutine)
        -- PlaySequenceAndMoveAbsolute applies the animation's root motion
        -- (position + 180° rotation) without gravity/collision interference
        self:ReactInCoroutine(function(self)
            self:PlaySequenceAndMoveAbsolute(hideAnim, 1)

            local lock = self.HidingInLocker
            if not IsValid(lock) then self:DBD_ForceUnhide() return end

            -- Close locker door
            lock:EmitSound("dbd/lockerent/squeak" .. math.random(1, 2) .. ".mp3", 90, 100)
            lock:EmitSound("dbd/lockerent/closefast.mp3", 90, 100)

            -- Transition to hiding
            self.DBD_HidingState = "hiding"

            -- Store position/angles so the exit animation starts from the
            -- correct spot (DBD_UpdateHiding shifts the NPC while hidden)
            self.DBD_LockerHidePos = self:GetPos()
            self.DBD_LockerHideAng = self:GetAngles()

            -- Make invisible so the model doesn't clip through the locker
            self:SetNoDraw(true)

            -- Hide from killer AI detection
            self:AddFlags(FL_NOTARGET)
            self:SetNoTarget(true)

            -- Track hidden survivor on locker
            lock:SetNWEntity("DBDLocker_HiddenSurvivor", self)
            lock:SetNWBool("DBDLocker_Hidden", true)
            lock:SetNWBool("DBDLocker_RecentlySearched", false)
            timer.Remove("DBD_LockerJM_" .. lock:EntIndex())
            timer.Remove("DBD_LockerJMFOUND_" .. lock:EntIndex())
        end)
    end

    ------------------------------------------------------------
    -- Leave locker (player-initiated)
    ------------------------------------------------------------
    function ENT:DBD_UnhideFromLocker()
        local locker = self.HidingInLocker
        if not IsValid(locker) then
            self:DBD_ForceUnhide()
            return
        end

        self.HideCD = CurTime() + 1.5
        self.DBD_HidingState = "exiting"

        -- Restore position from before the per-frame hiding correction so the
        -- exit animation's root motion starts from the correct position
        if self.DBD_LockerHidePos then
            self:SetPos(self.DBD_LockerHidePos)
            self:SetAngles(self.DBD_LockerHideAng)
            self.DBD_LockerHidePos = nil
            self.DBD_LockerHideAng = nil
        end

        -- Make visible again immediately when leaving
        self:SetNoDraw(false)

        -- Clear hidden state on locker
        locker:SetNWEntity("DBDLocker_HiddenSurvivor", NULL)
        locker:SetNWBool("DBDLocker_Hidden", false)

        -- Reveal to killer
        self:RemoveFlags(FL_NOTARGET)
        self:SetNoTarget(false)

        -- Determine fast vs normal exit
        local ply = self:GetPossessor()
        local isFast = IsValid(ply) and ply:KeyDown(IN_SPEED)
        local unhideAnim = isFast and "closetunhidefast" or "closetunhide"

        -- Open locker door
        local lockerExitSeq = isFast and "closet_k28_locker_out" or "exit1"
        PlayLockerSequence(locker, lockerExitSeq, 1)
        locker:EmitSound("dbd/lockerent/openfast.mp3", 90, 100)
        locker:EmitSound("dbd/lockerent/open" .. math.random(1, 2) .. ".mp3", 90, 100)

        -- Play unhide animation then cleanup (inside coroutine)
        -- PlaySequenceAndMoveAbsolute applies root motion to step out of locker
        self:ReactInCoroutine(function(self)
            self:PlaySequenceAndMoveAbsolute(unhideAnim, 1)

            -- Move very slightly backward away from the locker after stepping out
            self:SetPos(self:GetPos() + self:GetForward() * 5)

            local lock = self.HidingInLocker

            -- Close locker door
            if IsValid(lock) then
                lock:EmitSound("dbd/lockerent/squeak" .. math.random(1, 2) .. ".mp3", 90, 100)
                lock:EmitSound("dbd/lockerent/closefast.mp3", 90, 100)
            end

            -- Restore collision
            self:SetCollisionGroup(COLLISION_GROUP_NPC)

            -- Clear hiding state
            self.DBD_HidingState = nil
            self.HidingInLocker = nil
            self.CurrentAction = "idle"

            -- Restore movement speed
            self:ResetMovementSpeed()
        end)
    end

    ------------------------------------------------------------
    -- Force unhide (damage, locker destroyed, killer grab)
    ------------------------------------------------------------
    function ENT:DBD_ForceUnhide()
        local locker = self.HidingInLocker

        -- Clear locker state
        if IsValid(locker) then
            locker:SetNWEntity("DBDLocker_HiddenSurvivor", NULL)
            locker:SetNWBool("DBDLocker_Hidden", false)
        end

        -- Reveal to killer
        self:RemoveFlags(FL_NOTARGET)
        self:SetNoTarget(false)

        -- Make visible again
        self:SetNoDraw(false)

        -- Restore collision
        self:SetCollisionGroup(COLLISION_GROUP_NPC)

        -- Clear hiding state
        self.DBD_HidingState = nil
        self.HidingInLocker = nil
        self.DBD_LockerHidePos = nil
        self.DBD_LockerHideAng = nil
        self.CurrentAction = "idle"
        self.HideCD = CurTime() + 1

        -- Restore movement speed
        self:ResetMovementSpeed()

        -- Position in front of locker if valid
        if IsValid(locker) then
            local attach = locker:GetAttachment(6)
            if attach then
                self:SetPos(attach.Pos)
                self:SetAngles(attach.Ang)
            end
        end
    end

    ------------------------------------------------------------
    -- Called when killer searches locker and finds this survivor
    ------------------------------------------------------------
    function ENT:DBD_OnKillerLockerSearch(killer)
        if not self.DBD_HidingState then return end

        -- Force the survivor out of the locker
        self:DBD_ForceUnhide()

        -- Apply damage (grab hit in DBD)
        if IsValid(killer) then
            self:TakeDamage(50, killer, killer)
        end

        -- Play reaction
        self:ScreamDownSound()
    end

end
