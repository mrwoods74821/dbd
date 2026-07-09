-- DBD Aura visibility helper (client-side).
-- Auras are visible when the target is occluded by geometry/props or very far away.
-- When the target is in plain sight and within range, the aura is invisible.

-- Returns alpha 0-1 for how strongly the aura should render.
-- viewer:  the entity whose eyes we trace from (possessed NPC or LocalPlayer)
-- target:  the entity whose aura we're drawing
-- farDist: beyond this distance the aura is always full regardless of LOS
function DBD_AuraAlpha(viewer, target, farDist)
    farDist = farDist or 3000
    if not IsValid(viewer) or not IsValid(target) then return 0 end

    local eyePos = viewer:EyePos()
    local tPos = target:WorldSpaceCenter()
    local dist = eyePos:Distance(tPos)

    if dist >= farDist then return 1 end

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

    if tr.Hit then return 1 end

    local fadeStart = farDist * 0.85
    if dist >= fadeStart then
        return (dist - fadeStart) / (farDist - fadeStart)
    end

    return 0
end
