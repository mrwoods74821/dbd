-- List of manually updated actions. They are being managed in specific code sections
ENT.ManualActions = {
    ["mori"] = true,
}

-- Sequences representing some actions
ENT.VaultingSeqs = {
    ["VaultFast"] = true,
    ["VaultMid"] = true,
    ["VaultSlow"] = true,
    ["VaultPalletLT"] = true,
    ["VaultPalletRT"] = true,
    ["VaultPalletFastLT"] = true,
    ["VaultPalletFastRT"] = true,
}

ENT.GestureSeqs = {
    ["PointTo"] = true,
    ["ComeHere"] = true,
    ["CrouchPointTo"] = true,
    ["CrouchComeHere"] = true,
    ["InjuredPointTo"] = true,
    ["InjuredComeHere"] = true,
    ["InjuredCrouchPointTo"] = true,
    ["InjuredCrouchComeHere"] = true,
}

ENT.KillerSeqs = {
    ["K26FightCrowLoopGesture"] = true,
    ["K40AxeGrab"] = true,
}

-- Survivors' possible actions
if SERVER then -- [[ SERVER SECTION ]] --
    function ENT:UpdateCurrentAction(oldAction)
        -- Don't continue, if manual
        if self.ManualActions[oldAction] or self.ManualActions[self.CurrentAction] then return end
        if self.VaultingSeqs[self:GetSequenceName(self:GetSequence())] then
            self.CurrentAction = "vaulting"
        elseif self:IsClimbing() then
            self.CurrentAction = "climbing"
        elseif self.GestureSeqs[self:GetSequenceName(self:GetSequence())] then
            self.CurrentAction = "gesturing"
        elseif self.KillerSeqs[self:GetSequenceName(self:GetSequence())] then
            self.CurrentAction = "killer"
        elseif self.IdleAnimation == "K01BearTrapIdle" then
            self.CurrentAction = "trapped"
        elseif self.IdleAnimation == "K19HarpoonIdle" then
            self.CurrentAction = "harpooned"
        elseif self.Healing then
            self.CurrentAction = "healing"
        elseif self.BeingHealed then
            self.CurrentAction = "beinghealed"
        elseif self.IdleAnimation == "MendingSelf" then
            self.CurrentAction = "mending"
        elseif self.HealthState == "dying" then
            self.CurrentAction = "crawling"
        elseif self.HealthState == "dead" then
            self.CurrentAction = "dead"
        elseif self:IsInAction() then
            self.CurrentAction = "idle"
        end
    end

    function ENT:IsInAction()
        return self.CurrentAction ~= "idle"
    end

    function ENT:InterruptActions()
        -- Reset current actions
        if self.Healing then self:InterruptHealing() end
    end

    -- Gestures
    function ENT:DoGesture(gesture)
        if not isstring(gesture) or not isstring(self.GesturePrefix) then return end
        if self:IsOnGround() and not self:IsInAction() then
            self:SetVelocity(vector_origin)
            self:RemoveAllGestures()
            self:Custom_PlaySequence(self.GesturePrefix .. gesture, 1, 0)
            if gesture == "ComeHere" then
                -- Tell teammates to follow you
                if self:IsInAction() then return end
                for key, ally in ipairs(self:AlliesInCone(90, DBD_RANGE_METER * 16)) do
                    if ally:GetNWBool("DBD_IsSurvivor") and not ally:IsPossessed() and self:Visible(ally) then
                        local timername = "DBD_Survivor_FollowTeammate(" .. ally:EntIndex() .. "->" .. self:EntIndex() .. ")"
                        timer.Create(timername, 1, math.random(10, 40), function()
                            if not (ally:IsValid() and self:IsValid()) then return end
                            ally:AI_GoToTeammate(self)
                        end)
                    end
                end
            end
        end
    end

    -- Door code
    function ENT:DoorIsOpen(door)
        local doorClass = door:GetClass()
        if doorClass == "func_door" or doorClass == "func_door_rotating" then
            return door:GetInternalVariable("m_toggle_state") == 0
        elseif doorClass == "prop_door_rotating" then
            return door:GetInternalVariable("m_eDoorState") ~= 0
        else
            return false
        end
    end

    function ENT:DoorIsLocked(door)
        return door:GetInternalVariable("m_bLocked")
    end

    function ENT:UseDoors()
        local handpos = self:GetPos() + self:GetUp() * (self:BoundingRadius() / 2)
        for key, door in pairs(ents.FindInSphere(handpos, 80)) do
            if not IsValid(door) then return end
            -- Check if we can reach the door
            local doorPos = door:GetPos()
            local trace = util.TraceHull({
                start = handpos,
                endpos = doorPos,
                mask = MASK_SOLID_BRUSHONLY,
                filter = {self, door},
            })

            -- Open if we can reach the door
            local doorMargin = 7
            if trace.HitPos:DistToSqr(doorPos) < doorMargin * doorMargin then
                local class = door:GetClass()
                local id = door:GetCreationID()
                if class == "prop_door_rotating" or class == "func_door_rotating" or class == "func_door" then
                    if self.CanUnlockDoors then door:Fire("unlock") end
                    if class == "prop_door_rotating" then
                        door:Fire("OpenAwayFrom", "!activator", 0, self, door)
                    else
                        door:Fire("open")
                    end

                    debugoverlay.Sphere(doorPos, doorMargin, 0.05, {
                        ["r"] = 0,
                        ["g"] = 255,
                        ["b"] = 0
                    }, false)

                    timer.Create("DBD_Survivor_LastManAliveLockTheDoor(" .. class .. "[" .. id .. "])", 0.5, 0, function()
                        if self:IsValid() and door:IsValid() then
                            if self:GetPos():DistToSqr(doorPos) > DBD_RANGE_METER * DBD_RANGE_METER * 3 * 3 then
                                door:Fire("close")
                                if self.CanLockDoors then door:Fire("lock") end
                                timer.Remove("DBD_Survivor_LastManAliveLockTheDoor(" .. class .. "[" .. id .. "])")
                            end
                        else
                            timer.Remove("DBD_Survivor_LastManAliveLockTheDoor(" .. class .. "[" .. id .. "])")
                        end
                    end)
                end
            end
        end
    end

    -- Vaulting
    function ENT:Vault()
        if self:IsInFallStagger() or not self:IsOnGround() or self.VaultCD > CurTime() or self:IsInAction() then return end
        if not (self:IsPlayingSequence("VaultFast") or self:IsPlayingSequence("VaultMid") or self:IsPlayingSequence("VaultSlow")) then
            if self:IsRunning() and not self:IsCrouching() then
                local fastSpeed = self.DefaultRunSpeed * self.DefaultRunSpeed * 0.75
                if self:GetVelocity():DistToSqr(vector_origin) >= fastSpeed then
                    if self:CheckVault("VaultFast") then
                        self.VaultMomentum = true
                        self:EffortLightSound()
                        self:GiveNotificationToEnemies(DBD_RANGE_METER * 32)
                        self:RemoveAllGestures()
                        self:Custom_PlaySequence("VaultFast", 1, 2)
                    end
                else
                    if self:CheckVault("VaultMid") then
                        self:EffortLightSound()
                        self:GiveNotificationToEnemies(DBD_RANGE_METER * 32)
                        self:RemoveAllGestures()
                        self:Custom_PlaySequence("VaultMid", 1, 2)
                    end
                end
            else
                -- A stationary survivor can be held slightly farther from the
                -- window by its collision hull than VaultSlow's root-motion
                -- distance. Prefer the slow vault, then use the mid-vault reach
                -- as a fallback so stopping at a valid window does not prevent
                -- the vault from starting.
                local vaultSequence = "VaultSlow"
                local canVault = self:CheckVault(vaultSequence)

                if not canVault then
                    vaultSequence = "VaultMid"
                    canVault = self:CheckVault(vaultSequence)
                end

                if canVault then
                    self:EffortLightSound()
                    self:RemoveAllGestures()
                    self:Custom_PlaySequence(vaultSequence, 1, 2)
                end
            end
        end
    end

    function ENT:UpdateAfterVaultFall()
        if not self:IsOnGround() and (self.CurrentAction == "vaulting" or self:IsClimbing()) then self.FallTimeStart = CurTime() end
        if self.VaultMomentum and self.CurrentAction ~= "vaulting" then
            local velocity = self:GetForward() * self:GetSequenceGroundSpeed(self:LookupSequence("VaultFast"))
            self.VaultMomentum = false
            self:SetVelocity(velocity)
            self:SetAbsVelocity(velocity)
        end
    end

    function ENT:GiveNotificationToEnemies(range)
        for i, ent in ipairs(ents.FindInSphere(self:GetPos(), range)) do
            if ent:IsNPC() and ent:Disposition(self) == D_HT then ent:SetEnemy(self) end
            if ent.IsDrGNextbot and (ent:GetRelationship(self) == D_HT or ent:GetRelationship(self) == D_FR) then ent:SpotEntity(self) end
        end
    end

    function ENT:CheckVault(vaultType)
        local dist = self:GetSequenceMoveDist(self:LookupSequence(vaultType))
        if not dist or dist <= 0 then return false end

        local filter = {self}
        for k, ent in ipairs(ents.FindInSphere(self:GetPos(), dist * 2)) do
            if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() or not ent:GetVelocity():IsZero() then table.insert(filter, #filter, ent) end
        end

        local obbMins = self:OBBMins()
        local obbMaxs = self:OBBMaxs()

        -- Try multiple directions: straight forward, and swept +/- 35 degrees
        -- This fixes vaulting when looking at windows at an angle
        local forward = self:GetForward()
        forward.z = 0
        forward:Normalize()

        local testDirs = {
            {dir = forward, offset = vector_origin},
            {dir = forward:Angle():Right() and Vector(forward.x, forward.y, 0):Angle():RotateAroundAxis(Vector(0,0,1), 20) or forward, offset = vector_origin},
        }

        -- Build angle-based test directions
        local dirAngles = {0, 15, -15, 25, -25, 35, -35}
        local foundVault = false

        for _, deg in ipairs(dirAngles) do
            local testDir = Vector(forward.x, forward.y, 0)
            testDir:Rotate(Angle(0, deg, 0))
            testDir:Normalize()

            -- Non-VaultFast animations have a slight left offset
            local offset = vector_origin
            if vaultType ~= "VaultFast" then
                local right = testDir:Angle():Right()
                right.z = 0
                right:Normalize()
                offset = right * 5
            end

            -- 1. Is there an obstacle in front? (thin hull at waist height)
            local min1 = obbMins * Vector(0.01, 0.01, 1)
            local max1 = obbMaxs * Vector(0.01, 0.01, 0.5)
            local obstacle = util.TraceHull({
                mins = min1,
                maxs = max1,
                start = self:GetPos() + self:GetUp() * (self.StepHeight + 5),
                endpos = self:GetPos() + self:GetUp() * (self.StepHeight + 5) + testDir * dist - offset,
                filter = filter,
                mask = MASK_NPCSOLID
            })

            if not obstacle.Hit then continue end

            -- 2. Is there space behind the obstacle to land? (generous margin)
            local margin = 1.15
            local min2 = obbMins * Vector(margin, margin, 1)
            local max2 = obbMaxs * Vector(margin, margin, margin - 0.1)
            local space = util.TraceHull({
                mins = min2,
                maxs = max2,
                start = self:GetPos() + self:GetUp() * self.StepHeight + testDir * dist - offset,
                endpos = self:GetPos() + self:GetUp() * self.StepHeight + testDir * dist - offset,
                filter = self,
                mask = MASK_NPCSOLID
            })

            if space.Hit then continue end

            -- 3. Is there clearance above the obstacle? (check at multiple heights for angled windows)
            local vaultClear = false
            for _, checkHeight in ipairs({45, 55, 60, 65, 70}) do
                local checkMargin = 5
                local min3 = Vector(-checkMargin, -checkMargin, -checkMargin)
                local max3 = Vector(checkMargin, checkMargin, checkMargin)
                local vaultSpace = util.TraceHull({
                    mins = min3,
                    maxs = max3,
                    start = self:GetPos() + self:GetUp() * checkHeight,
                    endpos = self:GetPos() + self:GetUp() * checkHeight + testDir * dist - offset,
                    filter = self,
                    mask = MASK_NPCSOLID
                })
                if not vaultSpace.Hit then
                    vaultClear = true
                    break
                end
            end

            if vaultClear then
                -- Snap facing to the detected vault direction
                if deg ~= 0 then
                    self.loco:FaceTowards(self:GetPos() + testDir * 100)
                end
                foundVault = true
                break
            end
        end

        return foundVault
    end

    -- Jumping
    function ENT:JumpCustom()
        if self.CanJump and not self:IsInFallStagger() and not self:IsInAction() and self:IsOnGround() then
            timer.Simple(0.01, function() if IsValid(self) then self:EffortLightSound() end end)
            self:DBD_EmitFootstep(1, "run")
            self:Jump(self.JumpHeight)
        end
    end

    -- Healing
    function ENT:HealSurvivor(survivor)
        if not self.HealAbility or self:IsInAction() and self.CurrentAction ~= "healing" then return end
        -- If we able to heal anybody and if the teammate can be healed at all
        local canDoHeal, canGetHeal = self:IsAbleToHeal(survivor)
        if not canDoHeal or not canGetHeal then
            self.Healing = false
            self.OnObjective = false
            return
        end

        -- Do the heal or cancel it
        if not self:IsPossessed() or self.Attacking then
            if not table.HasValue(survivor.Healers, self) then table.insert(survivor.Healers, self) end
            if CurTime() > self.HealCD then
                -- Align the healer's position to the heal target and begin the treatment
                if not self.Healing then
                    self.Healing = true
                    self:AlignHealingPosition(survivor)
                end

                if self:IsPossessed() then self.OnObjective = true end
                survivor.HealProgress = survivor.HealProgress + 1
                self.HealCD = CurTime() + self.HealRate
                self:FaceInstant(survivor)
                self:SetVelocity(vector_origin)
                debugoverlay.Text(survivor:GetPos(), survivor.HealProgress, self.HealRate, true)
            end
        else
            self:InterruptHealing(false)
        end
    end

    function ENT:AlignHealingPosition(survivor)
        local mins, maxs = self:GetCollisionBounds()
        local startPos = survivor:GetPos()
        local direction = (startPos - self:GetPos()):GetNormalized()
        local distance = self.ObjectiveMaxDist * 0.95
        local filter = table.Copy(survivor.Healers)
        -- Check for extra space for the healer
        mins:Mul(1.05)
        maxs:Mul(1.05)
        mins.z = mins.z + self.StepHeight - 2
        local traceData = {
            start = startPos,
            endpos = startPos - (direction * distance),
            mins = mins,
            maxs = maxs,
            filter = table.Merge(filter, {self, survivor}),
            mask = MASK_NPCSOLID,
        }

        local tr = util.TraceHull(traceData)
        self:SetPos(tr.HitPos)
        if self:GetPhysicsObject():IsPenetrating() then self:DoTemporaryNoCollision(0.5) end
    end

    function ENT:UpdateHealProgress()

        -- Check if our heal progress is full
        if self.HealProgress >= self.HealProgressCap then
            local healerCount = #self.Healers
            self.HealProgress = 0
            -- Go from dying to injured healhstate
            if self.HealthState == "dying" then
                self:DoInjuredState()
                self:DoTemporaryNoCollision(0.5)
                if healerCount > 0 and CurTime() > self.DialogueHelpCD then
                    self.DialogueHelpCD = CurTime() + math.random(30, 60)
                    timer.Simple(1, function() if self:IsValid() and self.HealthState == "injured" then self:PlayDialogue(self.DialoguesHelped) end end)
                end
                -- Go from injured to healthy healthstate
            elseif self.HealthState == "injured" then
                self:InterruptHealing(false, true)
                self:DoHealthyState()
                self:DoTemporaryNoCollision(0.5)
                if healerCount > 0 and CurTime() > self.DialogueHelpCD then
                    self.DialogueHelpCD = CurTime() + math.random(30, 60)
                    timer.Simple(1, function() if self:IsValid() and self.HealthState == "healthy" then self:PlayDialogue(self.DialoguesHelped) end end)
                end
            end
        end

        -- Don't update other stuff if not in healing action
        if #self.Healers == 0 and not self.Healing then return end

        -- Interrupt and delay the healers if the healing conditions are not met
        if not self:IsOnGround() or self:IsMoving() or self:IsRunning() then
            self.HealPenalty = CurTime() + 0.5
            self:InterruptHealing(true, true)
        end

        -- If our healing target is invalid, cancel the healing
        if self.Healing and not IsValid(self.ObjectiveEnt) then self:InterruptHealing(false) end
        -- Remove the non-valid current healers
        for i, survivor in ipairs(self.Healers) do
            if not IsValid(survivor) or not survivor.Healing or survivor.ObjectiveEnt ~= self or not survivor:IsInRange(self:GetPos(), self.ObjectiveMaxDist) then -- If it's not a valid healer -- If the healer doesn't heal us -- If the healer isn't in the required distance
                table.remove(self.Healers, i)
                continue
            end
        end

        -- If we have any healers, we are being healed, else we aren't
        if #self.Healers > 0 then
            self.ActionPenalty = CurTime() + 0.5
            self.BeingHealed = true
        else
            self.BeingHealed = false
        end

        -- The bot shouldn't move anywhere when it's being healed
        if not self:IsPossessed() and (not self:HaveEnemy() or self.HealthState == "dying") and self.BeingHealed and self:HasPatrol() then self:RemovePatrol(self:GetPatrol()) end

    end

    function ENT:InterruptHealing(isFail, interruptHealers)
        -- Interrupt our healing of the target
        if self.Healing then
            -- If we actually failed the healing
            if isFail then
                local filter = RecipientFilter()
                filter:AddAllPlayers()
                self.ActionPenalty = CurTime() + 1.5
                self:HurtLightSound()
                if self.IdleAnimation == "HealingCamper" then
                    self:PlayGesture("HealingCamperFailGesture", true)
                    self:EmitSound(self.SoundsHealingFail[math.random(#self.SoundsHealingFail)], 75, 100, 1, CHAN_BODY, SND_SHOULDPAUSE, 0, filter)
                elseif self.IdleAnimation == "HealingCrawlingCamper" then
                    self:PlayGesture("HealingCrawlingCamperFailGesture", true)
                    self:EmitSound(self.SoundsHealingFail[math.random(#self.SoundsHealingFail)], 75, 100, 1, CHAN_BODY, SND_SHOULDPAUSE, 0, filter)
                end

                -- Play the corresponding animation on the target that is being healed
                if IsValid(self.ObjectiveEnt) and self.ObjectiveEnt.BeingHealed and #self.ObjectiveEnt.Healers > 0 then
                    self.ObjectiveEnt.HealPenalty = CurTime() + 1.5
                    self.ObjectiveEnt.HealProgress = math.max(0, self.ObjectiveEnt.HealProgress - 10 / math.max(1, #self.ObjectiveEnt.Healers))
                    if self.ObjectiveEnt.HealthState == "injured" then
                        self.ObjectiveEnt:HurtHardSound()
                        self.ObjectiveEnt:PlayGesture("BeingHealedFailGesture", true)
                    end
                end
            elseif not self:IsPossessed() then
                self.FindObjectiveCD = CurTime()
            end

            -- We're no more healing
            self.Healing = false
            self.ObjectiveEnt = NULL
            self.OnObjective = false
        end

        -- Interrupt the treatment of us
        if self.BeingHealed then
            -- Affect all the healers too
            if interruptHealers then
                for i, healer in ipairs(self.Healers) do
                    healer:InterruptHealing(isFail)
                end
            end

            -- If we actually failed the healing
            if isFail and #self.Healers > 0 then
                self.HealPenalty = CurTime() + 1.5
                if self.HealthState == "injured" then
                    self:HurtHardSound()
                    self:PlayGesture("BeingHealedFailGesture", true)
                end
            elseif not self:IsPossessed() then
                self.FindObjectiveCD = CurTime()
            end

            -- We're no more being healed
            self.Healers = {}
            self.BeingHealed = false
        end
    end

    function ENT:IsAbleToHeal(survivor)
        if not IsValid(survivor) then return false, false end
        local healthstates = {
            ["injured"] = true,
            ["dying"] = true,
        }

        local actions = {
            ["idle"] = true,
            ["crawling"] = true,
            ["beinghealed"] = true,
        }

        -- Check if the healer can reach the survivor
        local mins, maxs = self:GetCollisionBounds()
        local filter = {self, survivor}
        table.Add(filter, survivor.Healers)
        -- Give some extra space for the healer
        mins:Mul(1.05)
        maxs:Mul(1.05)
        mins.z = mins.z + self.StepHeight - 2
        local traceData = {
            start = self:GetPos(),
            endpos = survivor:GetPos(),
            mins = mins,
            maxs = maxs,
            filter = filter,
            mask = MASK_NPCSOLID,
        }

        local tr = util.TraceHull(traceData)
        debugoverlay.Box(tr.HitPos, mins, maxs, 0.15, Color(128, 255, 0, 0))
        -- Healer Conditions
        local healerConds = self.HealAbility and self:IsOnGround() and not self:IsMoving() and not self:IsRunning() and (not self:IsInAction() or self.CurrentAction == "healing") and self:IsInRange(
            -- Healer isn't busy
            survivor:GetPos(), self.ObjectiveMaxDist) and (self.Healing or survivor:IsInRange(
            -- Healer is in range to heal
            -- Healer is able to reach the survivor
            tr.HitPos, 2) or IsValid(tr.Entity) and not tr.Entity:IsWorld() and tr.Entity:GetPos():DistToSqr(survivor:GetPos()) > self:GetPos():DistToSqr(survivor:GetPos())) and self:GetPos().z < survivor:GetPos().z + 20 and self:GetPos().z > survivor:GetPos().z - 20 and CurTime() > self.ActionPenalty

        -- There shouldn't be a big difference in the vertical position
        -- There shouldn't be a big difference in the vertical position
        -- Healer didn't fail the heal recently
        -- Victim Conditions
        local victimConds = healthstates[survivor.HealthState] and actions[survivor.CurrentAction] and survivor:Visible(
            -- Survivor to heal isn't busy
            self) and survivor:IsOnGround() and not survivor:IsMoving() and not survivor:IsRunning() and (#survivor.Healers < survivor.HealersCap or table.HasValue(survivor.Healers, self)) and CurTime() > survivor.HealPenalty
        -- We are still able to be one of the healers for the survivor
        -- Survivor's heal wasn't a failure recently
        return healerConds, victimConds
    end

    -- Possessor's Interaction
    function ENT:HandlePossessorInteraction()
        if not self:IsPossessed() or not IsValid(self.ObjectiveEnt) then return end
        local objective = self.ObjectiveEnt
        self:HealSurvivor(objective)
    end

    function ENT:UpdateInteractableObject()
        if not self:IsPossessed() or self.OnObjective then return end
        local object = self:GetInteractableObject()
        if IsValid(object) then
            self.ObjectiveEnt = object
        else
            self.ObjectiveEnt = NULL
        end
    end

    function ENT:GetInteractableObject()
        local objects = {}
        local findRange = self.ObjectiveMaxDist
        -- Find avaiable interactable objects
        for key, ent in ipairs(ents.FindInSphere(self:GetPos(), findRange)) do
            if ent == self or not ent:Visible(self) then continue end
            -- Actions of healing
            if ent:GetNWBool("DBD_IsSurvivor", false) and (ent.HealthState == "injured" or ent.HealthState == "dying") and (#ent.Healers < ent.HealersCap or table.HasValue(ent.Healers, self)) then
                table.insert(objects, ent)
                if (ent.HealthState == "dying" and self.HealthState ~= "dying") and ent:HasPatrol() then ent:RemovePatrol(ent:GetPatrol()) end
                continue
            end
        end

        if #objects > 0 then
            table.sort(objects, function(a, b)
                local distA = self:GetPos():DistToSqr(a:GetPos())
                local distB = self:GetPos():DistToSqr(b:GetPos())
                return distA < distB
            end)
            return objects[1]
        else
            return NULL
        end
    end
else -- [[ CLIENT SECTION ]] --
end