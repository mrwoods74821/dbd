function GM:HUDWeaponPickedUp()
    return false
end

function GM:HUDItemPickedUp()
    return false
end

function GM:HUDAmmoPickedUp()
    return false
end

hook.Add("HUDShouldDraw", "DBD.HidePickupHistory", function(name)
    if name == "CHudHistoryResource" then return false end
end)
