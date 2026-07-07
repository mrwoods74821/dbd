-- Survivor's AI Setup
if SERVER then
    function ENT:HandleEnemy()
        local enemy = self:GetEnemy()
        local relationship = self:GetRelationship(enemy)
        if relationship == D_HT then
            -- Bully squad update required
            local visible = self:Visible(enemy)
            if not self:IsInRange(enemy, self.ReachEnemyRange) or not visible then
                if not self:OnChaseEnemy(enemy) and self:FollowPath(enemy) == "unreachable" then self:OnEnemyUnreachable(enemy) end
            elseif self:IsInRange(enemy, self.AvoidEnemyRange) and visible and not self:IsInRange(enemy, self.MeleeAttackRange) then
                if not self:OnAvoidEnemy(enemy) then self:FollowPath(self:GetPos():DrG_Away(enemy:GetPos())) end
            elseif not self:OnIdleEnemy(enemy) then
                self:FaceTowards(enemy)
            end

            if IsValid(enemy) and self:Visible(enemy) then self:AttackEntity(enemy) end
        elseif relationship == D_FR then
            local visible = self:Visible(enemy)
            if self:IsInRange(enemy, self.AvoidAfraidOfRange) and visible then
                if not self:OnAvoidAfraidOf(enemy) and self:GetRangeSquaredTo(enemy:GetPos()) > DBD_RANGE_METER * DBD_RANGE_METER * 3 * 3 then
                    local escapePos = self:GetPos():DrG_Away(enemy:GetPos())
                    if self:GetRangeSquaredTo(escapePos) > DBD_RANGE_METER * DBD_RANGE_METER * 4 * 4 or util.IsInWorld(escapePos) then self:FollowPath(escapePos) end
                end
            elseif not self:OnIdleAfraidOf(enemy) then
                if self.HealthState == "dying" then self:LoseEntity(self:GetEnemy()) end
            end

            if IsValid(enemy) and self:Visible(enemy) then self:AttackEntity(enemy) end
        elseif relationship == D_LI then
            self:OnAllyEnemy(enemy)
        elseif relationship == D_NU then
            self:OnNeutralEnemy(enemy)
        end
    end

    function ENT:OnChaseEnemy(enemy)
    end

    function ENT:OnEnemyUnreachable(enemy)
    end

    function ENT:OnAvoidEnemy(enemy)
    end

    function ENT:OnIdleEnemy(enemy)
    end

    function ENT:OnAvoidAfraidOf(enemy)
        -- if true then return self:AI_HandleAvoidEnemy(enemy) end
        if self.HealthState == "dying" then return false end
        -- Checking if we could be stuck in dead end
        local escapeStatus = ""
        local isDeadEnd = false
        local survivorPos = self:GetPos()
        local enemyPos = enemy:GetPos()
        local escapePos = survivorPos:DrG_Away(enemyPos) + self:GetUp() * 16
        local rangeToEnemy = self:GetRangeSquaredTo(enemyPos)
        local traceWorld = util.TraceLine({
            start = survivorPos + self:GetUp() * 16,
            endpos = escapePos,
            mask = MASK_SOLID_BRUSHONLY,
            collisiongroup = COLLISION_GROUP_PLAYER,
        })

        -- If we have a proper destination
        if (not traceWorld.Hit or self.PotentialEscapePos == NULL and CurTime() > self.InDeadEndTime) and CurTime() > self.LeavingDeadEndTime then
            escapeStatus = "Escaping!"
            if self.PotentialEscapePos ~= NULL then self.PotentialEscapePos = NULL end
            if self:GetVelocity():IsZero() then
                self.InDeadEndTime = CurTime() + math.random(1, 2)
            else
                local extraTime = 1.5
                local neededTime = self:GetRangeSquaredTo(escapePos) / (DBD_RANGE_METER * DBD_RANGE_METER * 2 * 2)
                self.InDeadEndTime = CurTime() + neededTime * extraTime
            end
            -- If our destination behind some obstacle
        elseif (rangeToEnemy > DBD_RANGE_METER * DBD_RANGE_METER * 16 * 16 and CurTime() > self.PotentialEscapeCD or CurTime() < self.InDeadEndTime) and (CurTime() > self.LeavingDeadEndTime or CurTime() < self.LeavingDeadEndCD) then
            if self:GetVelocity():IsZero() and self.InDeadEndTime > CurTime() + 2 then self.InDeadEndTime = CurTime() + 2 end
            if CurTime() < self.InDeadEndTime then
                escapeStatus = "Possible Escape? " .. math.Round(self.InDeadEndTime - CurTime(), 2) .. "s"
            else
                escapeStatus = "Hiding Spot? " .. math.Round((rangeToEnemy - DBD_RANGE_METER * DBD_RANGE_METER * 16 * 16) / DBD_RANGE_METER / DBD_RANGE_METER, 2) .. "% away from enemy"
            end

            -- Try locate possible escape pos
            local sideOffsetUpDown = (-4 + math.random(-4, 0)) * math.min(1 / (self.InDeadEndTime - CurTime()), 1)
            local sideOffsetLeftRight = (-4 + math.random(-4, 0)) * math.min(1 / (self.InDeadEndTime - CurTime()), 1)
            if math.random(0, 1) == 1 then sideOffsetUpDown = (4 + math.random(0, 4)) * math.min(1 / (self.InDeadEndTime - CurTime()), 1) end
            if math.random(0, 1) == 1 then sideOffsetLeftRight = (6 + math.random(0, 4)) * math.min(1 / (self.InDeadEndTime - CurTime()), 1) end
            if self.PotentialEscapePos ~= NULL and not self:IsInRange(self.PotentialEscapePos, DBD_RANGE_METER * 3) and CurTime() >= self.LeavingDeadEndCD then
                escapePos = self.PotentialEscapePos
            elseif CurTime() > self.PotentialEscapeCD then
                self.PotentialEscapeCD = CurTime() + 0.25
                local potentialPos = escapePos + self:GetForward() * DBD_RANGE_METER * math.random(4, 10) + self:GetUp() * DBD_RANGE_METER * sideOffsetUpDown + self:GetRight() * DBD_RANGE_METER * sideOffsetLeftRight
                local nearNavmesh = navmesh.GetNearestNavArea(potentialPos, true, DBD_RANGE_METER * 16, false, true)
                debugoverlay.Text(potentialPos, "?", 3, false)
                if IsValid(nearNavmesh) then
                    escapePos = nearNavmesh:GetClosestPointOnArea(escapePos)
                    local neededTime = self:GetRangeSquaredTo(escapePos) / DBD_RANGE_METER / DBD_RANGE_METER / 2 / 2
                    self.PotentialEscapePos = escapePos
                    if not self:IsInRange(self.PotentialEscapePos, DBD_RANGE_METER * 3) then self.InDeadEndTime = CurTime() + neededTime / 2 end
                    debugoverlay.Line(potentialPos, self.PotentialEscapePos, 3, Color(255, 0, 255), true)
                end
            end
            -- If we can't reach destination for too long
        elseif self.PotentialEscapePos ~= NULL then
            escapeStatus = "Leaving Dead End!" .. math.Round(self.LeavingDeadEndTime - CurTime(), 2) .. "s"
            isDeadEnd = true
            if CurTime() > self.LeavingDeadEndTime then
                self.LeavingDeadEndTime = CurTime() + math.random(2, 3) + 0.1 * math.random(0, 10)
                self.LeavingDeadEndCD = self.LeavingDeadEndTime + 2
                self.DeadEndPos = escapePos:DrG_Away(enemyPos) + self:GetRight() * DBD_RANGE_METER * math.random(-4, 4)
            end

            escapePos = survivorPos:DrG_Away(self.DeadEndPos)
        end

        if not isDeadEnd and rangeToEnemy < DBD_RANGE_METER * DBD_RANGE_METER and self:IsInRange(escapePos, DBD_RANGE_METER) then
            escapeStatus = "Enemy too close!"
            local range = 52.5
            local maxs = Vector(10, 10, 10)
            local mins = Vector(-10, -10, -10)
            local color1 = color_white
            color1["a"] = 0
            local color2 = color_white
            color2["a"] = 0
            local traceRight = util.TraceHull({
                start = survivorPos + self:OBBCenter(),
                endpos = survivorPos + self:OBBCenter() + self:GetRight() * range,
                maxs = maxs,
                mins = mins,
                filter = self,
                collisiongroup = self:GetCollisionGroup(),
            })

            local traceLeft = util.TraceHull({
                start = survivorPos + self:OBBCenter(),
                endpos = survivorPos + self:OBBCenter() + self:GetRight() * -range,
                maxs = maxs,
                mins = mins,
                filter = self,
                collisiongroup = self:GetCollisionGroup(),
            })

            if traceRight.Hit then
                color1 = {
                    ["r"] = 255,
                    ["g"] = 64,
                    ["b"] = 64,
                    ["a"] = 128
                }
            end

            if traceLeft.Hit then
                color2 = {
                    ["r"] = 255,
                    ["g"] = 64,
                    ["b"] = 64,
                    ["a"] = 128
                }
            end

            debugoverlay.Text(survivorPos, escapeStatus, 0.05, false)
            debugoverlay.Box(traceRight.HitPos, mins * math.max(traceRight.Fraction, 0.1), maxs * math.max(traceRight.Fraction, 0.1), 0.15, color1)
            debugoverlay.Box(traceLeft.HitPos, mins * math.max(traceLeft.Fraction, 0.1), maxs * math.max(traceLeft.Fraction, 0.1), 0.15, color2)
            if traceRight.Fraction > traceLeft.Fraction then
                self:FaceTowards(traceRight.HitPos)
            elseif traceRight.Fraction < traceLeft.Fraction then
                self:FaceTowards(traceLeft.HitPos)
            end

            self:MoveForward()
            return true
        end

        if not self:IsInRange(escapePos, DBD_RANGE_METER * 2) or util.IsInWorld(escapePos) or isDeadEnd then
            if (isDeadEnd or not isDeadEnd and self.PotentialEscapePos ~= NULL) and self:IsInRange(escapePos, DBD_RANGE_METER * 2) then
                self:FaceTowards(escapePos)
                self:MoveForward()
            else
                self:FollowPath(escapePos)
            end
        end

        debugoverlay.Text(escapePos, escapeStatus, 0.05, false)
        debugoverlay.Sphere(escapePos, 5, 0.15, Color(255, 0, 255), true)
        -- Hide (crouch) from enemy
        if IsValid(enemy) and (enemy:IsNPC() or enemy.IsDrGNextbot) and IsValid(enemy:GetEnemy()) and enemy:GetEnemy() ~= self and not self:IsInRange(enemyPos, DBD_RANGE_METER * 16) then
            local eyepos = enemy:EyePos()
            local filter = {}
            for k, ent in ipairs(ents.GetAll()) do
                if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then table.insert(filter, #filter, ent) end
            end

            local traceUp = util.TraceLine({
                start = eyepos,
                endpos = survivorPos + self:GetUp() * 0.75 * self.CollisionBounds,
                filter = filter
            })

            local traceDown = util.TraceLine({
                start = eyepos,
                endpos = survivorPos + self:GetUp() * 0.25 * self.CollisionBounds,
                filter = filter
            })

            if not traceUp.Hit and traceDown.Hit then
                self.Crouching = true
            else
                self.Crouching = false
            end
        elseif self.Crouching or self:GetEnemy() == NULL then
            self.Crouching = false
        end
        return true
    end

    local function AI_IsInDeadEnd(self)
        return CurTime() > self.InDeadEndTime
    end

    local function AI_IsLeavingDeadEnd(self)
        return CurTime() < self.LeavingDeadEndTime
    end

    function ENT:AI_HandleAvoidEnemy(enemy)
        if self.HealthState == "dying" then return false end
        -- Checking if we could be stuck in dead end
        local escapeStatus = ""
        local isDeadEnd = false
        local survivorPos = self:GetPos()
        local enemyPos = enemy:GetPos()
        local escapePos = survivorPos:DrG_Away(enemyPos) + self:GetUp() * 16
        local rangeToEnemy = self:GetRangeSquaredTo(enemyPos)
        local traceWorld = util.TraceLine({
            start = survivorPos + self:GetUp() * 16,
            endpos = escapePos,
            mask = MASK_SOLID_BRUSHONLY,
            collisiongroup = COLLISION_GROUP_PLAYER,
        })

        -- If we have a proper destination
        if (not traceWorld.Hit or self.PotentialEscapePos == NULL and CurTime() > self.InDeadEndTime) and CurTime() > self.LeavingDeadEndTime then
            escapeStatus = "Escaping!"
            if self.PotentialEscapePos ~= NULL then self.PotentialEscapePos = NULL end
            if self:GetVelocity():IsZero() then
                self.InDeadEndTime = CurTime() + math.random(1, 2)
            else
                local extraTime = 1.5
                local neededTime = self:GetRangeSquaredTo(escapePos) / (DBD_RANGE_METER * DBD_RANGE_METER * 2 * 2)
                self.InDeadEndTime = CurTime() + neededTime * extraTime
            end
            -- If our destination behind some obstacle
        elseif (rangeToEnemy > DBD_RANGE_METER * DBD_RANGE_METER * 16 * 16 and CurTime() > self.PotentialEscapeCD or CurTime() < self.InDeadEndTime) and (CurTime() > self.LeavingDeadEndTime or CurTime() < self.LeavingDeadEndCD) then
            if self:GetVelocity():IsZero() and self.InDeadEndTime > CurTime() + 2 then self.InDeadEndTime = CurTime() + 2 end
            if CurTime() < self.InDeadEndTime then
                escapeStatus = "Possible Escape? " .. math.Round(self.InDeadEndTime - CurTime(), 2) .. "s"
            else
                escapeStatus = "Hiding Spot? " .. math.Round((rangeToEnemy - DBD_RANGE_METER * DBD_RANGE_METER * 16 * 16) / DBD_RANGE_METER / DBD_RANGE_METER, 2) .. "% away from enemy"
            end

            -- Try locate possible escape pos
            local sideOffsetUpDown = (-4 + math.random(-4, 0)) * math.min(1 / (self.InDeadEndTime - CurTime()), 1)
            local sideOffsetLeftRight = (-4 + math.random(-4, 0)) * math.min(1 / (self.InDeadEndTime - CurTime()), 1)
            if math.random(0, 1) == 1 then sideOffsetUpDown = (4 + math.random(0, 4)) * math.min(1 / (self.InDeadEndTime - CurTime()), 1) end
            if math.random(0, 1) == 1 then sideOffsetLeftRight = (6 + math.random(0, 4)) * math.min(1 / (self.InDeadEndTime - CurTime()), 1) end
            if self.PotentialEscapePos ~= NULL and not self:IsInRange(self.PotentialEscapePos, DBD_RANGE_METER * 3) and CurTime() >= self.LeavingDeadEndCD then
                escapePos = self.PotentialEscapePos
            elseif CurTime() > self.PotentialEscapeCD then
                self.PotentialEscapeCD = CurTime() + 0.25
                local potentialPos = escapePos + self:GetForward() * DBD_RANGE_METER * math.random(4, 10) + self:GetUp() * DBD_RANGE_METER * sideOffsetUpDown + self:GetRight() * DBD_RANGE_METER * sideOffsetLeftRight
                local nearNavmesh = navmesh.GetNearestNavArea(potentialPos, true, DBD_RANGE_METER * 16, false, true)
                debugoverlay.Text(potentialPos, "?", 3, false)
                if IsValid(nearNavmesh) then
                    escapePos = nearNavmesh:GetClosestPointOnArea(escapePos)
                    local neededTime = self:GetRangeSquaredTo(escapePos) / DBD_RANGE_METER / DBD_RANGE_METER / 2 / 2
                    self.PotentialEscapePos = escapePos
                    if not self:IsInRange(self.PotentialEscapePos, DBD_RANGE_METER * 3) then self.InDeadEndTime = CurTime() + neededTime / 2 end
                    debugoverlay.Line(potentialPos, self.PotentialEscapePos, 3, Color(255, 0, 255), true)
                end
            end
            -- If we can't reach destination for too long
        elseif self.PotentialEscapePos ~= NULL then
            escapeStatus = "Leaving Dead End!" .. math.Round(self.LeavingDeadEndTime - CurTime(), 2) .. "s"
            isDeadEnd = true
            if CurTime() > self.LeavingDeadEndTime then
                self.LeavingDeadEndTime = CurTime() + math.random(2, 3) + 0.1 * math.random(0, 10)
                self.LeavingDeadEndCD = self.LeavingDeadEndTime + 2
                self.DeadEndPos = escapePos:DrG_Away(enemyPos) + self:GetRight() * DBD_RANGE_METER * math.random(-4, 4)
            end

            escapePos = survivorPos:DrG_Away(self.DeadEndPos)
        end

        if not isDeadEnd and rangeToEnemy < DBD_RANGE_METER * DBD_RANGE_METER and self:IsInRange(escapePos, DBD_RANGE_METER) then
            escapeStatus = "Enemy too close!"
            local range = 52.5
            local maxs = Vector(10, 10, 10)
            local mins = Vector(-10, -10, -10)
            local color1 = color_white
            color1["a"] = 0
            local color2 = color_white
            color2["a"] = 0
            local traceRight = util.TraceHull({
                start = survivorPos + self:OBBCenter(),
                endpos = survivorPos + self:OBBCenter() + self:GetRight() * range,
                maxs = maxs,
                mins = mins,
                filter = self,
                collisiongroup = self:GetCollisionGroup(),
            })

            local traceLeft = util.TraceHull({
                start = survivorPos + self:OBBCenter(),
                endpos = survivorPos + self:OBBCenter() + self:GetRight() * -range,
                maxs = maxs,
                mins = mins,
                filter = self,
                collisiongroup = self:GetCollisionGroup(),
            })

            if traceRight.Hit then
                color1 = {
                    ["r"] = 255,
                    ["g"] = 64,
                    ["b"] = 64,
                    ["a"] = 128
                }
            end

            if traceLeft.Hit then
                color2 = {
                    ["r"] = 255,
                    ["g"] = 64,
                    ["b"] = 64,
                    ["a"] = 128
                }
            end

            debugoverlay.Text(survivorPos, escapeStatus, 0.05, false)
            debugoverlay.Box(traceRight.HitPos, mins * math.max(traceRight.Fraction, 0.1), maxs * math.max(traceRight.Fraction, 0.1), 0.15, color1)
            debugoverlay.Box(traceLeft.HitPos, mins * math.max(traceLeft.Fraction, 0.1), maxs * math.max(traceLeft.Fraction, 0.1), 0.15, color2)
            if traceRight.Fraction > traceLeft.Fraction then
                self:FaceTowards(traceRight.HitPos)
            elseif traceRight.Fraction < traceLeft.Fraction then
                self:FaceTowards(traceLeft.HitPos)
            end

            self:MoveForward()
            return true
        end

        if not self:IsInRange(escapePos, DBD_RANGE_METER * 2) or util.IsInWorld(escapePos) or isDeadEnd then
            if (isDeadEnd or not isDeadEnd and self.PotentialEscapePos ~= NULL) and self:IsInRange(escapePos, DBD_RANGE_METER * 2) then
                self:FaceTowards(escapePos)
                self:MoveForward()
            else
                self:FollowPath(escapePos)
            end
        end

        debugoverlay.Text(escapePos, escapeStatus, 0.05, false)
        debugoverlay.Sphere(escapePos, 5, 0.15, Color(255, 0, 255), true)
        return true
    end

    function ENT:OnIdleAfraidOf(enemy)

        if self.HealthState == "dying" then return false end
        if (
            enemy.IsDrGNextbot and enemy:IsPossessed() or
            isfunction(enemy.GetEnemy) and (
                enemy:GetEnemy() == self or
                self:IsInRange(enemy:GetEnemy(), DBD_RANGE_METER * 20)
            ) or
            self:IsInRange(enemy, DBD_RANGE_METER * 20) or
            self:IsInSight(enemy)
        ) then

            if self:GetVelocity():IsZero() and self.RandomRetreatCD > CurTime() + 1 then self.RandomRetreatCD = CurTime() + 1 end
            -- Finding random retreat position after losing line of sight
            if CurTime() > self.RandomRetreatCD then
                self.RandomRetreatCD = CurTime() + 3
                self.RandomRetreatPos = (self:GetPos() + self:GetRight() * math.random(DBD_RANGE_METER * -8, DBD_RANGE_METER * 8)):DrG_Away(enemy:GetPos())
                local nearNavmesh = navmesh.GetNearestNavArea(self.RandomRetreatPos, true, DBD_RANGE_METER * 16, false, true)
                if self.PotentialEscapePos ~= NULL then
                    self.RandomRetreatPos = self.PotentialEscapePos
                    self.PotentialEscapePos = NULL
                elseif IsValid(nearNavmesh) then
                    self.RandomRetreatPos = nearNavmesh:GetClosestPointOnArea(self.RandomRetreatPos)
                end
            elseif self:GetRangeSquaredTo(self.RandomRetreatPos) < DBD_RANGE_METER * DBD_RANGE_METER * 3 * 3 then
                self.PotentialEscapePos = NULL
                self.RandomRetreatCD = CurTime() + 3
                self.RandomRetreatPos = (self:GetPos() + self:GetRight() * math.random(DBD_RANGE_METER * -3, DBD_RANGE_METER * 3)):DrG_Away(enemy:GetPos())
                local nearNavmesh = navmesh.GetNearestNavArea(self.RandomRetreatPos, true, DBD_RANGE_METER * 16, false, true)
                if IsValid(nearNavmesh) then self.RandomRetreatPos = nearNavmesh:GetClosestPointOnArea(self.RandomRetreatPos) end
            end
    
            debugoverlay.Text(self.RandomRetreatPos, string.Replace(self:GetClass(), "npc_drg_dbd_", "") .. "[" .. self:EntIndex() .. "]", 0.15, false)
            debugoverlay.Sphere(self.RandomRetreatPos, 10, 0.15, Color(0, 255, 0), true)
            if self:GetRangeSquaredTo(self.RandomRetreatPos) > DBD_RANGE_METER * DBD_RANGE_METER then self:FollowPath(self.RandomRetreatPos) end

        else

            self:LoseEntity(enemy)

        end

        -- Hide (crouch) from enemy
        if IsValid(enemy) and (enemy:IsNPC() or enemy.IsDrGNextbot) and IsValid(enemy:GetEnemy()) and enemy:GetEnemy() ~= self and not self:IsInRange(enemy:GetPos(), DBD_RANGE_METER * 16) then
            local eyepos = enemy:EyePos()
            local filter = {}
            for k, ent in ipairs(ents.GetAll()) do
                if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then table.insert(filter, #filter, ent) end
            end

            local traceUp = util.TraceLine({
                start = eyepos,
                endpos = self:GetPos() + self:GetUp() * 0.75 * self.CollisionBounds,
                filter = filter
            })

            local traceDown = util.TraceLine({
                start = eyepos,
                endpos = self:GetPos() + self:GetUp() * 0.25 * self.CollisionBounds,
                filter = filter
            })

            if not traceUp.Hit and traceDown.Hit then
                self.Crouching = true
            else
                self.Crouching = false
            end
        elseif self.Crouching or self:GetEnemy() == NULL then
            self.Crouching = false
        end
        return true

    end

    function ENT:UpdateAI()
		self:UpdateHostilesSight()
		self:UpdateEnemy()
        -- Make survivors notice each other
        if not self:IsPossessed() and self.AISpeakChance > 0 then
            self:UpdateAlliesSight()
        end
	end

    function ENT:OnSight(ent)
        -- Make survivors talk to each other
        if (
            ent:GetNWBool("DBD_IsSurvivor", false) and
            self.AISpeakChance > 0 and
            CurTime() > self.DialogueMenuCD + 10 and
            not self:HaveEnemy() and self:IsAbleToDialogue()
        ) then
            local chance = self.AISpeakChance - math.random(1, 100)
            if chance >= 0 then
                local delay = 0.01 * math.random(0, 200)
                timer.Simple(delay, function()
                    if not IsValid(self) then return end
                    if self:IsAbleToDialogue() then
                        self:PlayDialogue(self.DialoguesMenu)
                    end
                end)
            else
                self.DialogueMenuCD = CurTime()
            end
        end

        self:SpotEntity(ent)
	end

    function ENT:OnAllyEnemy(enemy)
    end

    function ENT:OnNeutralEnemy(enemy) --[[ Do nothing ]]
    end

    function ENT:OnSpotted(ent)
        if self:GetRelationship(ent) == D_HT or self:GetRelationship(ent) == D_FR then
            for i, surv in ipairs(ents.GetAll()) do
                if not surv:GetNWBool("DBD_IsSurvivor", false) then continue
                else surv:SpotEntity(ent) end
            end
        end
    end

    function ENT:OnAlert(ent, alerted)
    end

    function ENT:OnLastEnemy(old)
        self.SpotDuration = math.random(30, 60)
        self:SetSpotDuration(self.SpotDuration)
        if self.Crouching and self:CanUncrouch() then self.Crouching = false end
    end

    function ENT:OnNewEnemy(enemy)
        if self:IsInAction() or not self:IsInSight(enemy) or self:HasSpotted() then return end
        if self:AI_HasObjective() then self:AI_AbandonObjective() end
        if self.ChaseScream then
            timer.Simple(0.1 * math.random(1, 9), function()
                if not IsValid(self) or self.HealthState ~= "healthy" and self.HealthState ~= "injured" then return end
                self:ScreamShortSound(true)
                if self.ChaseScreamGesture then self:PlayGesture("ScreamGesture") end
            end)
        else
            self:PlayDialogue(self.DialoguesChase)
        end
    end

    --[[    Behave Update (+ CustomThink_AIEnabled)    ]]
    --
    function ENT:BehaveUpdate()
        if not self.BehaveThread then return end
        self:CustomThink_AIEnabled()
        if coroutine.status(self.BehaveThread) ~= "dead" then
            local ok, args = coroutine.resume(self.BehaveThread)
            if not ok then
                self.BehaveThread = nil
                if not self:OnError(args) then
                    ErrorNoHalt(self, " Error: ", args, "\n")
                else
                    self:BehaveStart()
                end
            end
        else
            self.BehaveThread = nil
        end
    end

    --[[    Custom Think (AI Enabled)    ]]
    --
    function ENT:CustomThink_AIEnabled()
        if not self:IsAIDisabled() then
            self:UseDoors()
            if not self:IsPossessed() then
                self:AI_UpdateRandomTargetToLookAt()
                self:AI_Vault()
                self:AI_HandleObjectives()
            end
        end
    end

    function ENT:AI_UpdateRandomTargetToLookAt()
        -- Players can look at random targets by themselves
        if self:IsPossessed() then return end
        -- Bots can look at targets only while being not really busy
        if self.HealthState ~= "healthy" and self.HealthState ~= "injured" or self:IsInAction() then
            self.RandomLookAtCD = CurTime() + math.random(5, 10)
            self.RandomLookAtTarget = NULL
            return
        end

        -- If we have an enemy (or when just spawned) we can't spare our priceless time looking at things
        if self:HaveEnemy() or self.RandomLookAtCD == 0 then
            self.RandomLookAtCD = CurTime() + math.random(5, 10)
            self.RandomLookAtTarget = NULL
            return
        end

        -- If we can look for new random target to look at
        if self.RandomLookAtTarget == NULL and CurTime() > self.RandomLookAtCD then
            self.RandomLookAtCD = CurTime() + math.random(1, 9) + 0.1 * math.random(0, 10)
            local targets = ents.FindInSphere(self:GetPos(), DBD_RANGE_METER * 24)
            local possibleTargets = {}
            for k, target in ipairs(targets) do
                if target == self then continue end
                if target == game.GetWorld() then continue end
                if target:IsFlagSet(FL_NOTARGET) then continue end
                if target:IsPlayer() and self:GetPossessor() == target then continue end
                local trace = util.TraceLine({
                    start = self:WorldSpaceCenter() + self:GetUp() * 30,
                    endpos = target:WorldSpaceCenter(),
                    mask = MASK_OPAQUE_AND_NPCS,
                    filter = self,
                })

                if trace.Entity == target then table.insert(possibleTargets, target) end
            end

            self.RandomLookAtTarget = possibleTargets[math.random(#possibleTargets)] or NULL
            timer.Simple(0.01 * math.random(1, 200), function() if IsValid(self) and IsValid(self.RandomLookAtTarget) then self:SpotEntity(self.RandomLookAtTarget) end end)
            -- If we've seen enough of our random target
        elseif self.RandomLookAtTarget ~= NULL and CurTime() > self.RandomLookAtCD then
            self.RandomLookAtCD = CurTime() + math.random(5, 15)
            self.RandomLookAtTarget = NULL
        end
    end

    function ENT:AI_Vault()
        if self:IsPossessed() or self.CanJump then return end
        local vaultType = "VaultSlow"
        local fastSpeed = self.DefaultRunSpeed * self.DefaultRunSpeed - self.DefaultRunSpeed * self.DefaultRunSpeed * 0.05
        if self:IsRunning() and self:GetVelocity():DistToSqr(vector_origin) >= fastSpeed then
            vaultType = "VaultFast"
        elseif self:IsRunning() then
            vaultType = "VaultMid"
        end

        -- Is there an obstacle?
        local dist = self:GetSequenceMoveDist(self:LookupSequence(vaultType))
        local min = self:OBBMins() * Vector(0.3, 0.3, 1)
        local max = self:OBBMaxs() * Vector(0.3, 0.3, 0.5)
        local obstacle = util.TraceHull({
            mins = min,
            maxs = max,
            start = self:GetPos() + self:GetUp() * self.StepHeight,
            endpos = self:GetPos() + self:GetUp() * self.StepHeight + self:GetForward() * dist,
            filter = self
        })

        -- Is it safe to vault here?
        -- [Code here]
        if obstacle.Hit then self:Vault() end
    end

    -- AI Task Managment
    function ENT:AI_HandleObjectives()
        if self:AI_HasObjective() then
            -- Finish idle patrolling
            if self:HasPatrol() then self:RemovePatrol(self:GetPatrol()) end
            if CurTime() > self.AbandonObjectiveTime then
                self:AI_AbandonObjective(self.ObjectiveEnt)
                return
            end

            -- If we have an injured teammate
            if self.ObjectiveEnt ~= self and self.ObjectiveEnt:GetNWBool("DBD_IsSurvivor", false) and self.ObjectiveEnt.HealthState ~= "healthy" then
                local teammate = self.ObjectiveEnt
                local healthstates = {
                    ["injured"] = true,
                    ["dying"] = true,
                }

                -- If we can help our teammate to heal someone, switch the objective
                if IsValid(teammate.ObjectiveEnt) and teammate.Healing then
                    local teammateObjective = teammate.ObjectiveEnt
                    if (
                        teammateObjective ~= teammate and
                        teammateObjective:GetNWBool("DBD_IsSurvivor", false) and
                        teammateObjective.HealthState ~= "healthy" and
                        #teammateObjective.Healers < teammateObjective.HealersCap
                    ) then
                        self.ObjectiveEnt = teammateObjective
                        return
                    end
                end

                -- If survivor can be healed and don't have max healers already
                if healthstates[teammate.HealthState] and (#teammate.Healers < teammate.HealersCap or table.HasValue(teammate.Healers, self)) and teammate.CurrentAction ~= "mori" then
                    local run = true
                    local teammatePos = teammate:GetPos()
                    local teammateGoingToDie = teammate.HealthState == "dying" and teammate.DyingTime < teammate.DyingTimeDefault / 100 * 25 -- 25% or less of the bleed out timer
                    if not self:IsInRange(teammatePos, DBD_RANGE_METER * 8) and CurTime() + 10 > self.AbandonObjectiveTime then self.AbandonObjectiveTime = CurTime() + math.random(10, 20) end
                    if self:IsInRange(teammatePos, DBD_RANGE_METER * 4) and self:IsInSight(teammate) and not teammate:IsRunning() and not teammateGoingToDie then run = false end
                    if not self:IsInRange(teammatePos, self.ObjectiveMaxDist) or self:GetPos().z < teammate:GetPos().z - 20 or self:GetPos().z > teammate:GetPos().z + 20 then
                        -- Move survivors to each other
                        self:AddPatrolPos(teammate:GetPos(), run)
                        if teammate.HealthState == "injured" and not teammate.Healing and not teammate.BeingHealed then
                            teammate:AI_AbandonObjective()
                            teammate:AI_GoToTeammate(self)
                        elseif teammate.HealthState == "dying" and teammate:HasPatrol() then
                            teammate:RemovePatrol(teammate:GetPatrol())
                        end
                    else
                        -- Healing Itself
                        self.OnObjective = true
                        self:HealSurvivor(teammate)
                        if self.Healing and CurTime() + 10 > self.AbandonObjectiveTime then self.AbandonObjectiveTime = CurTime() + math.random(10, 20) end
                        if teammate:HasPatrol() then teammate:RemovePatrol(teammate:GetPatrol()) end
                        -- Check for possible enemies nearby
                        for k, ent in ipairs(ents.FindInSphere(self:GetPos(), DBD_RANGE_METER * 16)) do
                            if ent == self or ent == teammate then continue end
                            if self:IsInSight(ent) then
                                self:SpotEntity(ent)
                                teammate:SpotEntity(ent)
                            end
                        end
                    end
                else
                    self:AI_AbandonObjective()
                end
                -- If we want to ask player to heal us
            elseif self.ObjectiveEnt:GetNWBool("DBD_IsSurvivor", false) and self.ObjectiveEnt:IsPossessed() and self.HealthState == "injured" and not self.BeingHealed then
                local run = true
                local ply = self.ObjectiveEnt
                local teammatePos = ply:GetPos()
                if self:IsInRange(teammatePos, DBD_RANGE_METER * 4) and self:IsInSight(ply) and not ply:IsRunning() then run = false end
                if not self:IsInRange(teammatePos, self.ObjectiveMaxDist) then
                    -- Get to the player to get possible help
                    if run and CurTime() + 10 > self.AbandonObjectiveTime then self.AbandonObjectiveTime = CurTime() + math.random(10, 20) end
                    self:AddPatrolPos(ply:GetPos(), run)
                else
                    if not self.OnObjective and not self:HaveEnemy() then
                        timer.Simple(3, function()
                            if not IsValid(self) then return end
                            if self:IsMoving() or self:HaveEnemy() then return end
                            if self.BeingHealed or self.HealthState ~= "injured" then return end
                            if not IsValid(self.ObjectiveEnt) or not self.ObjectiveEnt:GetNWBool("DBD_IsSurvivor", false) then return end
                            self:DoGesture("ComeHere")
                        end)
                    end

                    self.OnObjective = true
                    if ply.Healing or ply.BeingHealed then
                        self:AI_AbandonObjective()
                    elseif CurTime() + 10 > self.AbandonObjectiveTime then
                        self.AbandonObjectiveTime = CurTime() + math.random(10, 20)
                    end
                end
            elseif self.ObjectiveEnt:GetClass() == "dbd_hatch" then
                local hatch = self.ObjectiveEnt
                if not IsValid(hatch) or not hatch:GetOpen() or hatch:GetClosed() or self.HealthState == "dying" then
                    self:AI_AbandonObjective()
                    return
                end

                if CurTime() + 10 > self.AbandonObjectiveTime then
                    self.AbandonObjectiveTime = CurTime() + 9999
                end

                local run = true
                local hatchPos = hatch:GetPos()
                if self:IsInRange(hatchPos, DBD_RANGE_METER * 6) then run = false end
                if not self:IsInRange(hatchPos, DBD_RANGE_METER * 1.5) then
                    self:AddPatrolPos(hatchPos, run)
                else
                    self:FaceTowards(hatchPos)
                    self.OnObjective = true
                end
            elseif self.ObjectiveEnt ~= NULL then
                -- Abandon non-existent objective
                self:AI_AbandonObjective()
            end
        else
            -- Check for objectives, if we don't have one
            self.AbandonObjectiveTime = CurTime() + math.random(15, 30)
            self:AI_FindObjectives()
        end
    end

    function ENT:AI_FindObjectives()
        -- Do not look for objectives when we can do it yet
        if self:IsInAction() or self:IsPossessed() then
            self.FindObjectiveCD = CurTime() + math.random(1, 3)
            return
        end

        -- Do not look for objectives when we have one or we checked it recently
        if CurTime() < self.FindObjectiveCD or self:AI_HasObjective() then return end

        -- Reset the abandoned objective
        if CurTime() > self.AbandonObjectiveCD then self.AbandonObjective = NULL end

        -- Set new cooldown for objective searching
        self.FindObjectiveCD = CurTime() + math.random(0, 4) + math.random(0, 100) * 0.01

        local objectives = {}
        for key, ent in ipairs(ents.GetAll()) do
            if ent == self then continue end
            if ent == self.AbandonObjective then continue end -- Don't do the objective we abandoned for a reason

            -- Survivors to heal
            if ent:GetNWBool("DBD_IsSurvivor", false) and not (ent:HaveEnemy() and (ent:IsInRange(ent:GetEnemy(), DBD_RANGE_METER * 24) or ent:GetEnemy().IsDrGNextbot and ent:GetEnemy():IsPossessed())) and (ent.HealthState == "injured" and not ent:HaveEnemy() or ent.HealthState == "dying") and #ent.Healers < ent.HealersCap and self.HealAbility then
                table.insert(objectives, ent)
                continue
            end

            -- Ask possessed survivors to heal me
            if self:GetNWBool("DBD_IsSurvivor", false) and #self.Healers == 0 and self.HealersCap ~= 0 then
                if self.HealthState == "injured" then
                    local playerActions = {
                        ["idle"] = true,
                        ["vaulting"] = true,
                        ["gesturing"] = true,
                    }

                    if ent:GetNWBool("DBD_IsSurvivor", false) and ent:IsPossessed() and ent.HealAbility and playerActions[ent.CurrentAction] then
                        table.insert(objectives, ent)
                        continue
                    end
                elseif self.HealthState == "dying" then
                    if self:HasPatrol() then self:RemovePatrol(self:GetPatrol()) end
                end
            end

            -- Hatch escape (only when this is the last living survivor)
            if ent:GetClass() == "dbd_hatch" and ent.GetOpen and ent:GetOpen() and not ent:GetClosed() and self.HealthState ~= "dying" then
                if not DBD_NPCS then continue end
                local alive = 0
                for _, s in ipairs(DBD_NPCS.survivors) do
                    if IsValid(s) and s:Health() > 0 and not s.DBD_Escaped then
                        alive = alive + 1
                    end
                end
                if alive == 1 then
                    table.insert(objectives, ent)
                    continue
                end
            end
        end

        if #objectives > 0 then
            -- Get the closest objective
            table.sort(objectives, function(a, b)
                local distA = self:GetPos():DistToSqr(a:GetPos())
                local distB = self:GetPos():DistToSqr(b:GetPos())
                return distA < distB
            end)

            self.ObjectiveEnt = objectives[1]

            -- Give the hatch objective a very long leash so the bot keeps running to it
            if IsValid(self.ObjectiveEnt) and self.ObjectiveEnt:GetClass() == "dbd_hatch" then
                self.AbandonObjectiveTime = CurTime() + 9999
            end

            -- Check if our injured survivor want to help someone else, then we could help
            local objectiveGoal = self.ObjectiveEnt.ObjectiveEnt
            if (
                IsValid(objectiveGoal) and
                objectiveGoal:GetNWBool("DBD_IsSurvivor", false) and
                (objectiveGoal.HealthState == "injured" and not objectiveGoal:HaveEnemy() or objectiveGoal.HealthState == "dying") and
                #objectiveGoal.Healers < objectiveGoal.HealersCap and
                objectiveGoal ~= self and
                self.HealAbility
            ) then
                self.ObjectiveEnt = objectiveGoal
                if objectiveGoal:IsPossessed() then
                    for _, ent in ipairs(ents.FindInSphere(objectiveGoal:GetPos(), DBD_RANGE_METER * 20)) do
                        if objectiveGoal:IsInSight(ent) then self:SpotEntity(ent) end
                    end
                end
            end

            return
        end
    end

    function ENT:AI_HasObjective()
        if self:IsPossessed() then return end
        local healthstates = {
            ["healthy"] = true,
            ["injured"] = true,
        }

        if not IsValid(self.ObjectiveEnt) or not healthstates[self.HealthState] then -- Remove objective, if we cannot do it
            self:AI_AbandonObjective()
        end
        return IsValid(self.ObjectiveEnt)
    end

    function ENT:AI_AbandonObjective(ent, time)
        if self:IsPossessed() or self.ObjectiveEnt == NULL then return end
        self.ObjectiveEnt = NULL
        self.OnObjective = false
        if IsValid(ent) then
            local abandonTime = time or math.random(15, 45)
            self.AbandonObjectiveCD = CurTime() + abandonTime
            self.AbandonObjective = ent
        end
    end

    -- Misc
    function ENT:AI_ItsDeadEnd()
        -- Tell the AI leave the dead end faster if needed
        if self.InDeadEndTime > CurTime() + 0.5 then
            if self:GetVelocity():IsZero() then
                -- Immediately
                self.InDeadEndTime = CurTime()
            else
                -- Give them a half-sec to think if this's worth it
                self.InDeadEndTime = CurTime() + 0.5
            end
        end
    end

    function ENT:AI_GoToTeammate(teammate)
        if self:IsPossessed() then return end
        -- Remove current patrol
        if self:HasPatrol() then self:RemovePatrol(self:GetPatrol()) end
        -- Move towards our teammate, who are coming to us
        local run = true
        local teammatePos = teammate:GetPos()
        if self:IsInRange(teammatePos, DBD_RANGE_METER * 4) then run = false end
        if not self:IsInRange(teammatePos, DBD_RANGE_METER * 2) then self:AddPatrolPos(teammate:GetPos(), run) end
    end
end