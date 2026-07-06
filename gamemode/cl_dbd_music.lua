-- cl_dbd_music.lua
-- Survivor ambient and downed music system.
--
-- Ambient tracks play one after another in shuffled order, looping indefinitely.
-- As soon as the killer's terror radius audio (heartbeat / chase music) starts
-- playing the ambient fades out. When the terror radius audio stops there is
-- a short delay before a fresh ambient track fades in.
-- When the survivor enters the dying state survivor_down.mp3 loops instead.
-- When healed or killed the down music fades out smoothly.
--
-- Key design decision: CSoundPatch objects that sit at volume 0 get culled by
-- the engine, making ChangeVolume-back-up silently fail. To avoid this we
-- always STOP and RECREATE the ambient sound when transitioning back to an
-- audible state, rather than trying to revive a muted one.

local AMBIENT_TRACKS = {
    "dbd/music/game/survivor_ambient1.mp3",
    "dbd/music/game/survivor_ambient2.mp3",
    "dbd/music/game/survivor_ambient3.mp3",
}
local DOWN_TRACK = "dbd/music/game/survivor_down.mp3"

local AMBIENT_VOL  = 0.5
local DOWN_VOL     = 0.6
local FADE_OUT     = 1.5   -- terror radius enter: fade out duration
local FADE_IN      = 2.5   -- terror radius exit: fade in duration
local FADE_DOWN    = 2.0   -- down music fade out duration
local TR_DELAY     = 4     -- seconds after terror radius ends before ambient resumes
local TR_CHECK_INT = 0.2   -- throttle terror radius distance checks
local SILENT_VOL   = 0.001 -- keep sound alive but inaudible

-- State machine: idle -> ambient -> terror -> terror_cooldown -> ambient
--                any alive state -> down (dying)
local state        = "idle"
local ambientSnd   = nil
local downSnd      = nil
local playlist     = {}
local playIdx      = 0
local trEndAt      = 0
local lastTRCheck  = 0
local cachedInTR   = false
local cachedKiller = NULL

----------------------------------------------------------------
-- Helpers
----------------------------------------------------------------

local function getSurvivor()
    local ply = LocalPlayer()
    if not IsValid(ply) then return end
    if not isfunction(ply.DrG_IsPossessing) or not ply:DrG_IsPossessing() then return end
    local surv = ply:DrG_Possessing()
    if IsValid(surv) and surv:GetNWBool("DBD_IsSurvivor", false) then return surv end
end

-- Terror radius per killer class (meters). Matches ENT.DBDKillers.
-- Most killers use 32 m; only the outliers are listed here.
local TERROR_RADIUS_OVERRIDE = {
    ["npc_drg_dbdhag"]        = 24,
    ["npc_drg_dbdhuntress"]   = 20,
    ["npc_drg_dbdmastermind"] = 40,
    ["npc_drg_dbdonryo"]      = 24,
    ["npc_drg_dbdspirit"]     = 24,
}
local DEFAULT_TERROR_RADIUS = 32

local function getKiller()
    if IsValid(cachedKiller) then return cachedKiller end
    cachedKiller = NULL
    for _, ent in ipairs(ents.FindByClass("npc_drg_dbd*")) do
        if IsValid(ent) and ent:GetNWBool("DBD_IsNextbot", false)
           and not ent:GetNWBool("DBD_IsSurvivor", false) then
            cachedKiller = ent
            return ent
        end
    end
    return NULL
end

-- Returns true when any killer's terror radius audio would be playing:
--   1. The dbd_terrorradius addon sets TR_InChase on the player
--   2. The dbd_terrorradius addon sets TR_Chasing on the killer
--   3. Distance fallback: survivor within the killer's terror radius
--      (respecting DBD_NoChase for stealthed killers)
local function isInTerrorRadius(surv)
    local ply = LocalPlayer()
    if ply:GetNWBool("TR_InChase", false) then return true end

    local killer = getKiller()
    if not IsValid(killer) then return false end

    if killer:GetNWBool("TR_Chasing", false) then return true end
    if killer:GetNWBool("DBD_NoChase", false) then return false end

    local class = killer:GetClass()
    local radiusM = DEFAULT_TERROR_RADIUS
    if IsValid(surv) and surv.DBDKillers and surv.DBDKillers[class] then
        radiusM = surv.DBDKillers[class]
    else
        radiusM = TERROR_RADIUS_OVERRIDE[class] or DEFAULT_TERROR_RADIUS
    end
    local radius = radiusM * DBD_RANGE_METER
    local distSqr = surv:GetPos():DistToSqr(killer:GetPos())
    return distSqr <= radius * radius
end

----------------------------------------------------------------
-- Ambient track management
----------------------------------------------------------------

local function shuffleTracks()
    playlist = { 1, 2, 3 }
    for i = #playlist, 2, -1 do
        local j = math.random(i)
        playlist[i], playlist[j] = playlist[j], playlist[i]
    end
    playIdx = 0
end

-- Always stops any existing ambient and creates a fresh sound.
-- Pass fadeTime to fade in from near-silent; omit for immediate full volume.
local function startAmbient(fadeTime)
    timer.Remove("DBD_AmbientTrack")
    if ambientSnd then ambientSnd:Stop() ambientSnd = nil end

    playIdx = playIdx + 1
    if playIdx > #playlist then
        shuffleTracks()
        playIdx = 1
    end

    local path = AMBIENT_TRACKS[playlist[playIdx]]
    ambientSnd = CreateSound(LocalPlayer(), path)
    if not ambientSnd then return end
    ambientSnd:SetSoundLevel(0)

    -- Determine initial volume
    if state == "terror" or state == "terror_cooldown" or state == "down" then
        ambientSnd:PlayEx(SILENT_VOL, 100)
    elseif fadeTime then
        ambientSnd:PlayEx(SILENT_VOL, 100)
        ambientSnd:ChangeVolume(AMBIENT_VOL, fadeTime)
    else
        ambientSnd:PlayEx(AMBIENT_VOL, 100)
    end

    local dur = SoundDuration(path)
    if not dur or dur < 10 then dur = 180 end
    timer.Create("DBD_AmbientTrack", dur, 1, function()
        if state ~= "idle" then startAmbient() end
    end)
end

local function stopAmbient()
    timer.Remove("DBD_AmbientTrack")
    if ambientSnd then ambientSnd:Stop() ambientSnd = nil end
end

----------------------------------------------------------------
-- Down track (manual loop via timer)
----------------------------------------------------------------

local function startDownLoop()
    if downSnd then return end
    local function playDown()
        if state ~= "down" then return end
        if downSnd then downSnd:Stop() end
        downSnd = CreateSound(LocalPlayer(), DOWN_TRACK)
        if not downSnd then return end
        downSnd:SetSoundLevel(0)
        downSnd:PlayEx(DOWN_VOL, 100)
        local dur = SoundDuration(DOWN_TRACK)
        if not dur or dur < 10 then dur = 180 end
        timer.Create("DBD_DownLoop", dur, 1, playDown)
    end
    playDown()
end

local function stopDown()
    timer.Remove("DBD_DownLoop")
    if downSnd then
        local snd = downSnd
        snd:ChangeVolume(0, FADE_DOWN)
        timer.Simple(FADE_DOWN + 0.2, function()
            if snd then snd:Stop() end
        end)
        downSnd = nil
    end
end

----------------------------------------------------------------
-- Full cleanup
----------------------------------------------------------------

local function stopAll()
    stopAmbient()
    stopDown()
    state = "idle"
end

----------------------------------------------------------------
-- Think: state transitions
----------------------------------------------------------------

hook.Add("Think", "DBD_MusicManager", function()
    local surv = getSurvivor()

    if not surv or DBD_CL_STATE ~= ROUND_ACTIVE then
        if state ~= "idle" then stopAll() end
        return
    end

    local survState = surv:GetNWString("DBD_SurvivorState", "healthy")

    -- Dying: play down music, fade out ambient
    if survState == "dying" then
        if state ~= "down" then
            state = "down"
            if ambientSnd then ambientSnd:ChangeVolume(0, 1.0) end
            startDownLoop()
        end
        return
    end

    -- Dead: stop everything
    if survState == "dead" then
        if state ~= "idle" then stopAll() end
        return
    end

    -- Just healed from dying -> create fresh ambient with fade-in
    if state == "down" then
        stopDown()
        state = "ambient"
        startAmbient(FADE_IN)
    end

    -- Start ambient on first entry
    if state == "idle" then
        state = "ambient"
        startAmbient()
    end

    -- Terror radius logic (throttled for performance)
    if CurTime() - lastTRCheck >= TR_CHECK_INT then
        lastTRCheck = CurTime()
        cachedInTR = isInTerrorRadius(surv)
    end
    local inTR = cachedInTR

    if inTR then
        if state == "ambient" then
            state = "terror"
            if ambientSnd then ambientSnd:ChangeVolume(0, FADE_OUT) end
        elseif state == "terror_cooldown" then
            state = "terror"
        end
    else
        if state == "terror" then
            state = "terror_cooldown"
            trEndAt = CurTime() + TR_DELAY
        elseif state == "terror_cooldown" and CurTime() >= trEndAt then
            state = "ambient"
            startAmbient(FADE_IN)
        end
    end
end)

hook.Add("ShutDown", "DBD_MusicShutdown", stopAll)
