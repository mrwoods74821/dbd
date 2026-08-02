DBD = DBD or {}

local PREFIX = "[DBD Prop Dump]"
local DATA_DIRECTORY = "dbd/map_props"
local KEYWORDS = {"generator", "locker", "closet", "crate", "chest"}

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

local function SerializeEntityData(data)
    local fields = {}

    for key, value in pairs(data) do
        fields[#fields + 1] = string.format("%s=%s", tostring(key), tostring(value))
    end

    table.sort(fields)

    return table.concat(fields, " ")
end

local function ReadDynamicProps(map)
    local dynamicProps = {}

    for bspIndex, data in pairs(map:GetEntities()) do
        local class = tostring(data.classname or "")

        if string.StartWith(class, "prop_dynamic") then
            dynamicProps[#dynamicProps + 1] = {
                bspIndex = tonumber(bspIndex) or -1,
                class = class,
                model = tostring(data.model or ""),
                targetname = tostring(data.targetname or ""),
                position = data.origin,
                angles = data.angles,
                searchableText = SerializeEntityData(data),
            }
        end
    end

    table.sort(dynamicProps, SortByBSPIndex)

    return dynamicProps
end

local function ReadStaticProps(map)
    local staticProps = {}

    for fallbackIndex, data in pairs(map:GetStaticProps()) do
        local model = tostring(data.PropType or "")

        staticProps[#staticProps + 1] = {
            bspIndex = tonumber(data.Index) or tonumber(fallbackIndex) or -1,
            class = "prop_static",
            model = model,
            targetname = "",
            position = data.Origin,
            angles = data.Angles,
            searchableText = model,
        }
    end

    table.sort(staticProps, SortByBSPIndex)

    return staticProps
end

local function FormatPropLine(label, listIndex, prop)
    return string.format(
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
    )
end

local function AppendPropGroup(lines, label, props)
    lines[#lines + 1] = string.format("%s %s (%d)", PREFIX, label, #props)

    for listIndex, prop in ipairs(props) do
        lines[#lines + 1] = FormatPropLine(label, listIndex, prop)
    end
end

local function FindKeywordMatches(dynamicProps, staticProps)
    local matches = {}

    local function Scan(label, props)
        for listIndex, prop in ipairs(props) do
            local haystack = string.lower(table.concat({
                prop.class or "",
                prop.model or "",
                prop.targetname or "",
                prop.searchableText or "",
            }, " "))

            local matchedKeywords = {}

            for _, keyword in ipairs(KEYWORDS) do
                if string.find(haystack, keyword, 1, true) then
                    matchedKeywords[#matchedKeywords + 1] = keyword
                end
            end

            if #matchedKeywords > 0 then
                matches[#matches + 1] = {
                    keywords = table.concat(matchedKeywords, ","),
                    line = FormatPropLine(label, listIndex, prop),
                }
            end
        end
    end

    Scan("DYNAMIC", dynamicProps)
    Scan("STATIC", staticProps)

    return matches
end

local function WriteReport(lines)
    file.CreateDir("dbd")
    file.CreateDir(DATA_DIRECTORY)

    local mapName = string.lower(game.GetMap() or "unknown_map")
    local safeTimestamp = os.date("%Y-%m-%d_%H-%M-%S")
    local report = table.concat(lines, "\n") .. "\n"
    local latestPath = string.format("%s/%s_latest.txt", DATA_DIRECTORY, mapName)
    local archivePath = string.format("%s/%s_%s.txt", DATA_DIRECTORY, mapName, safeTimestamp)

    file.Write(latestPath, report)
    file.Write(archivePath, report)

    return latestPath, archivePath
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

    local lines = {
        string.rep("=", 96),
        string.format("%s Generated: %s", PREFIX, os.date("%Y-%m-%d %H:%M:%S")),
        string.format("%s Map: %s", PREFIX, game.GetMap()),
    }

    AppendPropGroup(lines, "DYNAMIC", dynamicProps)
    AppendPropGroup(lines, "STATIC", staticProps)

    local matches = FindKeywordMatches(dynamicProps, staticProps)

    lines[#lines + 1] = string.rep("-", 96)
    lines[#lines + 1] = string.format(
        "%s KEYWORD MATCHES: generator, locker, crate (%d)",
        PREFIX,
        #matches
    )

    for index, match in ipairs(matches) do
        lines[#lines + 1] = string.format(
            "%s MATCH[%d] keywords=%q %s",
            PREFIX,
            index,
            match.keywords,
            match.line
        )
    end

    lines[#lines + 1] = string.format(
        "%s Complete: %d dynamic props, %d static props, %d total props, %d keyword matches.",
        PREFIX,
        #dynamicProps,
        #staticProps,
        #dynamicProps + #staticProps,
        #matches
    )
    lines[#lines + 1] = string.rep("=", 96)

    local latestPath, archivePath = WriteReport(lines)

    print(string.format(
        "%s Saved %d props and %d keyword matches to data/%s (archive: data/%s)",
        PREFIX,
        #dynamicProps + #staticProps,
        #matches,
        latestPath,
        archivePath
    ))

    return dynamicOK and staticOK, latestPath, archivePath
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
