-- DBD Aura visibility helper (client-side).
-- Auras are visible when the target is occluded by geometry/props or very far away.
-- When the target is in plain sight and within range, the aura is invisible.
-- Transitions are smoothed temporally so auras fade in/out instead of popping.

local DBD_AuraSmooth = {}
local DBD_AuraFadeSpeed = 6

local function auraKey(viewer, target)
    return viewer:EntIndex() .. "_" .. target:EntIndex()
end

-- Returns alpha 0-1 for how strongly the aura should render.
-- viewer:  the entity whose eyes we trace from (possessed NPC or LocalPlayer)
-- target:  the entity whose aura we're drawing
-- farDist: beyond this distance the aura is always full regardless of LOS
-- nearDist: (optional) within this distance the aura is always invisible
function DBD_AuraAlpha(viewer, target, farDist, nearDist)
    farDist = farDist or 3000
    if not IsValid(viewer) or not IsValid(target) then return 0 end

    local eyePos = viewer:EyePos()
    local tPos = target:WorldSpaceCenter()
    local dist = eyePos:Distance(tPos)

    local desired = 0

    if nearDist and dist <= nearDist then
        desired = 0
    elseif dist >= farDist then
        desired = 1
    else
        local tr = util.TraceLine({
            start = eyePos,
            endpos = tPos,
            filter = function(ent)
                if ent == target then return true end
                if ent == viewer then return true end
                return false
            end,
            mask = MASK_OPAQUE,
        })

        if tr.Hit then
            desired = 1
        else
            local fadeStart = farDist * 0.4
            if dist >= fadeStart then
                desired = (dist - fadeStart) / (farDist - fadeStart)
            end
        end
    end

    local key = auraKey(viewer, target)
    local entry = DBD_AuraSmooth[key]
    if not entry then
        entry = { alpha = 0, t = 0 }
        DBD_AuraSmooth[key] = entry
    end

    local now = CurTime()
    local dt = entry.t == 0 and 0 or (now - entry.t)
    entry.t = now

    local lerpFrac = math.Clamp(dt * DBD_AuraFadeSpeed, 0, 1)
    entry.alpha = entry.alpha + (desired - entry.alpha) * lerpFrac

    if entry.alpha < 0.01 and desired == 0 then
        DBD_AuraSmooth[key] = nil
        return 0
    end

    return entry.alpha
end

-- GC: remove stale entries for entities that no longer exist.
hook.Add("Think", "DBD_AuraGC", function()
    for key, entry in pairs(DBD_AuraSmooth) do
        if not entry.t or CurTime() - entry.t > 5 then
            DBD_AuraSmooth[key] = nil
        end
    end
end)
