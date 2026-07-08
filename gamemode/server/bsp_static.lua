-- sv_bsp_static.lua
-- Parses the static-prop (sprp) lump from the current map's BSP file and can
-- rewrite it with selected props removed.
--
-- Static props (prop_static) are baked into the BSP by VBSP and are NOT runtime
-- entities: ents.GetAll/FindByClass never return them and Entity:Remove cannot
-- touch them. The only way to delete specific static props is to edit the BSP
-- file's sprp game lump directly and reload the map. That is what this file does.
--
-- Prop records are treated as opaque blobs of empirically-computed recSize, so
-- the version-specific record layout (sprp v4..v12) never matters for patching.

DBD_STATIC_PROPS = nil

local BSP_GAME_LUMP = 35

-- little-endian readers over a Lua string (1-indexed positions)
local function s_u16(str, i)
    return str:byte(i) + str:byte(i + 1) * 0x100
end
local function s_i32(str, i)
    local a, b, c, d = str:byte(i, i + 3)
    local n = a + b * 0x100 + c * 0x10000 + d * 0x1000000
    if n >= 0x80000000 then n = n - 0x100000000 end
    return n
end

-- little-endian packers -> byte strings
local function p_i32(n)
    if n < 0 then n = n + 0x100000000 end
    return string.char(n % 0x100, math.floor(n / 0x100) % 0x100, math.floor(n / 0x10000) % 0x100, math.floor(n / 0x1000000) % 0x100)
end
local function p_u16(n)
    return string.char(n % 0x100, math.floor(n / 0x100) % 0x100)
end

local function bspPath()
    return "maps/" .. game.GetMap() .. ".bsp"
end

-- Opens the BSP, validates header, returns (file, lumps[0..63]) or (nil, err).
local function openBsp(path, mode, fsPath)
    local f = file.Open(path, mode, fsPath)
    if not f then return nil, "could not open " .. path end
    if f:Read(4) ~= "VBSP" then f:Close() return nil, "not a VBSP file" end
    f:Skip(4)
    local lumps = {}
    for i = 0, 63 do
        lumps[i] = { offset = f:ReadLong(), length = f:ReadLong(), version = f:ReadLong() }
        f:Skip(4)
    end
    return f, lumps
end

-- Parses the game lump header from a buffer containing the whole lump-35 region.
-- Returns (subs, sprpIdx) or (nil, err).
local function parseGameLumpHeader(glBuf, glLen, glOffset)
    local lumpCount = s_i32(glBuf, 1)
    if lumpCount < 0 or lumpCount > 64 then return nil, "bad game lump count: " .. lumpCount end
    local subs = {}
    local sprpIdx = nil
    for i = 1, lumpCount do
        local base = 1 + 4 + (i - 1) * 16
        local id = glBuf:sub(base, base + 3)
        local flags = s_u16(glBuf, base + 4)
        local ver = s_u16(glBuf, base + 6)
        local ofs = s_i32(glBuf, base + 8)
        local len = s_i32(glBuf, base + 12)
        subs[i] = { id = id, flags = flags, version = ver, ofs = ofs, len = len }
        if id == "sprp" or id == "prps" then sprpIdx = i end
    end
    if not sprpIdx then return nil, "no sprp/prps sub-lump in game lump" end
    return subs, sprpIdx
end

-- Resolves a sub-lump's stored offset to a 1-indexed position within glBuf.
-- Handles both relative (spec: relative to game lump start) and absolute conventions.
local function subDataPos(sub, glLen, glOffset)
    local ofs = sub.ofs
    if ofs < 0 then return nil end
    if ofs < glLen then return ofs + 1 end
    local rel = ofs - glOffset
    if rel >= 0 and rel < glLen then return rel + 1 end
    return nil
end

-- Reads the entire game lump region into a string. Returns (glBuf, gl, err).
local function readGameLump()
    local f, lumps = openBsp(bspPath(), "rb", "GAME")
    if not f then return nil, nil, lumps end
    local gl = lumps[BSP_GAME_LUMP]
    if not gl or gl.length <= 0 then f:Close() return nil, nil, "no game lump (lump 35)" end
    f:Seek(gl.offset)
    local glBuf = f:Read(gl.length)
    f:Close()
    if not glBuf or #glBuf ~= gl.length then return nil, nil, "short read of game lump" end
    return glBuf, gl
end

-- Parses the sprp lump into structured props. Cached in DBD_STATIC_PROPS.
function DBD_StaticProp_Parse()
    if DBD_STATIC_PROPS then return DBD_STATIC_PROPS end

    local glBuf, gl = readGameLump()
    if not glBuf then return nil, gl end

    local subs, sprpIdx = parseGameLumpHeader(glBuf, gl.length, gl.offset)
    if not subs then return nil, sprpIdx end
    local sprp = subs[sprpIdx]
    local basePos = subDataPos(sprp, gl.length, gl.offset)
    if not basePos then return nil, "sprp offset out of range" end

    local dictCount = s_i32(glBuf, basePos)
    if dictCount < 0 or dictCount > 100000 then return nil, "bad sprp dictCount" end
    local dictRegionLen = 4 + dictCount * 128

    local leafOfs = basePos + dictRegionLen
    local leafCount = s_i32(glBuf, leafOfs)
    if leafCount < 0 or leafCount > 10000000 then return nil, "bad leafCount" end
    local leafRegionLen = 4 + leafCount * 2

    local propOfs = leafOfs + leafRegionLen
    local propCount = s_i32(glBuf, propOfs)
    if propCount < 0 or propCount > 10000000 then return nil, "bad propCount" end

    local recStart = propOfs + 4
    local recEnd = basePos + sprp.len
    local recSize = (recEnd - recStart) / propCount
    if recSize ~= math.floor(recSize) or recSize < 16 or recSize > 256 then
        return nil, string.format("bad recSize %.2f (recStart=%d recEnd=%d count=%d)", recSize, recStart, recEnd, propCount)
    end
    recSize = math.floor(recSize)

    local modelNames = {}
    for i = 1, dictCount do
        local raw = glBuf:sub(basePos + 4 + (i - 1) * 128, basePos + 4 + i * 128 - 1)
        local nul = raw:find("\0", 1, true)
        modelNames[i] = nul and raw:sub(1, nul - 1) or raw
    end

    local compressed = sprp.version >= 10
    local props = {}

    -- recStart is a 1-indexed position within glBuf; convert to a file offset
    -- (glBuf byte 1 == file offset gl.offset) for the float reader.
    local glFileBase = gl.offset
    local floatReader = file.Open(bspPath(), "rb", "GAME")
    for i = 1, propCount do
        local rs = recStart + (i - 1) * recSize
        local entry = { index = i, modelIdx = 0, model = modelNames[1] or "?" }
        if floatReader then
            floatReader:Seek(glFileBase + rs - 1)
            local ox, oy, oz = floatReader:ReadFloat(), floatReader:ReadFloat(), floatReader:ReadFloat()
            local ap, ay, ar
            if compressed then
                ap = floatReader:ReadByte() * (360 / 256)
                ay = floatReader:ReadByte() * (360 / 256)
                ar = floatReader:ReadByte() * (360 / 256)
            else
                ap, ay, ar = floatReader:ReadFloat(), floatReader:ReadFloat(), floatReader:ReadFloat()
            end
            local modelIdx = floatReader:ReadUShort()
            entry.origin = Vector(ox, oy, oz)
            entry.angles = Angle(ap, ay, ar)
            entry.modelIdx = modelIdx
            entry.model = modelNames[modelIdx + 1] or "?"
        else
            entry.origin = Vector(0, 0, 0)
            entry.angles = Angle(0, 0, 0)
        end
        props[i] = entry
    end
    if floatReader then floatReader:Close() end

    DBD_STATIC_PROPS = {
        props = props,
        propCount = propCount,
        recSize = recSize,
        version = sprp.version,
        compressed = compressed,
        dictCount = dictCount,
        leafCount = leafCount,
        glOffset = gl.offset,
        glLength = gl.length,
    }
    return DBD_STATIC_PROPS
end

-- Validates a BSP by re-parsing its sprp lump. Returns (propCount, err).
function DBD_StaticProp_Validate(path)
    local f, lumps = openBsp(path, "rb", "DATA")
    if not f then return nil, lumps end
    local gl = lumps[BSP_GAME_LUMP]
    if not gl or gl.length <= 0 then f:Close() return nil, "no game lump" end
    f:Seek(gl.offset)
    local glBuf = f:Read(gl.length)
    f:Close()
    if not glBuf or #glBuf ~= gl.length then return nil, "short game lump read" end
    local subs, sprpIdx = parseGameLumpHeader(glBuf, gl.length, gl.offset)
    if not subs then return nil, sprpIdx end
    local sprp = subs[sprpIdx]
    local basePos = subDataPos(sprp, gl.length, gl.offset)
    if not basePos then return nil, "sprp offset out of range" end
    local dictCount = s_i32(glBuf, basePos)
    if dictCount < 0 or dictCount > 100000 then return nil, "bad dictCount" end
    local leafCount = s_i32(glBuf, basePos + 4 + dictCount * 128)
    if leafCount < 0 or leafCount > 10000000 then return nil, "bad leafCount" end
    local propCount = s_i32(glBuf, basePos + 4 + dictCount * 128 + 4 + leafCount * 2)
    if propCount < 0 or propCount > 10000000 then return nil, "bad propCount" end
    return propCount
end

-- Patches the current map's BSP, removing props whose index is in removeSet.
-- Writes <targetMap>.dat to data/dbd/ (.bsp is not writable via GMod file API).
-- targetMap defaults to the current map name. Returns (true, info) or (false, err).
function DBD_StaticProp_Patch(removeSet, targetMap)
    removeSet = removeSet or {}
    targetMap = targetMap or game.GetMap()

    local info, perr = DBD_StaticProp_Parse()
    if not info then return false, perr end

    local glBuf, gl = readGameLump()
    if not glBuf then return false, gl end

    local subs, sprpIdx = parseGameLumpHeader(glBuf, gl.length, gl.offset)
    if not subs then return false, sprpIdx end
    local sprp = subs[sprpIdx]
    local basePos = subDataPos(sprp, gl.length, gl.offset)
    if not basePos then return false, "sprp offset out of range on patch" end

    local dictRegionLen = 4 + info.dictCount * 128
    local leafRegionLen = 4 + info.leafCount * 2

    local dictRegion = glBuf:sub(basePos, basePos + dictRegionLen - 1)
    local leafRegion = glBuf:sub(basePos + dictRegionLen, basePos + dictRegionLen + leafRegionLen - 1)

    local recStart = basePos + dictRegionLen + leafRegionLen + 4
    local kept, removed = {}, 0
    for i = 1, info.propCount do
        local rs = recStart + (i - 1) * info.recSize
        local blob = glBuf:sub(rs, rs + info.recSize - 1)
        if removeSet[i] then
            removed = removed + 1
        else
            kept[#kept + 1] = blob
        end
    end
    local newPropCount = info.propCount - removed

    local sprpData = dictRegion .. leafRegion .. p_i32(newPropCount) .. table.concat(kept)

    -- lay out the new game lump: header + each sub-lump's data sequentially
    local headerEntries = #subs
    local headerBytes = 4 + headerEntries * 16
    local layout = {}
    local cursor = headerBytes
    for i = 1, headerEntries do
        local sub = subs[i]
        local data
        if i == sprpIdx then
            data = sprpData
        else
            local pos = subDataPos(sub, gl.length, gl.offset)
            data = pos and glBuf:sub(pos, pos + sub.len - 1) or ""
        end
        layout[i] = { id = sub.id, flags = sub.flags, version = sub.version, data = data, newOfs = cursor, newLen = #data }
        cursor = cursor + #data
    end
    local newGlLen = cursor

    if newGlLen > gl.length then
        return false, string.format("new game lump (%d B) larger than original (%d B); cannot patch in place", newGlLen, gl.length)
    end

    local parts = { p_i32(headerEntries) }
    for i = 1, headerEntries do
        local L = layout[i]
        -- Source BSP game lump offsets are ABSOLUTE file offsets, not relative
        -- to the game lump start. Add gl.offset so the engine seeks correctly.
        local absOfs = L.newOfs + gl.offset
        parts[#parts + 1] = L.id .. p_u16(L.flags) .. p_u16(L.version) .. p_i32(absOfs) .. p_i32(L.newLen)
    end
    for i = 1, headerEntries do
        parts[#parts + 1] = layout[i].data
    end
    local newGl = table.concat(parts)
    local pad = gl.length - #newGl
    if pad > 0 then newGl = newGl .. string.rep("\0", pad) end

    if not file.IsDir("dbd", "DATA") then file.CreateDir("dbd") end
    -- .bsp is not in GMod's file.Write allowed-extension whitelist; write as .dat
    -- and let the copy step rename to .bsp at the destination.
    local outName = targetMap .. ".dat"
    local outPath = "dbd/" .. outName

    local src = file.Open(bspPath(), "rb", "GAME")
    local dst = file.Open(outPath, "wb", "DATA")
    if not src then return false, "cannot reopen source bsp" end
    if not dst then src:Close() return false, "cannot open " .. outPath .. " for write" end

    local function copyUntil(targetPos)
        local at = src:Tell()
        local remaining = targetPos - at
        while remaining > 0 do
            local chunk = src:Read(math.min(remaining, 65536))
            if not chunk or #chunk == 0 then break end
            dst:Write(chunk)
            remaining = remaining - #chunk
        end
    end

    src:Seek(0)
    copyUntil(gl.offset)
    dst:Write(newGl)
    src:Seek(gl.offset + gl.length)
    copyUntil(src:Size())
    src:Close()
    dst:Close()

    local vcount, verr = DBD_StaticProp_Validate(outPath)
    if not vcount then
        return false, "patched file failed validation: " .. tostring(verr)
    end

    return true, {
        removed = removed,
        total = info.propCount,
        remaining = newPropCount,
        validatedCount = vcount,
        outPath = outPath,
        outName = outName,
        mapName = targetMap,
    }
end

----------------------------------------------------------------------
-- Generator static-prop position cache + BSP patch
----------------------------------------------------------------------

DBD_GEN_POSITIONS = nil

local GEN_MODEL_MATCH = "dbd_generator.mdl"
local GEN_VOID_TRACE_DIST = 4000  -- max distance to look down for solid ground

-- Hardcoded generator positions per map. Checked before JSON/BSP fallback.
-- Extracted from the original BSP's static-prop data (dbd_generator.mdl entries).
DBD_MAP_GEN_POSITIONS = {
    dbd_macmillanestates = {
        { pos = Vector(2803, -1708, 2),     ang = Angle(0, 135, 0),   sides = { front = true,  back = true,  left = false, right = true  } },
        { pos = Vector(-1386, -2205, 0),    ang = Angle(0, 150, 0),   sides = { front = true,  back = false, left = false, right = true  } },
        { pos = Vector(696, -1312, -1),     ang = Angle(0, 0, 0),     sides = { front = true,  back = true,  left = false, right = true  } },
        { pos = Vector(3687, 640, 0),       ang = Angle(0, 90, 0),    sides = { front = false, back = false, left = false, right = true  } },
        { pos = Vector(2157, 1250, 0),      ang = Angle(0, 90, 0),    sides = { front = true,  back = false, left = true,  right = true  } },
        { pos = Vector(532, 1488, 0),       ang = Angle(0, 105, 0),   sides = { front = false, back = false, left = true,  right = false } },
        { pos = Vector(-2567, -740, 7),     ang = Angle(0, 90, 0),    sides = { front = true,  back = true,  left = true,  right = false } },
        { pos = Vector(-228, 2096, 200),    ang = Angle(0, 180, 0),   sides = { front = true,  back = false, left = true,  right = true  } },
        { pos = Vector(-3823, 1976, -1),    ang = Angle(0, 180, 0),   sides = { front = true,  back = true,  left = true,  right = false } },
        { pos = Vector(-3474, 3157, 4),     ang = Angle(0, -179, 0) },
        { pos = Vector(4145, 3191, 0),      ang = Angle(0, -180, 0),  sides = { front = true,  back = true,  left = true,  right = false } },
    },
    dbd_autohavenwreckers = {
        { pos = Vector(-2612, 2817, 74),         ang = Angle(0, 241, 0),   sides = { front = true,  back = true,  left = false, right = true  } },
        { pos = Vector(-3819, -2317, 64.46),     ang = Angle(0, 141.5, 0), sides = { front = true,  back = true,  left = false, right = true  } },
        { pos = Vector(495, -4148, 168),         ang = Angle(0, 0, 0),     sides = { front = true,  back = true,  left = true,  right = false } },
        { pos = Vector(-4103, -4241, 63),        ang = Angle(0, 0, 0),     sides = { front = true,  back = true,  left = false, right = true  } },
        { pos = Vector(-263, 5216, 63),          ang = Angle(0, 183, 0),   sides = { front = true,  back = true,  left = true,  right = false } },
        { pos = Vector(3128, 529, 71),           ang = Angle(0, -2, 0) },
        { pos = Vector(4241, 1754, 68),          ang = Angle(0, 1, 0) },
        { pos = Vector(-226, -527, 64),          ang = Angle(0, 84, 0),    sides = { front = true,  back = false, left = true,  right = false } },
        { pos = Vector(-5167, 1689, 64),         ang = Angle(0, 35, 0),    sides = { front = true,  back = true,  left = true,  right = false } },
        { pos = Vector(-512, -2451, 64),         ang = Angle(0, 42, 0) },
    },
}

local function genPositionsFile(mapName)
    return "dbd/" .. (mapName or game.GetMap()) .. "_genpositions.json"
end

local function saveGenPositions(positions, mapName)
    if not file.IsDir("dbd", "DATA") then file.CreateDir("dbd") end
    local out = {}
    for _, p in ipairs(positions) do
        out[#out + 1] = {
            pos = { p.pos.x, p.pos.y, p.pos.z },
            ang = { p.ang.p, p.ang.y, p.ang.r },
        }
    end
    file.Write(genPositionsFile(mapName), util.TableToJSON(out, false))
end

-- Reject positions in the void: trace down for solid world geometry beneath the spot.
local function isValidGenPos(pos)
    local tr = util.TraceLine({
        start = pos + Vector(0, 0, 100),
        endpos = pos - Vector(0, 0, GEN_VOID_TRACE_DIST),
        mask = MASK_SOLID_BRUSHONLY,
    })
    return tr.Hit
end

-- Returns array of {pos=Vector, ang=Angle} for generator spawn positions.
-- Priority: hardcoded DBD_MAP_GEN_POSITIONS > JSON cache > BSP parse.
function DBD_GetGenPositions()
    if DBD_GEN_POSITIONS then return DBD_GEN_POSITIONS end

    local hardcoded = DBD_MAP_GEN_POSITIONS[game.GetMap()]
    if hardcoded then
        DBD_GEN_POSITIONS = hardcoded
        MsgC(Color(120, 255, 120), string.format(
            "[DBD] Loaded %d hardcoded generator positions for %s\n",
            #DBD_GEN_POSITIONS, game.GetMap()))
        return DBD_GEN_POSITIONS
    end

    local raw = nil
    local fromCache = false

    local cached = file.Read(genPositionsFile(), "DATA")
    if cached then
        local tbl = util.JSONToTable(cached)
        if tbl and #tbl > 0 then
            raw = {}
            for _, e in ipairs(tbl) do
                table.insert(raw, {
                    pos = Vector(e.pos[1], e.pos[2], e.pos[3]),
                    ang = Angle(e.ang[1], e.ang[2], e.ang[3]),
                })
            end
            fromCache = true
        end
    end

    if not raw then
        -- Try NikNaks first (handles all BSP versions cleanly).
        if DBD.HasNikNaks and DBD.BSP then
            local props = DBD.BSP:GetStaticProps()
            if props and #props > 0 then
                raw = {}
                for _, p in ipairs(props) do
                    local mdl = string.lower(p:GetModel() or "")
                    if string.find(mdl, GEN_MODEL_MATCH, 1, true) then
                        table.insert(raw, { pos = p:GetPos(), ang = p:GetAngles() })
                    end
                end
                MsgC(Color(0, 255, 100), string.format(
                    "[DBD] NikNaks found %d generator static prop(s)\n", #raw))
            end
        end

        -- Fallback: hand-rolled BSP parser.
        if not raw then
            DBD_STATIC_PROPS = nil
            local info, err = DBD_StaticProp_Parse()
            if not info then
                MsgC(Color(255, 80, 80), "[DBD] Could not parse BSP for generator positions: " .. tostring(err) .. "\n")
                DBD_GEN_POSITIONS = {}
                return DBD_GEN_POSITIONS
            end

            raw = {}
            for _, p in ipairs(info.props) do
                local mdl = string.lower(p.model or "")
                if string.find(mdl, GEN_MODEL_MATCH, 1, true) then
                    table.insert(raw, { pos = p.origin, ang = p.angles })
                end
            end
        end
    end

    DBD_GEN_POSITIONS = {}
    local rejected = 0
    for _, p in ipairs(raw) do
        if isValidGenPos(p.pos) then
            table.insert(DBD_GEN_POSITIONS, p)
        else
            rejected = rejected + 1
            MsgC(Color(255, 200, 0), string.format(
                "[DBD] Skipping void generator position: %s\n", tostring(p.pos)))
        end
    end

    if rejected > 0 then
        saveGenPositions(DBD_GEN_POSITIONS)
        MsgC(Color(120, 255, 120), string.format(
            "[DBD] Filtered %d void outlier(s); re-cached %d valid positions\n", rejected, #DBD_GEN_POSITIONS))
    elseif not fromCache and #DBD_GEN_POSITIONS > 0 then
        saveGenPositions(DBD_GEN_POSITIONS)
        MsgC(Color(120, 255, 120), "[DBD] Cached " .. #DBD_GEN_POSITIONS .. " generator positions from BSP\n")
    end

    if #DBD_GEN_POSITIONS == 0 then
        MsgC(Color(255, 200, 0), "[DBD] No valid generator positions found\n")
    end
    return DBD_GEN_POSITIONS
end

-- Derives the default target map name: gm_<x> -> dbd_<x>, else dbd_<x>.
local function deriveTargetMap()
    local cur = game.GetMap()
    if string.sub(cur, 1, 3) == "gm_" then
        return "dbd_" .. string.sub(cur, 4)
    end
    return "dbd_" .. cur
end

-- Patches the BSP to remove every dbd_generator.mdl static prop.
-- Usage: dbd_patch_generators [target_map_name]
-- Default target: gm_macmillanestates -> dbd_macmillanestates
-- Positions are cached under the TARGET map name so they survive the changelevel.
concommand.Add("dbd_patch_generators", function(ply, cmd, args)
    if IsValid(ply) and not ply:IsListenServerHost() and not ply:IsSuperAdmin() then return end

    local targetMap = (args and args[1] and string.len(args[1]) > 0) and args[1] or deriveTargetMap()

    DBD_STATIC_PROPS = nil
    local info, err = DBD_StaticProp_Parse()
    if not info then
        local msg = "parse failed: " .. tostring(err)
        MsgC(Color(255, 80, 80), "[DBD] " .. msg .. "\n")
        if IsValid(ply) then ply:ChatPrint("[DBD] " .. msg) end
        return
    end

    local removeSet = {}
    local count = 0
    local positions = {}
    for i, p in ipairs(info.props) do
        local mdl = string.lower(p.model or "")
        if string.find(mdl, GEN_MODEL_MATCH, 1, true) then
            removeSet[i] = true
            count = count + 1
            table.insert(positions, { pos = p.origin, ang = p.angles })
        end
    end

    if count == 0 then
        local msg = "no generator static props found (already patched?)"
        MsgC(Color(255, 200, 0), "[DBD] " .. msg .. "\n")
        if IsValid(ply) then ply:ChatPrint("[DBD] " .. msg) end
        return
    end

    -- Filter void outliers before caching under the target map name.
    local filtered = {}
    local rejected = 0
    for _, p in ipairs(positions) do
        if isValidGenPos(p.pos) then
            table.insert(filtered, p)
        else
            rejected = rejected + 1
            MsgC(Color(255, 200, 0), string.format(
                "[DBD] Skipping void generator position: %s\n", tostring(p.pos)))
        end
    end
    saveGenPositions(filtered, targetMap)
    MsgC(Color(120, 255, 120), string.format(
        "[DBD] Cached %d generator positions under '%s'%s\n",
        #filtered, targetMap, rejected > 0 and (" (filtered " .. rejected .. " void outlier(s))") or ""))

    local ok, res = DBD_StaticProp_Patch(removeSet, targetMap)
    if not ok then
        MsgC(Color(255, 80, 80), "[DBD] patch failed: " .. tostring(res) .. "\n")
        if IsValid(ply) then ply:ChatPrint("[DBD] Patch failed: " .. tostring(res)) end
        return
    end

    local dataRel = "garrysmod/data/" .. res.outPath
    local mapsRel = "garrysmod/maps/" .. res.mapName .. ".bsp"
    MsgC(Color(120, 255, 120), string.format(
        "[DBD] Removed %d/%d generator props (validated %d). Wrote: data/%s\n" ..
        "  Copy to maps/ (renaming .dat -> .bsp):\n" ..
        "    cp \"%s\" \"%s\"\n" ..
        "  Then: changelevel %s\n",
        res.removed, res.total, res.validatedCount, res.outPath, dataRel, mapsRel, res.mapName))

    if IsValid(ply) then
        ply:ChatPrint(string.format("[DBD] Patched BSP written to data/%s (%d generators removed). See console for copy instructions.", res.outPath, res.removed))
    end
    -- os.execute is sandboxed out in GMod; user must run the cp/copy command manually.
end)

concommand.Add("dbd_strip_dryrun", function(ply)
    if IsValid(ply) and not ply:IsListenServerHost() and not ply:IsSuperAdmin() then return end
    DBD_STATIC_PROPS = nil
    local info, err = DBD_StaticProp_Parse()
    if not info then
        MsgC(Color(255, 80, 80), "[DBD Strip] parse failed: " .. tostring(err) .. "\n")
        return
    end
    MsgC(Color(120, 255, 120), string.format(
        "[DBD Strip] OK: %d static props, recSize=%d, version=%d, dict=%d, leaves=%d\n",
        info.propCount, info.recSize, info.version, info.dictCount, info.leafCount))
end)

concommand.Add("dbd_strip_list", function(ply, cmd, args)
    if IsValid(ply) and not ply:IsListenServerHost() and not ply:IsSuperAdmin() then return end
    DBD_STATIC_PROPS = nil
    local info, err = DBD_StaticProp_Parse()
    if not info then
        MsgC(Color(255, 80, 80), "[DBD Strip] parse failed: " .. tostring(err) .. "\n")
        return
    end

    local filter = args and args[1] and string.lower(args[1]) or nil
    local lines = {}
    local shown = 0
    for i, p in ipairs(info.props) do
        local mdl = p.model or "?"
        if not filter or string.find(string.lower(mdl), filter, 1, true) then
            local o, a = p.origin, p.angles
            local line = string.format("#%-4d %s  pos[%.1f %.1f %.1f] ang[%.1f %.1f %.1f]", i, mdl, o.x, o.y, o.z, a.p, a.y, a.r)
            MsgC(Color(200, 200, 255), "[DBD Strip] " .. line .. "\n")
            lines[#lines + 1] = line
            shown = shown + 1
        end
    end

    if not file.IsDir("dbd", "DATA") then file.CreateDir("dbd") end
    local fname = game.GetMap() .. "_stripprops.txt"
    if filter then fname = game.GetMap() .. "_stripprops_" .. filter .. ".txt" end
    file.Write("dbd/" .. fname, table.concat(lines, "\n") .. "\n")

    MsgC(Color(120, 255, 120), string.format(
        "[DBD Strip] Listed %d/%d props. Wrote data/dbd/%s\n",
        shown, info.propCount, fname))
end)
