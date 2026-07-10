if not DrGBase then return end
-- Survivor's General Setup
if SERVER then -- [[ SERVER SECTION ]] --
    AddCSLuaFile()
    AddCSLuaFile("actions.lua")
    AddCSLuaFile("ai.lua")
    AddCSLuaFile("locker.lua")
    AddCSLuaFile("shared.lua")
    AddCSLuaFile("sounds.lua")
    AddCSLuaFile("status.lua")
    include("actions.lua")
    include("ai.lua")
    include("locker.lua")
    include("shared.lua")
    include("sounds.lua")
    include("status.lua")

    --[[    Initialize    ]]
    function ENT:CustomInitialize()
        self:SetNWBool("DBD_IsNextbot", true)
        self:SetNWBool("DBD_IsSurvivor", true)
        self:SetDefaultRelationship(D_FR)
        self:SetPlayersRelationship(D_LI)
        if DBD_SVR_CVAR_AURA_TRANSMIT:GetBool() then self:AddEFlags(EFL_IN_SKYBOX) end
        for key, object in ipairs(self.DBDObjects) do
            self:SetClassRelationship(object, D_LI, 1)
        end

        self:JoinFaction("FACTION_DBDSURV")
        self:LoadNastySounds()
        self.FallTimeStart = CurTime() + 1
        timer.Simple(0.01, function()
            if self:IsValid() then
                self:SetCustomSettings()
                self:SetCustomBodygroups()
                self:LoadSurvivorSounds()
                self.VoiceEvents = {
                    -- Main
                    ["DBD.SurvivorDying"] = self.SoundsDying,
                    ["DBD.SurvivorEffortHard"] = self.SoundsEffortHard,
                    ["DBD.SurvivorEffortLight"] = self.SoundsEffortLight,
                    ["DBD.SurvivorFalling"] = self.SoundsFalling,
                    ["DBD.SurvivorCaptured"] = self.SoundsCaptured,
                    ["DBD.SurvivorChoked"] = self.SoundsChoked,
                    ["DBD.SurvivorCough"] = self.SoundsCough,
                    ["DBD.SurvivorHooked"] = self.SoundsHooked,
                    ["DBD.SurvivorHurtHard"] = self.SoundsHurtHard,
                    ["DBD.SurvivorHurtLight"] = self.SoundsHurtLight,
                    ["DBD.SurvivorInjured"] = self.SoundsInjured,
                    ["DBD.SurvivorLandHard"] = self.SoundsLandHard,
                    ["DBD.SurvivorLandLight"] = self.SoundsLandLight,
                    ["DBD.SurvivorIdle"] = self.SoundsIdle,
                    ["DBD.SurvivorRunning"] = self.SoundsRunning,
                    ["DBD.SurvivorScreamLong"] = self.SoundsScreamLong,
                    ["DBD.SurvivorScreamDown"] = self.SoundsScreamDown,
                    ["DBD.SurvivorScreamShort"] = self.SoundsScreamShort,
                    -- Misc
                    ["DBD.SurvivorGurgle"] = self.SoundsGurgle,
                    ["DBD.SurvivorGurgleShort"] = self.SoundsGurgleShort,
                    ["DBD.SurvivorVomit"] = self.SoundsVomit,
                }

                self.SoundEvents = {
                    ["DBD.Healing"] = self.SoundsHealing,
                    ["DBD.VaultRush"] = self.SoundsVault,
                    ["DBD.VaultPalletSlide"] = self.SoundsSlide,
                    ["DBD.CrackBody"] = self.SoundsCrackBody,
                    ["DBD.CrackBone"] = self.SoundsCrackBone,
                    ["DBD.Grab"] = self.SoundsGrab,
                    ["DBD.HandClap"] = self.SoundsHandClap,
                    ["DBD.Punch"] = self.SoundsPunch,
                    ["DBD.PunchOutfit"] = self.SoundsPunchOutfit,
                    ["DBD.VomitLiquid"] = self.SoundsVomitLiquid,
                    -- Mori
                    ["DBD.K40MoriFallKnee"] = "dbd/survivornbs/shared/killer_interactions/k40_animatronic/K40_MORI_Default_Survivor_Fall_Knee.ogg",
                    ["DBD.K40MoriFallBody"] = "dbd/survivornbs/shared/killer_interactions/k40_animatronic/K40_MORI_Default_Survivor_Fall_Body.ogg",
                }
            end
        end)
    end

    -- For runtime developing, reinitialize the Nextbot
    function ENT:OnReloaded()
        self:CustomInitialize()
        self:DoHealthyState(true)
        print("Updated survivor's lua code:", self:GetClass() .. " [" .. self:EntIndex() .. "]")
    end

    --[[    Custom Think    ]]
    --
    function ENT:CustomThink(ent)

        -- General
        self:DoEnemyPoseParameters()
        self:IdleSound()
        self:LeaveBloodTrail()
        self:UpdateDyingState()
        self:UpdateMovementAnimations()
        self:UpdateNetworkValues()
        self:HandleStuck()
        -- Actions
        self:PossessorControls()
        self:UpdateCrouching()
        self:UpdateInteractableObject()
        self:DBD_UpdateLockerPrompt()
        self:HandlePossessorInteraction()
        self:DBD_UpdateHiding()
        self:UpdateHealProgress()
        self:UpdateCurrentAction(self.CurrentAction)
        self:UpdateAfterVaultFall()
    end

    -- Changed so that the survivors, when they are possessed, they turn completely in the direction in which they last moved
    function ENT:PossessionFaceForward()
        if not self:IsPossessed() or self:IsClimbing() then return end
        local speedXY = (self:GetVelocity() * Vector(1, 1, 0)):DistToSqr(vector_origin)
        if speedXY > 0 and self.CurrentAction ~= "harpooned" then
            if self.Jumping and (self.HealthState == "healthy" or self.HealthState == "injured") then
                self:FaceInstant(self:GetPos() + self:GetVelocity())
            else
                self:FaceTowards(self:GetPos() + self:GetVelocity())
            end
        end
    end

    function ENT:OnAnimEvent(event, data, cycle)
        if event == "DBD.Step" then
            if self:IsRunning() and not self:IsCrouching() then
                self:DBD_EmitFootstep(1, "run")
            elseif self:IsCrouching() then
                self:DBD_EmitFootstep(0.5, "walk")
            else
                self:DBD_EmitFootstep(0.75, "walk")
            end
            return
        end

        local filter = RecipientFilter()
        filter:AddAllPlayers()
        -- If we need to stop some sound
        if event == "DBD.SurvivorVoiceEnd" then self:EmitSound("common/NULL.wav", 75, 100, 0, CHAN_VOICE, SND_NOFLAGS, 0, filter) end
        -- If it's a survivor's voice event
        local soundsTable = self.VoiceEvents[event]
        if istable(soundsTable) then
            local pitchCorrection = 0
            local pitchException = {
                ["DBD.SurvivorGurgle"] = true,
                ["DBD.SurvivorGurgleShort"] = true,
                ["DBD.SurvivorVomit"] = true
            }

            if isnumber(self.SoundPitchCorrection) and not pitchException[event] then pitchCorrection = self.SoundPitchCorrection end
            if self.CurrentAction ~= "mori" then
                self.IdleSoundCD = CurTime() + 2
                self.MiscSoundCD = CurTime() + 2
            end

            if IsValid(self.CurrentSound) then
                self:StopSound(self.CurrentSound)
                self.CurrentSound = NULL
            end

            self:EmitSound(soundsTable[math.random(#soundsTable)], 75, 100 + pitchCorrection, 1, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
            if event == "DBD.SurvivorVomit" then ParticleEffectAttach("blood_advisor_shrapnel_spray_1", PATTACH_POINT_FOLLOW, self, self:LookupAttachment("anim_attachment_Mouth")) end
            return
        end

        if event == "DBD.SurvivorScream" then
            self:DBD_RevealKillerAura("scream", 2)
            local screamTable = self.SoundsScreamDown
            local pitchCorrection = 0
            if math.random(0, 1) == 1 then screamTable = self.SoundsScreamShort end
            if isnumber(self.SoundPitchCorrection) then pitchCorrection = self.SoundPitchCorrection end
            if self.CurrentAction ~= "mori" then
                self.IdleSoundCD = CurTime() + 2
                self.MiscSoundCD = CurTime() + 2
            end

            if IsValid(self.CurrentSound) then self:StopSound(self.CurrentSound) end
            self:EmitSound(screamTable[math.random(#screamTable)], 75, 100 + pitchCorrection, 1, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
            return
        end

        -- If it's a survivor's sound event
        soundsTable = self.SoundEvents[event]
        if istable(soundsTable) or isstring(soundsTable) then
            if istable(soundsTable) then
                self:EmitSound(soundsTable[math.random(#soundsTable)], 75, 100, 1, CHAN_BODY, SND_SHOULDPAUSE, nil, filter)
            else
                self:EmitSound(soundsTable, 75, 100, 1, CHAN_BODY, SND_SHOULDPAUSE, nil, filter)
            end
            return
        end
    end

    function ENT:DBD_RevealKillerAura(auraType, duration)
        duration = duration or 5
        local endTime = CurTime() + duration
        local currentEnd = self:GetNWFloat("DBD_KillerAuraEnd", 0)

        if currentEnd > endTime then endTime = currentEnd end
        self:SetNWString("DBD_KillerAuraType", auraType)
        self:SetNWFloat("DBD_KillerAuraEnd", endTime)
    end

    --[[    Setting Custom Stats    ]]
    function ENT:SetCustomSettings()
        local creator = self:GetCreator()
        local cvarServerSetup = DBD_SVR_CVAR_SERVERSETUP
        local cvarHealth = DBD_SVR_CVAR_HEALTH
        local cvarDyingTime = DBD_SVR_CVAR_DYINGTIME
        local cvarDyingTimeReset = DBD_SVR_CVAR_DYINGTIMERESET
        local cvarDyingRecoverRate = DBD_SVR_CVAR_DYINGRECOVERRATE
        local cvarDyingRecoverCap = DBD_SVR_CVAR_DYINGRECOVERCAP
        local cvarSpeedRun = DBD_SVR_CVAR_SPEEDRUN
        local cvarSpeedWalk = DBD_SVR_CVAR_SPEEDWALK
        local cvarSpeedCrouch = DBD_SVR_CVAR_SPEEDCROUCH
        local cvarSpeedCrawl = DBD_SVR_CVAR_SPEEDCRAWL
        local cvarSpeedAcceleration = DBD_SVR_CVAR_SPEEDACCELERATION
        local cvarHitBoostTime = DBD_SVR_CVAR_HITBOOSTTIME
        local cvarHitBoostMultiplier = DBD_SVR_CVAR_HITBOOSTMULT
        local cvarJumpAbility = DBD_SVR_CVAR_JUMPABILITY
        local cvarJumpHeight = DBD_SVR_CVAR_JUMPHEIGHT
        local cvarFallStaggerMinHeight = DBD_SVR_CVAR_FALLSTAGGERMINHEIGHT
        local cvarFallStaggerMaxHeight = DBD_SVR_CVAR_FALLSTAGGERMAXHEIGHT
        local cvarFallStaggerMinTime = DBD_SVR_CVAR_FALLSTAGGERMINTIME
        local cvarFallStaggerMaxTime = DBD_SVR_CVAR_FALLSTAGGERMAXTIME
        local cvarDoorLock = DBD_SVR_CVAR_DOORLOCK
        local cvarDoorUnlock = DBD_SVR_CVAR_DOORUNLOCK
        local cvarCLimbLadders = DBD_SVR_CVAR_CLIMBLADDERS
        local cvarCLimbEverything = DBD_SVR_CVAR_CLIMBEVERYTHING
        local cvarBloodTrail = DBD_SVR_CVAR_BLOODTRAIL
        local cvarHealing = DBD_SVR_CVAR_HEALING
        local cvarHealingRate = DBD_SVR_CVAR_HEALINGRATE
        local cvarHealersCap = DBD_SVR_CVAR_HEALERSCAP
        local cvarSelfcare = DBD_SVR_CVAR_SELFCARE
        local cvarMori = DBD_SVR_CVAR_MORI
        local cvarMoriTreshold = DBD_SVR_CVAR_MORITRESHOLD
        local cvarChaseScream = DBD_SVR_CVAR_CHASESCREAM
        local cvarChaseScreamGesture = DBD_SVR_CVAR_CHASESCREAMGESTURE
        local cvarAISpeakChance = DBD_SVR_CVAR_AI_SPEAKCHANCE
        if not cvarServerSetup:GetBool() and IsValid(creator) then
            self.SpawnHealth = creator:GetInfoNum("dbd_survivor_health", cvarHealth:GetDefault())
            self:SetMaxHealth(self.SpawnHealth)
            self:SetHealth(self.SpawnHealth)
            self.Acceleration = creator:GetInfoNum("dbd_survivor_speed_acceleration", cvarSpeedAcceleration:GetDefault())
            self.Deceleration = self.Acceleration
            self:SetAcceleration(self.Acceleration)
            self:SetDeceleration(self.Deceleration)
            self.HitBoostTime = creator:GetInfoNum("dbd_survivor_hit_boost_time", cvarHitBoostTime:GetDefault())
            self.HitBoostMultiplier = creator:GetInfoNum("dbd_survivor_hit_boost_multiplier", cvarHitBoostMultiplier:GetDefault())
            self.DyingTimeDefault = creator:GetInfoNum("dbd_survivor_dying_time", cvarDyingTime:GetDefault())
            self.DyingTime = self.DyingTimeDefault
            self.DyingTimeReset = creator:GetInfoNum("dbd_survivor_dying_time_reset", cvarDyingTimeReset:GetDefault()) ~= 0
            self.RecoverRate = 0.01 * creator:GetInfoNum("dbd_survivor_dying_recover_rate", cvarDyingRecoverRate:GetDefault())
            self.RecoverCap = creator:GetInfoNum("dbd_survivor_dying_recover_cap", cvarDyingRecoverCap:GetDefault())
            self.HealAbility = creator:GetInfoNum("dbd_survivor_healing", cvarHealing:GetDefault()) ~= 0
            self.HealRate = 0.01 * creator:GetInfoNum("dbd_survivor_healing_rate", cvarHealingRate:GetDefault())
            self.HealersCap = creator:GetInfoNum("dbd_survivor_healers_cap", cvarHealingRate:GetDefault())
            self.SelfCare = creator:GetInfoNum("dbd_survivor_selfcare", cvarSelfcare:GetDefault()) ~= 0
            self.CanJump = creator:GetInfoNum("dbd_survivor_jump_ability", cvarJumpAbility:GetDefault()) ~= 0
            self.JumpHeight = creator:GetInfoNum("dbd_survivor_jump_height", cvarJumpHeight:GetDefault())
            self.FallStaggerMinHeight = creator:GetInfoNum("dbd_survivor_fall_stagger_min_height", cvarFallStaggerMinHeight:GetDefault())
            self.FallStaggerMaxHeight = math.max(self.FallStaggerMinHeight, creator:GetInfoNum("dbd_survivor_fall_stagger_max_height", cvarFallStaggerMaxHeight:GetDefault()))
            self.FallStaggerMinTime = creator:GetInfoNum("dbd_survivor_fall_stagger_min_time", cvarFallStaggerMinTime:GetDefault())
            self.FallStaggerMaxTime = math.max(self.FallStaggerMinTime, creator:GetInfoNum("dbd_survivor_fall_stagger_max_time", cvarFallStaggerMaxTime:GetDefault()))
            self.CanLockDoors = creator:GetInfoNum("dbd_survivor_door_lock", cvarDoorLock:GetDefault()) ~= 0
            self.CanUnlockDoors = creator:GetInfoNum("dbd_survivor_door_unlock", cvarDoorUnlock:GetDefault()) ~= 0
            if creator:GetInfoNum("dbd_survivor_climb_everything", cvarCLimbEverything:GetDefault()) == 1 then
                self.ClimbLedges = true
                self.ClimbProps = true
                self.ClimbLadders = true
                self.ClimbLaddersUp = true
                self.ClimbLaddersDown = true
            elseif creator:GetInfoNum("dbd_survivor_climb_ladders", cvarCLimbLadders:GetDefault()) == 1 then
                self.ClimbLadders = true
                self.ClimbLaddersUp = true
                self.ClimbLaddersDown = true
            end

            self.BloodTrail = creator:GetInfoNum("dbd_survivor_blood_trail", cvarBloodTrail:GetDefault()) ~= 0
            self.Moriable = creator:GetInfoNum("dbd_survivor_mori", cvarMori:GetDefault()) ~= 0
            self.MoriTreshold = creator:GetInfoNum("dbd_survivor_mori_treshold", cvarMoriTreshold:GetDefault())
            if not self.Moriable then self.MoriTreshold = 0 end
            self.ChaseScream = creator:GetInfoNum("dbd_survivor_chase_scream", cvarChaseScream:GetDefault()) ~= 0
            self.ChaseScreamGesture = creator:GetInfoNum("dbd_survivor_chase_scream_gesture", cvarChaseScreamGesture:GetDefault()) ~= 0
            self.AISpeakChance = creator:GetInfoNum("dbd_survivor_ai_speak_chance", cvarAISpeakChance:GetDefault())
        else
            self.SpawnHealth = cvarHealth:GetInt()
            self:SetMaxHealth(self.SpawnHealth)
            self:SetHealth(self.SpawnHealth)
            self.Acceleration = cvarSpeedAcceleration:GetFloat()
            self.Deceleration = self.Acceleration
            self:SetAcceleration(self.Acceleration)
            self:SetDeceleration(self.Deceleration)
            self.HitBoostTime = cvarHitBoostTime:GetFloat()
            self.HitBoostMultiplier = cvarHitBoostMultiplier:GetFloat()
            self.DyingTimeDefault = cvarDyingTime:GetInt()
            self.DyingTime = self.DyingTimeDefault
            self.DyingTimeReset = cvarDyingTimeReset:GetBool()
            self.RecoverRate = 0.01 * cvarDyingRecoverRate:GetInt()
            self.RecoverCap = cvarDyingRecoverCap:GetInt()
            self.BloodTrail = cvarBloodTrail:GetBool()
            self.HealAbility = cvarHealing:GetBool()
            self.HealRate = 0.01 * cvarHealingRate:GetInt()
            self.HealersCap = cvarHealersCap:GetInt()
            self.SelfCare = cvarSelfcare:GetBool()
            if not cvarJumpAbility:GetBool() then
                self.CanJump = false
            else
                self.CanJump = true
                self.JumpHeight = cvarJumpHeight:GetInt()
            end

            self.FallStaggerMinHeight = cvarFallStaggerMinHeight:GetFloat()
            self.FallStaggerMaxHeight = math.max(self.FallStaggerMinHeight, cvarFallStaggerMaxHeight:GetFloat())
            self.FallStaggerMinTime = cvarFallStaggerMinTime:GetFloat()
            self.FallStaggerMaxTime = math.max(self.FallStaggerMinTime, cvarFallStaggerMaxTime:GetFloat())
            self.CanLockDoors = cvarDoorLock:GetBool()
            self.CanUnlockDoors = cvarDoorUnlock:GetBool()
            if cvarCLimbEverything:GetBool() then
                self.ClimbLedges = true
                self.ClimbProps = true
                self.ClimbLadders = true
                self.ClimbLaddersUp = true
                self.ClimbLaddersDown = true
            elseif cvarCLimbLadders:GetBool() then
                self.ClimbLadders = true
                self.ClimbLaddersUp = true
                self.ClimbLaddersDown = true
            end

            self.Moriable = cvarMori:GetBool()
            self.MoriTreshold = cvarMoriTreshold:GetInt()
            if not self.Moriable then self.MoriTreshold = 0 end
            self.ChaseScream = cvarChaseScream:GetBool()
            self.ChaseScreamGesture = cvarChaseScreamGesture:GetBool()
            self.AISpeakChance = cvarAISpeakChance:GetInt()
        end
    end

    --[[    DrGBase Functions    ]]
    function ENT:OnPossessed()
        local ply = self:GetPossessor()
        ply:SetCanZoom(false)
        self:InterruptActions()
    end

    function ENT:OnDispossessed(old)
        old:SetCanZoom(true)
        self:InterruptActions()
    end

    function ENT:OnIdle()
        if self:AI_HasObjective() or self:HaveEnemy() then return end
        if self.BeingHealed or self.HealthState == "dying" then return end

        local pos = self:RandomPos(1680)
        local run = false
        if self:GetRangeTo(pos) > 840 then run = true end
        self:AddPatrolPos(pos, run)
    end

    function ENT:OnReachedPatrol()
        if self.RandomLookAtTarget == NULL and self.RandomLookAtCD > CurTime() + 1 then self.RandomLookAtCD = CurTime() + 1 end
        self:Wait(math.random(0, 3))
    end

    function ENT:OnTakeDamage(dmg)
        local enemy = dmg:GetAttacker()
        if (enemy:IsPlayer() or enemy:IsNPC() or enemy:IsNextBot()) and dmg:GetDamage() >= 0 then
            self:SpotEntity(enemy)
            self:AddEntityRelationship(enemy, D_FR, 99)
        end

        if self.HealthState == "dying" then return true end

        -- Cancel locker hiding
        if self.DBD_HidingState then self:DBD_ForceUnhide() end

        -- Cancel Objectives
        self.FindObjectiveCD = CurTime() + math.random(5, 10)
        self:InterruptHealing(true, true)

        res = self:DoDamageReaction(dmg)

        return res
    end

    function ENT:OnFatalDamage(dmg, hitgroup)
        if self.HealthState ~= "dying" then
            self.LastDamage = dmg
            self.DyingCD = CurTime() + 1
            self:SetNoTarget(true)
            self:ScreamDownSound()
            ParticleEffect("blood_advisor_puncture", self:GetPos() + self:GetUp() * 40, Angle(0, 0, 0), self)
            if self.DyingTimeDefault ~= 0 then -- Calling ENT:OnDowned
                return true
            else
                return false
            end
        end
    end

    function ENT:OnDowned(dmg, hitgroup)
        if self.HealthState ~= "dying" then
            self.LastDamage = dmg
            self:DoDyingState(dmg)
        end
    end

    function ENT:OnDeath(dmg, hitgroup)
        if self.DyingTimeDefault == 0 then return end
        if IsValid(self.LastDamage) then
            if not IsValid(self.LastDamage:GetAttacker()) then
                self.LastDamage:SetAttacker(game.GetWorld())
                self.LastDamage:SetInflictor(game.GetWorld())
            end

            if not IsValid(self.LastDamage:GetInflictor()) then self.LastDamage:SetInflictor(game.GetWorld()) end
        end

        if self.HealthState == "dying" then
            self.HealthState = "dead"
            if not self.Moried and self:IsOnGround() then self:PlaySequenceAndWait("CrawlingDeath", 1) end
        end
    end

    function ENT:OnSpawn()
        timer.Simple(math.random(1, 3), function() if self:IsValid() and self.HealthState == "healthy" then self:PlayDialogue(self.DialoguesStart) end end)
        self:Wait(math.random(0, 3))
    end

    function ENT:OnLeaveGround()
        if not self:IsClimbing() and not self.Thrown then
            self.FallTimeStart = CurTime()
            self:FallingSound()
        end
    end

    function ENT:OnLandOnGround()
        if self.Thrown or self.CurrentAction == "mori" then return end
        -- 2 * Fall Height / sv_gravity
        local LightFallTime = math.sqrt(2 * self.FallStaggerMinHeight / -physenv.GetGravity().z)
        local HardFallTime = math.max(LightFallTime, math.sqrt(2 * self.FallStaggerMaxHeight / -physenv.GetGravity().z))
        self.FallTimeEnd = CurTime()
        if self.HealthState == "healthy" or self.HealthState == "injured" then self:PlayGesture("K23HitSmallFront") end
        if self.FallTimeEnd - self.FallTimeStart <= LightFallTime then
            self:LandLightSound()
            self:DBD_EmitFootstep(self.FallStaggerMinTime, "land")
        elseif self.FallTimeEnd - self.FallTimeStart >= HardFallTime then
            self.FallStaggerEnd = CurTime() + 2
            self.WalkSpeed = 0
            self.RunSpeed = 0
            self:LandHardSound()
            self:DBD_EmitFootstep(1, "land")
            timer.Simple(self.FallStaggerMaxTime, function() if self:IsValid() then self:ResetMovementSpeed() end end)
            if self.HealthState == "dying" then self:Custom_PlaySequence("FallToCrawl", 1, 1) end
        else
            local FallStaggerTime = self.FallStaggerMinTime + (self.FallTimeEnd - self.FallTimeStart - LightFallTime) * (self.FallStaggerMaxTime - self.FallStaggerMinTime) / (HardFallTime - LightFallTime) -- Linear interpolation
            self.FallStaggerEnd = CurTime() + FallStaggerTime
            self.WalkSpeed = 0
            self.RunSpeed = 0
            self:LandHardSound()
            self:DBD_EmitFootstep(1, "land")
            timer.Simple(math.Clamp(FallStaggerTime, self.FallStaggerMinTime, self.FallStaggerMaxTime), function() if self:IsValid() then self:ResetMovementSpeed() end end)
            if self.HealthState == "dying" then self:Custom_PlaySequence("FallToCrawl", 1, 1) end
        end
    end

    function ENT:OnHealthChange(oldHealth, health)
        if self.HealthState == "dying" or health <= 0 then return end
        local oldHealthState = self.HealthState
        if health == self.SpawnHealth then
            self.HealthState = "healthy"
            self.Wounded = false
        elseif health == math.Round(self.SpawnHealth / 2, 0) then
            self.HealthState = "injured"
            self.Wounded = false
        elseif health > math.Round(self.SpawnHealth / 2, 0) then
            self.HealthState = "healthy"
            self.Wounded = true
        elseif health < math.Round(self.SpawnHealth / 2, 0) then
            self.HealthState = "injured"
            self.Wounded = true
        end

        if health < oldHealth then self.HealProgress = 0 end
        if oldHealthState ~= self.HealthState then self:OnHealthStateChange(oldHealthState, self.HealthState) end
    end

    ------------------------------------------
    --[[    Survivors Custom Functions    ]]
    --
    ------------------------------------------
    function ENT:DoEnemyPoseParameters()
        local pos = self:GetPos() + self:GetUp() * 75
        local trace = self:DrG_TraceLine(self:GetAimVector() * 75, {
            start = pos
        })

        local trace2 = self:PossessorTrace()
        if self:IsPossessed() then
            local ply = self:GetPossessor()
            self:AimAt(trace2.HitPos + self:GetAimVector() * 33)
        end

        if not self:IsPossessed() then
            -- Nextbot will look forward if it's escaping the enemy and it have a potential escape position
            if self:HaveEnemy() and CurTime() < self.InDeadEndTime and self.PotentialEscapePos ~= NULL and not self:IsInRange(self.PotentialEscapePos, DBD_RANGE_METER * 5) then
                -- self:AimAt(self.PotentialEscapePos)
                self:AimAt(self:GetPos() + self:GetUp() * DBD_RANGE_METER + self:GetForward() * DBD_RANGE_METER)
                return
            end

            -- Nextbot will look towards it's objective
            if IsValid(self.ObjectiveEnt) and not self:HaveEnemy() then
                if self:IsInSight(self.ObjectiveEnt) or self:IsInRange(self.ObjectiveEnt:GetPos(), DBD_RANGE_METER * 8) then
                    debugoverlay.Line(self:WorldSpaceCenter() + self:GetUp() * 30, self.ObjectiveEnt:WorldSpaceCenter() + self.ObjectiveEnt:GetUp() * self.ObjectiveEnt:GetModelRadius() * 0.4, 0.05, Color(0, 64, 100, 0), true)
                    self:AimAt(self.ObjectiveEnt:WorldSpaceCenter() + self.ObjectiveEnt:GetUp() * self.ObjectiveEnt:GetModelRadius() * 0.4)
                end
                return
            end

            -- Nextbot will look towards random chosen target
            if IsValid(self.RandomLookAtTarget) and not self:HaveEnemy() then
                if self:IsInSight(self.RandomLookAtTarget) or self:IsInRange(self.RandomLookAtTarget:GetPos(), DBD_RANGE_METER * 8) then
                    debugoverlay.Line(self:WorldSpaceCenter() + self:GetUp() * 30, self.RandomLookAtTarget:WorldSpaceCenter() + self.RandomLookAtTarget:GetUp() * self.RandomLookAtTarget:GetModelRadius() * 0.4, 0.05, Color(100, 100, 0, 0), true)
                    self:AimAt(self.RandomLookAtTarget:WorldSpaceCenter() + self.RandomLookAtTarget:GetUp() * self.RandomLookAtTarget:GetModelRadius() * 0.4)
                end
                return
            end

            -- Nextbot will look towards it's real target
            self:AimAt(trace.HitPos)
        end
    end

    function ENT:AimAt(pos)
        self:DirectPoseParametersAt(pos, "aim", self:GetPos() + self:GetUp() * 50)
    end

    function ENT:HandleStuck()
        if self.DBD_HidingState then return end
        local phys = self:GetPhysicsObject()
        if self:IsStuck() and phys:IsValid() and phys:IsPenetrating() then
            local nav = navmesh.GetNearestNavArea(self:GetPos(), true)
            if IsValid(nav) then
                local offset = math.random(-5, 5)
                if self:HasPatrol() then self:RemovePatrol(self:GetPatrol()) end
                self:SetPos(nav:GetClosestPointOnArea(self:GetPos()) + self:GetRight() * offset)
                self:ClearStuck()
            else
                return
            end
        end
    end

    function ENT:UpdateNetworkValues()
        -- Update Variables --
        if self:GetNWBool("DBDNem_Contaminated", false) then
            if self:GetNWBool("DBDNem_Contaminated", false) and not self.Infected then
                self:GiveHitBoost()
                self:PlayGesture("K15VomitGesture")
                ParticleEffect("blood_advisor_puncture", self:GetPos() + self:GetUp() * 40, Angle(0, 0, 0), self)
            end

            self.Infected = true
        else
            self.Infected = false
        end

        local oldMadness = self:GetNWBool("docmadness", 0)
        if oldMadness >= 200 then
            timer.Simple(0.1, function()
                if not IsValid(self) then return end
                if oldMadness < self:GetNWBool("docmadness", 0) then
                    self:ScreamLongSoundTimed(1)
                    self:PlayGesture("K07ScreamGesture")
                end
            end)
        end

        -- Chase dialogue when survivor is possessed
        if self:IsPossessed() and self:GetPossessor():GetNWBool("TR_InChase", false) and not self:IsInAction() then
            if not self.PlayerInChase then
                self.PlayerInChase = true
                if self.ChaseScream then
                    self:ScreamShortSound(true)
                    if self.ChaseScreamGesture then self:PlayGesture("K07ScreamGesture") end
                else
                    self:PlayDialogue(self.DialoguesChase)
                end
            end

            self.PlayerInChaseCD = CurTime() + 15
        elseif CurTime() > self.PlayerInChaseCD then
            self.PlayerInChase = false
        end

        -- Update Network Values --
        if self:GetNWBool("dbdtrapper_trapped", false) then
            self:SetNWString("DBD_SurvivorState", "trapped")
        else
            self:SetNWString("DBD_SurvivorState", self.HealthState)
        end

        if self:GetNWInt("DBD_SurvivorHealth", -1) ~= self:Health() then self:SetNWInt("DBD_SurvivorHealth", self:Health()) end
        if self:GetNWInt("DBD_SurvivorMaxHealth", -1) ~= self:GetMaxHealth() then self:SetNWInt("DBD_SurvivorMaxHealth", self:GetMaxHealth()) end
        if self:GetNWInt("DBD_SurvivorDownCount", -1) ~= self:GetNW2Int("DrGBaseDowned", 0) then self:SetNWInt("DBD_SurvivorDownCount", self:GetNW2Int("DrGBaseDowned", 0)) end
        if self:SetNWString("DBD_SurvivorAction", "") ~= self.CurrentAction then self:SetNWString("DBD_SurvivorAction", self.CurrentAction) end
        self:SetNW2Int("DBD_SurvivorDyingTimeDefault", self.DyingTimeDefault)
        self:SetNW2Int("DBD_SurvivorMoriTreshold", self.MoriTreshold)
        self:SetNW2Int("DBD_SurvivorHealProgress", self.HealProgress)
        self:SetNW2Int("DBD_SurvivorRecoverCap", self.RecoverCap)
        self:SetNW2Entity("DBD_SurvivorHealer", self.Healers[1] or NULL)
        self:SetNW2Int("DBD_SurvivorHealerCount", #self.Healers)
        self:SetNW2Entity("DBD_SurvivorObjective", self.ObjectiveEnt)
    end

    function ENT:PossessorControls()
        if self:IsPossessed() then
            local ply = self:GetPossessor()
            if ply:KeyDown(IN_DUCK) then
                self.Crouching = true
            else
                self.Crouching = false
            end

            if ply:KeyDown(IN_JUMP) then
                self.Jumping = true
            else
                self.Jumping = false
            end

            if ply:KeyDown(IN_ATTACK) then
                self.Attacking = true
            else
                self.Attacking = false
            end

            if ply:KeyDown(IN_ATTACK2) then
                self.AttackingSpecial = true
            else
                self.AttackingSpecial = false
            end

            if ply:KeyDown(IN_USE) then
                self.Interacts = true
            else
                self.Interacts = false
            end
        end
    end

    function ENT:UpdateCrouching()
        if self:IsInAction() then return end
        if self.Crouching or not self:CanUncrouch() then -- Do Crouch
            self.SoundMultiplier = 0.5
            self:SetNW2Bool("DrGBaseCrouching", true)
            self:SetCollisionBounds(self.CollisionBounds * self.CollisionBoundsCrouchMultiplier.mins, self.CollisionBounds * self.CollisionBoundsCrouchMultiplier.maxs)
            if not self:IsInFallStagger() and not self:IsHitBoosted() then
                self.WalkSpeed = self.DefaultCrouchSpeed
                self.RunSpeed = self.DefaultCrouchSpeed
            elseif not self:IsInFallStagger() and self:IsHitBoosted() then
                self.WalkSpeed = self.DefaultCrouchSpeed * self.HitBoostMultiplier
                self.RunSpeed = self.DefaultCrouchSpeed * self.HitBoostMultiplier
            end
        else -- Do Uncrouch
            self.SoundMultiplier = 1
            self:SetNW2Bool("DrGBaseCrouching", false)
            self:SetCollisionBounds(self.CollisionBounds * self.CollisionBoundsCrouchMultiplier.mins, self.CollisionBounds)
            if not self:IsInFallStagger() and not self:IsHitBoosted() then
                self.WalkSpeed = self.DefaultWalkSpeed
                self.RunSpeed = self.DefaultRunSpeed
            elseif not self:IsInFallStagger() and self:IsHitBoosted() then
                self.WalkSpeed = self.DefaultWalkSpeed * self.HitBoostMultiplier
                self.RunSpeed = self.DefaultRunSpeed * self.HitBoostMultiplier
            end
        end
    end

    function ENT:CanUncrouch()
        local pos = self:GetPos()
        local min = self.CollisionBounds * Vector(-0.95, -0.95, 0.5)
        local max = self.CollisionBounds * Vector(0.95, 0.95, 1)
        local trace = util.TraceHull({
            mins = min,
            maxs = max,
            start = pos,
            endpos = pos,
            mask = MASK_NPCSOLID,
            collisiongroup = self:GetCollisionGroup(),
            filter = self
        })

        if trace.Hit then debugoverlay.Box(pos, min, max, 0.05, Color(255, 0, 0, 0)) end
        return not trace.Hit
    end

    function ENT:IsCrouching()
        return self.Crouching or not self:CanUncrouch()
    end

    function ENT:DoDamageReaction(dmg)
        local health = self:Health()
        local damage = dmg:GetDamage()
        local enemy = dmg:GetAttacker()
        local inflictor = dmg:GetInflictor()
        local injuredHealthCap = math.Round(self.SpawnHealth / 2, 0)

        -- Finish the idle pose interrupt animation on damage
        if string.find(self:GetSequenceName(self:GetSequence()), "IdlePose*") then self:SetCycle(1) end

        -- Cancel object interaction on damage
        if self.Healing or self.BeingHealed then self:InterruptHealing(true, true) end

        -- Where we were hit from? To play specific gestures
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

        -- [[ Specific enemies and actions ]] --
        -- The Trapper's traps
        if enemy:GetClass() == "dbd_trappertrap" then
            -- This check is needed because ENT:OnTakeDamage being called twice for some reason
            if not timer.Exists("DBD_TrapPosReset(" .. enemy:EntIndex() .. ")") then
                -- Move trap to the trapped survivor
                local oldPos = enemy:GetPos()
                local oldAngles = enemy:GetAngles()
                enemy:SetPos(self:GetPos() + self:GetForward() * 15 + self:GetRight() * 12)
                enemy:SetAngles(self:GetAngles() + Angle(0, -15, 0))
                -- Return back to the previous spot
                timer.Create("DBD_TrapPosReset(" .. enemy:EntIndex() .. ")", enemy.TrapTime, 1, function()
                    if IsValid(enemy) and enemy:GetPos() ~= oldPos then
                        enemy:SetPos(oldPos)
                        enemy:SetAngles(oldAngles)
                    end
                end)
            end
            return false
        end

        -- The Nightmare's dream snares
        if IsValid(inflictor) and inflictor:GetClass() == "sent_nightmare_dreamsnare" then
            self:ScreamDownSound()
            self:PlayGesture("K07ScreamGesture")
            return false
        end

        -- The Legion's frenzy hit
        local legion = {
            ["npc_drg_dbdlegionmale"] = true,
            ["npc_drg_dbdlegionfemale"] = true
        }

        if IsValid(enemy) and legion[enemy:GetClass()] and enemy.Frenzy and damage == enemy.FrenzyMeleeDamage and damage ~= enemy.FrenzyBleedDamage and enemy:IsMeleeBusy() then
            if self.HealthState ~= "healthy" or health - damage <= 0 then
                self.FallStaggerEnd = CurTime() - 1
                self:GiveHitBoost()
                self:HurtHardSound()
                if math.min(FTdist, BTdist, RTdist, LTdist) == FTdist then
                    self:PlayGesture("HitFront")
                elseif math.min(FTdist, BTdist, RTdist, LTdist) == LTdist then
                    self:PlayGesture("HitLT")
                elseif math.min(FTdist, BTdist, RTdist, LTdist) == RTdist then
                    self:PlayGesture("HitRT")
                else
                    self:PlayGesture("HitBack")
                end

                ParticleEffect("blood_advisor_puncture", self:GetPos() + self:GetUp() * 40, Angle(0, 0, 0), self)
                timer.Simple(0.25, function()
                    if enemy:IsValid() and enemy.Frenzy then
                        enemy:CancelWipe()
                        enemy:RemoveAllGestures()
                        enemy:EndFrenzyCode()
                        enemy:FatigueCode()
                    end
                end)
                return true
            end
        end

        -- The Plague vomit hit
        if enemy:GetClass() == "npc_drg_dbdplague" and damage == enemy.VomitD then
            if health - damage <= injuredHealthCap and self.HealthState == "healthy" then
                self:PlayGesture("K15VomitGesture")
                return false
            end

            if not self:IsPlayingGestureSequence("K15VomitGesture") then
                local seqID, duration = self:LookupSequence("K15HitVomitGesture")
                local layer = self:IsPlayingGestureSequence(seqID)
                if not layer then
                    self:CoughSound()
                    self:PlayGesture("K15HitVomitGesture")
                end

                if self.HealthState == "injured" then
                    self:SetMaxHealth(math.Round(self.SpawnHealth / 2, 0))
                    return true
                end
            end
            return false
        end

        -- The Mastermind dash hit
        if IsValid(enemy) and enemy:GetClass() == "npc_drg_dbdmastermind" and enemy.GrabCD > CurTime() and not inflictor:GetNWBool("DBD_IsSurvivor", false) and (
            self.CurrentAction ~= "vaulting" and
            self.CurrentAction ~= "climbing" and
            self.CurrentAction ~= "killer"
        ) then
            self:HurtLightSound()
            self:ReactInCoroutine(function(self)
                self.Thrown = true
                self.ThrowDamaged = false
                self.ThrowInflictor = enemy
                self:FaceInstant(enemy:GetPos())
                self:SetVelocity(enemy:GetForward() * enemy.ThrowSpeed * 0.75 + self:GetUp() * 350)
                self:Jump(40)
            end)
            return true
        end

        -- Damage amount and type related
        if health - damage > 0 then
            local hardDmgTypes = {
                [DMG_CRUSH] = true,
                [DMG_VEHICLE] = true,
                [DMG_BLAST] = true,
                [DMG_PARALYZE] = true,
                [DMG_POISON] = true,
            }

            local screamDmgTypes = {
                [DMG_NERVEGAS] = true,
                [DMG_DISSOLVE] = true,
                [DMG_SHOCK] = true,
            }

            local longScreamDmgTypes = {
                [DMG_SLOWBURN] = true,
            }

            if health - damage <= injuredHealthCap and self.HealthState == "healthy" then
                -- self.FallTimeStart = CurTime() + 1
                self.FallStaggerEnd = CurTime() - 1
                self:GiveHitBoost()
                self:HurtHardSound()
                if math.min(FTdist, BTdist, RTdist, LTdist) == FTdist then
                    self:PlayGesture("HitFront")
                elseif math.min(FTdist, BTdist, RTdist, LTdist) == LTdist then
                    self:PlayGesture("HitLT")
                elseif math.min(FTdist, BTdist, RTdist, LTdist) == RTdist then
                    self:PlayGesture("HitRT")
                else
                    self:PlayGesture("HitBack")
                end

                ParticleEffect("blood_advisor_puncture", self:GetPos() + self:GetUp() * 40, Angle(0, 0, 0), self)
            elseif hardDmgTypes[dmg:GetDamageType()] then
                self:HurtHardSound()
                if math.min(FTdist, BTdist, RTdist, LTdist) == FTdist then
                    self:PlayGesture("HitFront")
                elseif math.min(FTdist, BTdist, RTdist, LTdist) == LTdist then
                    self:PlayGesture("HitLT")
                elseif math.min(FTdist, BTdist, RTdist, LTdist) == RTdist then
                    self:PlayGesture("HitRT")
                else
                    self:PlayGesture("HitBack")
                end
            elseif screamDmgTypes[dmg:GetDamageType()] then
                if dmg:IsDamageType(DMG_NERVEGAS) then                    
                    -- The Clown's Gas Reaction
                    if IsValid(inflictor) and inflictor:GetClass() == "npc_drg_dbdclown" then
                        if self:GetNWInt("DBDPenalized", 0) ~= 1 then
                            self:ScreamDownSound()
                            if not self:IsPlayingGestureSequence(self:LookupSequence("K15HitVomitGesture")) then self:PlayGesture("K15HitVomitGesture") end
                        else
                            if not self:IsPlayingGestureSequence(self:LookupSequence("K12GrenadeReactionGesture")) then self:PlayGesture("K12GrenadeReactionGesture") end
                        end
                        return true
                    else
                        self:ScreamDownSound()
                        if not self:IsPlayingGestureSequence(self:LookupSequence("K12GrenadeReactionGesture")) then self:PlayGesture("K12GrenadeReactionGesture") end
                    end
                elseif dmg:IsDamageType(DMG_DISSOLVE) or dmg:IsDamageType(DMG_SHOCK) then
                    -- The Doctor's Shock Reaction
                    self.VaultCD = CurTime() + 2.5
                    if self:GetNWBool("docmadness", 0) < 200 then                        
                        self:ScreamDownSound()
                        self:PlayGesture("K07TreatAttackGesture")
                        timer.Simple(0.33, function()
                            if not IsValid(self) or self:GetNWBool("docmadness", 0) < 200 then return end
                            if IsValid(inflictor) and inflictor:GetClass() == "npc_drg_dbddoctor" then
                                self:ScreamLongSoundTimed(1)
                                self:PlayGesture("K07ScreamGesture")
                            end
                        end)
                    else
                        self:ScreamLongSoundTimed(1)
                        self:PlayGesture("K07ScreamGesture")
                    end
                    if IsValid(inflictor) and inflictor:GetClass() == "npc_drg_dbddoctor" then return true end
                end
            elseif longScreamDmgTypes[dmg:GetDamageType()] or self:IsOnFire() then
                self:ScreamLongSound()
            else
                self:HurtLightSound()
                if math.min(FTdist, BTdist, RTdist, LTdist) == BTdist then
                    self:PlayGesture("K23HitSmallBack")
                else
                    self:PlayGesture("K23HitSmallFront")
                end
                return false
            end
        else
            self.LastDamage = dmg
            if self:GetNWBool("dbdtrapper_trapped", false) then
                self:SetNWBool("dbdtrapper_trapped", false)
                self:SetAcceleration(self.Acceleration)
                if self:IsPlayingSequence("K01BearTrapCatch") then self:SetCycle(1) end
                timer.Simple(0.1, function() if self:IsValid() then self:ResetMovementSpeed() end end)
            end
        end
        return false
    end

    function ENT:DoTemporaryNoCollision(time, callback)
        self:AI_ItsDeadEnd()
        self:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
        timer.Simple(time, function()
            if not IsValid(self) then return end
            if isfunction(callback) then callback() end
            local class = self:GetClass()
            local id = self:EntIndex()
            local maxBounds = math.max(self.CollisionBounds[1], self.CollisionBounds[2], self.CollisionBounds[3])
            timer.Create("DBD_Survivor_CheckCollisions(" .. class .. "[" .. id .. "])", 0.5, 0, function()
                if not IsValid(self) then
                    timer.Remove("DBD_Survivor_CheckCollisions(" .. class .. "[" .. id .. "])")
                    return
                end

                local penetrating = IsValid(self:GetPhysicsObject()) and self:GetPhysicsObject():IsPenetrating() or false
                local somebodyTooNear = false
                for key, ent in ipairs(ents.FindInSphere(self:GetPos(), maxBounds * 2)) do
                    if not (ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot()) or self:GetPos():DistToSqr(ent:GetPos()) > (maxBounds * maxBounds * 1.12) then continue end
                    if ent ~= self and self:GetPossessor() ~= ent and ent:GetSolid() ~= SOLID_NONE then
                        somebodyTooNear = true
                        break
                    end
                end

                if not penetrating and not somebodyTooNear then
                    self:SetCollisionGroup(COLLISION_GROUP_NPC)
                    timer.Remove("DBD_Survivor_CheckCollisions(" .. class .. "[" .. id .. "])")
                end
            end)
        end)
    end

    function ENT:UpdateMovementAnimations()

        -- Locker hiding: force closetidle while hidden
        if self.DBD_HidingState == "hiding" then
            self.GesturePrefix = nil
            self.IdleAnimation = "closetidle"
            self.WalkAnimation = "closetidle"
            self.RunAnimation = "closetidle"
            return
        end

        -- Hatch escape: force the fall animation so DrGBase doesn't override it.
        if self.DBD_EscapingHatch then
            local fallSeq = self.DBD_HatchFallSequence or "Fall"
            self.GesturePrefix = nil
            self.IdleAnimation = fallSeq
            self.WalkAnimation = fallSeq
            self.RunAnimation = fallSeq
            self.JumpAnimation = fallSeq
            return
        end

        -- Gestures
        if self:IsOnGround() and not self:IsInAction() and self.HealthState ~= "dying" and (self:GetNWBool("DBDArtist_Swarmed", false) or self:IsOnFire()) then
            if not self:IsPlayingGestureSequence(self:LookupSequence("K26FightCrowLoopGesture")) then self:PlayGesture("K26FightCrowLoopGesture") end
        elseif self:IsOnGround() and not self:IsInAction() and self.HealthState == "injured" and self:GetNWBool("DBDNem_Contaminated", false) then
            if not self:IsPlayingGestureSequence(self:LookupSequence("K24ContaminationIdleGesture")) then self:PlayGesture("K24ContaminationIdleGesture") end
        else
            -- Reset gestures
            self:RemoveLayer(self:FindGestureSequenceLayer(self:LookupSequence("K26FightCrowLoopGesture")))
            self:RemoveLayer(self:FindGestureSequenceLayer(self:LookupSequence("K24ContaminationIdleGesture")))
        end

        -- Trapped animation
        if self:GetNWBool("dbdtrapper_trapped", false) then
            self.GesturePrefix = nil
            if self.IdleAnimation ~= "K01BearTrapIdle" then
                self:ScreamDownSound()
                self:Custom_PlaySequence("K01BearTrapCatch", 1, 0)
            end

            if self:GetSequence() == self:LookupSequence("K01BearTrapIdle") and self:GetCycle() > 0.5 and self:GetCycle() <= 0.51 then self:EffortHardSound() end
            self.IdleAnimation = "K01BearTrapIdle"
            self.WalkAnimation = "K01BearTrapIdle"
            self.RunAnimation = "K01BearTrapIdle"
            return
        end

        -- Thrown animation
        if self.Thrown then
            local mins, maxs = self:GetCollisionBounds() maxs.z = 45
            local traceThrown = util.TraceHull({
                start = self:GetPos() - self:GetForward() * maxs.x + self:GetUp() * 25,
                endpos = self:GetPos() - self:GetForward() * maxs.x * 4.5 + self:GetUp() * 25,
                mins = mins,
                maxs = maxs,
                mask = MASK_NPCSOLID,
                collisiongroup = COLLISION_GROUP_NPC,
                filter = self,
            })

            if self:IsOnGround() then
                -- If we land on a ground
                self:ReactInCoroutine(function(self)
                    self.Thrown = false
                    self:EmitSound("physics/body/body_medium_impact_soft"..math.random(1, 7)..".wav", 75, 100, 1, CHAN_BODY, SND_SHOULDPAUSE, 0)
                    self:Custom_PlaySequence("K29ThrownBackup", 1, 0)
                    self.JumpAnimation = ACT_JUMP
                    self.ThrowInflictor = NULL
                end)
                return
            elseif traceThrown.Hit then
                -- If we hit an obstacle
                local oldVelocity = self:GetVelocity()
                self:SetVelocity(vector_origin + self:GetUp() * physenv.GetGravity().z)
                
                self:ReactInCoroutine(function(self)
                    self.Thrown = false
                    if not self.ThrowDamaged then
                        if IsValid(self.ThrowInflictor) and self.ThrowInflictor:GetClass() == "npc_drg_dbdmastermind" then
                            self:TakeDamage(self.ThrowInflictor.ThrowDamage, self.ThrowInflictor, self)
                        else
                            self:TakeDamage(25, game.GetWorld(), game.GetWorld())
                        end
                        
                        if IsValid(traceThrown.Entity) then
                            local dmg = DamageInfo()
                            if IsValid(self.ThrowInflictor) and self.ThrowInflictor:GetClass() == "npc_drg_dbdmastermind" then
                                dmg:SetDamage(self.ThrowInflictor.ColDamage)
                                dmg:SetAttacker(self.ThrowInflictor)
                            else
                                dmg:SetDamage(25)
                                dmg:SetAttacker(game.GetWorld())
                            end
                            dmg:SetDamageForce(oldVelocity)
                            dmg:SetDamagePosition(traceThrown.HitPos)
                            dmg:SetDamageType(DMG_CRUSH)
                            dmg:SetInflictor(self)
                            traceThrown.Entity:TakeDamageInfo(dmg)
                        end
                        
                        if not self:GetNW2Bool("DrGBaseDown", false) then
                            self.ThrowInflictor = NULL
                            util.Decal("Blood", self:WorldSpaceCenter(), traceThrown.HitPos - self:GetForward() * DBD_RANGE_METER, self)
                            self:EmitSound("physics/body/body_medium_impact_hard"..math.random(1, 6)..".wav", 75, 100, 1, CHAN_BODY, SND_SHOULDPAUSE, 0)
                            self:Custom_PlaySequence("K29ThrownHit", 1, 0)
                            debugoverlay.Box(traceThrown.HitPos, mins, maxs, 3, Color(255, 255, 255, 0))
                        end

                        self.JumpAnimation = ACT_JUMP
                        self.ThrowDamaged = true
                    end
                    
                end)
                return
            else
                -- If we are still in the air
                self.GesturePrefix = nil
                self.IdleAnimation = "K29ThrownLoop"
                self.WalkAnimation = "K29ThrownLoop"
                self.RunAnimation = "K29ThrownLoop"
                self.JumpAnimation = "K29ThrownLoop"
                return
            end
        end

        -- Harpooned animation
        if self:GetNWInt("DBDPenalized", 0) then
            local harpooned = false
            local harpoon = NULL
            for key, ent in ipairs(ents.FindInSphere(self:WorldSpaceCenter(), 14)) do
                if ent:GetClass() == "obj_dbd_harpoon" then
                    harpooned = true
                    harpoon = ent
                    break
                end
            end

            if harpooned and not (self.HealthState == "dying" or self.HealthState == "dead") then
                if self.IdleAnimation ~= "K19HarpoonIdle" then self:AddGestureSequence(self:LookupSequence("K19HarpoonCatch")) end
                self.GesturePrefix = nil
                self.IdleAnimation = "K19HarpoonIdle"
                self.WalkAnimation = "K19HarpoonWalk"
                self.RunAnimation = "K19HarpoonRun"
                if IsValid(harpoon.Owner) and self.CurrentAction == "harpooned" then
                    self:FaceTowards(harpoon.Owner)
                    self:PossessionLockOn(harpoon.Owner)
                end
                return
            else
                if self.IdleAnimation == "K19HarpoonIdle" and not (self.HealthState == "dying" or self.HealthState == "dead") then
                    self:AddGestureSequence(self:LookupSequence("K19HarpoonEscape"))
                    if self:GetNWInt("DBDPenalized", 0) then
                        self:SetNWInt("DBDPenalized", 0)
                        self:PossessionLockOn(nil)
                    end
                end
            end
        end

        -- Healing animation
        if not self:IsMoving() then
            if self.Healing then
                self.GesturePrefix = nil
                if IsValid(self.ObjectiveEnt) and self.ObjectiveEnt.HealthState == "dying" then
                    self.IdleAnimation = "HealingCrawlingCamper"
                    self.WalkAnimation = "HealingCrawlingCamper"
                    self.RunAnimation = "HealingCrawlingCamper"
                else
                    self.IdleAnimation = "HealingCamper"
                    self.WalkAnimation = "HealingCamper"
                    self.RunAnimation = "HealingCamper"
                end
                return
            elseif self.BeingHealed and self.HealthState ~= "dying" then
                self.GesturePrefix = nil
                self.IdleAnimation = "BeingHealed"
                self.WalkAnimation = "BeingHealed"
                self.RunAnimation = "BeingHealed"
                return
            end
        end

        -- Madness animation
        if (self:IsOnFire() or self:GetNWBool("docmadness", 0) > 200) and self.HealthState == "healthy" then
            if not self:IsCrouching() then
                self.GesturePrefix = ""
                self.IdleAnimation = "K07TreatIdle"
                self.WalkAnimation = "K07TreatWalk"
                self.RunAnimation = "K07TreatRun"
            else
                self.GesturePrefix = "Crouch"
                self.IdleAnimation = "K07TreatCrouchIdle"
                self.WalkAnimation = "CrouchWalk"
                self.RunAnimation = "CrouchWalk"
            end
            return
        end

        -- Movement animation
        if self.HealthState == "dying" then
            self.GesturePrefix = nil
            self.IdleAnimation = "CrawlingIdle"
            self.WalkAnimation = "Crawling"
            self.RunAnimation = "Crawling"
        elseif self.HealthState == "healthy" and not self:IsCrouching() then
            self.GesturePrefix = ""
            if not self:IsPossessed() and self:IsAIDisabled() then
                local class = self:GetClass()
                self.IdleAnimation = "IdlePose"
                if class == "npc_drg_dbd_s42_aestri" then self.IdleAnimation = "IdlePoseF" end
                if class == "npc_drg_dbd_s42_baermar" then self.IdleAnimation = "IdlePoseM" end
            elseif not string.find(self:GetSequenceName(self:GetSequence()), "PoseInter") then
                self.IdleAnimation = ACT_IDLE
            end

            self.WalkAnimation = ACT_WALK
            self.RunAnimation = ACT_RUN
            self:IdlePoseInterrupt()
        elseif self.HealthState == "healthy" and self:IsCrouching() then
            self.GesturePrefix = "Crouch"
            self.IdleAnimation = ACT_CROUCHIDLE
            self.WalkAnimation = ACT_CROUCH
            self.RunAnimation = ACT_CROUCH
        elseif self.HealthState == "injured" and not self:IsCrouching() then
            self.GesturePrefix = "Injured"
            self.IdleAnimation = ACT_IDLE_HURT
            self.WalkAnimation = ACT_WALK_HURT
            self.RunAnimation = ACT_RUN_HURT
        elseif self.HealthState == "injured" and self:IsCrouching() then
            self.GesturePrefix = "InjuredCrouch"
            self.IdleAnimation = ACT_CROUCHIDLE_AGITATED
            self.WalkAnimation = ACT_WALK_CROUCH
            self.RunAnimation = ACT_WALK_CROUCH
        end

        self.ClimbUpAnimation = self.WalkAnimation
        self.ClimbDownAnimation = self.WalkAnimation
    end

    function ENT:IdlePoseInterrupt()
        if not (self.HealthState == "healthy" and not self:IsCrouching() and not self:IsInAction() and not self:IsPossessed() and self:IsAIDisabled() and self:IsOnGround()) and string.find(self.IdleAnimation, "IdlePose") then
            self:SetCycle(1)
            return
        end

        if self.IdleInterruptCD == 0 then
            self.IdleInterruptCD = CurTime() + math.random(30, 45)
            return
        end

        if string.find(self.IdleAnimation, "IdlePose") and CurTime() > self.IdleInterruptCD and self:GetCycle() < 0.01 and math.random(1, 100) <= 5 then
            self.IdleInterruptCD = CurTime() + math.random(30, 45)
            local interrupts = {"IdlePoseInterupt", "IdlePoseInterupt1", "IdlePoseInterupt2", "IdlePoseInterupt3", "IdlePoseInterrupt", "IdlePoseInterrupt1", "IdlePoseInterrupt2", "IdlePoseInterrupt3",}
            local sequences = {}
            for id, interrupt in ipairs(interrupts) do
                interrupt = self:LookupSequence(interrupt)
                if interrupt ~= -1 then table.insert(sequences, interrupt) end
            end

            local class = self:GetClass()
            if class == "npc_drg_dbd_s42_aestri" then sequences = {"IdlePoseInterruptF1", "IdlePoseInterruptF2"} end
            if class == "npc_drg_dbd_s42_baermar" then sequences = {"IdlePoseInterruptM1", "IdlePoseInterruptM2"} end
            local selectedSequence = table.Random(sequences)
            self:Custom_PlaySequence(selectedSequence, 1, 0)
            timer.Simple(self:SequenceDuration(selectedSequence) + 0.1, function() if self:IsValid() and string.find(self.IdleAnimation, "IdlePose") then self:SetCycle(0) end end)
        end
    end

    function ENT:PlayGesture(gesture, override)
        if self:IsInAction() and not override then return end
        self:ReactInCoroutine(function(self)
            local sequenceID, duration = self:LookupSequence(gesture)
            if sequenceID == -1 or sequenceID == nil then return end
            if isstring(gesture) then
                local prevLayerID = self:IsPlayingGestureSequence(sequenceID)
                if prevLayerID then
                    self.GestureLayers[sequenceID] = nil
                    self:SetLayerWeight(prevLayerID, 0)
                    self:RemoveLayer(prevLayerID)
                end

                local newLayerID = self:AddGestureSequence(sequenceID, false)
                self.GestureLayers[sequenceID] = newLayerID
                timer.Simple(duration, function()
                    if self:IsValid() and self.GestureLayers[sequenceID] then
                        self:RemoveLayer(self.GestureLayers[sequenceID])
                        self.GestureLayers[sequenceID] = nil
                    end
                end)
            elseif isnumber(gesture) then
                if self:IsPlayingGesture(gesture) then self:RemoveGesture(gesture) end
                self:AddGesture(gesture, false)
                timer.Simple(duration, function() if self:IsValid() and gesture then self:RemoveGesture(gesture) end end)
            end
        end)
    end

    function ENT:IsPlayingGestureSequence(sequenceID)
        local prevLayerID = self.GestureLayers[sequenceID]
        return prevLayerID
    end

    function ENT:LeaveBloodTrail()
        if self.CurrentAction == "mori" then return end
        local bloodyStates = {
            ["injured"] = true,
            ["dying"] = true,
        }

        if self.BloodTrail and CurTime() > self.BloodTrailCD and bloodyStates[self.HealthState] then
            util.Decal("Blood", self:GetPos(), self:GetPos() - self:GetUp() * DBD_RANGE_METER * 32, self)
            self.BloodTrailCD = CurTime() + 1
        end
    end

    function ENT:GiveHitBoost()
        self:ResetMovementSpeed()

        local bonus = 0 -- Additional hit boost time in case we're stuck in some action
        if IsValid(self.ThrowInflictor) then bonus = self:SequenceDuration(self:LookupSequence("K29ThrownHit")) end

        self.HitBoostEnd = CurTime() + self.HitBoostTime + bonus
        self.RunSpeed = self.DefaultRunSpeed * self.HitBoostMultiplier
        self.WalkSpeed = self.DefaultWalkSpeed * self.HitBoostMultiplier
        self:DoTemporaryNoCollision(self.HitBoostTime + bonus, function() self:ResetMovementSpeed() end)
    end

    function ENT:ResetMovementSpeed()
        if self.HealthState == "dying" then
            self.WalkSpeed = self.DefaultCrawlSpeed
            self.RunSpeed = self.DefaultCrawlSpeed
        elseif self:IsCrouching() then
            self.WalkSpeed = self.DefaultCrouchSpeed
            self.RunSpeed = self.DefaultCrouchSpeed
        else
            self.WalkSpeed = self.DefaultWalkSpeed
            self.RunSpeed = self.DefaultRunSpeed
        end
    end

    function ENT:Custom_PlaySequence(anim, playback, type)
        if type == 1 then
            self:ReactInCoroutine(function(self) self:PlaySequenceAndMove(anim, playback) end)
        elseif type == 2 then
            self:ReactInCoroutine(function(self) self:PlaySequenceAndMoveAbsolute(anim, playback) end)
        else
            self:ReactInCoroutine(function(self) self:PlaySequenceAndWait(anim, playback) end)
        end
    end

    function ENT:IsInFallStagger()
        return CurTime() < self.FallStaggerEnd
    end

    function ENT:IsHitBoosted()
        return CurTime() < self.HitBoostEnd
    end

    function ENT:SetCustomBodygroups()
        -- Function to change model or bodygroups for each specific survivor
    end
else -- [[ CLIENT SECTION ]] --
end
