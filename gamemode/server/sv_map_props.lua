DBD = DBD or {}

local PREFIX = "[DBD Map Props]"

local function FormatVector(value)
    value = isvector(value) and value or Vector(0, 0, 0)

    return string.format(
        "Vector(%.9f, %.9f, %.9f)",
        value.x,
        value.y,
        value.z
    )
end

local function FormatAngle(value)
    value = isangle(value) and value or Angle(0, 0, 0)

    return string.format(
        "Angle(%.9f, %.9f, %.9f)",
        value.p,
        value.y,
        value.r
    )
end

local function SortByBSPIndex(left, right)
    return left.bspIndex < right.bspIndex
end

local function ReadDynamicProps(map)
    local dynamicProps = {}
    local entities = map:GetEntities()

    for bspIndex, data in pairs(entities) do
        local class = tostring(data.classname or "")

        if string.StartWith(class, "prop_dynamic") then
            dynamicProps[#dynamicProps + 1] = {
                bspIndex = tonumber(bspIndex) or -1,
                class = class,
                model = tostring(data.model or ""),
                targetname = tostring(data.targetname or ""),
                position = data.origin,
                angles = data.angles,
            }
        end
    end

    table.sort(dynamicProps, SortByBSPIndex)

    return dynamicProps
end

local function ReadStaticProps(map)
    local staticProps = {}

    for fallbackIndex, data in pairs(map:GetStaticProps()) do
        staticProps[#staticProps + 1] = {
            bspIndex = tonumber(data.Index) or tonumber(fallbackIndex) or -1,
            class = "prop_static",
            model = tostring(data.PropType or ""),
            targetname = "",
            position = data.Origin,
            angles = data.Angles,
        }
    end

    table.sort(staticProps, SortByBSPIndex)

    return staticProps
end

local function PrintPropGroup(label, props)
    print(string.format("%s %s (%d)", PREFIX, label, #props))

    for listIndex, prop in ipairs(props) do
        print(string.format(
            "%s %s[%d] bsp_index=%d class=%q model=%q targetname=%q position=%s angles=%s",
            PREFIX,
            label,
            listIndex,
            prop.bspIndex,
            prop.class,
            prop.model,
            prop.targetname,
            FormatVector(prop.position),
            FormatAngle(prop.angles)
        ))
    end
end

function DBD.PrintMapProps()
    local map = NikNaks and NikNaks.CurrentMap

    if not map then
        ErrorNoHalt(string.format(
            "%s NikNaks could not open the BSP for %s.\n",
            PREFIX,
            game.GetMap()
        ))
        return false
    end

    local dynamicOK, dynamicProps = pcall(ReadDynamicProps, map)
    local staticOK, staticProps = pcall(ReadStaticProps, map)

    if not dynamicOK then
        ErrorNoHalt(string.format("%s Failed to read dynamic props: %s\n", PREFIX, dynamicProps))
        dynamicProps = {}
    end

    if not staticOK then
        ErrorNoHalt(string.format("%s Failed to read static props: %s\n", PREFIX, staticProps))
        staticProps = {}
    end

    print(string.rep("=", 96))
    print(string.format("%s Map: %s", PREFIX, game.GetMap()))
    PrintPropGroup("DYNAMIC", dynamicProps)
    PrintPropGroup("STATIC", staticProps)
    print(string.format(
        "%s Complete: %d dynamic props, %d static props, %d total props.",
        PREFIX,
        #dynamicProps,
        #staticProps,
        #dynamicProps + #staticProps
    ))
    print(string.rep("=", 96))

    return dynamicOK and staticOK
end

hook.Add("InitPostEntity", "DBD.PrintMapPropsOnLoad", function()
    timer.Simple(0, function()
        DBD.PrintMapProps()
    end)
end)

concommand.Add("dbd_print_map_props", function(ply)
    if IsValid(ply) and not ply:IsSuperAdmin() then return end

    DBD.PrintMapProps()
end)
