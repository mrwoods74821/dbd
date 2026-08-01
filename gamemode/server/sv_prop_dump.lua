local DYNAMIC_PROP_CLASSES = {
    prop_dynamic = true,
    prop_dynamic_override = true,
}

local function FormatVector(vec)
    return string.format("Vector(%.6f, %.6f, %.6f)", vec.x, vec.y, vec.z)
end

local function FormatAngle(ang)
    return string.format("Angle(%.6f, %.6f, %.6f)", ang.p, ang.y, ang.r)
end

local function PrintPropList()
    local bsp = NikNaks and NikNaks.CurrentMap
    if not bsp then
        ErrorNoHalt("[DBD Prop Dump] NikNaks.CurrentMap is unavailable; prop list was not generated.\n")
        return
    end

    local dynamicProps = {}
    for index, entityData in pairs(bsp:GetEntities() or {}) do
        if DYNAMIC_PROP_CLASSES[entityData.classname] then
            dynamicProps[#dynamicProps + 1] = {
                index = index,
                class = entityData.classname,
                model = entityData.model or "",
                origin = entityData.origin or vector_origin,
                angles = entityData.angles or angle_zero,
            }
        end
    end

    table.sort(dynamicProps, function(a, b)
        return a.index < b.index
    end)

    local staticProps = {}
    for index, prop in pairs(bsp:GetStaticProps() or {}) do
        staticProps[#staticProps + 1] = {
            index = prop.Index or index,
            model = prop.PropType or "",
            origin = prop.Origin or vector_origin,
            angles = prop.Angles or angle_zero,
        }
    end

    table.sort(staticProps, function(a, b)
        return a.index < b.index
    end)

    MsgC(Color(220, 40, 40), "\n[DBD Prop Dump] Map: ", color_white, game.GetMap(), "\n")
    MsgC(Color(255, 180, 60), string.format("[DBD Prop Dump] Dynamic props (%d)\n", #dynamicProps))

    for listIndex, prop in ipairs(dynamicProps) do
        MsgC(color_white, string.format(
            "[DYNAMIC %04d | BSP %d] class=%s model=%s pos=%s ang=%s\n",
            listIndex,
            prop.index,
            prop.class,
            prop.model,
            FormatVector(prop.origin),
            FormatAngle(prop.angles)
        ))
    end

    MsgC(Color(100, 190, 255), string.format("[DBD Prop Dump] Static props (%d)\n", #staticProps))

    for listIndex, prop in ipairs(staticProps) do
        MsgC(color_white, string.format(
            "[STATIC %04d | BSP %d] model=%s pos=%s ang=%s\n",
            listIndex,
            prop.index,
            prop.model,
            FormatVector(prop.origin),
            FormatAngle(prop.angles)
        ))
    end

    MsgC(Color(120, 220, 120), string.format(
        "[DBD Prop Dump] Complete: %d dynamic, %d static, %d total.\n\n",
        #dynamicProps,
        #staticProps,
        #dynamicProps + #staticProps
    ))
end

hook.Add("InitPostEntity", "DBD_PrintNikNaksPropList", function()
    timer.Simple(0, PrintPropList)
end)
