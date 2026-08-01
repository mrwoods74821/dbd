-- Client-side ambient music system for survivors
-- Plays mu_survivor_ambient_1-3.wav at 30% volume, looping with randomization
-- Starts immediately on client init

local AMBIENT_TRACKS = {
    "dbd/mu_survivor_ambient_1.wav",
    "dbd/mu_survivor_ambient_2.wav",
    "dbd/mu_survivor_ambient_3.wav",
}

local VOLUME = 0.3
local currentChannel = nil
local lastTrack = nil

local function PickRandomTrack()
    local available = {}
    for _, track in ipairs(AMBIENT_TRACKS) do
        if track ~= lastTrack then
            table.insert(available, track)
        end
    end
    if #available == 0 then available = AMBIENT_TRACKS end
    return table.Random(available)
end

local function PlayAmbientTrack()
    local track = PickRandomTrack()
    lastTrack = track

    sound.PlayFile("sound/" .. track, "noblock", function(channel, errID, errName)
        if errID or not IsValid(channel) then
            timer.Simple(2, PlayAmbientTrack)
            return
        end

        if IsValid(currentChannel) then
            currentChannel:Stop()
        end

        currentChannel = channel
        channel:SetVolume(VOLUME)
        channel:EnableLooping(true)
        channel:Play()
    end)
end

-- Start immediately on client init
hook.Add("InitPostEntity", "DBD_AmbientMusicStart", function()
    PlayAmbientTrack()
end)
