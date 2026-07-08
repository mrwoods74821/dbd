--[[ Console Variables ]]
-- Server Side
local TerrorStain = CreateConVar("dbd_terror_stain", 1, {FCVAR_ARCHIVE, FCVAR_NOTIFY, FCVAR_REPLICATED}, "Turning the Killer's stain on/off (1 or 0). Works only server side!")
local TerrorStainFOV = CreateConVar("dbd_terror_stain_fov", 65, {FCVAR_ARCHIVE, FCVAR_REPLICATED}, "Changes the illumination angle of the Killer's stain. Works only server side!", 0, 179)
local TerrorStainRange = CreateConVar("dbd_terror_stain_range", 210, {FCVAR_ARCHIVE, FCVAR_REPLICATED}, "Changes the range of the Killer's stain. Works only server side!", 0)
local TerrorStainOld = CreateConVar("dbd_terror_stain_old", 0, {FCVAR_ARCHIVE, FCVAR_REPLICATED}, "Enabling/disabling the use of the old look of the Killer's stain (1 or 0). Unlike the new one, you can adjust the range and angle of this stain. Works only server side!")
local TerrorInsidious = CreateConVar("dbd_terror_insidious", 0, {FCVAR_ARCHIVE, FCVAR_NOTIFY, FCVAR_REPLICATED}, "If enabled, the killer, who will stand still for a while, will receive the \"Undetectable\" status effect (just like the \"Insidious\" perk in DBD, 1 or 0). Works only server side!")
local TerrorInsidiousDelay = CreateConVar("dbd_terror_insidious_delay", 2, {FCVAR_ARCHIVE, FCVAR_REPLICATED}, "The time during which the killer must stand still to get the \"Undetectable\" status effect (from 0). Works only server side!", 0)
local TerrorMadnessStain = CreateConVar("dbd_terror_stain_madness", 0, {FCVAR_ARCHIVE, FCVAR_NOTIFY, FCVAR_REPLICATED}, "Enabling/disabling the appearance of the Killer's stain over entities whose madness level exceeds 200. Works only server side!")
local TerrorChaseFromAfar = CreateConVar("dbd_terror_chase_afar", 0, {FCVAR_ARCHIVE, FCVAR_REPLICATED}, "If enabled, the chase will be able to start even when the victim is not in range of the \"Close\" terror radius layer (1 or 0). Works only server side!")
local TerrorChaseDistance = CreateConVar("dbd_terror_chase_distance", (32 / 3), {FCVAR_ARCHIVE, FCVAR_REPLICATED}, "Changes the required distance in meters between the killer and the victim to start the chase. For larger values, you may need to enable \"dbd_terror_chase_afar\" convar. Works only server side!", 0)
-- Client Side
local TerrorAddonEnable = CreateClientConVar("dbd_terror_enabled", 1, true, true, "Enabling/disabling the use of the Terror Radius addon (1 or 0).")
local TerrorVolume = CreateClientConVar("dbd_terror_music_volume", 1, true, true, "Changes the Terror Radius' music volume value (from 0 to 1).", 0, 1)
local TerrorHeartbeat = CreateClientConVar("dbd_terror_heartbeat", 1, true, true, "Turning the Terror Radius' heartbeat on/off (1 or 0).")
local TerrorHeartbeatVolume = CreateClientConVar("dbd_terror_heartbeat_volume", 1, true, true, "Changes the Terror Radius' heartbeat volume value (from 0 to 1).", 0, 1)
local TerrorDetectionAlertChance = CreateClientConVar("dbd_terror_detection_alert_chance", 25, true, true, "Changes the chance (from 0 to 100) of playing the target detection warning sound when possessing the killer.", 0, 100)
local TerrorChaseEndVictim = CreateClientConVar("dbd_terror_chase_time_victim", 6, true, true, "Changes the approximate time value in seconds after which the chase music fades out if you have avoided the killer's line of sight (The value -1 = instantaneous music fading).", -1)
local TerrorChaseEndKiller = CreateClientConVar("dbd_terror_chase_time_killer", 3, true, true, "Changes the approximate time value in seconds after which the chase music fades out if you have lost your victim playing as killer (The value -1 = instantaneous music fading).", -1)
local TerrorDefaultMusic = CreateClientConVar("dbd_terror_default_music", -1, true , true, "Changes the default terror radius music used for killers with no unique terror radius music to 1 of 6 possible options. Values: 0 = Default #1, 1 = Default #2, 2 = Closing In (Default #3), 3 = Blood Trail (Default #4), 4 = No Place To Hide (Default #5), 5 = Default #6. Other numeric values will make the music random.")
local TerrorLegionMixtape = CreateClientConVar("dbd_terror_legion_mixtape", -1, true , true, "Changes the Legion's chase music to 1 of 6 possible options (the default one and 5 from mix tape addons). Values: 0 = No Mix Tape, 1 = Julie's Mix Tape, 2 = Joey's Mix Tape, 3 = Susie's Mix Tape, 4 = Frank's Mix Tape, 5 = Fuming Mix Tape. Other numeric values will make the music random.")
local TerrorStinger = CreateClientConVar("dbd_terror_stinger", 1, true, true, "Enabling/disabling the stinger sound which plays when the killer starts moving after standing still for some time (1 or 0).")
-- In Progress
-- local TerrorLayerClose = CreateConVar("dbd_terror_layer_close_ratio", 1, {FCVAR_ARCHIVE, FCVAR_REPLICATED}, "Changes the value indicating which part of the terror radius the \"Close\" layer will occupy. The ratio of the \"Far\" layer will be determined according to the values of the ratios of the \"Close\" and \"Near\" layers. Value from 0 to 3 (Max. Terror Radius * Ratio / 3).", 0, 3)
-- local TerrorLayerNear = CreateConVar("dbd_terror_layer_near_ratio", 2, {FCVAR_ARCHIVE, FCVAR_REPLICATED}, "Changes the value indicating which part of the terror radius the \"Near\" layer will occupy. The ratio of the \"Far\" layer will be determined according to the values of the ratios of the \"Close\" and \"Near\" layers. Value from 0 to 3 (Max. Terror Radius * Ratio / 3).", 0, 3)

-- List of Killers
local killersDefault = {
    ["npc_drg_dbdanimatronic"] = "animatronic",
    ["npc_drg_dbdartist"] = "artist",
    ["npc_drg_dbdblight"] = "blight",
    ["npc_drg_dbdcannibal"] = "default",
    ["npc_drg_dbdcenobite"] = "cenobite",
    ["npc_drg_dbdchucky"] = "chucky",
    ["npc_drg_dbdclown"] = "clown",
    ["npc_drg_dbddeathslinger"] = "deathslinger",
    ["npc_drg_dbddemogorgon"] = "demogorgon",
    ["npc_drg_dbddoctor"] = "doctor",
    ["npc_drg_dbddredge"] = "dredge",
    ["npc_drg_dbdexecutioner"] = "executioner",
    ["npc_drg_dbdghostface"] = "ghost",
    ["npc_drg_dbdhag"] = "hag",
    ["npc_drg_dbdhillbilly"] = "hillbilly",
    ["npc_drg_dbdhuntress"] = "default",
    ["npc_drg_dbdknight"] = "knight",
    ["npc_drg_dbdlegionfemale"] = "legion",
    ["npc_drg_dbdlegionmale"] = "legion",
    ["npc_drg_dbdmastermind"] = "mastermind",
    ["npc_drg_dbdnemesis"] = "nemesis",
    ["npc_drg_dbdnightmare"] = "default",
    ["npc_drg_dbdnurse"] = "nurse",
    ["npc_drg_dbdoni"] = "oni",
    ["npc_drg_dbdonryo"] = "onryo",
    ["npc_drg_dbdpig"] = "default",
    ["npc_drg_dbdplague"] = "default",
    ["npc_drg_dbdshape"] = "shape",
    ["npc_drg_dbdsingularity"] = "singularity",
    ["npc_drg_dbdskullmerchant"] = "skullmerchant",
    ["npc_drg_dbdspirit"] = "spirit",
    ["npc_drg_dbdtrapper"] = "default",
    ["npc_drg_dbdtrickster"] = "trickster",
    ["npc_drg_dbdtwins"] = "twins",
    ["npc_drg_dbdunknown"] = "unknown",
    ["npc_drg_dbdwraith"] = "default",
    ["npc_drg_dbdxenomorph"] = "alien",
}

-- List of Killers' Max Terror Radius
local terrorRadiusDefault = {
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
    ["npc_drg_dbdunknown"] = 32,
    ["npc_drg_dbdwraith"] = 32,
    ["npc_drg_dbdxenomorph"] = 32,
}

-- List of Killers' Real Names
local killersNames = {
    ["npc_drg_dbdanimatronic"] = "The Animatronic",
    ["npc_drg_dbdartist"] = "The Artist",
    ["npc_drg_dbdblight"] = "The Blight",
    ["npc_drg_dbdcannibal"] = "The Cannibal",
    ["npc_drg_dbdcenobite"] = "The Cenobite",
    ["npc_drg_dbdchucky"] = "The Good Guy",
    ["npc_drg_dbdclown"] = "The Clown",
    ["npc_drg_dbddeathslinger"] = "The Deathslinger",
    ["npc_drg_dbddemogorgon"] = "The Demogorgon",
    ["npc_drg_dbddoctor"] = "The Doctor",
    ["npc_drg_dbddredge"] = "The Dredge",
    ["npc_drg_dbdexecutioner"] = "The Executioner",
    ["npc_drg_dbdghostface"] = "The Ghost",
    ["npc_drg_dbdhag"] = "The Hag",
    ["npc_drg_dbdhillbilly"] = "The Hillbilly",
    ["npc_drg_dbdhuntress"] = "The Huntress",
    ["npc_drg_dbdknight"] = "The Knight",
    ["npc_drg_dbdlegionfemale"] = "The Legion (Female)",
    ["npc_drg_dbdlegionmale"] = "The Legion (Male)",
    ["npc_drg_dbdmastermind"] = "The Mastermind",
    ["npc_drg_dbdnemesis"] = "The Nemesis",
    ["npc_drg_dbdnightmare"] = "The Nightmare",
    ["npc_drg_dbdnurse"] = "The Nurse",
    ["npc_drg_dbdoni"] = "The Oni",
    ["npc_drg_dbdonryo"] = "The Onryo",
    ["npc_drg_dbdpig"] = "The Pig",
    ["npc_drg_dbdplague"] = "The Plague",
    ["npc_drg_dbdshape"] = "The Shape",
    ["npc_drg_dbdsingularity"] = "The Singularity",
    ["npc_drg_dbdskullmerchant"] = "The Skull Merchant",
    ["npc_drg_dbdspirit"] = "The Spirit",
    ["npc_drg_dbdtrapper"] = "The Trapper",
    ["npc_drg_dbdtrickster"] = "The Trickster",
    ["npc_drg_dbdtwins"] = "The Twins",
    ["npc_drg_dbdunknown"] = "The Unknown",
    ["npc_drg_dbdwraith"] = "The Wraith",
    ["npc_drg_dbdxenomorph"] = "The Xenomorph"
}

-- List of Fake Killers
local fakeKillers = {
    ["npc_drg_dbdillusionstat"] = "npc_drg_dbddoctor",
    ["npc_drg_dbdillusionmove"] = "npc_drg_dbddoctor",
    ["npc_drg_dbdhaghusk"] = "npc_drg_dbdhag",
    ["npc_drg_dbdspirithusk"] = "npc_drg_dbdspirit",
    ["npc_drg_dbdknighthusk"] = "npc_drg_dbdknight"
}

-- Custom ConVars
if CLIENT then

    -- Creating a console variable for each killer
    for class, value in pairs(killersDefault) do
        if value ~= "default" then -- "Unique" Ones
            if class == "npc_drg_dbdlegionmale" then
                CreateClientConVar("dbd_terror_music_legionm", value, true, false, "The terror radius music for \"" .. killersNames[class] .. "\".")
                CreateClientConVar("dbd_terror_radius_legionm", terrorRadiusDefault[class], true, false, "The max terror radius for \"" .. killersNames[class] .. "\".")
                continue
            elseif class == "npc_drg_dbdlegionfemale" then
                CreateClientConVar("dbd_terror_music_legionf", value, true, false, "The terror radius music for \"" .. killersNames[class] .. "\".")
                CreateClientConVar("dbd_terror_radius_legionf", terrorRadiusDefault[class], true, false, "The max terror radius for \"" .. killersNames[class] .. "\".")
                continue
            end
            CreateClientConVar("dbd_terror_music_" .. value, value, true, false, "The terror radius music for \"" .. killersNames[class] .. "\".")
            CreateClientConVar("dbd_terror_radius_" .. value, terrorRadiusDefault[class], true, false, "The max terror radius for \"" .. killersNames[class] .. "\".")
        else -- "Default" Ones
            if class == "npc_drg_dbdcannibal" then
                CreateClientConVar("dbd_terror_music_cannibal", value, true, false, "The terror radius music for \"" .. killersNames[class] .. "\".")
                CreateClientConVar("dbd_terror_radius_cannibal", terrorRadiusDefault[class], true, false, "The max terror radius for \"" .. killersNames[class] .. "\".")
            elseif class == "npc_drg_dbdhuntress" then
                CreateClientConVar("dbd_terror_music_huntress", value, true, false, "The terror radius music for \"" .. killersNames[class] .. "\".")
                CreateClientConVar("dbd_terror_radius_huntress", terrorRadiusDefault[class], true, false, "The max terror radius for \"" .. killersNames[class] .. "\".")
            elseif class == "npc_drg_dbdnightmare" then
                CreateClientConVar("dbd_terror_music_nightmare", value, true, false, "The terror radius music for \"" .. killersNames[class] .. "\".")
                CreateClientConVar("dbd_terror_radius_nightmare", terrorRadiusDefault[class], true, false, "The max terror radius for \"" .. killersNames[class] .. "\".")
            elseif class == "npc_drg_dbdpig" then
                CreateClientConVar("dbd_terror_music_pig", value, true, false, "The terror radius music for \"" .. killersNames[class] .. "\".")
                CreateClientConVar("dbd_terror_radius_pig", terrorRadiusDefault[class], true, false, "The max terror radius for \"" .. killersNames[class] .. "\".")
            elseif class == "npc_drg_dbdplague" then
                CreateClientConVar("dbd_terror_music_plague", value, true, false, "The terror radius music for \"" .. killersNames[class] .. "\".")
                CreateClientConVar("dbd_terror_radius_plague", terrorRadiusDefault[class], true, false, "The max terror radius for \"" .. killersNames[class] .. "\".")
            elseif class == "npc_drg_dbdtrapper" then
                CreateClientConVar("dbd_terror_music_trapper", value, true, false, "The terror radius music for \"" .. killersNames[class] .. "\".")
                CreateClientConVar("dbd_terror_radius_trapper", terrorRadiusDefault[class], true, false, "The max terror radius for \"" .. killersNames[class] .. "\".")
            elseif class == "npc_drg_dbdwraith" then
                CreateClientConVar("dbd_terror_music_wraith", value, true, false, "The terror radius music for \"" .. killersNames[class] .. "\".")
                CreateClientConVar("dbd_terror_radius_wraith", terrorRadiusDefault[class], true, false, "The max terror radius for \"" .. killersNames[class] .. "\".")
            end
        end
    end

    -- Console command to save ConVars to JSON file
    concommand.Add("dbd_terror_save_killers_convars", function(ply, cmd, args, argsStr)
        local killersConVarsValues = {}
        local terrorRadiusConVarsValues = {}
        for class, value in pairs(killersDefault) do
            if value ~= "default" then
                if class == "npc_drg_dbdlegionmale" then
                    killersConVarsValues[class] = GetConVar("dbd_terror_music_legionm"):GetString()
                    terrorRadiusConVarsValues[class] = GetConVar("dbd_terror_radius_legionm"):GetFloat()
                    continue
                elseif class == "npc_drg_dbdlegionfemale" then
                    killersConVarsValues[class] = GetConVar("dbd_terror_music_legionf"):GetString()
                    terrorRadiusConVarsValues[class] = GetConVar("dbd_terror_radius_legionf"):GetFloat()
                    continue
                end
                killersConVarsValues[class] = GetConVar("dbd_terror_music_" .. value):GetString()
                terrorRadiusConVarsValues[class] = GetConVar("dbd_terror_radius_" .. value):GetFloat()
            else -- "Default" Ones
                if class == "npc_drg_dbdcannibal" then
                    killersConVarsValues[class] = GetConVar("dbd_terror_music_cannibal"):GetString()
                    terrorRadiusConVarsValues[class] = GetConVar("dbd_terror_radius_cannibal"):GetFloat()
                elseif class == "npc_drg_dbdhuntress" then
                    killersConVarsValues[class] = GetConVar("dbd_terror_music_huntress"):GetString()
                    terrorRadiusConVarsValues[class] = GetConVar("dbd_terror_radius_huntress"):GetFloat()
                elseif class == "npc_drg_dbdnightmare" then
                    killersConVarsValues[class] = GetConVar("dbd_terror_music_nightmare"):GetString()
                    terrorRadiusConVarsValues[class] = GetConVar("dbd_terror_radius_nightmare"):GetFloat()
                elseif class == "npc_drg_dbdpig" then
                    killersConVarsValues[class] = GetConVar("dbd_terror_music_pig"):GetString()
                    terrorRadiusConVarsValues[class] = GetConVar("dbd_terror_radius_pig"):GetFloat()
                elseif class == "npc_drg_dbdplague" then
                    killersConVarsValues[class] = GetConVar("dbd_terror_music_plague"):GetString()
                    terrorRadiusConVarsValues[class] = GetConVar("dbd_terror_radius_plague"):GetFloat()
                elseif class == "npc_drg_dbdtrapper" then
                    killersConVarsValues[class] = GetConVar("dbd_terror_music_trapper"):GetString()
                    terrorRadiusConVarsValues[class] = GetConVar("dbd_terror_radius_trapper"):GetFloat()
                elseif class == "npc_drg_dbdwraith" then
                    killersConVarsValues[class] = GetConVar("dbd_terror_music_wraith"):GetString()
                    terrorRadiusConVarsValues[class] = GetConVar("dbd_terror_radius_wraith"):GetFloat()
                end
            end
        end

        -- "killers.json"
        if file.Exists("dbd_terrorradius/killers.json", "DATA") then
            local custom = util.JSONToTable(file.Read("dbd_terrorradius/killers.json"))
            local valid = true
            if not istable(custom) then
                valid = false
                MsgC(Color(255, 64, 64), "The existing file \"killers.json\" has errors (cannot be converted to a table).\n", Color(255, 221, 102), "The file will be replaced with a new one.\n")
            end

            if valid then
                for key, value in pairs(custom) do
                    if not (isstring(key) and isstring(value)) then
                        valid = false
                        MsgC(Color(255, 64, 64), "The existing file \"killers.json\" has errors (some keys or values have an incorrect data format).\n", Color(255, 221, 102), "The file will be replaced with a new one.\n")
                        break
                    end
                end
            end

            if valid then
                table.Merge(custom, killersConVarsValues)
                local converted = util.TableToJSON(custom)
                file.Write("dbd_terrorradius/killers.json", converted)
                MsgC(Color(100, 230, 100), "Console variables have been successfully merged with the values of the custom file \"killers.json\"!\n")
            end

            if not valid then
                local converted = util.TableToJSON(killersConVarsValues)
                file.Write("dbd_terrorradius/killers.json", converted)
            end
        else
            local converted = util.TableToJSON(killersConVarsValues)
            file.Write("dbd_terrorradius/killers.json", converted)
        end

        -- "terrors.json"
        if file.Exists("dbd_terrorradius/terrors.json", "DATA") then
            local custom = util.JSONToTable(file.Read("dbd_terrorradius/terrors.json"))
            local valid = true
            if not istable(custom) then
                valid = false
                MsgC(Color(255, 128, 32), "The existing file \"terrors.json\" has errors (cannot be converted to a table).\n", Color(255, 221, 102), "The file will be replaced with a new one.\n")
            end

            if valid then
                for key, value in pairs(custom) do
                    if not (isstring(key) and isnumber(value)) then
                        valid = false
                        MsgC(Color(255, 128, 32), "The existing file \"terrors.json\" has errors (some keys or values have an incorrect data format).\n", Color(255, 221, 102), "The file will be replaced with a new one.\n")
                        break
                    end
                end
            end

            if valid then
                table.Merge(custom, terrorRadiusConVarsValues)
                local converted = util.TableToJSON(custom)
                file.Write("dbd_terrorradius/terrors.json", converted)
                MsgC(Color(100, 230, 100), "Console variables have been successfully merged with the values of the custom file \"terrors.json\"!\n")
            end

            if not valid then
                local converted = util.TableToJSON(terrorRadiusConVarsValues)
                file.Write("dbd_terrorradius/terrors.json", converted)
            end
        else
            local converted = util.TableToJSON(terrorRadiusConVarsValues)
            file.Write("dbd_terrorradius/terrors.json", converted)
        end
        notification.AddLegacy("#hint.dbd_save_convars_success", 0, 5)
        surface.PlaySound("buttons/button15.wav")
    end, nil, "Saving values with music and the maximum terror radius of each DBD killer's console variables to the \"killers.json\" and \"terrors.json\" files.")
    concommand.Add("dbd_terror_reset_killers_convars", function(ply, cmd, args, argsStr)
        for class, value in pairs(killersDefault) do
            if value ~= "default" then
                if class == "npc_drg_dbdlegionmale" then
                    GetConVar("dbd_terror_music_legionm"):SetString(value)
                    GetConVar("dbd_terror_radius_legionm"):SetFloat(terrorRadiusDefault[class])
                    continue
                elseif class == "npc_drg_dbdlegionfemale" then
                    GetConVar("dbd_terror_music_legionf"):SetString(value)
                    GetConVar("dbd_terror_radius_legionf"):SetFloat(terrorRadiusDefault[class])
                    continue
                end
                GetConVar("dbd_terror_music_" .. value):SetString(value)
                GetConVar("dbd_terror_radius_" .. value):SetFloat(terrorRadiusDefault[class])
            else -- "Default" Ones
                if class == "npc_drg_dbdcannibal" then
                    GetConVar("dbd_terror_music_cannibal"):SetString(value)
                    GetConVar("dbd_terror_radius_cannibal"):SetFloat(terrorRadiusDefault[class])
                elseif class == "npc_drg_dbdhuntress" then
                    GetConVar("dbd_terror_music_huntress"):SetString(value)
                    GetConVar("dbd_terror_radius_huntress"):SetFloat(terrorRadiusDefault[class])
                elseif class == "npc_drg_dbdnightmare" then
                    GetConVar("dbd_terror_music_nightmare"):SetString(value)
                    GetConVar("dbd_terror_radius_nightmare"):SetFloat(terrorRadiusDefault[class])
                elseif class == "npc_drg_dbdpig" then
                    GetConVar("dbd_terror_music_pig"):SetString(value)
                    GetConVar("dbd_terror_radius_pig"):SetFloat(terrorRadiusDefault[class])
                elseif class == "npc_drg_dbdplague" then
                    GetConVar("dbd_terror_music_plague"):SetString(value)
                    GetConVar("dbd_terror_radius_plague"):SetFloat(terrorRadiusDefault[class])
                elseif class == "npc_drg_dbdtrapper" then
                    GetConVar("dbd_terror_music_trapper"):SetString(value)
                    GetConVar("dbd_terror_radius_trapper"):SetFloat(terrorRadiusDefault[class])
                elseif class == "npc_drg_dbdwraith" then
                    GetConVar("dbd_terror_music_wraith"):SetString(value)
                    GetConVar("dbd_terror_radius_wraith"):SetFloat(terrorRadiusDefault[class])
                end
            end
        end
        MsgC(Color(100, 230, 100), "The current values of the console variables have been successfully reset to their default values!\n")
        notification.AddLegacy("#hint.dbd_reset_convars_success", 2, 5)
        surface.PlaySound("buttons/button15.wav")
    end, nil, "Resets values with music and the maximum terror radius to default values of each DBD killer's console variables.")
end

local killers = {}
local terrorRadius = {}
table.CopyFromTo(killersDefault, killers)
table.CopyFromTo(terrorRadiusDefault, terrorRadius)

-- JSON Custom Settings
function CustomJSONCheck()
    if SERVER then
        -- "killers.json"
        if file.Exists("dbd_terrorradius/killers.json", "DATA") then
            local custom = util.JSONToTable(file.Read("dbd_terrorradius/killers.json"))
            local valid = true
            if not istable(custom) then valid = false end
            if valid then
                for key, value in pairs(custom) do
                    if not (isstring(key) and isstring(value)) then
                        valid = false
                        break
                    end
                end
            end

            if valid then
                table.CopyFromTo(killersDefault, killers)
                table.Merge(killers, custom)
            end
        end

        -- "terrors.json"
        if file.Exists("dbd_terrorradius/terrors.json", "DATA") then
            local custom = util.JSONToTable(file.Read("dbd_terrorradius/terrors.json"))
            local valid = true
            if not istable(custom) then valid = false end
            if valid then
                for key, value in pairs(custom) do
                    if not (isstring(key) and isnumber(value)) then
                        valid = false
                        break
                    end
                end
            end

            if valid then
                table.CopyFromTo(terrorRadiusDefault, terrorRadius)
                table.Merge(terrorRadius, custom)
            end
        end
    end

    if CLIENT then
        file.CreateDir("dbd_terrorradius")
        -- "killers.json"
        if file.Exists("dbd_terrorradius/killers.json", "DATA") then
            local custom = util.JSONToTable(file.Read("dbd_terrorradius/killers.json"))
            local valid = true
            if not istable(custom) then
                MsgC(Color(255, 64, 64), "\nError: The user file \"garrysmod/data/dbd_terrorradius/killers.json\" cannot be used.\nThe file contains an error in the modified data that cannot be converted to a table.\nPlease correct the data (it is also possible to delete \"killers.json\" file and restart the addon or run \"dbd_terror_reset_killers_convars\" and then \"dbd_terror_save_killers_convars\" console commands to reset everything to default).\n")
                valid = false
            end

            if valid then
                for key, value in pairs(custom) do
                    if not (isstring(key) and isstring(value)) then
                        MsgC(Color(255, 64, 64), "\nError: The user file \"garrysmod/data/dbd_terrorradius/killers.json\" cannot be used.\nThe key ", Color(255, 221, 102, 255), "\"", key, "\"", Color(255, 64, 64), " (must be a string) or value ", Color(136, 221, 255, 255), "\"", value, "\"", Color(255, 64, 64), " (must be a string) has the wrong data type.\nPlease change the data type to the required one (it is also possible to delete \"killers.json\" file and restart the addon or run \"dbd_terror_reset_killers_convars\" and then \"dbd_terror_save_killers_convars\" console commands to reset everything to default).\n")
                        valid = false
                        break
                    end
                end
            end

            if valid then
                table.CopyFromTo(killersDefault, killers)
                table.Merge(killers, custom)
            end
        else
            local converted = util.TableToJSON(killersDefault)
            file.Write("dbd_terrorradius/killers.json", converted)
        end

        -- "terrors.json"
        if file.Exists("dbd_terrorradius/terrors.json", "DATA") then
            local custom = util.JSONToTable(file.Read("dbd_terrorradius/terrors.json"))
            local valid = true
            if not istable(custom) then
                MsgC(Color(255, 128, 32), "\nError: The user file \"garrysmod/data/dbd_terrorradius/terrors.json\" cannot be used.\nThe file contains an error in the modified data that cannot be converted to a table.\nPlease correct the data (it is also possible to delete \"terrors.json\" file and restart the addon or run \"dbd_terror_reset_killers_convars\" and then \"dbd_terror_save_killers_convars\" console commands to reset everything to default).\n")
                valid = false
            end

            if valid then
                for key, value in pairs(custom) do
                    if not (isstring(key) and isnumber(value)) then
                        MsgC(Color(255, 128, 32), "\nError: The user file \"garrysmod/data/dbd_terrorradius/terrors.json\" cannot be used.\nThe key ", Color(255, 221, 102, 255), "\"", key, "\"", Color(255, 128, 32), " (must be a string) or value ", Color(136, 221, 255, 255), "\"", value, "\"", Color(255, 128, 32), " (must be a number) has the wrong data type.\nPlease change the data type to the required one (it is also possible to delete \"terrors.json\" file and restart the addon or run \"dbd_terror_reset_killers_convars\" and then \"dbd_terror_save_killers_convars\" console commands to reset everything to default).\n")
                        valid = false
                        break
                    end
                end
            end

            if valid then
                table.CopyFromTo(terrorRadiusDefault, terrorRadius)
                table.Merge(terrorRadius, custom)
            end
        else
            local converted = util.TableToJSON(terrorRadiusDefault)
            file.Write("dbd_terrorradius/terrors.json", converted)
        end

    end
end

CustomJSONCheck()

-- Terror Radius Options Menu
if CLIENT then
    hook.Add("AddToolMenuCategories", "DBD_TR_CreateMenu", function()
        spawnmenu.AddToolCategory("Utilities", "DBDTerrorRadius", "#spawnmenu.utilities.dbd_terrorradius") end)
    hook.Add("PopulateToolMenu", "DBD_TR_PopulateMenu", function()
        spawnmenu.AddToolMenuOption("Utilities", "DBDTerrorRadius", "Custom_Menu_TerrorRadius_Client", "#utilities.dbd_terrorradius.client_options", "", "", function(panel)
            panel:Clear()
    
            panel:Help("#utilities.dbd_terrorradius.client_options.help")

            -- Addon Enable/Disable
            panel:CheckBox("#utilities.dbd_terrorradius.client_options.addon_enable", "dbd_terror_enabled")
            panel:ControlHelp("#utilities.dbd_terrorradius.client_options.addon_enable.help")

            -- Music Volume
            panel:NumSlider("#utilities.dbd_terrorradius.client_options.music_volume", "dbd_terror_music_volume", 0, 1, 2)
            panel:ControlHelp("#utilities.dbd_terrorradius.client_options.music_volume.help")

            -- Terror Heartbeat
            panel:CheckBox("#utilities.dbd_terrorradius.client_options.heartbeat", "dbd_terror_heartbeat")
            panel:ControlHelp("#utilities.dbd_terrorradius.client_options.heartbeat.help")

            -- Heartbeat Volume
            panel:NumSlider("#utilities.dbd_terrorradius.client_options.heartbeat_volume", "dbd_terror_heartbeat_volume", 0, 1, 2)
            panel:ControlHelp("#utilities.dbd_terrorradius.client_options.heartbeat_volume.help")
            
            -- Detection Alert Sound Chance
            panel:NumSlider("#utilities.dbd_terrorradius.client_options.detection_alert_chance", "dbd_terror_detection_alert_chance", 0, 100, 0)
            panel:ControlHelp("#utilities.dbd_terrorradius.client_options.detection_alert_chance.help")

            -- Chase Music End (as Victim and as Killer)
            panel:Help("#utilities.dbd_terrorradius.client_options.chase_time")
            panel:NumSlider("#utilities.dbd_terrorradius.client_options.chase_time.victim", "dbd_terror_chase_time_victim", -1, 60, 0)
            panel:ControlHelp("("..string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), "6")..")")
            panel:NumSlider("#utilities.dbd_terrorradius.client_options.chase_time.killer", "dbd_terror_chase_time_killer", -1, 60, 0)
            panel:ControlHelp("("..string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), "3")..")")
            panel:Help("")
            panel:ControlHelp("#utilities.dbd_terrorradius.client_options.chase_time.help")

            -- Stinger Sound
            panel:CheckBox("#utilities.dbd_terrorradius.client_options.stinger_enable", "dbd_terror_stinger")
            panel:ControlHelp("#utilities.dbd_terrorradius.client_options.stinger_enable.help")
            
            -- The Default Terror Radius Music
            local DefaultMusicChoice = panel:ComboBox("#utilities.dbd_terrorradius.client_options.default_music", "dbd_terror_default_music")
            DefaultMusicChoice:AddChoice("#utilities.dbd_terrorradius.random", -1, false)
            DefaultMusicChoice:AddChoice("#utilities.dbd_terrorradius.client_options.default_music.1", 0, false)
            DefaultMusicChoice:AddChoice("#utilities.dbd_terrorradius.client_options.default_music.2", 1, false)
            DefaultMusicChoice:AddChoice("#utilities.dbd_terrorradius.client_options.default_music.3", 2, false)
            DefaultMusicChoice:AddChoice("#utilities.dbd_terrorradius.client_options.default_music.4", 3, false)
            DefaultMusicChoice:AddChoice("#utilities.dbd_terrorradius.client_options.default_music.5", 4, false)
            DefaultMusicChoice:AddChoice("#utilities.dbd_terrorradius.client_options.default_music.6", 5, false)
            panel:ControlHelp("#utilities.dbd_terrorradius.client_options.default_music.help")
            
            -- The Legion's Mix Tape
            local MixTapeChoice = panel:ComboBox("#utilities.dbd_terrorradius.client_options.legion_mixtape", "dbd_terror_legion_mixtape")
            MixTapeChoice:AddChoice("#utilities.dbd_terrorradius.random", -1, false, "dbd_terrorradius/UnknownItem.png")
            MixTapeChoice:AddChoice("#utilities.dbd_terrorradius.client_options.legion_mixtape.none", 0, false, "dbd_terrorradius/FeralFrenzy.png")
            MixTapeChoice:AddChoice("#utilities.dbd_terrorradius.client_options.legion_mixtape.julie", 1, false, "dbd_terrorradius/FulliconAddon_juliesMixTape.png")
            MixTapeChoice:AddChoice("#utilities.dbd_terrorradius.client_options.legion_mixtape.joey", 2, false, "dbd_terrorradius/FulliconAddon_joeysMixTape.png")
            MixTapeChoice:AddChoice("#utilities.dbd_terrorradius.client_options.legion_mixtape.susie", 3, false, "dbd_terrorradius/FulliconAddon_susiesMixTape.png")
            MixTapeChoice:AddChoice("#utilities.dbd_terrorradius.client_options.legion_mixtape.frank", 4, false, "dbd_terrorradius/FulliconAddon_franksMixTape.png")
            MixTapeChoice:AddChoice("#utilities.dbd_terrorradius.client_options.legion_mixtape.fuming", 5, false, "dbd_terrorradius/FulliconAddon_fumingMixTape.png")
            panel:ControlHelp("#utilities.dbd_terrorradius.client_options.legion_mixtape.help")
        end)
        spawnmenu.AddToolMenuOption("Utilities", "DBDTerrorRadius", "Custom_Menu_TerrorRadius_Server", "#utilities.dbd_terrorradius.server_options", "", "", function(panel)
            panel:Clear()
    
            panel:Help("#utilities.dbd_terrorradius.server_options.help")

            -- The Killer's Red Stain
            panel:CheckBox("#utilities.dbd_terrorradius.server_options.red_stain", "dbd_terror_stain")
            panel:ControlHelp("#utilities.dbd_terrorradius.server_options.red_stain.help")

            -- The Old Killer's Red Stain
            panel:CheckBox("#utilities.dbd_terrorradius.server_options.red_stain_old", "dbd_terror_stain_old")
            panel:ControlHelp("#utilities.dbd_terrorradius.server_options.red_stain_old.help")
            
            -- Stain's FOV
            panel:NumSlider("#utilities.dbd_terrorradius.server_options.red_stain_fov", "dbd_terror_stain_fov", 0, 179, 2)
            panel:ControlHelp("#utilities.dbd_terrorradius.server_options.red_stain_fov.help")
            
            -- Stain's Range
            panel:NumSlider("#utilities.dbd_terrorradius.server_options.red_stain_range", "dbd_terror_stain_range", 0, 1000, 2)
            panel:ControlHelp("#utilities.dbd_terrorradius.server_options.red_stain_range.help")

            -- Madness Stain
            panel:CheckBox("#utilities.dbd_terrorradius.server_options.madness_stain", "dbd_terror_stain_madness")
            panel:ControlHelp("#utilities.dbd_terrorradius.server_options.madness_stain.help")

            -- Chase Distance & Chase From Afar
            panel:NumSlider("#utilities.dbd_terrorradius.server_options.chase_distance", "dbd_terror_chase_distance", 0, 256)
            panel:ControlHelp("#utilities.dbd_terrorradius.server_options.chase_distance.help")
            panel:CheckBox("#utilities.dbd_terrorradius.server_options.chase_afar", "dbd_terror_chase_afar")
            panel:ControlHelp("#utilities.dbd_terrorradius.server_options.chase_afar.help")

            -- Insidious Effect
            panel:CheckBox("#utilities.dbd_terrorradius.server_options.insidious_enable", "dbd_terror_insidious")
            panel:ControlHelp("#utilities.dbd_terrorradius.server_options.insidious_enable.help")

            -- Insidious Effect Delay
            panel:NumSlider("#utilities.dbd_terrorradius.server_options.insidious_delay", "dbd_terror_insidious_delay", 0, 30, 2)
            panel:ControlHelp("#utilities.dbd_terrorradius.server_options.insidious_delay.help")

            -- panel:ColorPicker("Color Picker", "", "", "", "")

        end)
        spawnmenu.AddToolMenuOption("Utilities", "DBDTerrorRadius", "Custom_Menu_TerrorRadius_Music", "#utilities.dbd_terrorradius.music", "", "", function(panel)
            panel:Clear()

            -- Settings to Change Terror Radius' Music
            panel:Help("#utilities.dbd_terrorradius.music.help_purpose")
            panel:Help("#utilities.dbd_terrorradius.music.help_json")
            panel:Help("#utilities.dbd_terrorradius.music.help_more")
            panel:AddItem(panel:Button("#utilities.dbd_terrorradius.reset", "dbd_terror_reset_killers_convars"), panel:Button("#utilities.dbd_terrorradius.save", "dbd_terror_save_killers_convars"))
            for class, value in SortedPairs(killersDefault) do
                if value ~= "default" then
                    if class == "npc_drg_dbdlegionmale" then
                        panel:TextEntry(killersNames[class], "dbd_terror_music_legionm"):SetPlaceholderText("#empty")
                        panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), value))
                        continue
                    elseif class == "npc_drg_dbdlegionfemale" then
                        panel:TextEntry(killersNames[class], "dbd_terror_music_legionf"):SetPlaceholderText("#empty")
                        panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), value))
                        continue
                    end
                    panel:TextEntry(killersNames[class], "dbd_terror_music_" .. value):SetPlaceholderText("#empty")
                    panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), value))
                else
                    if class == "npc_drg_dbdcannibal" then
                        panel:TextEntry(killersNames[class], "dbd_terror_music_cannibal"):SetPlaceholderText("#empty")
                        panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), value))
                    elseif class == "npc_drg_dbdhuntress" then
                        panel:TextEntry(killersNames[class], "dbd_terror_music_huntress"):SetPlaceholderText("#empty")
                        panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), value))
                    elseif class == "npc_drg_dbdnightmare" then
                        panel:TextEntry(killersNames[class], "dbd_terror_music_nightmare"):SetPlaceholderText("#empty")
                        panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), value))
                    elseif class == "npc_drg_dbdpig" then
                        panel:TextEntry(killersNames[class], "dbd_terror_music_pig"):SetPlaceholderText("#empty")
                        panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), value))
                    elseif class == "npc_drg_dbdplague" then
                        panel:TextEntry(killersNames[class], "dbd_terror_music_plague"):SetPlaceholderText("#empty")
                        panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), value))
                    elseif class == "npc_drg_dbdtrapper" then
                        panel:TextEntry(killersNames[class], "dbd_terror_music_trapper"):SetPlaceholderText("#empty")
                        panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), value))
                    elseif class == "npc_drg_dbdwraith" then
                        panel:TextEntry(killersNames[class], "dbd_terror_music_wraith"):SetPlaceholderText("#empty")
                        panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), value))
                    end
                end
            end
            panel:AddItem(panel:Button("#utilities.dbd_terrorradius.reset", "dbd_terror_reset_killers_convars"), panel:Button("#utilities.dbd_terrorradius.save", "dbd_terror_save_killers_convars"))
        end)
        spawnmenu.AddToolMenuOption("Utilities", "DBDTerrorRadius", "Custom_Menu_TerrorRadius_Radii", "#utilities.dbd_terrorradius.radii", "", "", function(panel)
            panel:Clear()

            -- Settings to Change Terror Radius' Max Distance
            panel:Help("#utilities.dbd_terrorradius.radii.help_purpose")
            panel:Help("#utilities.dbd_terrorradius.radii.help_json")
            panel:Help("#utilities.dbd_terrorradius.radii.help_more")
            panel:AddItem(panel:Button("#utilities.dbd_terrorradius.reset", "dbd_terror_reset_killers_convars"), panel:Button("#utilities.dbd_terrorradius.save", "dbd_terror_save_killers_convars"))
            for class, value in SortedPairs(killersDefault) do
                if value ~= "default" then
                    if class == "npc_drg_dbdlegionmale" then
                        panel:NumSlider(killersNames[class], "dbd_terror_radius_legionm", 0, 256, 0)
                        panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), tostring(terrorRadiusDefault[class])))
                        continue
                    elseif class == "npc_drg_dbdlegionfemale" then
                        panel:NumSlider(killersNames[class], "dbd_terror_radius_legionf", 0, 256, 0)
                        panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), tostring(terrorRadiusDefault[class])))
                        continue
                    end
                    panel:NumSlider(killersNames[class], "dbd_terror_radius_" .. value, 0, 256, 0)
                    panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), tostring(terrorRadiusDefault[class])))
                else
                    if class == "npc_drg_dbdcannibal" then
                        panel:NumSlider(killersNames[class], "dbd_terror_radius_cannibal", 0, 256, 0)
                        panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), tostring(terrorRadiusDefault[class])))
                    elseif class == "npc_drg_dbdhuntress" then
                        panel:NumSlider(killersNames[class], "dbd_terror_radius_huntress", 0, 256, 0)
                        panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), tostring(terrorRadiusDefault[class])))
                    elseif class == "npc_drg_dbdnightmare" then
                        panel:NumSlider(killersNames[class], "dbd_terror_radius_nightmare", 0, 256, 0)
                        panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), tostring(terrorRadiusDefault[class])))
                    elseif class == "npc_drg_dbdpig" then
                        panel:NumSlider(killersNames[class], "dbd_terror_radius_pig", 0, 256, 0)
                        panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), tostring(terrorRadiusDefault[class])))
                    elseif class == "npc_drg_dbdplague" then
                        panel:NumSlider(killersNames[class], "dbd_terror_radius_plague", 0, 256, 0)
                        panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), tostring(terrorRadiusDefault[class])))
                    elseif class == "npc_drg_dbdtrapper" then
                        panel:NumSlider(killersNames[class], "dbd_terror_radius_trapper", 0, 256, 0)
                        panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), tostring(terrorRadiusDefault[class])))
                    elseif class == "npc_drg_dbdwraith" then
                        panel:NumSlider(killersNames[class], "dbd_terror_radius_wraith", 0, 256, 0)
                        panel:ControlHelp(string.format(language.GetPhrase("utilities.dbd_terrorradius.default"), tostring(terrorRadiusDefault[class])))
                    end
                end
            end
            panel:AddItem(panel:Button("#utilities.dbd_terrorradius.reset", "dbd_terror_reset_killers_convars"), panel:Button("#utilities.dbd_terrorradius.save", "dbd_terror_save_killers_convars"))
        end)
    end)
end

-- Code
local maxRadius = 32
local Oblivious = false
local natDist = 52.5 -- ~ 1 meter
local fakeKiller = NULL

local Killer = NULL
DBD_TR_Killer_Normal = NULL
DBD_TR_Killer_Chase = NULL
DBD_TR_UniqueChase = NULL
DBD_TR_HeartbeatSound = NULL
DBD_TR_Layer_Lullaby = NULL
DBD_TR_Layer_Far = NULL
DBD_TR_Layer_Near = NULL
DBD_TR_Layer_Close = NULL
DBD_TR_Layer_Chase = NULL

if SERVER then

    -- util.AddNetworkString("TerrorRadius_MixtapeShare") -- Maybe I'll do something about this
    util.AddNetworkString("TerrorRadius_StingerSoundReset")

    -- Precache Music
    local files, _ = file.Find("sound/dbd_terrorradius/*.wav", "GAME", "nameasc")
    for key, soundFile in ipairs(files) do
        util.PrecacheSound("dbd_terrorradius/" .. soundFile)
    end

    -- Function to set Chase Network Values
    function DBD_TR_UpdateChaseVictims(entTable)

        -- Clear Chase List
        for key, enemy in ipairs(Killer.ChasedPlayers) do
            if IsValid(enemy) then
                enemy:SetNWBool("TR_InChase", false)
            end
        end
        table.Empty(Killer.ChasedPlayers)
        Killer:SetNWBool("TR_Chasing", false)

        for k, enemy in ipairs(entTable) do
            local isCharacter = enemy:IsPlayer() or enemy:IsNPC() or enemy:IsNextBot()
            local isEnemy = true
            if Killer:IsNPC() or (Killer:IsNextBot() and Killer.IsDrGNextbot) then
                isEnemy = Killer:Disposition(enemy) == D_HT
            end
            if IsValid(enemy) and isCharacter and enemy ~= Killer and isEnemy then

                local isPlayer = enemy:IsPlayer() or
                    (enemy.IsDrGNextbot and enemy:GetNW2Entity("DrGBasePossessor", NULL):IsPlayer()) or
                    (enemy.VJ_IsVJBaseSNPC and enemy.VJ_TheController:IsPlayer())

                local playerRunning = enemy:IsPlayer() and
                    -- Is Pressing Movement Key
                    (enemy:KeyDown(IN_FORWARD) or enemy:KeyDown(IN_BACK) or enemy:KeyDown(IN_MOVELEFT) or enemy:KeyDown(IN_MOVERIGHT)) and
                    -- Is Not Crouching or Walking
                    not (enemy:KeyDown(IN_DUCK) or enemy:KeyDown(IN_WALK) and not enemy:KeyDown(IN_SPEED))

                local nextbotRunning = enemy:IsNextBot() and
                    ((enemy:GetVelocity() * Vector(1, 1, 0)):DistToSqr(Vector(0, 0, 0)) > 121 * 121 or
                    (enemy:GetGroundSpeedVelocity() * Vector(1, 1, 0)):DistToSqr(Vector(0, 0, 0)) > 114 * 114)

                -- Survivor Side
                if isPlayer then
                    if (playerRunning or nextbotRunning or enemy:IsNPC() and enemy:IsMoving()) and Custom_IsAbleToSee(enemy) then -- Removed Killer:Visible(enemy) cause it was working weirdly
                        if enemy:IsPlayer() then
                            enemy:SetNWBool("TR_InChase", true)
                            if table.KeyFromValue(Killer.ChasedPlayers, enemy) == nil then
                                table.insert(Killer.ChasedPlayers, enemy)
                            end
                        elseif enemy.IsDrGNextbot and enemy:GetNW2Entity("DrGBasePossessor", NULL):IsPlayer() then
                            local possessor = enemy:GetNW2Entity("DrGBasePossessor")
                            possessor:SetNWBool("TR_InChase", true)
                            if table.KeyFromValue(Killer.ChasedPlayers, possessor) == nil then
                                table.insert(Killer.ChasedPlayers, possessor)
                            end
                        elseif enemy.VJ_IsVJBaseSNPC and enemy.VJ_TheController:IsPlayer() then
                            local controller = enemy.VJ_TheController
                            controller:SetNWBool("TR_InChase", true)
                            if table.KeyFromValue(Killer.ChasedPlayers, controller) == nil then
                                table.insert(Killer.ChasedPlayers, controller)
                            end
                        end
                    else
                        if enemy:IsPlayer() then
                            enemy:SetNWBool("TR_InChase", false)
                            if table.KeyFromValue(Killer.ChasedPlayers, enemy) ~= nil and enemy:GetNWBool("TR_InChase", true) then
                                enemy:SetNWBool("TR_InChase", false)
                                table.RemoveByValue(enemy)
                            end
                        elseif enemy.IsDrGNextbot and enemy:GetNW2Entity("DrGBasePossessor", NULL):IsPlayer() then
                            local possessor = enemy:GetNW2Entity("DrGBasePossessor")
                            possessor:SetNWBool("TR_InChase", false)
                            if table.KeyFromValue(Killer.ChasedPlayers, possessor) ~= nil and possessor:GetNWBool("TR_InChase", true) then
                                possessor:SetNWBool("TR_InChase", false)
                                table.RemoveByValue(enemy)
                            end
                        elseif enemy.VJ_IsVJBaseSNPC and enemy.VJ_TheController:IsPlayer() then
                            local controller = enemy.VJ_TheController
                            controller:SetNWBool("TR_InChase", false)
                            if table.KeyFromValue(Killer.ChasedPlayers, controller) ~= nil and controller:GetNWBool("TR_InChase", true) then
                               controller:SetNWBool("TR_InChase", false)
                                table.RemoveByValue(enemy)
                            end
                        end
                    end
                end

                -- Killer Side
                if (playerRunning or nextbotRunning or enemy:IsNPC() and enemy:IsMoving()) and Custom_IsAbleToSee(enemy) then -- Is moving or not -- Removed Killer:Visible(enemy) cause it was working weirdly
                    Killer:SetNWBool("TR_Chasing", true)
                else
                    Killer:SetNWBool("TR_Chasing", false)
                end

            end
        end
    end

end

if CLIENT then
    local function LocalPlayerIsDying()
        local poss = LocalPlayer():GetNW2Entity("DrGBasePossessing", NULL)
        if IsValid(poss) and poss:GetNWBool("DBD_IsSurvivor", false) then
            return poss:GetNWString("DBD_SurvivorState", "healthy") == "dying"
        end
        return false
    end

    function DBD_TR_Heartbeat(klr)
        if klr ~= Killer then return end
        if IsValid(Killer) then
            if LocalPlayerIsDying() then
                if DBD_TR_HeartbeatSound ~= NULL then
                    DBD_TR_HeartbeatSound:Stop()
                    DBD_TR_HeartbeatSound = NULL
                end
                timer.Simple(0.5, function() if IsValid(Killer) then DBD_TR_Heartbeat(klr) end end)
                return
            end
            local distance = LocalPlayer():GetPos():Distance(Killer:GetPos())
            local ControlledVJBaseKiller = Killer:GetNW2Entity("VJBaseController", NULL) == LocalPlayer()
            local ControlledDrGBaseKiller = Killer:GetNW2Entity("DrGBasePossessor", NULL) == LocalPlayer()
            local PossessorHeartbeat = (ControlledDrGBaseKiller or ControlledVJBaseKiller) and Killer:GetNWBool("DBDLegion_Instinct", false) == true
            local fake = IsFakeTerrorRadius()
            -- Special HeartBeat
            if Killer:GetClass() == "npc_drg_dbddoctor" then -- Fake heartbeat in the Doctor's madness
                if LocalPlayer():GetNWInt("docmadness", 0) > 200 or (LocalPlayer():GetNW2Entity("DrGBasePossessing", NULL) ~= NULL and LocalPlayer():GetNW2Entity("DrGBasePossessing"):GetNWInt("docmadness", 0) > 200) then
                    if LocalPlayer():Alive() and TerrorHeartbeat:GetBool() and (not (ControlledDrGBaseKiller or ControlledVJBaseKiller) or PossessorHeartbeat) then
                        -- surface.PlaySound("dbd_terrorradius/heartbeat.wav")
                        PlayHeartbeat(TerrorHeartbeatVolume:GetFloat())
                    end
                    timer.Simple(0.5, function() if IsValid(Killer) then DBD_TR_Heartbeat(klr) end end)
                    return
                end
            elseif fake then
                -- Fake heartbeat
                local fakeDistance = LocalPlayer():GetPos():Distance(fakeKiller:GetPos())
                local heartbeatDelay = .5 + ((1.5 - .5) * (LocalPlayer():GetPos():Distance(fakeKiller:GetPos()) - natDist * 4)) / (maxRadius * natDist - natDist * 4) -- Linear Interpolation
                if (fakeDistance <= natDist * maxRadius and LocalPlayer():Alive() and Killer:GetNWBool("DBD_Undetectable", false) and not Killer:GetNWBool("TR_Insidious_Undetectable", false) and Killer:GetNWBool("DBD_NoChase", false)) and not Oblivious and TerrorHeartbeat:GetBool() and (not (ControlledDrGBaseKiller or ControlledVJBaseKiller)) then
                    -- surface.PlaySound("dbd_terrorradius/heartbeat.wav")
                    PlayHeartbeat(TerrorHeartbeatVolume:GetFloat())
                end
                timer.Simple(heartbeatDelay, function() if IsValid(Killer) then DBD_TR_Heartbeat(klr) end end)
                return
            end

            -- Default HeartBeat
            if (distance <= natDist * maxRadius and LocalPlayer():Alive() and not KillerIsUndetectable() and not Killer:GetNWBool("DBD_NoChase", false)) and not Oblivious and TerrorHeartbeat:GetBool() and (not (ControlledDrGBaseKiller or ControlledVJBaseKiller) or PossessorHeartbeat) then
                -- surface.PlaySound("dbd_terrorradius/heartbeat.wav")
                PlayHeartbeat(TerrorHeartbeatVolume:GetFloat())
            end
            local heartbeatDelay = .5 + ((1.5 - .5) * (LocalPlayer():GetPos():Distance(Killer:GetPos()) - 52.5)) / (maxRadius * natDist - 52.5) -- Linear Interpolation
            timer.Simple(heartbeatDelay, function() if IsValid(Killer) then DBD_TR_Heartbeat(klr) end end)
        end
    end

    function DBD_TR_GetMusic(name)
        if file.Exists("sound/dbd_terrorradius/custom/" .. name, "GAME") then
            return CreateSound(game.GetWorld(), "dbd_terrorradius/custom/" .. name)
        else
            return CreateSound(game.GetWorld(), "dbd_terrorradius/" .. name)
        end
    end

    function DBD_TR_Create(name, random)
        DBD_TR_Killer_Normal = DBD_TR_GetMusic("normal " .. math.random(3) .. ".wav")
        if not random then
            if name == "legion" then
                local mixtape = TerrorLegionMixtape:GetInt()
                if mixtape < 0 or mixtape > 5 then
                    mixtape = math.random(0, 5)
                end
                if mixtape == 0 then
                    DBD_TR_Layer_Chase = DBD_TR_GetMusic(name .. " 4.wav")
                elseif mixtape == 1 then
                    DBD_TR_Layer_Chase = DBD_TR_GetMusic("julie.wav")
                elseif mixtape == 2 then
                    DBD_TR_Layer_Chase = DBD_TR_GetMusic("joey.wav")
                elseif mixtape == 3 then
                    DBD_TR_Layer_Chase = DBD_TR_GetMusic("susie.wav")
                elseif mixtape == 4 then
                    DBD_TR_Layer_Chase = DBD_TR_GetMusic("frank.wav")
                elseif mixtape == 5 then
                    DBD_TR_Layer_Chase = DBD_TR_GetMusic("fuming.wav")
                end
            elseif name == "artist" then
                DBD_TR_UniqueChase = DBD_TR_GetMusic(name .. " 4-b.wav")
                DBD_TR_Layer_Chase = DBD_TR_GetMusic(name .. " 4.wav")
            elseif name == "trickster" then
                DBD_TR_Layer_Lullaby = DBD_TR_GetMusic(name .. " lullaby.wav")
                DBD_TR_Layer_Chase = DBD_TR_GetMusic(name .. " 4.wav")
            else
                DBD_TR_Layer_Chase = DBD_TR_GetMusic(name .. " 4.wav")
            end

            DBD_TR_Layer_Close = DBD_TR_GetMusic(name .. " 3.wav")
            DBD_TR_Layer_Near = DBD_TR_GetMusic(name .. " 2.wav")
            DBD_TR_Layer_Far = DBD_TR_GetMusic(name .. " 1.wav")
        else
            DBD_TR_Killer_Chase = DBD_TR_GetMusic("chase " .. math.random(3) .. ".wav")
            DBD_TR_Layer_Chase = DBD_TR_GetMusic(name .. "4.wav")
            DBD_TR_Layer_Close = DBD_TR_GetMusic(name .. "3.wav")
            DBD_TR_Layer_Near = DBD_TR_GetMusic(name .. "2.wav")
            DBD_TR_Layer_Far = DBD_TR_GetMusic(name .. "1.wav")
        end
    end

    function PlayHeartbeat(volume)
        if DBD_TR_HeartbeatSound ~= NULL then
            DBD_TR_HeartbeatSound:Stop()
            DBD_TR_HeartbeatSound = NULL
        end
        DBD_TR_HeartbeatSound = CreateSound(game.GetWorld(), "dbd_terrorradius/heartbeat.wav")
        DBD_TR_HeartbeatSound:SetSoundLevel(0)
        DBD_TR_HeartbeatSound:PlayEx(volume, 100)
    end

end

-- Customizable "Killer:Visible()"
function Custom_IsAbleToSee(victim)

    local filter = {}

    local specialMask = bit.band(MASK_SOLID, bit.bnot(
            bit.bor(
                CONTENTS_EMPTY,
                CONTENTS_WINDOW,
                CONTENTS_GRATE,
                CONTENTS_WATER,
                CONTENTS_TRANSLUCENT
            )
        )
    )

    local transparentMaterials = {
        [MAT_GRATE] = true,
        [MAT_SLOSH] = true,
        -- [MAT_DEFAULT] = true,
        [MAT_GLASS] = true,
        [MAT_WARPSHIELD] = true,
    }

    for k, ent in ipairs(ents.GetAll()) do
        if ent == victim then continue end
        if (ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() or transparentMaterials[ent:GetMaterialType()]) then
            table.insert(filter, ent)
        end
    end

    local trace = util.TraceLine({
        start = Killer:EyePos() or Killer:GetPos() + Killer:GetUp() * 72,
        endpos = victim:WorldSpaceCenter(),
        mask = specialMask,
        filter = filter,
    })
    
    if (
        trace.Entity == victim or victim:WorldSpaceCenter():DistToSqr(trace.HitPos) < 5 * 5 -- Added distance check, because in some cases player couldn't be hit by the trace, for some reason
        or trace.Entity == game.GetWorld() and transparentMaterials[trace.MatType]
    ) then
        debugoverlay.Line(trace.StartPos, trace.HitPos, 0.05, {["r"]=255,["g"]=0,["b"]=0,["a"]=255})
        return not Killer:GetNWBool("DBD_NoChase", false) -- return true
    else return false end

end

function KillerIsUndetectable() -- If the Killer has the "Undetectable" status effect (or the Terror Radius)
    return Killer:GetNWBool("DBD_Undetectable", false) or Killer:GetNWBool("TR_Insidious_Undetectable", false)
end

function IsFakeTerrorRadius() -- If the Killer has a husk with Terror Radius
    return IsValid(fakeKiller)
end

-- Variables
local targetAlert = true

local changeChaseMusic = false
local changeNormalMusic = false

local ChaseMusicEnd = 0

local DelayAfter = 0
local DelayBefore = 0

local Step = 10
local LightIntensityValue = 500
local LightIntensityValueString = LightIntensityValue.." 0 0 255"

local insidiousStart = 0
local insidiousStingerTime = 0
local insidiousDoStinger = false
local insidiousClientStingerDelay = 0

hook.Add("OnEntityCreated", "DBD_TR_Start", function(ent)
    if TerrorAddonEnable:GetBool() then -- Is Addon Enabled?
        -- JSON Custom Settings (Dynamic)
        CustomJSONCheck()
        -- Fake Terror Radius
        if fakeKillers[ent:GetClass()] then
            fakeKiller = ent
            if SERVER then
                fakeKiller.FakeChasedPlayers = {}
                if TerrorStain:GetBool() and (not Killer:GetNWBool("TR_Insidious_Undetectable", false) or not IsFakeTerrorRadius()) then
                    fakeKiller.RedStain = ents.Create("env_projectedtexture")
                    fakeKiller.RedStain:SetParent(fakeKiller)
                    if TerrorStainOld:GetBool() then
                        fakeKiller.RedStain:SetPos(Vector(35, 0, 25))
                        fakeKiller.RedStain:SetKeyValue("lightfov", tostring(TerrorStainFOV:GetFloat()))
                        fakeKiller.RedStain:SetKeyValue("farz", tostring(TerrorStainRange:GetFloat()))
                        fakeKiller.RedStain:SetKeyValue("texturename", "dbd_terrorradius/T_Light_Stain.vtf")
                    else
                        fakeKiller.RedStain:SetPos(Vector(30, 0, 80))
                        fakeKiller.RedStain:SetAngles(Angle(60, 0, 0))
                        fakeKiller.RedStain:SetKeyValue("lightfov", "70")
                        fakeKiller.RedStain:SetKeyValue("farz", "210")
                        fakeKiller.RedStain:SetKeyValue("texturename", "dbd_terrorradius/T_Light_Stain2.vtf")
                    end
                    fakeKiller.RedStain:SetKeyValue("textureframe", "0")
                    fakeKiller.RedStain:SetKeyValue("enableshadows", "1")
                    fakeKiller.RedStain:SetKeyValue("lightcolor", "500 0 0 255")
                    fakeKiller.RedStain:Spawn()
                end
            end
            return
        end

        -- Normal Terror Radius
        if killers[ent:GetClass()] then
            Killer = ent
            local name = killers[ent:GetClass()]
            if SERVER then
                Killer.ChasedPlayers = {} -- List of victims being chased
                Killer.RedStain = ents.Create("env_projectedtexture")
                Killer.RedStain:SetParent(Killer)
                if TerrorStainOld:GetBool() then
                    Killer.RedStain:SetPos(Vector(35, 0, 25))
                    Killer.RedStain:SetKeyValue("lightfov", tostring(TerrorStainFOV:GetFloat()))
                    Killer.RedStain:SetKeyValue("farz", tostring(TerrorStainRange:GetFloat()))
                    Killer.RedStain:SetKeyValue("texturename", "dbd_terrorradius/T_Light_Stain.vtf")
                else
                    -- Some fixes to the stain position for the specific killers
                    if Killer:GetClass() == "npc_drg_dbddredge" then Killer.RedStain:SetPos(Vector(40, 0, 80))
                    elseif Killer:GetClass() == "npc_drg_dbdxenomorph" then Killer.RedStain:SetPos(Vector(40, 0, 80))
                    else Killer.RedStain:SetPos(Vector(30, 0, 80)) end
                    --
                    Killer.RedStain:SetAngles(Angle(60, 0, 0))
                    Killer.RedStain:SetKeyValue("lightfov", "70")
                    Killer.RedStain:SetKeyValue("farz", "210")
                    Killer.RedStain:SetKeyValue("texturename", "dbd_terrorradius/T_Light_Stain2.vtf")
                end
                Killer.RedStain:SetKeyValue("textureframe", "0")
                Killer.RedStain:SetKeyValue("enableshadows", "1")
                Killer.RedStain:SetKeyValue("lightcolor", LightIntensityValueString)
                Killer.RedStain:Spawn()
            end

            if CLIENT then
                ChaseMusicEnd = CurTime() - 1
                if name == "default" then
                    if TerrorDefaultMusic:GetInt() >= 0 and TerrorDefaultMusic:GetInt() <= 5 then
                        name = "default " .. TerrorDefaultMusic:GetInt() + 1 .. "-"
                    else
                        name = "default " .. math.random(1, 6) .. "-"
                    end  
                    DBD_TR_Create(name, true)
                    DBD_TR_Layer_Far:SetDSP(0)
                    DBD_TR_Layer_Far:SetSoundLevel(0)
                    DBD_TR_Layer_Near:SetDSP(0)
                    DBD_TR_Layer_Near:SetSoundLevel(0)
                    DBD_TR_Layer_Close:SetDSP(0)
                    DBD_TR_Layer_Close:SetSoundLevel(0)
                    DBD_TR_Layer_Chase:SetDSP(0)
                    DBD_TR_Layer_Chase:SetSoundLevel(0)
                    DBD_TR_Killer_Chase:SetDSP(0)
                    DBD_TR_Killer_Chase:SetSoundLevel(0)
                    DBD_TR_Layer_Far:PlayEx(0, 100)
                    DBD_TR_Layer_Near:PlayEx(0, 100)
                    DBD_TR_Layer_Close:PlayEx(0, 100)
                    DBD_TR_Layer_Chase:PlayEx(0, 100)
                    DBD_TR_Killer_Chase:PlayEx(0, 100)
                else
                    DBD_TR_Create(name, false)
                    DBD_TR_Layer_Far:SetDSP(0)
                    DBD_TR_Layer_Far:SetSoundLevel(0)
                    DBD_TR_Layer_Near:SetDSP(0)
                    DBD_TR_Layer_Near:SetSoundLevel(0)
                    DBD_TR_Layer_Close:SetDSP(0)
                    DBD_TR_Layer_Close:SetSoundLevel(0)
                    DBD_TR_Layer_Chase:SetDSP(0)
                    DBD_TR_Layer_Chase:SetSoundLevel(0)
                    DBD_TR_Layer_Far:PlayEx(0, 100)
                    DBD_TR_Layer_Near:PlayEx(0, 100)
                    DBD_TR_Layer_Close:PlayEx(0, 100)
                    DBD_TR_Layer_Chase:PlayEx(0, 100)
                    if DBD_TR_Layer_Lullaby ~= NULL then
                        DBD_TR_Layer_Lullaby:SetDSP(0)
                        DBD_TR_Layer_Lullaby:SetSoundLevel(0)
                        DBD_TR_Layer_Lullaby:PlayEx(0, 100)
                    end

                    if DBD_TR_UniqueChase ~= NULL then
                        DBD_TR_UniqueChase:SetDSP(0)
                        DBD_TR_UniqueChase:SetSoundLevel(0)
                        DBD_TR_UniqueChase:PlayEx(0, 100)
                    end
                end

                DBD_TR_Killer_Normal:SetDSP(0)
                DBD_TR_Killer_Normal:SetSoundLevel(0)
                DBD_TR_Killer_Normal:PlayEx(0, 100)

                --[[ Old Code - Not usable for other bots except DrGBase NextBots
                function ent:OnRemove()
                    if DBD_TR_UniqueChase ~= NULL then
                        DBD_TR_UniqueChase:Stop()
                        DBD_TR_UniqueChase = NULL
                    end

                    if DBD_TR_Killer_Chase ~= NULL then
                        DBD_TR_Killer_Chase:Stop()
                        DBD_TR_Killer_Chase = NULL
                    end

                    DBD_TR_Killer_Normal:Stop()
                    DBD_TR_Layer_Chase:Stop()
                    DBD_TR_Layer_Close:Stop()
                    DBD_TR_Layer_Near:Stop()
                    DBD_TR_Layer_Far:Stop()
                end]]

                ent:CallOnRemove("DBDTerrorRemove", function()
                    if DBD_TR_Layer_Lullaby and DBD_TR_Layer_Lullaby ~= NULL then
                        DBD_TR_Layer_Lullaby:Stop()
                        DBD_TR_Layer_Lullaby = NULL
                    end

                    if DBD_TR_UniqueChase and DBD_TR_UniqueChase ~= NULL then
                        DBD_TR_UniqueChase:Stop()
                        DBD_TR_UniqueChase = NULL
                    end

                    if DBD_TR_Killer_Chase and DBD_TR_Killer_Chase ~= NULL then
                        DBD_TR_Killer_Chase:Stop()
                        DBD_TR_Killer_Chase = NULL
                    end

                    if DBD_TR_Killer_Normal and DBD_TR_Killer_Normal ~= NULL then
                        DBD_TR_Killer_Normal:Stop()
                        DBD_TR_Killer_Normal = NULL
                    end

                    if DBD_TR_Layer_Chase and DBD_TR_Layer_Chase ~= NULL then
                        DBD_TR_Layer_Chase:Stop()
                        DBD_TR_Layer_Chase = NULL
                    end

                    if DBD_TR_Layer_Close and DBD_TR_Layer_Close ~= NULL then
                        DBD_TR_Layer_Close:Stop()
                        DBD_TR_Layer_Close = NULL
                    end

                    if DBD_TR_Layer_Near and DBD_TR_Layer_Near ~= NULL then
                        DBD_TR_Layer_Near:Stop()
                        DBD_TR_Layer_Near = NULL
                    end

                    if DBD_TR_Layer_Far and DBD_TR_Layer_Far ~= NULL then
                        DBD_TR_Layer_Far:Stop()
                        DBD_TR_Layer_Far = NULL
                    end
                end)

                DBD_TR_Heartbeat(Killer)
            end
        end
    end
end)

local CrazyVictims = {}
hook.Add("Tick", "DBD_TR_Update", function()

    -- Conditions to change Terror Radius
    if TerrorAddonEnable:GetBool() and IsValid(Killer) then

        if terrorRadius[Killer:GetClass()] then maxRadius = terrorRadius[Killer:GetClass()] end

        -- Check if the Killer performing a mori
        if SERVER then Killer:SetNW2Bool("DBD_PerformingMori", Killer.PerformingMori or false) end
        local inMori = Killer:GetNW2Bool("DBD_PerformingMori", false)
        Killer:SetNWBool("DBD_NoChase", inMori)

        if Killer:GetClass() == "npc_drg_dbdshape" then
            if Killer:GetNWInt("DBDShape_CurTier", 1) == 1 then
                maxRadius = terrorRadius[Killer:GetClass()] * (6 / 32)
            elseif Killer:GetNWInt("DBDShape_CurTier", 2) == 2 then
                maxRadius = terrorRadius[Killer:GetClass()] * (16 / 32)
            elseif Killer:GetNWInt("DBDShape_CurTier", 3) == 3 then
                maxRadius = terrorRadius[Killer:GetClass()]
            end
        elseif Killer:GetClass() == "npc_drg_dbdlegionmale" or Killer:GetClass() == "npc_drg_dbdlegionfemale" then
            if not Killer:GetNWBool("DBDLegion_Frenzy") then
                maxRadius = terrorRadius[Killer:GetClass()]
            else
                maxRadius = terrorRadius[Killer:GetClass()] * 1.25
            end
        elseif Killer:GetClass() == "npc_drg_dbdghostface" then
            if not Killer:GetNWBool("DBDGhostface_Shrouded") then
                Killer:SetNWBool("DBD_Undetectable", false)
            elseif Killer:GetNWBool("DBDGhostface_Shrouded") then
                Killer:SetNWBool("DBD_Undetectable", true)
            end
        elseif Killer:GetClass() == "npc_drg_dbdpig" then
            if not Killer:GetNWBool("DBDPig_Crouched") then
                Killer:SetNWBool("DBD_Undetectable", false)
            elseif Killer:GetNWBool("DBDPig_Crouched") then
                Killer:SetNWBool("DBD_Undetectable", true)
            end
        elseif Killer:GetClass() == "npc_drg_dbddeathslinger" then
            if not Killer:GetNWBool("DBDDeathslinger_Reeling") then
                Killer:SetNWBool("DBD_NoChase", inMori)
            elseif Killer:GetNWBool("DBDDeathslinger_Reeling") then
                Killer:SetNWBool("DBD_NoChase", true)
            end
        elseif Killer:GetClass() == "npc_drg_dbdknight" then
            if not Killer:GetNWBool("DBDKnight_Summoning") then
                if SERVER and Killer:GetNWBool("DBD_Undetectable", false) then LightIntensityValue = 500 end
                Killer:SetNWBool("DBD_Undetectable", false)
                Killer:SetNWBool("DBD_NoChase", inMori)
            elseif Killer:GetNWBool("DBDKnight_Summoning") then
                if SERVER and not Killer:GetNWBool("DBD_Undetectable", false) then LightIntensityValue = 0 end
                Killer:SetNWBool("DBD_Undetectable", true)
                Killer:SetNWBool("DBD_NoChase", true)
            end
        elseif Killer:GetClass() == "npc_drg_dbdspirit" then
            if not Killer:GetNWBool("DBDSpirit_Phasing") then
                Killer:SetNWBool("DBD_NoChase", inMori)
                Killer:SetNWBool("DBD_Undetectable", false)
            elseif Killer:GetNWBool("DBDSpirit_Phasing") then
                if SERVER and not Killer:GetNWBool("DBD_Undetectable", false) then LightIntensityValue = 0 end
                Killer:SetNWBool("DBD_NoChase", true)
                Killer:SetNWBool("DBD_Undetectable", true)
            end
        elseif Killer:GetClass() == "npc_drg_dbddemogorgon" then
            if SERVER then Killer:SetNWBool("DBDDemgorgon_Teleporting", Killer.Teleporting) end
            if not Killer:GetNWBool("DBDDemgorgon_Teleporting") then
                if CurTime() > DelayAfter then Killer:SetNWBool("DBD_Undetectable", false) end
                Killer:SetNWBool("DBD_NoChase", inMori)
            elseif Killer:GetNWBool("DBDDemgorgon_Teleporting") then
                Killer:SetNWBool("DBD_Undetectable", true)
                Killer:SetNWBool("DBD_NoChase", true)
                DelayAfter = CurTime() + 6
            end
        elseif Killer:GetClass() == "npc_drg_dbdwraith" then
            if not Killer:GetNWBool("DBDWraith_Cloaked") then
                Killer:SetNWBool("DBD_NoChase", inMori)
            elseif Killer:GetNWBool("DBDWraith_Cloaked") then
                Killer:SetNWBool("DBD_NoChase", true)
            end
        elseif Killer:GetClass() == "npc_drg_dbddredge" then
            if not Killer:GetNWBool("DBDDredge_InLocker") and not Killer:GetNWBool("DBDDredge_NightFall") and not Killer:GetNWBool("DBDDredge_Teleporting") then
                Killer:SetNWBool("DBD_Undetectable", false)
                Killer:SetNWBool("DBD_NoChase", inMori)
            elseif Killer:GetNWBool("DBDDredge_InLocker") or Killer:GetNWBool("DBDDredge_NightFall") or Killer:GetNWBool("DBDDredge_Teleporting") then
                Killer:SetNWBool("DBD_Undetectable", true)
                Killer:SetNWBool("DBD_NoChase", true)
                if Killer:GetNWBool("DBDDredge_NightFall") and not Killer:GetNWBool("DBDDredge_InLocker") then Killer:SetNWBool("DBD_NoChase", inMori) end
            end
        elseif Killer:GetClass() == "npc_drg_dbdskullmerchant" then
            if SERVER then
                Killer:SetNWBool("DBDSkullMerchant_InDetectZone", false)
                for key, entity in ipairs(ents.FindInSphere(Killer:GetPos(), natDist * 7)) do
                    if IsValid(entity) and entity:GetModel() == "models/dbd/skullmerchant_drone_borders.mdl" and not entity:GetNoDraw() then
                        local dist = Killer:GetPos():Distance(entity:GetPos())
                        if dist <= Killer.DetectScale * 350 then
                            Killer:SetNWBool("DBDSkullMerchant_InDetectZone", true)
                        else
                            Killer:SetNWBool("DBDSkullMerchant_InDetectZone", false)
                        end
                    end
                end
            end

            if not Killer:GetNWBool("DBDSkullMerchant_InDetectZone") and CurTime() > DelayAfter then
                Killer:SetNWBool("DBD_Undetectable", false)
                DelayBefore = CurTime() + 2
            elseif Killer:GetNWBool("DBDSkullMerchant_InDetectZone") and CurTime() > DelayBefore then
                Killer:SetNWBool("DBD_Undetectable", true)
                DelayAfter = CurTime() + 2
            end
        elseif Killer:GetClass() == "npc_drg_dbdtwins" then
            if SERVER then Killer:SetNWBool("DBDTwins_Dormant", Killer.Dormant or Killer.ControlledDormant) end
            if not Killer:GetNWBool("DBDTwins_Dormant") then
                Killer:SetNWBool("DBD_NoChase", inMori)
            elseif Killer:GetNWBool("DBDTwins_Dormant") then
                Killer:SetNWBool("DBD_NoChase", true)
            end
        elseif Killer:GetClass() == "npc_drg_dbdsingularity" then
            if not Killer:GetNWBool("DBDSing_Scouting") then
                Killer:SetNWBool("DBD_NoChase", inMori)
            elseif Killer:GetNWBool("DBDSing_Scouting") then
                Killer:SetNWBool("DBD_NoChase", true)
            end
        elseif Killer:GetClass() == "npc_drg_dbdxenomorph" then
            if Killer:GetNWBool("DBDXeno_Runner", false) then
                maxRadius = terrorRadius[Killer:GetClass()] * (24 / 32)
            else
                maxRadius = terrorRadius[Killer:GetClass()]
            end
            if Killer:GetNWBool("DBDXeno_Traveling", false) then
                Killer:SetNWBool("DBD_Undetectable", true)
                Killer:SetNWBool("DBD_NoChase", true)
            else
                Killer:SetNWBool("DBD_Undetectable", false)
                Killer:SetNWBool("DBD_NoChase", inMori)
            end
        elseif Killer:GetClass() == "npc_drg_dbdanimatronic" then
            if Killer:GetNWBool("DBDAnimatronic_Traveling", false) or Killer:GetNWBool("DBDAnimatronic_UsingCam", false) then
                if CurTime() > DelayBefore then Killer:SetNWBool("DBD_Undetectable", true) end
                Killer:SetNWBool("DBD_NoChase", true)
            else
                Killer:SetNWBool("DBD_Undetectable", false)
                Killer:SetNWBool("DBD_NoChase", inMori)
                DelayBefore = CurTime() + 1
            end
        end

        -- Debugging the range of the Terror Radius
        local debugpos = Killer:GetPos()
        if IsFakeTerrorRadius() and Killer:GetClass() ~= "npc_drg_dbddoctor" then debugpos = fakeKiller:GetPos() end
        if KillerIsUndetectable() then
            debugoverlay.Sphere(debugpos, natDist * maxRadius, 0.05, {["r"]=0,["g"]=0,["b"]=0,["a"]=0}, false)
            debugoverlay.Sphere(debugpos, natDist * maxRadius * (2 / 3), 0.05, {["r"]=32,["g"]=32,["b"]=32,["a"]=0}, false)
            debugoverlay.Sphere(debugpos, natDist * maxRadius / 3, 0.05, {["r"]=64,["g"]=64,["b"]=64,["a"]=0}, false)
        else
            debugoverlay.Sphere(debugpos, natDist * maxRadius, 0.05, {["r"]=128,["g"]=0,["b"]=0,["a"]=0}, false)
            debugoverlay.Sphere(debugpos, natDist * maxRadius * (2 / 3), 0.05, {["r"]=192,["g"]=32,["b"]=0,["a"]=0}, false)
            debugoverlay.Sphere(debugpos, natDist * maxRadius / 3, 0.05, {["r"]=255,["g"]=64,["b"]=0,["a"]=0}, false)
        end

        -- Checking Status (Chasing or not)
        if SERVER then

            -- Setting Chase Network Values
            local victims = {}
            if Killer:IsNextBot() then
                if Killer.IsDrGNextbot then
                    victims = Killer:HostilesInCone(90, natDist * TerrorChaseDistance:GetFloat())
                else
                    local normal = Killer:GetForward() * 52
                    local range = natDist * TerrorChaseDistance:GetFloat()
                    local angle_cos = math.cos(math.rad(90))
                    victims = ents.FindInCone(Killer:EyePos(), normal, range, angle_cos)
                end
                DBD_TR_UpdateChaseVictims(victims)
            elseif Killer:IsNPC() then
                if Killer.IsVJBaseSNPC then
                    Killer:SetNW2Entity("VJBaseController", Killer.VJ_TheController)
                end
                local normal = Killer:GetForward() * 52
                local range = natDist * TerrorChaseDistance:GetFloat()
                local angle_cos = math.cos(math.rad(90))
                victims = ents.FindInCone(Killer:EyePos(), normal, range, angle_cos)
                DBD_TR_UpdateChaseVictims(victims)
            end

            -- The Killer's Red Stain Switch Fade
            if TerrorStain:GetBool() and not KillerIsUndetectable() and not Killer:GetNWBool("DBD_NoStain", false) then
                if LightIntensityValue < 500 then LightIntensityValue = LightIntensityValue + Step end
                LightIntensityValueString = LightIntensityValue.." 0 0 255"
                Killer.RedStain:SetKeyValue("lightcolor", LightIntensityValueString)
            else
                if LightIntensityValue > 0 then LightIntensityValue = LightIntensityValue - Step end
                LightIntensityValueString = LightIntensityValue.." 0 0 255"
                Killer.RedStain:SetKeyValue("lightcolor", LightIntensityValueString)
            end

            -- Insidious Effect
            local insidiousEnabled = TerrorInsidious:GetBool()
            local insidiousDelay = TerrorInsidiousDelay:GetFloat()
            -- Getting the time when the Killer's begins to stand still
            if Killer:GetVelocity() == Vector(0, 0, 0) then
                if Killer:GetNWInt("TR_Insidious_StartTime", -1) == -1 then
                    insidiousStart = CurTime()
                    Killer:SetNWInt("TR_Insidious_StartTime", insidiousStart)
                end
            else -- If the Killer is moving
                if Killer:GetNWInt("TR_Insidious_StartTime", -1) ~= -1 then
                    insidiousStart = -1
                    Killer:SetNWInt("TR_Insidious_StartTime", insidiousStart)
                end
            end

            if CurTime() > insidiousStart + 5 and insidiousStingerTime < insidiousStart and not insidiousDoStinger then
                insidiousDoStinger = true
                Killer:SetNWBool("TR_StingerEnabled", true)
            end

            net.Receive("TerrorRadius_StingerSoundReset", function()
                insidiousStingerTime = net.ReadFloat()
                insidiousDoStinger = false
                if IsValid(Killer) then Killer:SetNWBool("TR_StingerEnabled", false) end
            end)

            if insidiousEnabled then
                if insidiousStart == -1 then
                    Killer:SetNWBool("TR_Insidious_Undetectable", false)
                elseif CurTime() > insidiousStart + insidiousDelay then
                    Killer:SetNWBool("TR_Insidious_Undetectable", true)
                end
            elseif Killer:GetNWBool("TR_Insidious_Undetectable", false) then
                Killer:SetNWBool("TR_Insidious_Undetectable", false)
            end

            -- Fake Killer Status (Chasing or not)
            if IsFakeTerrorRadius() then

                -- Clear Fake Chase List
                if istable(fakeKiller.FakeChasedPlayers) then
                    for key, enemy in ipairs(fakeKiller.FakeChasedPlayers) do
                        if IsValid(enemy) then
                            enemy:SetNWBool("TR_Visible", false)
                        end
                    end
                    table.Empty(fakeKiller.FakeChasedPlayers)
                else
                    fakeKiller.FakeChasedPlayers = {}
                end

                local fakeVictims = fakeKiller:HostilesInCone(90, natDist * TerrorChaseDistance:GetFloat())
                for key, victim in ipairs(fakeVictims) do
                    local isPlayer = victim:IsPlayer() or
                    (victim.IsDrGNextbot and victim:GetNW2Entity("DrGBasePossessor", NULL):IsPlayer()) or
                    (victim.VJ_IsVJBaseSNPC and victim.VJ_TheController:IsPlayer())

                    local playerRunning = victim:IsPlayer() and
                        -- Is Pressing Movement Key
                        (victim:KeyDown(IN_FORWARD) or victim:KeyDown(IN_BACK) or victim:KeyDown(IN_MOVELEFT) or victim:KeyDown(IN_MOVERIGHT)) and
                        -- Is Not Crouching or Walking
                        not (victim:KeyDown(IN_DUCK) or victim:KeyDown(IN_WALK) and not victim:KeyDown(IN_SPEED))

                    local nextbotRunning = victim:IsNextBot() and
                        ((victim:GetVelocity() * Vector(1, 1, 0)):DistToSqr(Vector(0, 0, 0)) > 121 * 121 or
                        (victim:GetGroundSpeedVelocity() * Vector(1, 1, 0)):DistToSqr(Vector(0, 0, 0)) > 114 * 114)
                    
                    if isPlayer then
                        if (playerRunning or nextbotRunning or victim:IsNPC() and victim:IsMoving()) and fakeKiller:Visible(victim) then
                            if victim:IsPlayer() then
                                victim:SetNWBool("TR_Visible", true)
                                if table.KeyFromValue(fakeKiller.FakeChasedPlayers, victim) == nil then
                                    table.insert(fakeKiller.FakeChasedPlayers, victim)
                                end
                            elseif victim.IsDrGNextbot and victim:GetNW2Entity("DrGBasePossessor", NULL):IsPlayer() then
                                local possessor = victim:GetNW2Entity("DrGBasePossessor")
                                possessor:SetNWBool("TR_Visible", true)
                                if table.KeyFromValue(fakeKiller.FakeChasedPlayers, possessor) == nil then
                                    table.insert(fakeKiller.FakeChasedPlayers, possessor)
                                end
                            elseif victim.VJ_IsVJBaseSNPC and victim.VJ_TheController:IsPlayer() then
                                local controller = victim.VJ_TheController
                                controller:SetNWBool("TR_Visible", true)
                                if table.KeyFromValue(fakeKiller.FakeChasedPlayers, controller) == nil then
                                    table.insert(fakeKiller.FakeChasedPlayers, controller)
                                end
                            end
                        end
                    end
                end
            end

            -- Victim's Madness Stain
            if TerrorMadnessStain:GetBool() or not table.IsEmpty(CrazyVictims) then
                for key, victim in ipairs(CrazyVictims) do
                    if not victim:IsValid() then
                        table.remove(CrazyVictims, key)
                        continue
                    elseif not (victim:GetNWInt("docmadness", 0) > 200) and (victim.MadnessStain ~= nil or victim.MadnessStain ~= NULL) then
                        victim.MadnessStain:Remove()
                        table.remove(CrazyVictims, key)
                        continue
                    end
                    
                    if not TerrorMadnessStain:GetBool() then continue end
    
                    if victim.MadnessStain == nil or victim.MadnessStain == NULL then
                        local offsetNew = Vector(62, 0, 0)
                        local offsetOld = Vector(104, 0, 0)
                        victim.MadnessStain = ents.Create("env_projectedtexture")
                        victim.MadnessStain:SetParent(victim)
                        if TerrorStainOld:GetBool() then
                            victim.MadnessStain:SetLocalPos(Vector(35, 0, 25) - offsetOld)
                            victim.MadnessStain:SetAngles(victim:GetAngles())
                            victim.MadnessStain:SetKeyValue("lightfov", tostring(TerrorStainFOV:GetFloat()))
                            victim.MadnessStain:SetKeyValue("farz", tostring(TerrorStainRange:GetFloat()))
                            victim.MadnessStain:SetKeyValue("texturename", "dbd_terrorradius/T_Light_Stain.vtf")
                        else
                            victim.MadnessStain:SetLocalPos(Vector(30, 0, 80) - offsetNew)
                            victim.MadnessStain:SetAngles(victim:GetAngles() + Angle(60, 0, 0))
                            victim.MadnessStain:SetKeyValue("lightfov", "70")
                            victim.MadnessStain:SetKeyValue("farz", "210")
                            victim.MadnessStain:SetKeyValue("texturename", "dbd_terrorradius/T_Light_Stain2.vtf")
                        end
                        victim.MadnessStain:SetKeyValue("textureframe", "0")
                        victim.MadnessStain:SetKeyValue("enableshadows", "1")
                        victim.MadnessStain:SetKeyValue("lightcolor", "500 0 0 255")
                        victim.MadnessStain:Spawn()
                    end
                end
    
                if Killer:GetClass() == "npc_drg_dbddoctor" then
                    for key, ent in ipairs(ents.GetAll()) do
                        if not (ent:IsValid() and (ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot())) then continue end 
                        if ent:GetNWInt("docmadness", 0) > 200 and table.KeyFromValue(CrazyVictims, ent) == nil then
                            table.insert(CrazyVictims, ent)
                        end
                    end
                end
            end
            
        end
        
        -- Playing Music
        if CLIENT then
            local ControlledVJBaseKiller = Killer:GetNW2Entity("VJBaseController", NULL) == LocalPlayer()
            local ControlledDrGBaseKiller = Killer:GetNW2Entity("DrGBasePossessor", NULL) == LocalPlayer()
            local Volume = TerrorVolume:GetFloat()
            Distances = LocalPlayer():GetPos():Distance(Killer:GetPos())
            Oblivious = LocalPlayer():GetNWBool("DBDDreamWorld", false) or (LocalPlayer():GetNW2Entity("DrGBasePossessing", NULL) ~= NULL and LocalPlayer():GetNW2Entity("DrGBasePossessing"):GetNWBool("DBDDreamWorld", false))

            -- Dying survivors should not hear the terror radius audio.
            if LocalPlayerIsDying() then
                DBD_TR_Killer_Normal:ChangeVolume(0, .5)
                if DBD_TR_UniqueChase ~= NULL then DBD_TR_UniqueChase:ChangeVolume(0, .5) end
                if killers[Killer:GetClass()] == "default" and DBD_TR_Killer_Chase ~= NULL then DBD_TR_Killer_Chase:ChangeVolume(0, .5) end
                if DBD_TR_Layer_Lullaby ~= NULL then DBD_TR_Layer_Lullaby:ChangeVolume(0, .5) end
                DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                DBD_TR_Layer_Close:ChangeVolume(0, .5)
                DBD_TR_Layer_Near:ChangeVolume(0, .5)
                DBD_TR_Layer_Far:ChangeVolume(0, .5)
                LocalPlayer():SetNWBool("TR_InRadius", false)
                return
            end

            if LocalPlayer():Health() > 0 and not (ControlledDrGBaseKiller or ControlledVJBaseKiller) then

                -- Play Stinger Sound if the Killer started moving after a while
                if Killer:GetNWBool("TR_StingerEnabled", false) then
                    if Killer:GetVelocity() ~= Vector(0, 0, 0) then
                        timer.Simple(0.5, function()
                            if IsValid(Killer) and CurTime() > insidiousClientStingerDelay and Distances <= natDist * maxRadius / 3 and not KillerIsUndetectable() then
                                insidiousClientStingerDelay = CurTime() + 4
                                if TerrorStinger:GetBool() then
                                    surface.PlaySound("dbd_terrorradius/stinger.wav")
                                end
                            end
                        end)
                        net.Start("TerrorRadius_StingerSoundReset")
                        net.WriteFloat(CurTime())
                        net.SendToServer()
                    end
                end

                DBD_TR_Killer_Normal:ChangeVolume(0, .5)
                if DBD_TR_UniqueChase ~= NULL then DBD_TR_UniqueChase:ChangeVolume(0, .5) end
                if killers[Killer:GetClass()] == "default" and DBD_TR_Killer_Chase ~= NULL  then DBD_TR_Killer_Chase:ChangeVolume(0, .5) end
                -- Fake Terror Radius
                if IsFakeTerrorRadius() then
                    -- Chase from afar enabled
                    if TerrorChaseFromAfar:GetBool() and fakeKiller:GetClass() == "npc_drg_dbdhaghusk" and LocalPlayer():GetPos():Distance(fakeKiller:GetPos()) <= natDist * TerrorChaseDistance:GetFloat() then
                        if LocalPlayer():GetNWBool("TR_Visible", false) then
                            DBD_TR_Layer_Chase:ChangeVolume(Volume, .5)
                            DBD_TR_Layer_Close:ChangeVolume(0, .5)
                            DBD_TR_Layer_Near:ChangeVolume(0, .5)
                            DBD_TR_Layer_Far:ChangeVolume(0, .5)
                            return
                        end
                    end

                    -- The Hag's fake terror radius of the traps
                    if fakeKiller:GetClass() == "npc_drg_dbdhaghusk" and LocalPlayer():GetPos():Distance(fakeKiller:GetPos()) <= natDist * terrorRadius["npc_drg_dbdhag"] / 3 then
                        if LocalPlayer():GetNWBool("TR_Visible", false) then -- The Hag's fake terror radius
                            DBD_TR_Layer_Chase:ChangeVolume(Volume, .5)
                            DBD_TR_Layer_Close:ChangeVolume(0, .5)
                            DBD_TR_Layer_Near:ChangeVolume(0, .5)
                            DBD_TR_Layer_Far:ChangeVolume(0, .5)
                            return
                        else
                            DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                            DBD_TR_Layer_Close:ChangeVolume(Volume, .5)
                            DBD_TR_Layer_Near:ChangeVolume(0, .5)
                            DBD_TR_Layer_Far:ChangeVolume(0, .5)
                            return
                        end
                    end

                    if IsFakeTerrorRadius() and Killer:GetNWBool("DBD_Undetectable", false) and not Killer:GetNWBool("TR_Insidious_Undetectable", false) then -- Fake terror radius music
                        local fakeDistances = LocalPlayer():GetPos():Distance(fakeKiller:GetPos())
                        if fakeDistances > natDist * maxRadius and CurTime() > ChaseMusicEnd then
                            DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                            DBD_TR_Layer_Close:ChangeVolume(0, .5)
                            DBD_TR_Layer_Near:ChangeVolume(0, .5)
                            DBD_TR_Layer_Far:ChangeVolume(0, .5)
                            return
                        elseif fakeDistances > natDist * (maxRadius * (2 / 3)) and CurTime() > ChaseMusicEnd then
                            DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                            DBD_TR_Layer_Close:ChangeVolume(0, .5)
                            DBD_TR_Layer_Near:ChangeVolume(0, .5)
                            DBD_TR_Layer_Far:ChangeVolume(Volume, .5)
                            return
                        elseif fakeDistances > natDist * (maxRadius / 3) and CurTime() > ChaseMusicEnd then
                            DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                            DBD_TR_Layer_Close:ChangeVolume(0, .5)
                            DBD_TR_Layer_Near:ChangeVolume(Volume, .5)
                            DBD_TR_Layer_Far:ChangeVolume(0, .5)
                            return
                        elseif fakeDistances >= 0 and CurTime() > ChaseMusicEnd then
                            DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                            DBD_TR_Layer_Close:ChangeVolume(Volume, .5)
                            DBD_TR_Layer_Near:ChangeVolume(0, .5)
                            DBD_TR_Layer_Far:ChangeVolume(0, .5)
                            return
                        end
                    end
                end

                if IsValid(Killer) then
                    -- The Doctor's fake terror radius (madness)
                    local inMadness = (LocalPlayer():GetNWInt("docmadness", 0) > 200 or (LocalPlayer():GetNW2Entity("DrGBasePossessing", NULL) ~= NULL and LocalPlayer():GetNW2Entity("DrGBasePossessing"):GetNWInt("docmadness", 0) > 200))
                    if Killer:GetClass() == "npc_drg_dbddoctor" and inMadness and not LocalPlayer():GetNWBool("TR_InChase", false) and CurTime() > ChaseMusicEnd then
                        DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                        DBD_TR_Layer_Close:ChangeVolume(Volume, .5)
                        DBD_TR_Layer_Near:ChangeVolume(0, .5)
                        DBD_TR_Layer_Far:ChangeVolume(0, .5)
                        return
                    end

                    -- The Trickster's lullaby
                    if Killer:GetClass() == "npc_drg_dbdtrickster" then
                        if Distances > natDist * maxRadius * (44 / 24) and CurTime() > ChaseMusicEnd then
                            DBD_TR_Layer_Lullaby:ChangeVolume(0, 2)
                            DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                            DBD_TR_Layer_Close:ChangeVolume(0, .5)
                            DBD_TR_Layer_Near:ChangeVolume(0, .5)
                            DBD_TR_Layer_Far:ChangeVolume(0, .5)
                            return
                        elseif Distances > natDist * maxRadius * (30 / 24) and CurTime() > ChaseMusicEnd then
                            DBD_TR_Layer_Lullaby:ChangeVolume(Volume * .5, 2)
                            DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                            DBD_TR_Layer_Close:ChangeVolume(0, .5)
                            DBD_TR_Layer_Near:ChangeVolume(0, .5)
                            DBD_TR_Layer_Far:ChangeVolume(0, .5)
                            return
                        elseif Distances > natDist * maxRadius and CurTime() > ChaseMusicEnd then
                            DBD_TR_Layer_Lullaby:ChangeVolume(Volume, 2)
                            DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                            DBD_TR_Layer_Close:ChangeVolume(0, .5)
                            DBD_TR_Layer_Near:ChangeVolume(0, .5)
                            DBD_TR_Layer_Far:ChangeVolume(0, .5)
                            return
                        elseif Distances > natDist * maxRadius * (20 / 24) and KillerIsUndetectable() and not LocalPlayer():GetNWBool("TR_InChase", false) and CurTime() > ChaseMusicEnd then
                            DBD_TR_Layer_Lullaby:ChangeVolume(Volume, 2)
                            DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                            DBD_TR_Layer_Close:ChangeVolume(0, .5)
                            DBD_TR_Layer_Near:ChangeVolume(0, .5)
                            DBD_TR_Layer_Far:ChangeVolume(0, .5)
                            return
                        elseif Distances > natDist * maxRadius * (8 / 24) and KillerIsUndetectable() and not LocalPlayer():GetNWBool("TR_InChase", false) and CurTime() > ChaseMusicEnd then
                            DBD_TR_Layer_Lullaby:ChangeVolume(Volume * .5, 2)
                            DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                            DBD_TR_Layer_Close:ChangeVolume(0, .5)
                            DBD_TR_Layer_Near:ChangeVolume(0, .5)
                            DBD_TR_Layer_Far:ChangeVolume(0, .5)
                            return
                        elseif Distances >= 0 and KillerIsUndetectable() and not LocalPlayer():GetNWBool("TR_InChase", false) and CurTime() > ChaseMusicEnd then
                            DBD_TR_Layer_Lullaby:ChangeVolume(0, 2)
                            DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                            DBD_TR_Layer_Close:ChangeVolume(0, .5)
                            DBD_TR_Layer_Near:ChangeVolume(0, .5)
                            DBD_TR_Layer_Far:ChangeVolume(0, .5)
                            return
                        end
                    end
                end
            end

            if LocalPlayer():Health() > 0 and not KillerIsUndetectable() and not (ControlledDrGBaseKiller or ControlledVJBaseKiller) then

                -- Terror Radius
                DBD_TR_Killer_Normal:ChangeVolume(0, .5)
                if DBD_TR_UniqueChase ~= NULL then DBD_TR_UniqueChase:ChangeVolume(0, .5) end
                if killers[Killer:GetClass()] == "default" and DBD_TR_Killer_Chase ~= NULL  then DBD_TR_Killer_Chase:ChangeVolume(0, .5) end
                if not Oblivious then
                    -- "Gone"
                    if Distances > natDist * maxRadius and CurTime() > ChaseMusicEnd then
                        DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                        DBD_TR_Layer_Close:ChangeVolume(0, .5)
                        DBD_TR_Layer_Near:ChangeVolume(0, .5)
                        DBD_TR_Layer_Far:ChangeVolume(0, .5)
                    elseif Distances > natDist * (maxRadius * (2 / 3)) and CurTime() > ChaseMusicEnd then
                        -- "Far"
                        DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                        DBD_TR_Layer_Close:ChangeVolume(0, .5)
                        DBD_TR_Layer_Near:ChangeVolume(0, .5)
                        DBD_TR_Layer_Far:ChangeVolume(Volume, .5)
                    elseif Distances > natDist * (maxRadius / 3) and CurTime() > ChaseMusicEnd then
                        -- "Near"
                        DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                        DBD_TR_Layer_Close:ChangeVolume(0, .5)
                        DBD_TR_Layer_Near:ChangeVolume(Volume, .5)
                        DBD_TR_Layer_Far:ChangeVolume(0, .5)
                    elseif Distances >= 0 then
                        -- "Chase" or "Close"
                        if LocalPlayer():GetNWBool("TR_InChase", false) and not Killer:GetNWBool("DBD_NoChase", false) then
                            local time = TerrorChaseEndVictim:GetInt()
                            ChaseMusicEnd = CurTime() + math.random(time - 1, time + 1)
                            DBD_TR_Layer_Chase:ChangeVolume(Volume, .5)
                            DBD_TR_Layer_Close:ChangeVolume(0, .5)
                            DBD_TR_Layer_Near:ChangeVolume(0, .5)
                            DBD_TR_Layer_Far:ChangeVolume(0, .5)
                        elseif CurTime() > ChaseMusicEnd or Killer:GetNWBool("DBD_NoChase", false) and Killer:GetClass() == "npc_drg_dbddeathslinger" then
                            DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                            DBD_TR_Layer_Close:ChangeVolume(Volume, .5)
                            DBD_TR_Layer_Near:ChangeVolume(0, .5)
                            DBD_TR_Layer_Far:ChangeVolume(0, .5)
                        end
                    end
                elseif Distances >= 0 and Distances < natDist * (maxRadius / 3) then
                    -- "Chase" or "Close"
                    if LocalPlayer():GetNWBool("TR_InChase", false) and not Killer:GetNWBool("DBD_NoChase") then
                        local time = TerrorChaseEndVictim:GetInt()
                        ChaseMusicEnd = CurTime() + math.random(time - 1, time + 1)
                        DBD_TR_Layer_Chase:ChangeVolume(Volume, .5)
                        DBD_TR_Layer_Close:ChangeVolume(0, .5)
                        DBD_TR_Layer_Near:ChangeVolume(0, .5)
                        DBD_TR_Layer_Far:ChangeVolume(0, .5)
                    elseif CurTime() > ChaseMusicEnd then
                        DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                        DBD_TR_Layer_Close:ChangeVolume(0, .5)
                        DBD_TR_Layer_Near:ChangeVolume(0, .5)
                        DBD_TR_Layer_Far:ChangeVolume(0, .5)
                    end
                elseif CurTime() > ChaseMusicEnd then
                    DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                    DBD_TR_Layer_Close:ChangeVolume(0, .5)
                    DBD_TR_Layer_Near:ChangeVolume(0, .5)
                    DBD_TR_Layer_Far:ChangeVolume(0, .5)
                end

                -- Play the Stinger Sound
                if insidiousDoStinger then
                    insidiousDoStinger = false
                    surface.PlaySound("dbd_terrorradius/stinger.wav")
                end

            elseif (ControlledDrGBaseKiller or ControlledVJBaseKiller) or (IsValid(LocalPlayer():GetNW2Entity("DrGBasePossessing", NULL)) and LocalPlayer():GetNW2Entity("DrGBasePossessing", NULL):GetClass() == "npc_drg_dbdvictor") then
                if DBD_TR_Layer_Lullaby ~= NULL then DBD_TR_Layer_Lullaby:ChangeVolume(0, .5) end
                -- Possessing Killer
                if Killer:GetNWBool("TR_Chasing", false) and not Killer:GetNWBool("DBD_NoChase", false) then
                    if targetAlert then
                        targetAlert = false
                        if TerrorDetectionAlertChance:GetInt() + math.random(1, 99) > 100 then surface.PlaySound("dbd_terrorradius/start_chase_" .. math.random(2) .. ".wav") end
                    end

                    local time = TerrorChaseEndKiller:GetInt()
                    ChaseMusicEnd = CurTime() + math.random(time - 1, time + 1)
                    if killers[Killer:GetClass()] == "default" and DBD_TR_Killer_Chase ~= NULL then
                        DBD_TR_Killer_Chase:ChangeVolume(Volume, .5)
                        DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                        changeChaseMusic = true
                    elseif DBD_TR_UniqueChase ~= NULL then
                        DBD_TR_UniqueChase:ChangeVolume(Volume, .5)
                        DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                    else
                        DBD_TR_Layer_Chase:ChangeVolume(Volume, .5)
                    end

                    if changeNormalMusic and DBD_TR_Killer_Normal:GetVolume() == 0 then
                        DBD_TR_Killer_Normal:Stop()
                        DBD_TR_Killer_Normal = DBD_TR_GetMusic("normal " .. math.random(3) .. ".wav")
                        DBD_TR_Killer_Normal:SetDSP(0)
                        DBD_TR_Killer_Normal:SetSoundLevel(0)
                        DBD_TR_Killer_Normal:PlayEx(0, 100)
                        changeNormalMusic = false
                    end

                    DBD_TR_Killer_Normal:ChangeVolume(0, .1)
                    DBD_TR_Layer_Close:ChangeVolume(0, .5)
                    DBD_TR_Layer_Near:ChangeVolume(0, .5)
                    DBD_TR_Layer_Far:ChangeVolume(0, .5)
                elseif CurTime() > ChaseMusicEnd or Killer:GetNWBool("DBD_NoChase", false) and Killer:GetClass() == "npc_drg_dbddeathslinger" then
                    if Killer:GetNWBool("DBD_NoChase", false) then ChaseMusicEnd = CurTime() end
                    targetAlert = true
                    if killers[Killer:GetClass()] == "default" and DBD_TR_Killer_Chase ~= NULL then
                        DBD_TR_Killer_Chase:ChangeVolume(0, 1)
                        if changeChaseMusic and DBD_TR_Killer_Chase:GetVolume() == 0 then
                            DBD_TR_Killer_Chase:Stop()
                            DBD_TR_Killer_Chase = DBD_TR_GetMusic("chase " .. math.random(3) .. ".wav")
                            DBD_TR_Killer_Chase:SetDSP(0)
                            DBD_TR_Killer_Chase:SetSoundLevel(0)
                            DBD_TR_Killer_Chase:PlayEx(0, 100)
                            changeChaseMusic = false
                        end
                    elseif DBD_TR_UniqueChase ~= NULL then
                        DBD_TR_UniqueChase:ChangeVolume(0, 1)
                    end

                    changeNormalMusic = true
                    DBD_TR_Killer_Normal:ChangeVolume(Volume, 1)
                    DBD_TR_Layer_Chase:ChangeVolume(0, 1)
                    DBD_TR_Layer_Close:ChangeVolume(0, .5)
                    DBD_TR_Layer_Near:ChangeVolume(0, .5)
                    DBD_TR_Layer_Far:ChangeVolume(0, .5)
                end
            elseif LocalPlayer():Health() > 0 and KillerIsUndetectable() and not (ControlledDrGBaseKiller or ControlledVJBaseKiller) then
                -- Chase when the Killer is "Undetectable"
                DBD_TR_Killer_Normal:ChangeVolume(0, .5)
                if killers[Killer:GetClass()] == "default" and DBD_TR_Killer_Chase ~= NULL then DBD_TR_Killer_Chase:ChangeVolume(0, .5) end
                if Distances >= 0 and Distances < natDist * (maxRadius / 3) then -- "Chase" or "Close"
                    if LocalPlayer():GetNWBool("TR_InChase", false) and not Killer:GetNWBool("DBD_NoChase") and Killer:GetVelocity() ~= Vector(0, 0, 0) then
                        local time = TerrorChaseEndVictim:GetInt()
                        ChaseMusicEnd = CurTime() + math.random(time - 1, time + 1)
                        DBD_TR_Layer_Chase:ChangeVolume(Volume, .5)
                        DBD_TR_Layer_Close:ChangeVolume(0, .5)
                        DBD_TR_Layer_Near:ChangeVolume(0, .5)
                        DBD_TR_Layer_Far:ChangeVolume(0, .5)
                    elseif CurTime() > ChaseMusicEnd then
                        DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                        DBD_TR_Layer_Close:ChangeVolume(0, .5)
                        DBD_TR_Layer_Near:ChangeVolume(0, .5)
                        DBD_TR_Layer_Far:ChangeVolume(0, .5)
                    end
                elseif CurTime() > ChaseMusicEnd then
                    DBD_TR_Layer_Chase:ChangeVolume(0, .5)
                    DBD_TR_Layer_Close:ChangeVolume(0, .5)
                    DBD_TR_Layer_Near:ChangeVolume(0, .5)
                    DBD_TR_Layer_Far:ChangeVolume(0, .5)
                end
            else
                ChaseMusicEnd = CurTime()
                if DBD_TR_Layer_Lullaby ~= NULL then DBD_TR_Layer_Lullaby:ChangeVolume(0, .1) end
                if DBD_TR_UniqueChase ~= NULL then DBD_TR_UniqueChase:ChangeVolume(0, .1) end
                if killers[Killer:GetClass()] == "default" and DBD_TR_Killer_Chase ~= NULL then DBD_TR_Killer_Chase:ChangeVolume(0, .1) end
                DBD_TR_Killer_Normal:ChangeVolume(0, .1)
                DBD_TR_Layer_Chase:ChangeVolume(0, .3)
                DBD_TR_Layer_Close:ChangeVolume(0, .5)
                DBD_TR_Layer_Near:ChangeVolume(0, .7)
                DBD_TR_Layer_Far:ChangeVolume(0, .9)
            end

            -- Chase from afar enabled
            if TerrorChaseFromAfar:GetBool() and Distances <= natDist * TerrorChaseDistance:GetFloat() then
                if LocalPlayer():GetNWBool("TR_InChase", false) and not Killer:GetNWBool("DBD_NoChase", false) then
                    local time = TerrorChaseEndVictim:GetInt()
                    ChaseMusicEnd = CurTime() + math.random(time - 1, time + 1)
                    DBD_TR_Layer_Chase:ChangeVolume(Volume, .5)
                    DBD_TR_Layer_Close:ChangeVolume(0, .5)
                    DBD_TR_Layer_Near:ChangeVolume(0, .5)
                    DBD_TR_Layer_Far:ChangeVolume(0, .5)
                end
            end

            -- Set the special variable if a client is in Terror Radius or not.
            if Distances <= natDist * maxRadius and not Oblivious and not KillerIsUndetectable() or
            DBD_TR_Layer_Chase ~= NULL and DBD_TR_Layer_Chase:GetVolume() > 0.5 then
                LocalPlayer():SetNWBool("TR_InRadius", true)
            else
                LocalPlayer():SetNWBool("TR_InRadius", false)
            end

        end
    end
end)