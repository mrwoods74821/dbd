-- Survivor's States & Status
if SERVER then -- [[ SERVER SECTION ]] --
    function ENT:OnHealthStateChange(oldHealthState, newHealthState)
        -- if newHealthState == "injured" then self:AI_ItsDeadEnd() end
    end

    function ENT:DoHealthyState(force)
        if self.CurrentAction == "mori" then return end
        if self.HealthState == "healthy" and not force then return end
        self.HealthState = "healthy"
        self.HealProgress = 0
        self:InterruptHealing(false, true)
        self:SetMaxHealth(self.SpawnHealth)
        self:SetHealth(self.SpawnHealth)
        self:DisableGodMode()
        self:ResetMovementSpeed()
        self:SetNoTarget(false)
        self:SetCollisionBounds(self.CollisionBounds * Vector(-1, -1, 0), self.CollisionBounds)
        self:SetCollisionGroup(COLLISION_GROUP_NPC)
        self:RemoveAllGestures()
        self:SetNW2Bool("DrGBaseDown", false)
    end

    function ENT:DoInjuredState(force)
        if self.CurrentAction == "mori" then return end
        if self.HealthState == "injured" and not force then return end
        self.HealthState = "injured"
        self.HealProgress = 0
        self:SetMaxHealth(self.SpawnHealth)
        self:SetHealth(math.Round(self.SpawnHealth / 2, 0))
        self:DisableGodMode()
        self:ResetMovementSpeed()
        self:SetNoTarget(false)
        self:SetCollisionBounds(self.CollisionBounds * Vector(-1, -1, 0), self.CollisionBounds)
        self:SetCollisionGroup(COLLISION_GROUP_NPC)
        self:RemoveAllGestures()
        self:SetNW2Bool("DrGBaseDown", false)
    end

    function ENT:DoDyingState(dmg)
        if self.CurrentAction == "mori" then return end
        if self.HealthState == "dying" then return end
        self.HealthState = "dying"
        self.HealProgress = 0
        self:SetMaxHealth(self.DyingTimeDefault)
        -- Always reset the bleed-out timer to full on every down so the progress
        -- bar never resumes from a previous dying state.
        self:SetHealth(self.DyingTimeDefault)
        self.DyingTime = self.DyingTimeDefault

        self:EnableGodMode()
        self:ResetMovementSpeed()
        self:SetCollisionBounds(self.CollisionBounds * Vector(-1, -1, 0), self.CollisionBounds * Vector(1, 1, 0.65))
        self:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
        self:RemoveAllGestures()
        timer.Simple(2.5, function() if self:IsValid() then self:PlayDialogue(self.DialoguesDown) end end)
        if dmg then
            local damage = dmg:GetDamage()
            local enemy = dmg:GetAttacker()
            local inflictor = dmg:GetInflictor()
            local dmgPos = dmg:GetDamagePosition()
            if IsValid(dmg:GetInflictor()) then dmgPos = dmg:GetInflictor():GetPos() end
            local FTpoint = self:GetPos() + self:GetForward() * 2
            local BTpoint = self:GetPos() + self:GetForward() * 2 * -1
            local RTpoint = self:GetPos() + self:GetRight() * 2
            local LTpoint = self:GetPos() + self:GetRight() * 2 * -1
            local FTdist = dmgPos:DistToSqr(FTpoint)
            local BTdist = dmgPos:DistToSqr(BTpoint)
            local RTdist = dmgPos:DistToSqr(RTpoint)
            local LTdist = dmgPos:DistToSqr(LTpoint)

            if self.ThrowInflictor ~= NULL then
                self.ThrowInflictor = NULL
                self:EmitSound("physics/body/body_medium_impact_hard"..math.random(1, 6)..".wav", 75, 100, 1, CHAN_BODY, SND_SHOULDPAUSE, 0)
                self:Custom_PlaySequence("K29ThrownHitToCrawl", 1, 0)
                return
            end

            if IsValid(enemy) then
                if enemy:GetClass() == "dbd_trappertrap" then
                    enemy:SetPos(self:GetPos() + self:GetForward() * 20 + self:GetRight() * 14)
                    enemy:SetAngles(self:GetAngles())
                    self:Custom_PlaySequence("K01BearTrapCatch", 1, 0)
                    return
                elseif self:IsOnGround() and enemy:GetClass() == "npc_drg_dbdtrickster" and enemy.KnifeDamage == damage then
                    if BTdist < FTdist then
                        self:Custom_PlaySequence("K23DownedBack", 1, 1)
                    else
                        self:Custom_PlaySequence("K23DownedFront", 1, 1)
                    end
                    return
                end
            end

            if self:IsOnGround() and ((dmg:IsDamageType(DMG_BURN) or dmg:IsDamageType(DMG_SLOWBURN)) or (enemy == NULL or enemy:IsWorld()) and (inflictor == NULL or inflictor:IsWorld())) then
                self:Custom_PlaySequence("DownedBleedOut", 1, 1)
                return
            end

            if self:IsOnGround() and dmg:IsDamageType(DMG_BULLET) and damage < self.SpawnHealth / 2 then
                if BTdist < FTdist then
                    self:Custom_PlaySequence("K23DownedBack", 1, 1)
                elseif FTdist < BTdist then
                    self:Custom_PlaySequence("K23DownedFront", 1, 1)
                end
                return
            end

            if self:IsOnGround() and self.CurrentAction ~= "vaulting" and self.CurrentAction ~= "gesturing" then
                if math.min(FTdist, BTdist, RTdist, LTdist) == FTdist then
                    self:Custom_PlaySequence("DownedFront", 1, 1)
                elseif math.min(FTdist, BTdist, RTdist, LTdist) == LTdist then
                    self:Custom_PlaySequence("DownedLeft", 1, 1)
                elseif math.min(FTdist, BTdist, RTdist, LTdist) == RTdist then
                    self:Custom_PlaySequence("DownedRight", 1, 1)
                else
                    self:Custom_PlaySequence("DownedBack", 1, 1)
                end
            end
        end
    end

    function ENT:UpdateDyingState()
        if self.HealthState ~= "dying" or self.CurrentAction == "mori" or self.BeingHealed or self:Health() == 0 then return end
        self:SetNoTarget(true)
        self:EnableGodMode()
        self:ResetMovementSpeed()
        self:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
        self:SetCollisionBounds(self.CollisionBounds * self.CollisionBoundsCrouchMultiplier.mins, self.CollisionBounds * self.CollisionBoundsCrouchMultiplier.maxs)
        -- Kill downed survivors in trigger_hurt
        local deathZones = ents.FindInSphere(self:GetPos(), DBD_RANGE_METER * 16)
        for i, zone in ipairs(deathZones) do
            if zone:GetClass() ~= "trigger_hurt" then continue end
            local min, max = zone:WorldSpaceAABB()
            local disabled = zone:GetInternalVariable("StartDisabled")
            local toggled = zone:GetInternalVariable("m_toggle_state")
            if self:GetPos():WithinAABox(min, max) and (not disabled or disabled and toggled == 1) then
                self.LastDamage:SetInflictor(zone)
                self:SetHealth(0)
                self:OnKilled(self.LastDamage)
                return
            end
        end

        -- Dying state auto-recovery: only progress while the survivor is still.
        if CurTime() > self.RecoverCD then
            self.RecoverCD = CurTime() + self.RecoverRate
            local moving = self:GetVelocity():Length2D() >= 10
            if not moving and self.HealProgress < self.RecoverCap then
                self.HealProgress = self.HealProgress + 1
                debugoverlay.Text(self:GetPos(), self.HealProgress, self.RecoverRate, true)
            end
        end

        if self:Health() > 0 and self:Health() - 1 > 0 and self.DyingCD < CurTime() then
            self.DyingCD = CurTime() + 1
            self.DyingTime = self:Health()
            self:RemoveHealth(1)
        elseif self.DyingCD < CurTime() and self:Health() - 1 <= 0 then
            self:OnKilled(self.LastDamage)
        end
    end

    function ENT:IsMoriable()
        local isMoriable = (
            self:IsOnGround() and
            self.HealthState == "dying" and
            self.Moriable and
            self:GetNW2Int("DrGBaseDowned", 0) >= self.MoriTreshold
        )

        -- Debug the mori check
        local moriInflictor = self:GetNWEntity("DBDMori_Inflictor", nil)
        if IsValid(moriInflictor) then
            local moriInflictorName = string.Replace(moriInflictor:GetClass(), "npc_drg_dbd", "")
            if isMoriable then
                debugoverlay.Text(self:GetPos() + self:GetUp() * 20, "Could be moried by the " .. moriInflictorName, 0.15, false)
            else
                debugoverlay.Text(self:GetPos() + self:GetUp() * 20, "Could NOT be moried by the " .. moriInflictorName, 0.15, false)
            end
        end
        return isMoriable
    end

    function ENT:DoMori(moriAnim)

        -- Can Memento Mori be started
        local moriAnimID, duration = self:LookupSequence(moriAnim)
        if moriAnimID == -1 or not self:IsMoriable() or self.CurrentAction == "mori" then return end
        self.CurrentAction = "mori"
        self.HealProgress = 0
        self.IdleSoundCD = CurTime() + duration + 1
        self.MiscSoundCD = self.IdleSoundCD
        self.CoughSoundCD = self.IdleSoundCD
        self:ResetSequence("crawlingidle") -- Finish current sequence so the mori's sound events won't desynchronize (was self:SetCycle(1) before)
        self:DisableAI()
        self:Custom_PlaySequence(moriAnimID, 1, 0)

        -- Things after Mori
        timer.Simple(duration, function()
            if not IsValid(self) then return end
            self.Moried = true
            self.CurrentAction = "dead"
            self.HealthState = "dead"
            self:SetNWString("DBD_SurvivorState", "dead")
            self:SetHealth(0)
            self:OnKilled(self.LastDamage)
        end)

    end
else -- [[ CLIENT SECTION ]] --
end