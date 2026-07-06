-- sh_dbd_niknaks.lua
-- Graceful NikNaks integration for the DBD gamemode.
--
-- NikNaks (https://steamcommunity.com/sharedfiles/filedetails/?id=2861839844)
-- is a pure-Lua library that parses the BSP file and exposes:
--   - PVS/PAS (precomputed visibility sets) — fast "can A see B through walls?"
--   - Static prop queries — find cover objects without iterating live entities
--   - World light data — baked light positions, colors, ambient lighting levels
--   - BSP entity data — map-placed entities readable before they spawn
--   - Outside-map checks — detect out-of-bounds positions
--
-- EVERY function below fails safe (returns a sensible default) when NikNaks is
-- not installed, so the gamemode works with or without it. Subscribe to the
-- Workshop addon above to enable the advanced features.

DBD = DBD or {}

-- Try to load NikNaks. require() will error if missing; pcall silences it.
local loaded = pcall(require, "niknaks")

DBD.HasNikNaks = loaded and NikNaks ~= nil
DBD.BSP = DBD.HasNikNaks and NikNaks.CurrentMap or nil

if DBD.HasNikNaks and DBD.BSP then
    MsgC(Color(0, 255, 100), "[DBD] NikNaks integration active — PVS, static props, world lights enabled.\n")
else
    MsgC(Color(255, 200, 0), "[DBD] NikNaks not found — using fallback (no PVS/light/cover optimization).\n")
end

----------------------------------------------------------------------
-- PVS (Potentially Visible Set)
----------------------------------------------------------------------

-- Fast map-geometry visibility pre-check.
-- Returns false ONLY when the BSP confirms the two positions are separated by
-- world geometry (different visleaf clusters with no line of sight).
-- Returns true when they might be visible, or when NikNaks/PVS is unavailable
-- (fail-open so gameplay is never broken by a missing library).
function DBD.PVSCheck(posA, posB)
    if not DBD.BSP then return true end
    return DBD.BSP:PVSCheck(posA, posB)
end

-- Build a reusable PVS filter centered on a position.
-- Returns an object with a :TestPosition(pos) method, or nil if unavailable.
-- Use this when checking many positions against one origin (e.g. scanning all
-- survivors from the killer's position) — it avoids recomputing the source
-- cluster each call.
function DBD.CreatePVSFilter(origin)
    if not DBD.BSP then return nil end
    local pvs = DBD.BSP:CreatePVS()
    pvs:AddPVS(origin)
    return pvs
end

----------------------------------------------------------------------
-- Outside-map detection
----------------------------------------------------------------------

-- Returns true if the sphere [pos, radius] touches any leaf outside the map
-- (the void beyond skybox walls). Useful for detecting fall-out-of-map bugs.
-- Returns false when NikNaks is unavailable (fail-closed: assume inside).
function DBD.IsOutsideMap(pos, radius)
    if not DBD.BSP then return false end
    return DBD.BSP:IsSphereOutsideMap(pos, radius or 16)
end

----------------------------------------------------------------------
-- Static prop queries (cover detection)
----------------------------------------------------------------------

-- Find static props near a position that are large enough to provide cover.
-- Returns an array of tables: { pos=Vector, model=string, bounds={mins,maxs} }
-- Returns empty table when NikNaks is unavailable.
function DBD.FindCoverProps(pos, radius, minSize)
    if not DBD.BSP then return {} end
    local props = DBD.BSP:FindStaticInSphere(pos, radius or 500)
    minSize = minSize or 30
    local out = {}
    for _, p in ipairs(props) do
        local mins, maxs = p:GetModelBounds()
        if mins and maxs then
            local size = maxs - mins
            if size:Length() >= minSize then
                out[#out + 1] = {
                    pos = p:GetPos(),
                    angles = p:GetAngles(),
                    model = p:GetModel(),
                    solid = p:GetSolid(),
                    mins = mins,
                    maxs = maxs,
                }
            end
        end
    end
    return out
end

----------------------------------------------------------------------
-- World light data
----------------------------------------------------------------------

-- Returns the nearest baked world light to pos, or nil.
-- The returned object has :GetPos(), :GetColor(), :GetIntensity(), :BrightnessAt(pos).
function DBD.GetNearestLight(pos)
    if not DBD.BSP then return nil end
    return DBD.BSP:FindNearestLight(pos)
end

-- Returns a brightness value 0-255 for the ambient light at pos.
-- Uses the BSP's ambient color samples (interpolated from the 6-face lightcube).
-- Returns 128 when NikNaks is unavailable (neutral mid-brightness).
function DBD.GetLightLevel(pos)
    if not DBD.BSP then return 128 end
    local col = DBD.BSP:CalculateAmbientLight(pos)
    if not col then return 128 end
    return (col.r + col.g + col.b) / 3
end

----------------------------------------------------------------------
-- BSP entity data (map-placed entities)
----------------------------------------------------------------------

-- Read spawn-point entities from the BSP's entity lump.
-- Returns an array of Vectors. Works before any entities have spawned.
function DBD.GetMapSpawnPoints()
    if not DBD.BSP then return {} end
    local classes = {
        "info_player_start", "info_player_deathmatch", "info_player_combine",
        "info_player_rebel", "info_player_axis", "info_player_allies",
        "info_player_terrorist", "info_player_counterterrorist",
        "info_npc_spawn", "gmod_player_start",
    }
    local pts = {}
    for _, cls in ipairs(classes) do
        for _, ent in ipairs(DBD.BSP:FindByClass(cls)) do
            if ent.origin then
                table.insert(pts, ent.origin)
            end
        end
    end
    return pts
end

-- Find BSP entities by class name pattern.
-- Returns an array of keyvalue tables (each has .origin as Vector, .angles as Angle).
function DBD.GetMapEntitiesByClass(classPattern)
    if not DBD.BSP then return {} end
    return DBD.BSP:FindByClass(classPattern)
end

----------------------------------------------------------------------
-- Server-side: override Entity:Visible() on DBD killers with PVS pre-check
----------------------------------------------------------------------

if SERVER then
    local EntityVisible = FindMetaTable("Entity").Visible

    local function isDBDNextbot(ent)
        local cls = ent:GetClass()
        return string.sub(cls, 1, 11) == "npc_drg_dbd"
    end

    -- Patches a single killer entity: wraps its :Visible() method so that a
    -- fast PVS check runs first. If PVS says "definitely not visible through
    -- map geometry", we skip the expensive TraceLine that the engine's
    -- Entity:Visible() would do. Falls through to the original method when PVS
    -- is positive, when NikNaks is missing, or when positions are in invalid
    -- clusters (fail-open).
    local function patchVisible(ent)
        if ent.DBD_PVSPatched then return end
        ent.DBD_PVSPatched = true

        function ent:Visible(target)
            if not IsValid(target) then return false end
            if DBD.BSP then
                local eyePos = self:EyePos()
                local targetPos
                if target.IsPlayer and target:IsPlayer() then
                    targetPos = target:EyePos()
                elseif target.EyePos and isfunction(target.EyePos) then
                    targetPos = target:EyePos()
                else
                    targetPos = target:GetPos() + Vector(0, 0, 36)
                end
                if not DBD.BSP:PVSCheck(eyePos, targetPos) then
                    return false
                end
            end
            return EntityVisible(self, target)
        end
    end

    hook.Add("OnEntityCreated", "DBD_NikNaks_PVS", function(ent)
        if not isDBDNextbot(ent) then return end
        -- Defer the patch to next frame so the entity is fully initialized.
        timer.Simple(0, function()
            if IsValid(ent) then patchVisible(ent) end
        end)
    end)
end
