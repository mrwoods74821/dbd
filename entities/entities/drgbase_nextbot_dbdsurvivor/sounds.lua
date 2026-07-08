-- Survivor's Sounds
ENT.IdleSoundCD = 0
ENT.IdleSoundCD_HealthyCorrection = nil
ENT.IdleSoundCD_InjuredCorrection = nil
ENT.IdleSoundCD_DyingCorrection = nil
ENT.CoughSoundCD = 0
ENT.MiscSoundCD = 0
ENT.DialogueMenuCD = CurTime() + 3
ENT.DialogueHelpCD = 0
ENT.SoundMultiplier = 1
ENT.SoundsDying = {"common/NULL.wav"}
ENT.SoundsEffortHard = {"common/NULL.wav"}
ENT.SoundsEffortLight = {"common/NULL.wav"}
ENT.SoundsFalling = {"common/NULL.wav"}
ENT.SoundsCaptured = {"common/NULL.wav"}
ENT.SoundsChoked = {"common/NULL.wav"}
ENT.SoundsCough = {"common/NULL.wav"}
ENT.SoundsHooked = {"common/NULL.wav"}
ENT.SoundsHurtHard = {"common/NULL.wav"}
ENT.SoundsHurtLight = {"common/NULL.wav"}
ENT.SoundsInjured = {"common/NULL.wav"}
ENT.SoundsLandHard = {"common/NULL.wav"}
ENT.SoundsLandLight = {"common/NULL.wav"}
ENT.SoundsIdle = {"common/NULL.wav"}
ENT.SoundsRunning = {"common/NULL.wav"}
ENT.SoundsScreamLong = {"common/NULL.wav"}
ENT.SoundsScreamDown = {"common/NULL.wav"}
ENT.SoundsScreamShort = {"common/NULL.wav"}
ENT.CurrentSound = "common/NULL.wav"
ENT.CurrentCSound = nil
ENT.SoundsHealing = {"dbd/survivornbs/shared/healing_01.ogg", "dbd/survivornbs/shared/healing_02.ogg", "dbd/survivornbs/shared/healing_03.ogg", "dbd/survivornbs/shared/healing_04.ogg", "dbd/survivornbs/shared/healing_05.ogg", "dbd/survivornbs/shared/healing_06.ogg"}
ENT.SoundsHealingFail = {"dbd/impact/IMPACT_Body_Cut_Bounce_01.ogg", "dbd/impact/IMPACT_Body_Cut_Bounce_02.ogg", "dbd/impact/IMPACT_Body_Cut_Bounce_03.ogg", "dbd/impact/IMPACT_Body_Cut_Bounce_04.ogg", "dbd/impact/IMPACT_Body_Cut_Bounce_06.ogg", "dbd/impact/IMPACT_Body_Cut_Bounce_07.ogg", "dbd/impact/IMPACT_Body_Cut_Bounce_08.ogg", "dbd/impact/IMPACT_Body_Cut_Bounce_09.ogg", "dbd/impact/IMPACT_Body_Cut_Bounce_10.ogg"}
ENT.SoundsVault = {"dbd/survivornbs/shared/rush_hit_01.ogg", "dbd/survivornbs/shared/rush_hit_02.ogg", "dbd/survivornbs/shared/rush_hit_03.ogg", "dbd/survivornbs/shared/rush_hit_04.ogg"}
ENT.SoundsSlide = {"dbd/survivornbs/shared/rush_slide_01.ogg", "dbd/survivornbs/shared/rush_slide_02.ogg", "dbd/survivornbs/shared/rush_slide_03.ogg", "dbd/survivornbs/shared/rush_slide_04.ogg"}
ENT.SoundsCrackBody = {"dbd/survivornbs/shared/crack_body_01.ogg","dbd/survivornbs/shared/crack_body_02.ogg","dbd/survivornbs/shared/crack_body_03.ogg","dbd/survivornbs/shared/crack_body_04.ogg","dbd/survivornbs/shared/crack_body_05.ogg"}
ENT.SoundsCrackBone = {"dbd/survivornbs/shared/crack_bone_01.ogg","dbd/survivornbs/shared/crack_bone_02.ogg","dbd/survivornbs/shared/crack_bone_03.ogg","dbd/survivornbs/shared/crack_bone_04.ogg","dbd/survivornbs/shared/crack_bone_05.ogg","dbd/survivornbs/shared/crack_bone_06.ogg","dbd/survivornbs/shared/crack_bone_07.ogg"}
ENT.SoundsGurgle = {}
ENT.SoundsGurgleShort = {}
ENT.SoundsVomit = {}
if SERVER then -- Load specific sounds depending on the survivor's gender
    function ENT:LoadNastySounds()
        local genderSounds = {
            ["gurgle_short"] = self.SoundsGurgleShort,
            ["gurgle"] = self.SoundsGurgle,
            ["vomit"] = self.SoundsVomit,
        }

        for k, filename in ipairs(file.Find("sound/dbd/survivornbs/shared/*.ogg", "GAME")) do
            filename = string.lower(filename)
            if self.Woman then
                for soundType, soundTable in pairs(genderSounds) do
                    if string.find(filename, "female_" .. soundType) then
                        table.insert(soundTable, "dbd/survivornbs/shared/" .. filename)
                        break
                    end
                end
            else
                for soundType, soundTable in pairs(genderSounds) do
                    if string.find(filename, "male_" .. soundType) and not string.find(filename, "female") then
                        table.insert(soundTable, "dbd/survivornbs/shared/" .. filename)
                        break
                    end
                end
            end
        end
    end
end

ENT.SoundsGrab = {"dbd/survivornbs/shared/grab_01.ogg", "dbd/survivornbs/shared/grab_02.ogg", "dbd/survivornbs/shared/grab_03.ogg",}
ENT.SoundsHandClap = {"dbd/survivornbs/shared/hand_clap_01.ogg", "dbd/survivornbs/shared/hand_clap_02.ogg", "dbd/survivornbs/shared/hand_clap_03.ogg",}
ENT.SoundsPunch = {"dbd/survivornbs/shared/punch_01.ogg", "dbd/survivornbs/shared/punch_02.ogg",}
ENT.SoundsPunchOutfit = {"dbd/survivornbs/shared/punch_outfit_01.ogg",}
ENT.SoundsVomitLiquid = {"dbd/survivornbs/shared/vomit_liquid_01.ogg", "dbd/survivornbs/shared/vomit_liquid_02.ogg",}
ENT.SoundObsessionChosen = "dbd/Obsession_Chosen_Bounce.ogg"
ENT.SoundObsessionKilled = "dbd/Obsession_Killed_Bounce.ogg"
ENT.SoundScoreMax = "dbd/HUD_Score_Max_Bounce.ogg"
ENT.SoundStatusEffect = "dbd/HUD_StatusEffect_Bounce.ogg"
ENT.SoundSurvivorHooked = "dbd/HUD_Survivor_Get_Hooked_Bounce.ogg"
ENT.SoundSurvivorSacrificed = "dbd/HUD_Survivor_Get_Killed_Bounce.ogg"
ENT.SoundSurvivorKilled = "dbd/sfx_hud_survivor_get_killed_01.ogg"
ENT.SoundSurvivorRemoved = "dbd/sfx_hud_survivor_disconnected_01.ogg"
ENT.SoundsFootsteps = {
    ["barefoot"] = {
        ["ceramic"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["concrete"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["dirt"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["grid"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["hardwood"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["leaves"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["metal"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["metalhard"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["mud"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["plexiglass"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["sand"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["snow"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["wood"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        }
    },
    ["boots"] = {
        ["ceramic"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["concrete"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["dirt"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["grid"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["hardwood"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["leaves"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["metal"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["metalhard"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["mud"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["plexiglass"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["sand"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["snow"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["wood"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        }
    },
    ["dressshoes"] = {
        ["ceramic"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["concrete"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["dirt"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["grid"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["hardwood"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["leaves"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["metal"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["metalhard"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["mud"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["plexiglass"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["sand"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["snow"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["wood"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        }
    },
    ["flipflops"] = {
        ["ceramic"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["concrete"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["dirt"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["grid"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["hardwood"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["leaves"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["metal"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["metalhard"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["mud"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["plexiglass"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["sand"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["snow"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["wood"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        }
    },
    ["highheels"] = {
        ["ceramic"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["concrete"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["dirt"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["grid"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["hardwood"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["leaves"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["metal"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["metalhard"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["mud"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["plexiglass"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["sand"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["snow"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["wood"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        }
    },
    ["metalfoot"] = {
        ["ceramic"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["concrete"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["dirt"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["grid"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["hardwood"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["leaves"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["metal"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["metalhard"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["mud"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["plexiglass"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["sand"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["snow"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["wood"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        }
    },
    ["sandals"] = {
        ["ceramic"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["concrete"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["dirt"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["grid"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["hardwood"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["leaves"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["metal"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["metalhard"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["mud"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["plexiglass"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["sand"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["snow"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["wood"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        }
    },
    ["sneakers"] = {
        ["ceramic"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["concrete"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["dirt"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["grid"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["hardwood"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["leaves"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["metal"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["metalhard"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["mud"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["plexiglass"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["sand"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["snow"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        },
        ["wood"] = {
            ["land"] = {},
            ["run"] = {},
            ["shuffle"] = {},
            ["walk"] = {}
        }
    }
}

-- Setting sounds in the SoundsFootsteps table
for kFootwear, vMaterials in pairs(ENT.SoundsFootsteps) do
    for kFile, vFilename in ipairs(file.Find("sound/dbd/footsteps/" .. kFootwear .. "/*.ogg", "GAME")) do
        for kMaterial, vMovements in pairs(ENT.SoundsFootsteps[kFootwear]) do
            for kMovement, vSounds in pairs(ENT.SoundsFootsteps[kFootwear][kMaterial]) do
                if kMaterial == "metal" then
                    if (string.find(vFilename, "metal_") or string.find(vFilename, "metalsoft")) and string.find(vFilename, kMovement) then table.insert(ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement], "dbd/footsteps/" .. kFootwear .. "/" .. vFilename) end
                elseif kMaterial == "wood" then
                    if string.find(vFilename, "_wood") and string.find(vFilename, kMovement) then table.insert(ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement], "dbd/footsteps/" .. kFootwear .. "/" .. vFilename) end
                else
                    if string.find(vFilename, kMaterial) and string.find(vFilename, kMovement) then table.insert(ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement], "dbd/footsteps/" .. kFootwear .. "/" .. vFilename) end
                end
            end
        end
    end
end

-- Setting generic (or replacement) sounds for missing ones in the SoundsFootsteps table
for kFootwear, vMaterials in pairs(ENT.SoundsFootsteps) do
    for kMaterial, vMovements in pairs(ENT.SoundsFootsteps[kFootwear]) do
        for kMovement, vSounds in pairs(ENT.SoundsFootsteps[kFootwear][kMaterial]) do
            if table.IsEmpty(ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement]) then
                if kMaterial == "grid" and kMovement == "shuffle" then
                    table.CopyFromTo({"dbd/footsteps/generic/sfx_footsteps_generic_grid_shuffle_00.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_grid_shuffle_01.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_grid_shuffle_02.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_grid_shuffle_03.ogg"}, ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement])
                elseif kMaterial == "leaves" and kMovement == "shuffle" then
                    table.CopyFromTo({"dbd/footsteps/generic/sfx_footsteps_generic_leaves_shuffle_1.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_leaves_shuffle_2.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_leaves_shuffle_3.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_leaves_shuffle_4.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_leaves_shuffle_5.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_leaves_shuffle_6.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_leaves_shuffle_7.ogg"}, ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement])
                elseif kMaterial == "mud" then
                    if kMovement == "run" or kMovement == "walk" then
                        table.CopyFromTo({"dbd/footsteps/generic/sfx_footsteps_generic_mud_walk_01.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_mud_walk_02.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_mud_walk_03.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_mud_walk_04.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_mud_walk_05.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_mud_walk_06.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_mud_walk_07.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_mud_walk_08.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_mud_walk_09.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_mud_walk_10.ogg"}, ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement])
                    elseif kMovement == "land" then
                        table.CopyFromTo({"dbd/footsteps/generic/sfx_footsteps_generic_mud_land_01.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_mud_land_02.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_mud_land_03.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_mud_land_04.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_mud_land_05.ogg"}, ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement])
                    elseif kMovement == "shuffle" then
                        table.CopyFromTo({"dbd/footsteps/generic/sfx_footsteps_generic_mud_shuffle_01.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_mud_shuffle_02.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_mud_shuffle_03.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_mud_shuffle_04.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_mud_shuffle_05.ogg"}, ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement])
                    end
                elseif kMaterial == "sand" and kMovement == "shuffle" then
                    table.CopyFromTo({"dbd/footsteps/generic/sfx_footsteps_generic_sand_shuffle_01.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_sand_shuffle_03.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_sand_shuffle_04.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_sand_shuffle_06.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_sand_shuffle_07.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_sand_shuffle_08.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_sand_shuffle_09.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_sand_shuffle_11.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_sand_shuffle_12.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_sand_shuffle_14.ogg"}, ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement])
                elseif kMaterial == "snow" then
                    if not table.IsEmpty(ENT.SoundsFootsteps[kFootwear]["sand"][kMovement]) then
                        table.CopyFromTo(ENT.SoundsFootsteps[kFootwear]["sand"][kMovement], ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement])
                    else
                        table.CopyFromTo(ENT.SoundsFootsteps["boots"]["sand"][kMovement], ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement])
                    end
                elseif kMaterial == "hardwood" and kMovement == "shuffle" then
                    table.CopyFromTo(ENT.SoundsFootsteps[kFootwear]["wood"]["shuffle"], ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement])
                elseif kMaterial == "metalhard" and kMovement == "shuffle" then
                    table.CopyFromTo(ENT.SoundsFootsteps[kFootwear]["metal"]["shuffle"], ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement])
                elseif kMovement == "run" then
                    if not table.IsEmpty(ENT.SoundsFootsteps[kFootwear][kMaterial]["walk"]) then
                        table.CopyFromTo(ENT.SoundsFootsteps[kFootwear][kMaterial]["walk"], ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement])
                    else
                        table.CopyFromTo(ENT.SoundsFootsteps["boots"][kMaterial]["walk"], ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement])
                    end
                elseif kMovement == "walk" then
                    if not table.IsEmpty(ENT.SoundsFootsteps[kFootwear][kMaterial]["run"]) then
                        table.CopyFromTo(ENT.SoundsFootsteps[kFootwear][kMaterial]["run"], ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement])
                    else
                        table.CopyFromTo(ENT.SoundsFootsteps["boots"][kMaterial]["run"], ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement])
                    end
                elseif kMovement == "shuffle" then
                    table.CopyFromTo(ENT.SoundsFootsteps["boots"][kMaterial]["shuffle"], ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement])
                elseif kMovement == "land" then
                    table.CopyFromTo(ENT.SoundsFootsteps["boots"][kMaterial]["land"], ENT.SoundsFootsteps[kFootwear][kMaterial][kMovement])
                end
            end
        end
    end
end

ENT.VoiceEvents = {
    -- Main
    ["DBD.SurvivorDying"] = ENT.SoundsDying,
    ["DBD.SurvivorEffortHard"] = ENT.SoundsEffortHard,
    ["DBD.SurvivorEffortLight"] = ENT.SoundsEffortLight,
    ["DBD.SurvivorFalling"] = ENT.SoundsFalling,
    ["DBD.SurvivorCaptured"] = ENT.SoundsCaptured,
    ["DBD.SurvivorChoked"] = ENT.SoundsChoked,
    ["DBD.SurvivorCough"] = ENT.SoundsCough,
    ["DBD.SurvivorHooked"] = ENT.SoundsHooked,
    ["DBD.SurvivorHurtHard"] = ENT.SoundsHurtHard,
    ["DBD.SurvivorHurtLight"] = ENT.SoundsHurtLight,
    ["DBD.SurvivorInjured"] = ENT.SoundsInjured,
    ["DBD.SurvivorLandHard"] = ENT.SoundsLandHard,
    ["DBD.SurvivorLandLight"] = ENT.SoundsLandLight,
    ["DBD.SurvivorIdle"] = ENT.SoundsIdle,
    ["DBD.SurvivorRunning"] = ENT.SoundsRunning,
    ["DBD.SurvivorScreamLong"] = ENT.SoundsScreamLong,
    ["DBD.SurvivorScreamDown"] = ENT.SoundsScreamDown,
    ["DBD.SurvivorScreamShort"] = ENT.SoundsScreamShort,
    -- Misc
    ["DBD.SurvivorGurgle"] = ENT.SoundsGurgle,
    ["DBD.SurvivorGurgleShort"] = ENT.SoundsGurgleShort,
    ["DBD.SurvivorVomit"] = ENT.SoundsVomit,
}

ENT.SoundEvents = {
    ["DBD.Healing"] = ENT.SoundsHealing,
    ["DBD.VaultRush"] = ENT.SoundsVault,
    ["DBD.VaultPalletSlide"] = ENT.SoundsSlide,
    ["DBD.CrackBody"] = ENT.SoundsCrackBody,
    ["DBD.CrackBone"] = ENT.SoundsCrackBone,
    ["DBD.Grab"] = ENT.SoundsGrab,
    ["DBD.HandClap"] = ENT.SoundsHandClap,
    ["DBD.Punch"] = ENT.SoundsPunch,
    ["DBD.PunchOutfit"] = ENT.SoundsPunchOutfit,
    ["DBD.VomitLiquid"] = ENT.SoundsVomitLiquid,
    -- Mori
    ["DBD.K40MoriFallKnee"] = "dbd/survivornbs/shared/killer_interactions/k40_animatronic/K40_MORI_Default_Survivor_Fall_Knee.ogg",
    ["DBD.K40MoriFallBody"] = "dbd/survivornbs/shared/killer_interactions/k40_animatronic/K40_MORI_Default_Survivor_Fall_Body.ogg",
}

if SERVER then
    function ENT:LoadSurvivorSounds()
        -- Function to load sounds for each specific survivor
    end

    function ENT:PlayDialogue(dialogues, trynum)
        if not istable(dialogues) or table.IsEmpty(dialogues) or isnumber(trynum) and trynum >= 10 then return end
        if CurTime() > self.MiscSoundCD then
            local duration, soundname = table.Random(dialogues)
            local callback = NULL
            if istable(duration) then
                callback = duration["callback"]
                duration = duration["duration"]
            end

            if isfunction(callback) and callback(self) then -- Retry another suitable dialogue if conditions of the function not met
                local try = trynum or 0
                self:PlayDialogue(dialogues, try + 1)
                return
            end

            self:StopCurrentDialogue()
            self.CurrentDialogue = self.SoundsFolder .. soundname
            -- Making players possessing the DBD killers do not hear the dialogues
            local filter = RecipientFilter()
            local not_killers = {}
            for i, ply in ipairs(ents.FindByClass("player")) do
                local nextbot = ply:GetNW2Entity("DrGBasePossessing", NULL)
                if IsValid(nextbot) and nextbot:GetNWBool("DBD_IsNextbot", false) and not nextbot:GetNWBool("DBD_IsSurvivor", false) then
                    continue
                else
                    table.insert(not_killers, ply)
                end
            end

            filter:AddPlayers(not_killers)
            -- Playing the dialogue
            local pitchCorrection = 0
            self.IdleSoundCD = CurTime() + duration
            self.DialogueMenuCD = self.IdleSoundCD + math.random(1, 5)
            if isnumber(self.SoundPitchCorrection) then pitchCorrection = self.SoundPitchCorrection end
            self:EmitSound(self.CurrentDialogue, 75, 100 + pitchCorrection, 1, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
        end
    end

    function ENT:StopCurrentDialogue()
        if self.CurrentDialogue then self:StopSound(self.CurrentDialogue) end
    end

    function ENT:IsAbleToDialogue()
        return CurTime() > self.DialogueMenuCD and (self.HealthState == "healthy" or self.HealthState == "injured")
    end

    function ENT:HurtHardSound()
        if self:IsValid() then
            local filter = RecipientFilter()
            local pitchCorrection = 0
            if isnumber(self.SoundPitchCorrection) then pitchCorrection = self.SoundPitchCorrection end
            filter:AddAllPlayers()
            self:StopSound(self.CurrentSound)
            self.IdleSoundCD = CurTime() + 2
            self.MiscSoundCD = CurTime() + 2
            self.CurrentSound = self.SoundsHurtHard[math.random(#self.SoundsHurtHard)]
            self:EmitSound(self.CurrentSound, 75, 100 + pitchCorrection, 1, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
        end
    end

    function ENT:HurtLightSound(override)
        if self:IsValid() and (CurTime() > self.MiscSoundCD or override) then
            local filter = RecipientFilter()
            local pitchCorrection = 0
            if isnumber(self.SoundPitchCorrection) then pitchCorrection = self.SoundPitchCorrection end
            filter:AddAllPlayers()
            self:StopSound(self.CurrentSound)
            self.IdleSoundCD = CurTime() + 1
            self.CurrentSound = self.SoundsHurtLight[math.random(#self.SoundsHurtLight)]
            self:EmitSound(self.CurrentSound, 75, 100 + pitchCorrection, .75, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
        end
    end

    function ENT:EffortHardSound(override)
        if self:IsValid() and (CurTime() > self.MiscSoundCD or override) then
            local filter = RecipientFilter()
            local pitchCorrection = 0
            if isnumber(self.SoundPitchCorrection) then pitchCorrection = self.SoundPitchCorrection end
            filter:AddAllPlayers()
            self:StopSound(self.CurrentSound)
            self.IdleSoundCD = CurTime() + 2
            self.CurrentSound = self.SoundsEffortHard[math.random(#self.SoundsEffortHard)]
            self:EmitSound(self.CurrentSound, 75, 100 + pitchCorrection, .75, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
        end
    end

    function ENT:EffortLightSound(override)
        if self:IsValid() and (CurTime() > self.MiscSoundCD or override) then
            local filter = RecipientFilter()
            local pitchCorrection = 0
            if isnumber(self.SoundPitchCorrection) then pitchCorrection = self.SoundPitchCorrection end
            filter:AddAllPlayers()
            self:StopSound(self.CurrentSound)
            self.IdleSoundCD = CurTime() + 1
            self.CurrentSound = self.SoundsEffortLight[math.random(#self.SoundsEffortLight)]
            self:EmitSound(self.CurrentSound, 75, 100 + pitchCorrection, .75, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
        end
    end

    function ENT:FallingSound(override)
        if self:IsValid() and (CurTime() > self.MiscSoundCD or override) then
            local filter = RecipientFilter()
            local pitchCorrection = 0
            if isnumber(self.SoundPitchCorrection) then pitchCorrection = self.SoundPitchCorrection end
            filter:AddAllPlayers()
            self:StopSound(self.CurrentSound)
            self.IdleSoundCD = CurTime() + 2
            self.CurrentSound = self.SoundsFalling[math.random(#self.SoundsFalling)]
            self:EmitSound(self.CurrentSound, 75, 100 + pitchCorrection, 1, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
        end
    end

    function ENT:CoughSound(override)
        if self:IsValid() and (CurTime() > self.MiscSoundCD and CurTime() > self.CoughSoundCD or override) then
            local filter = RecipientFilter()
            local pitchCorrection = 0
            if isnumber(self.SoundPitchCorrection) then pitchCorrection = self.SoundPitchCorrection end
            filter:AddAllPlayers()
            self:StopSound(self.CurrentSound)
            self.IdleSoundCD = CurTime() + 1
            self.CoughSoundCD = CurTime() + 1
            self.CurrentSound = self.SoundsCough[math.random(#self.SoundsCough)]
            self:EmitSound(self.CurrentSound, 75, 100 + pitchCorrection, 1 * self.SoundMultiplier, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
        end
    end

    function ENT:LandHardSound(override)
        if self:IsValid() and (CurTime() > self.MiscSoundCD or override) then
            local filter = RecipientFilter()
            local pitchCorrection = 0
            if isnumber(self.SoundPitchCorrection) then pitchCorrection = self.SoundPitchCorrection end
            filter:AddAllPlayers()
            self:StopSound(self.CurrentSound)
            self.IdleSoundCD = CurTime() + 2
            self.CurrentSound = self.SoundsLandHard[math.random(#self.SoundsLandHard)]
            self:EmitSound(self.CurrentSound, 75, 100 + pitchCorrection, 1, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
        end
    end

    function ENT:LandLightSound(override)
        if self:IsValid() and (CurTime() > self.MiscSoundCD or override) then
            local filter = RecipientFilter()
            local pitchCorrection = 0
            if isnumber(self.SoundPitchCorrection) then pitchCorrection = self.SoundPitchCorrection end
            filter:AddAllPlayers()
            self:StopSound(self.CurrentSound)
            self.IdleSoundCD = CurTime() + 1
            self.CurrentSound = self.SoundsLandLight[math.random(#self.SoundsLandLight)]
            self:EmitSound(self.CurrentSound, 75, 100 + pitchCorrection, 1, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
        end
    end

    function ENT:IdleSound()
        if self.HealthState == "dead" then return end
        if self:IsValid() and CurTime() > self.IdleSoundCD then
            local filter = RecipientFilter()
            local pitchCorrection = 0
            if isnumber(self.SoundPitchCorrection) then pitchCorrection = self.SoundPitchCorrection end
            filter:AddAllPlayers()
            if self.HealthState == "dying" then
                self.CurrentSound = self.SoundsDying[math.random(#self.SoundsDying)]
                self.IdleSoundCD = CurTime() + 2
                if isnumber(self.IdleSoundCD_DyingCorrection) then self.IdleSoundCD = self.IdleSoundCD + self.IdleSoundCD_DyingCorrection end
                self:EmitSound(self.CurrentSound, 75, 100 + pitchCorrection, 0.9 * self.SoundMultiplier, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
            elseif self.HealthState == "injured" then
                if not self:IsRunning() or self:IsCrouching() then
                    if self.Infected and math.random(0, 5) == 5 then
                        -- self:CoughSound()
                        self:PlayGesture("K24ContaminationCoughGesture")
                        return
                    end

                    self.CurrentSound = self.SoundsInjured[math.random(#self.SoundsInjured)]
                    self.IdleSoundCD = CurTime() + 2
                    if isnumber(self.IdleSoundCD_InjuredCorrection) then self.IdleSoundCD = self.IdleSoundCD + self.IdleSoundCD_InjuredCorrection end
                    self:EmitSound(self.CurrentSound, 75, 100 + pitchCorrection, 0.9 * self.SoundMultiplier, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
                elseif self:IsRunning() and not self:IsCrouching() then
                    if self.Infected and math.random(0, 5) == 5 then
                        -- self:CoughSound()
                        self:PlayGesture("K24ContaminationCoughGesture")
                        return
                    end

                    self.CurrentSound = self.SoundsInjured[math.random(#self.SoundsInjured)]
                    self.IdleSoundCD = CurTime() + 1.8
                    if isnumber(self.IdleSoundCD_InjuredCorrection) then self.IdleSoundCD = self.IdleSoundCD + self.IdleSoundCD_InjuredCorrection end
                    self:EmitSound(self.CurrentSound, 75, 100 + pitchCorrection, 0.9 * self.SoundMultiplier, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
                end
            else
                if not self:IsRunning() or self:IsCrouching() then
                    if self.Infected and math.random(0, 5) == 5 then
                        -- self:CoughSound()
                        self:PlayGesture("K24ContaminationCoughGesture")
                        return
                    end

                    self.CurrentSound = self.SoundsIdle[math.random(#self.SoundsIdle)]
                    self.IdleSoundCD = CurTime() + 3
                    if isnumber(self.IdleSoundCD_HealthyCorrection) then self.IdleSoundCD = self.IdleSoundCD + self.IdleSoundCD_HealthyCorrection end
                    self:EmitSound(self.CurrentSound, 75, 100 + pitchCorrection, .5 * self.SoundMultiplier, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
                elseif self:IsRunning() and not self:IsCrouching() then
                    if self.Infected and math.random(0, 5) == 5 then
                        -- self:CoughSound()
                        self:PlayGesture("K24ContaminationCoughGesture")
                        return
                    end

                    self.CurrentSound = self.SoundsRunning[math.random(#self.SoundsRunning)]
                    self.IdleSoundCD = CurTime() + .8
                    if isnumber(self.IdleSoundCD_HealthyCorrection) then self.IdleSoundCD = self.IdleSoundCD + self.IdleSoundCD_HealthyCorrection end
                    self:EmitSound(self.CurrentSound, 75, 100 + pitchCorrection, .5 * self.SoundMultiplier, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
                end
            end
        end
    end

    function ENT:ScreamDownSound()
        if self:IsValid() then
            if self.DBD_RevealKillerAura then self:DBD_RevealKillerAura("scream", 2) end
            local filter = RecipientFilter()
            local pitchCorrection = 0
            if isnumber(self.SoundPitchCorrection) then pitchCorrection = self.SoundPitchCorrection end
            filter:AddAllPlayers()
            self:StopSound(self.CurrentSound)
            self.IdleSoundCD = CurTime() + 2
            self.MiscSoundCD = CurTime() + 2
            self.CurrentSound = self.SoundsScreamDown[math.random(#self.SoundsScreamDown)]
            self:EmitSound(self.CurrentSound, 140, 100 + pitchCorrection, 1, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
        end
    end

    function ENT:ScreamShortSound(override)
        if self:IsValid() and (CurTime() > self.MiscSoundCD or override) then
            if self.DBD_RevealKillerAura then self:DBD_RevealKillerAura("scream", 2) end
            local filter = RecipientFilter()
            local pitchCorrection = 0
            if isnumber(self.SoundPitchCorrection) then pitchCorrection = self.SoundPitchCorrection end
            filter:AddAllPlayers()
            self:StopSound(self.CurrentSound)
            self.IdleSoundCD = CurTime() + 2
            self.MiscSoundCD = CurTime() + 2
            self.CurrentSound = self.SoundsScreamShort[math.random(#self.SoundsScreamShort)]
            self:EmitSound(self.CurrentSound, 75, 100 + pitchCorrection, 1, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
        end
    end

    function ENT:ScreamLongSound(override)
        if self:IsValid() and (CurTime() > self.MiscSoundCD or override) then
            if self.DBD_RevealKillerAura then self:DBD_RevealKillerAura("scream", 2) end
            local filter = RecipientFilter()
            local pitchCorrection = 0
            if isnumber(self.SoundPitchCorrection) then pitchCorrection = self.SoundPitchCorrection end
            filter:AddAllPlayers()
            self:StopSound(self.CurrentSound)
            self.IdleSoundCD = CurTime() + 8
            self.MiscSoundCD = CurTime() + 8
            self.CurrentSound = self.SoundsScreamLong[math.random(#self.SoundsScreamLong)]
            self:EmitSound(self.CurrentSound, 140, 100 + pitchCorrection, 1, CHAN_VOICE, SND_SHOULDPAUSE, 0, filter)
        end
    end

    function ENT:ScreamLongSoundTimed(duration)
        if self:IsValid() then
            if self.DBD_RevealKillerAura then self:DBD_RevealKillerAura("scream", 2) end
            local filter = RecipientFilter()
            local pitchCorrection = 0
            if isnumber(self.SoundPitchCorrection) then pitchCorrection = self.SoundPitchCorrection end
            if self.CurrentCSound then self.CurrentCSound:Stop() end
            filter:AddAllPlayers()
            self:StopSound(self.CurrentSound)
            self.IdleSoundCD = CurTime() + duration
            self.MiscSoundCD = CurTime() + duration
            self.CurrentCSound = CreateSound(self, self.SoundsScreamLong[math.random(#self.SoundsScreamLong)], filter)
            self.CurrentCSound:SetSoundLevel(140)
            self.CurrentCSound:SetDSP(0)
            self.CurrentCSound:PlayEx(1, 100 + pitchCorrection)
            timer.Simple(duration, function()
                if not IsValid(self) then return end
                self.CurrentCSound:ChangeVolume(0, 0.33)
            end)
        end
    end

    function ENT:DBD_EmitFootstep(volume, moveType)
        -- Default Values
        local footstepsTable = {}
        local material = "concrete"
        local movementType = "run"
        if moveType then
            movementType = moveType
        elseif not self:IsRunning() or self:IsCrouching() then
            movementType = "walk"
        end

        -- Creating the Trace
        local filter = {self}
        for key, ent in ipairs(ents.GetAll()) do
            if ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot() then table.insert(filter, #filter, ent) end
        end

        local min, max = self:GetCollisionBounds()
        local trace = util.TraceHull({
            mins = min,
            maxs = max * Vector(1, 1, 0.1),
            start = self:GetPos() + self:GetUp() * 5,
            endpos = self:GetPos() - self:GetUp() * DBD_RANGE_METER,
            filter = filter
        })

        if not trace.Hit then -- In cases, survivors walking on CLIP brushes or something
            trace = util.TraceHull({
                mins = min,
                maxs = max * Vector(1, 1, 0.1),
                start = self:GetPos() + self:GetUp() * 5,
                endpos = self:GetPos() - self:GetUp() * DBD_RANGE_METER,
                filter = filter,
                mask = MASK_NPCSOLID
            })
        end

        -- Getting the Material from the Trace
        if trace.MatType == MAT_DIRT then
            material = "dirt"
        elseif trace.MatType == MAT_GRATE then
            material = "grid"
        elseif trace.MatType == MAT_SNOW then
            material = "snow"
        elseif trace.MatType == MAT_METAL then
            material = "metalhard"
        elseif trace.MatType == MAT_SAND then
            material = "sand"
        elseif trace.MatType == MAT_FOLIAGE or trace.MatType == MAT_GRASS then
            material = "leaves"
        elseif trace.MatType == MAT_SLOSH or trace.MatType == MAT_BLOODYFLESH or trace.MatType == MAT_FLESH or trace.MatType == MAT_ALIENFLESH then
            material = "mud"
        elseif trace.MatType == MAT_TILE or trace.MatType == MAT_PLASTIC or trace.MatType == MAT_COMPUTER then
            material = "ceramic"
        elseif trace.MatType == MAT_VENT then
            material = "metal"
        elseif trace.MatType == MAT_WOOD then
            if trace.HitWorld then
                material = "hardwood"
            else
                material = "wood"
            end
        elseif trace.MatType == MAT_GLASS then
            material = "plexiglass"
        end

        -- Getting the Footstep Table
        footstepsTable = self.SoundsFootsteps[self.Footwear][material][movementType]
        -- Cheking if the bot is in water or not
        if bit.band(util.PointContents(self:GetPos()), CONTENTS_WATER) == CONTENTS_WATER and bit.band(util.PointContents(self:GetPos() + self:GetUp() * self.CollisionBounds / 2), CONTENTS_WATER) ~= CONTENTS_WATER then footstepsTable = {"dbd/footsteps/generic/sfx_footsteps_generic_water_land_01.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_water_land_02.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_water_land_03.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_water_land_04.ogg", "dbd/footsteps/generic/sfx_footsteps_generic_water_land_05.ogg"} end
        -- Playing the Footstep Sound
        filter = RecipientFilter()
        filter:AddAllPlayers()
        local footstep = footstepsTable[math.random(#footstepsTable)]
        if trace.Hit then self:EmitSound(footstep, 75, 100, volume, CHAN_BODY, SND_SHOULDPAUSE, 0, filter) end
    end
end
