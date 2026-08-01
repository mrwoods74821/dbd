-- Server-side flashlight and bind blocking for DBD gamemode

-- Block flashlight (F key / impulse 100) entirely
hook.Add("PlayerSwitchFlashlight", "DBD_BlockFlashlight", function(ply, state)
    return false
end)

-- Block the scoreboard show command at server level as backup
hook.Add("StartCommand", "DBD_BlockScoreboardCommand", function(ply, cmd)
    -- Block +showscores
    cmd:RemoveKey(IN_SCORE)
end)
