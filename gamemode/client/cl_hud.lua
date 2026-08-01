-- Client-side gamemode overrides
-- Disables default scoreboard and flashlight during possession

-- Disable the default scoreboard (TAB)
function GM:ScoreboardShow()
    return true
end

function GM:ScoreboardHide()
end
