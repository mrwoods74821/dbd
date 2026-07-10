if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- [[ Variables ]] --
-- Misc --
ENT.PrintName = "#Survivor"
ENT.Author = "The Villain"
ENT.Purpose = "Escape and Survive Threats"
ENT.Instructions = "Use bots to chase and kill them, or possess them to escape threats."
ENT.Category = "Dead by Daylight - Survivors"
ENT.RagdollOnDeath = true
ENT.ModelScale = 1
ENT.DBDKillers = {
    ["npc_drg_dbdanimatronic"] = 32,
    ["npc_drg_dbdartist"] = 32,
    ["npc_drg_dbdblight"] = 32,
    ["npc_drg_dbdcannibal"] = 32,
    ["npc_drg_dbdcenobite"] = 32,
    ["npc_drg_dbdchucky"] = 32,
    ["npc_drg_dbdclown"] = 32,
    ["npc_drg_dbddeathslinger"] = 32,
    ["npc_drg_dbddemogorgon"] = 32,
    ["npc_drg_dbddoctor"] = 32,
    ["npc_drg_dbddredge"] = 32,
    ["npc_drg_dbdexecutioner"] = 32,
    ["npc_drg_dbdghostface"] = 32,
    ["npc_drg_dbdhag"] = 24,
    ["npc_drg_dbdhillbilly"] = 32,
    ["npc_drg_dbdhuntress"] = 20,
    ["npc_drg_dbdknight"] = 32,
    ["npc_drg_dbdlegionfemale"] = 32,
    ["npc_drg_dbdlegionmale"] = 32,
    ["npc_drg_dbdmastermind"] = 40,
    ["npc_drg_dbdnemesis"] = 32,
    ["npc_drg_dbdnightmare"] = 32,
    ["npc_drg_dbdnurse"] = 32,
    ["npc_drg_dbdoni"] = 32,
    ["npc_drg_dbdonryo"] = 24,
    ["npc_drg_dbdpig"] = 32,
    ["npc_drg_dbdplague"] = 32,
    ["npc_drg_dbdshape"] = 32,
    ["npc_drg_dbdsingularity"] = 32,
    ["npc_drg_dbdskullmerchant"] = 32,
    ["npc_drg_dbdspirit"] = 24,
    ["npc_drg_dbdtrapper"] = 32,
    ["npc_drg_dbdtrickster"] = 32,
    ["npc_drg_dbdtwins"] = 32,
    ["npc_drg_dbdwraith"] = 32,
    ["npc_drg_dbdxenomorph"] = 32
}

ENT.DBDObjects = {
    ["dbd_generator"] = true,
    ["dbd_pallet"] = true,
    ["dbd_hatch"] = true
}

ENT.DBDSurvivors = file.Find("entities/npc_drg_dbd_s*.lua", "LUA")
if table.HasValue(ENT.DBDSurvivors, "npc_drg_dbd_s00_random.lua") then table.RemoveByValue(ENT.DBDSurvivors, "npc_drg_dbd_s00_random.lua") end
for key, survivor in ipairs(ENT.DBDSurvivors) do
    ENT.DBDSurvivors[key] = string.Replace(ENT.DBDSurvivors[key], ".lua", "")
end

ENT.Woman = false
ENT.Footwear = "boots"
ENT.PlayerInChase = false -- Survivor reaction to the Killer's Terror Radius chase
ENT.PlayerInChaseCD = 0
ENT.ChaseScream = false
ENT.ChaseScreamGesture = false
ENT.IdleInterruptCD = 0 -- Idle Pose Interrupt Animation
ENT.BloodTrail = true -- Injured Blood Trail
ENT.BloodTrailCD = 0

-- Stats --
ENT.SpawnHealth = 100
ENT.CollisionBounds = Vector(10, 10, 70)
ENT.CollisionBoundsCrouchMultiplier = {
    ["mins"] = Vector(-1, -1, 0),
    ["maxs"] = Vector(1, 1, 0.65),
}

ENT.HealthState = "healthy" -- States
ENT.DyingTimeDefault = 240
ENT.DyingTime = ENT.DyingTimeDefault
ENT.DyingCD = 0
ENT.DyingTimeReset = false
ENT.LastDamage = DamageInfo()
ENT.Wounded = false -- Other things
ENT.Infected = false

-- AI --
ENT.SpotDuration = math.random(30, 60)
ENT.MeleeAttackRange = DBD_RANGE_METER
ENT.ReachEnemyRange = DBD_RANGE_METER * 12
ENT.AvoidEnemyRange = DBD_RANGE_METER * 6
ENT.AvoidAfraidOfRange = DBD_RANGE_METER * 24
ENT.WatchAfraidOfRange = DBD_RANGE_METER * 32

ENT.PotentialEscapePos = NULL -- Possible position to escape enemy
ENT.PotentialEscapeCD = 0 -- Time before we can check for another possible position
ENT.InDeadEndTime = CurTime() -- Time left before survivor is considered in dead end
ENT.DeadEndPos = NULL -- Position of the considered dead end
ENT.LeavingDeadEndTime = 0 -- Time left before survivor stops running away from dead end
ENT.LeavingDeadEndCD = 0 -- Time left before survivor will be able to check for dead end again

ENT.RandomRetreatCD = 0
ENT.RandomRetreatPos = vector_origin
ENT.RandomLookAtTarget = NULL -- Make survivors look around when idle
ENT.RandomLookAtCD = 0

ENT.AISpeakChance = 0

-- Relationships --
ENT.DefaultRelationship = D_LI
ENT.Factions = {FACTION_REBELS}
ENT.AllyDamageTolerance = 50
ENT.AfraidDamageTolerance = 1
ENT.NeutralDamageTolerance = 1

-- Detection --
ENT.EyeBone = "joint_Head_01"
ENT.SightFOV = 180

-- Locomotion --
ENT.Acceleration = 525
ENT.Deceleration = 525
ENT.StepHeight = 22
ENT.DeathDropHeight = 420
ENT.JumpHeight = 68

-- Movement --
ENT.DefaultRunSpeed = 280 -- Slower than all killers (308-322); was 350 which made survivors faster than killers
ENT.DefaultWalkSpeed = ENT.DefaultRunSpeed * 0.565
ENT.DefaultCrouchSpeed = ENT.DefaultRunSpeed * 0.2825
ENT.DefaultCrawlSpeed = ENT.DefaultRunSpeed * 0.175
ENT.RunSpeed = ENT.DefaultRunSpeed
ENT.WalkSpeed = ENT.DefaultWalkSpeed
ENT.CrouchSpeed = ENT.DefaultCrouchSpeed
ENT.CrawlSpeed = ENT.DefaultCrawlSpeed
ENT.HitBoosted = false -- Injury Hit Boost
ENT.HitBoostEnd = 0
ENT.HitBoostTime = 1.8
ENT.HitBoostMultiplier = 1.65
ENT.FallTimeStart = 0 -- Falling
ENT.FallTimeEnd = 0
ENT.FallStaggerEnd = 0
ENT.FallStaggerMinHeight = 65.62
ENT.FallStaggerMaxHeight = 262.47
ENT.FallStaggerMinTime = 0.5
ENT.FallStaggerMaxTime = 2

-- Climbing --
ENT.ClimbLedges = false
ENT.ClimbProps = false
ENT.ClimbLadders = false
ENT.ClimbLaddersUp = false
ENT.ClimbLaddersDown = false
ENT.ClimbOffset = Vector(-5, 0, 0)

-- Animations --
ENT.JumpAnimation = ACT_JUMP
ENT.IdleAnimation = ACT_IDLE
ENT.WalkAnimation = ACT_WALK
ENT.RunAnimation = ACT_RUN
ENT.CrouchAnimation = ACT_CROUCH
ENT.ClimbUpAnimation = ENT.WalkAnimation
ENT.ClimbDownAnimation = ENT.WalkAnimation
ENT.GestureLayers = {}

-- Sounds --
-- sounds.lua

-- Weapons (Nothing yet) --
ENT.UseWeapons = false
ENT.Weapons = {}
ENT.DropWeaponOnDeath = false
ENT.AcceptPlayerWeapons = false

-- Possession --
ENT.PossessionEnabled = true
ENT.PossessionMovement = POSSESSION_MOVE_8DIR
ENT.PossessionViews = {
    {
        offset = Vector(0, 0, 20),
        distance = DBD_RANGE_METER
    },
    {
        offset = Vector(7, 0, 1),
        distance = 0,
        eyepos = true
    }
}

ENT.PossessionBinds = {
    [IN_ATTACK] = {
        {
            coroutine = true,
            onkeydown = function(self) end
        }
    },
    [IN_ATTACK2] = {
        {
            coroutine = true,
            onkeydown = function(self)
                -- Nothing right now
            end
        }
    },
    [IN_JUMP] = {
        {
            coroutine = true,
            onbuttondown = function(self) self:DoGesture("PointTo") end,
            onkeydown = function(self)
                -- Locker interaction takes priority over jump/vault
                if self:DBD_TryLockerInteraction() then return end
                if self.CanJump then
                    self:JumpCustom()
                else
                    self:Vault()
                end
            end
        }
    },
    [IN_USE] = {
        {
            coroutine = true,
            onkeydown = function(self)
                -- Nothing right now
            end
        }
    },
    [KEY_2] = {
        {
            coroutine = true,
            onbuttondown = function(self) self:DoGesture("ComeHere") end
        }
    },
    [KEY_3] = {
        {
            coroutine = true,
            onbuttondown = function(self)
                if self:IsAbleToDialogue() then
                    self:PlayDialogue(self.DialoguesMenu)
                end
            end
        }
    },
    -- [KEY_4] = {
    --     {
    --         coroutine = true,
    --         onbuttondown = function(self) self:DoMori("MoriK18") end
    --     }
    -- },
}

ENT.Crouching = false -- Custom Possessor Controls Variables
ENT.Jumping = false
ENT.Attacking = false
ENT.AttackingSpecial = false
ENT.Interacts = false

-- Actions --
ENT.CurrentAction = "idle"
ENT.ActionPenalty = 0

ENT.FindObjectiveCD = 0
ENT.ObjectiveEnt = NULL
ENT.ObjectiveMaxDist = DBD_RANGE_METER * 0.75
ENT.OnObjective = false

ENT.AbandonObjective = NULL
ENT.AbandonObjectiveCD = 0 -- Time to abandon objective for
ENT.AbandonObjectiveTime = 0 -- Time needed before abandoning the unreachable objective

ENT.VaultCD = 0 -- Vaulting
ENT.VaultMomentum = false
ENT.VaultShockTime = 2.5

ENT.HealAbility = true -- Healing
ENT.Healing = false
ENT.HealRate = 0.16
ENT.HealCD = 0
ENT.HealPenalty = 0
ENT.HealProgress = 0
ENT.HealProgressCap = 100
ENT.BeingHealed = false
ENT.Healers = {}
ENT.HealersCap = 2

ENT.RecoverCD = 0
ENT.RecoverRate = 0.32
ENT.RecoverCap = 95

ENT.Thrown = false
ENT.ThrowDamaged = false
ENT.ThrowInflictor = NULL

-- Locker hiding
ENT.HidingInLocker = nil       -- the locker entity currently hiding in
ENT.DBD_HidingState = nil      -- nil | "entering" | "hiding" | "exiting"
ENT.HideCD = 0

ENT.Moriable = true -- Memento Mori
ENT.MoriTreshold = 0

-- [[    Functions   ]] --
-- Functions to control possessor's view camera
function ENT:PossessorView()
    if not self:IsPossessed() then return end
    local current, view = self:CurrentViewPreset()
    local origin
    local distance
    if current == -1 or view.auto then
        origin = self:WorldSpaceCenter() + Vector(0, 0, self:Height() / 3)
        distance = self:Length() * 3
    else
        local offset = view.offset or Vector(0, 0, 0)
        if view.eyepos then
            origin = self:EyePos()
        elseif isstring(view.bone) then
            local boneid = self:LookupBone(view.bone)
            if boneid ~= nil then center = self:GetBonePosition(boneid) end
        else
            origin = self:WorldSpaceCenter()
        end

        local tr = self:TraceLine(self:PossessorForward() * offset.x * self:GetModelScale() + self:PossessorRight() * offset.y * self:GetModelScale() + self:PossessorUp() * offset.z * self:GetModelScale(), {
            start = origin,
        })

        origin = tr.HitPos
        distance = view.distance or 0
    end

    local tr = self:TraceLine(-self:PossessorNormal() * distance * self:GetModelScale(), {
        start = origin
    })
    return self:GetPossessorPos(tr)
end

function ENT:GetPossessorPos(tr)
    local pcam = self:GetNWEntity("DBDKiller_ViewCam", nil)
    if IsValid(pcam) then
        -- Use the Killer's viewcam if it's active
        return pcam:GetPos(), pcam:GetAngles()
    else
        -- Else use the regular view
        return tr.HitPos, self:GetPossessor():EyeAngles()
    end
end