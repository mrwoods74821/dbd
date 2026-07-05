-- cl_editor.lua
-- Generator spawn-point editor (client).
-- Custom-painted HUD overlay. All actions via keybinds.
-- 3D markers with color-coded repair sides (Front=Red, Back=Blue, Left=Green, Right=Yellow).

local band = bit.band

surface.CreateFont("DBD_EditorTitle", {
    font = "Roboto", extended = true, size = 16, weight = 700, antialias = true,
})
surface.CreateFont("DBD_EditorBody", {
    font = "Roboto Mono", extended = true, size = 14, weight = 500, antialias = true,
})
surface.CreateFont("DBD_EditorSmall", {
    font = "Roboto", extended = true, size = 12, weight = 500, antialias = true,
})

DBD_CL_EDITOR_OPEN = false
DBD_CL_EDITOR_POINTS = {}
DBD_CL_EDITOR_HARDCODED = {}

local sideState = { front = true, back = true, left = true, right = true }
local showHardcoded = true
local editorFrame
local prevKeys = {}

local previewYaw = 0
local ROTATE_STEP = 15

local GEN_MODEL_PATH = "models/dbd/interactable_objects/generator/generator_ref.mdl"

local SIDE_COLORS = {
    front = Color(255, 80, 80),
    back  = Color(80, 180, 255),
    left  = Color(80, 255, 120),
    right = Color(255, 220, 80),
}
local SIDE_LABELS = { front = "FRONT", back = "BACK", left = "LEFT", right = "RIGHT" }
local SIDE_KEYS   = { front = "1", back = "2", left = "3", right = "4" }
local SIDE_ORDER  = { "front", "back", "left", "right" }

local COL_BG       = Color(25, 25, 30, 245)
local COL_TITLEBAR = Color(38, 38, 48)
local COL_ACCENT   = Color(255, 180, 40)
local COL_TEXT     = Color(220, 220, 230)
local COL_DIM      = Color(140, 140, 150)
local COL_DIVIDER  = Color(50, 50, 60)
local COL_SIDE_OFF = Color(45, 45, 50)
local COL_BOX_EDIT = Color(255, 180, 40)
local COL_BOX_HARD = Color(80, 140, 255)
local COL_AIM      = Color(255, 100, 100)

net.Receive("DBD_EditorToggle", function()
    DBD_CL_EDITOR_OPEN = not DBD_CL_EDITOR_OPEN
    if DBD_CL_EDITOR_OPEN then
        prevKeys = {}
        local ply = LocalPlayer()
        if IsValid(ply) then previewYaw = ply:EyeAngles().y end
    end
end)

net.Receive("DBD_EditorPoints", function()
    DBD_CL_EDITOR_POINTS = {}
    local n = net.ReadUInt(8)
    for i = 1, n do
        DBD_CL_EDITOR_POINTS[i] = { pos = net.ReadVector(), ang = net.ReadAngle(), mask = net.ReadUInt(4) }
    end
end)

net.Receive("DBD_EditorHardcoded", function()
    DBD_CL_EDITOR_HARDCODED = {}
    local n = net.ReadUInt(8)
    for i = 1, n do
        DBD_CL_EDITOR_HARDCODED[i] = { pos = net.ReadVector(), ang = net.ReadAngle() }
    end
end)

local function maskToSides(mask)
    return {
        front = band(mask, 1) ~= 0,
        back  = band(mask, 2) ~= 0,
        left  = band(mask, 4) ~= 0,
        right = band(mask, 8) ~= 0,
    }
end

local function sidesToMask(s)
    local m = 0
    if s.front then m = m + 1 end
    if s.back  then m = m + 2 end
    if s.left  then m = m + 4 end
    if s.right then m = m + 8 end
    return m
end

local function getAimGroundPos()
    local ply = LocalPlayer()
    if not IsValid(ply) then return nil, nil end
    local tr = util.TraceLine({
        start = ply:EyePos(),
        endpos = ply:EyePos() + ply:GetAimVector() * 10000,
        filter = ply,
    })
    if not tr.Hit then return nil, nil end
    return tr.HitPos, Angle(0, previewYaw, 0)
end

local function getEditorPointAtAim()
    local ply = LocalPlayer()
    if not IsValid(ply) then return nil end
    local eyePos = ply:EyePos()
    local aimDir = ply:GetAimVector():GetNormalized()
    local bestIdx, bestPerpSqr = nil, 150 * 150
    for i, p in ipairs(DBD_CL_EDITOR_POINTS) do
        local toPoint = p.pos - eyePos
        local along = toPoint:Dot(aimDir)
        if along > 0 then
            local closestOnRay = eyePos + aimDir * along
            local perpSqr = p.pos:DistToSqr(closestOnRay)
            if perpSqr < bestPerpSqr then
                bestPerpSqr = perpSqr
                bestIdx = i
            end
        end
    end
    return bestIdx
end

local function keyPressed(keyEnum)
    local current = input.IsKeyDown(keyEnum)
    local previous = prevKeys[keyEnum] or false
    prevKeys[keyEnum] = current
    return current and not previous
end

local function addToAim()
    local pos, ang = getAimGroundPos()
    if not pos then return end
    net.Start("DBD_EditorAdd")
        net.WriteVector(pos)
        net.WriteAngle(ang)
        net.WriteUInt(sidesToMask(sideState), 4)
    net.SendToServer()
end

local function removeAtAim()
    local idx = getEditorPointAtAim()
    if idx then
        net.Start("DBD_EditorRemove")
            net.WriteUInt(idx, 8)
        net.SendToServer()
    end
end

local function removeLast()
    if #DBD_CL_EDITOR_POINTS == 0 then return end
    net.Start("DBD_EditorRemove")
        net.WriteUInt(#DBD_CL_EDITOR_POINTS, 8)
    net.SendToServer()
end

local function clearAll()
    net.Start("DBD_EditorClear")
    net.SendToServer()
end

local function toggleSide(side)
    sideState[side] = not sideState[side]
end

local function rotateAtAim(delta)
    local idx = getEditorPointAtAim()
    if idx then
        local p = DBD_CL_EDITOR_POINTS[idx]
        local newYaw = p.ang.y + delta
        net.Start("DBD_EditorSetAng")
            net.WriteUInt(idx, 8)
            net.WriteAngle(Angle(0, newYaw, 0))
        net.SendToServer()
    else
        previewYaw = previewYaw + delta
        if previewYaw < -180 then previewYaw = previewYaw + 360 end
        if previewYaw > 180 then previewYaw = previewYaw - 360 end
    end
end

local function drawGenModel(pos, ang, alpha)
    render.SetColorModulation(1, 1, 1)
    render.SetBlend(alpha / 255)
    render.Model({
        model = GEN_MODEL_PATH,
        pos = pos,
        angle = Angle(0, ang.y, 0),
    })
    render.SetBlend(1)
end

local function drawMarker(pos, ang, sides, label, labelCol, boxCol, alpha)
    alpha = alpha or 255
    local yawAng = Angle(0, ang.y, 0)
    local boxColA = Color(boxCol.r, boxCol.g, boxCol.b, alpha)

    render.DrawWireframeBox(pos, yawAng, Vector(-40, -40, 0), Vector(40, 40, 80), boxColA, false)

    local fwd = yawAng:Forward()
    local right = yawAng:Right()

    local ftl = pos + fwd * 40 - right * 40 + Vector(0, 0, 80)
    local ftr = pos + fwd * 40 + right * 40 + Vector(0, 0, 80)
    local btl = pos - fwd * 40 - right * 40 + Vector(0, 0, 80)
    local btr = pos - fwd * 40 + right * 40 + Vector(0, 0, 80)

    local function sideCol(enabled, baseCol)
        if enabled then
            return Color(baseCol.r, baseCol.g, baseCol.b, alpha)
        end
        return Color(60, 60, 60, alpha * 0.4)
    end

    render.DrawLine(ftl, ftr, sideCol(sides.front, SIDE_COLORS.front), false)
    render.DrawLine(btl, btr, sideCol(sides.back, SIDE_COLORS.back), false)
    render.DrawLine(ftl, btl, sideCol(sides.left, SIDE_COLORS.left), false)
    render.DrawLine(ftr, btr, sideCol(sides.right, SIDE_COLORS.right), false)

    render.DrawLine(pos + Vector(0, 0, 40), pos + fwd * 55 + Vector(0, 0, 40), boxColA, false)

    if label then
        local screenPos = (pos + Vector(0, 0, 95)):ToScreen()
        if screenPos.visible then
            cam.Start2D()
            draw.SimpleText(label, "DBD_EditorSmall", screenPos.x, screenPos.y,
                Color(labelCol.r, labelCol.g, labelCol.b, alpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            cam.End2D()
        end
    end
end

local function buildEditorUI()
    if IsValid(editorFrame) then editorFrame:Remove() end

    local frame = vgui.Create("DFrame")
    frame:SetSize(320, 420)
    frame:SetPos(16, ScrH() / 2 - 210)
    frame:SetTitle("")
    frame:SetDraggable(false)
    frame:ShowCloseButton(false)
    frame:SetMouseInputEnabled(false)
    frame:SetKeyBoardInputEnabled(false)
    editorFrame = frame

    function frame:Paint(w, h)
        draw.RoundedBox(6, 0, 0, w, h, COL_BG)
        draw.RoundedBoxEx(6, 0, 0, w, 28, COL_TITLEBAR, true, true, false, false)
        draw.SimpleText("GENERATOR EDITOR", "DBD_EditorTitle", 12, 14, COL_ACCENT, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("F8 close", "DBD_EditorSmall", w - 12, 14, COL_DIM, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)

        local pad = 12
        local py = 38

        draw.SimpleText("REPAIR SIDES", "DBD_EditorSmall", pad, py, COL_DIM, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        py = py + 18

        local bx = pad
        for _, side in ipairs(SIDE_ORDER) do
            local on = sideState[side]
            local col = on and SIDE_COLORS[side] or COL_SIDE_OFF
            draw.RoundedBox(4, bx, py, 64, 28, col)
            draw.SimpleText(SIDE_LABELS[side], "DBD_EditorBody", bx + 32, py + 8,
                on and Color(255, 255, 255) or Color(90, 90, 95), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            draw.SimpleText("[" .. SIDE_KEYS[side] .. "]", "DBD_EditorSmall", bx + 32, py + 21,
                on and Color(255, 255, 255, 200) or Color(70, 70, 75), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            bx = bx + 70
        end
        py = py + 40

        surface.SetDrawColor(COL_DIVIDER)
        surface.DrawRect(pad, py, w - pad * 2, 1)
        py = py + 8

        draw.SimpleText("CONTROLS", "DBD_EditorSmall", pad, py, COL_DIM, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        py = py + 18

        local binds = {
            {"LMB", "Add at aim"},
            {"RMB", "Remove at aim"},
            {"Q/E", "Rotate -/+"},
            {"R",   "Remove last"},
            {"C",   "Clear all"},
            {"H",   "Toggle hardcoded"},
        }
        for _, b in ipairs(binds) do
            surface.SetDrawColor(COL_ACCENT.r, COL_ACCENT.g, COL_ACCENT.b, 35)
            surface.DrawRect(pad, py - 2, 46, 18)
            draw.SimpleText(b[1], "DBD_EditorBody", pad + 23, py + 7, COL_ACCENT, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            draw.SimpleText(b[2], "DBD_EditorBody", pad + 56, py + 7, COL_TEXT, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            py = py + 20
        end
        py = py + 6

        surface.SetDrawColor(COL_DIVIDER)
        surface.DrawRect(pad, py, w - pad * 2, 1)
        py = py + 8

        local pool = #DBD_CL_EDITOR_POINTS + #DBD_CL_EDITOR_HARDCODED
        draw.SimpleText("EDITOR:    " .. #DBD_CL_EDITOR_POINTS .. " points", "DBD_EditorBody", pad, py, COL_BOX_EDIT, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        py = py + 20
        local hcText = showHardcoded and (#DBD_CL_EDITOR_HARDCODED .. " (visible)") or "hidden"
        draw.SimpleText("HARDCODED: " .. hcText, "DBD_EditorBody", pad, py, COL_BOX_HARD, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        py = py + 20
        draw.SimpleText("POOL:      " .. pool .. " total  (7 max per round)", "DBD_EditorBody", pad, py, COL_TEXT, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        py = py + 20
        draw.SimpleText(string.format("YAW:       %.0f", previewYaw), "DBD_EditorBody", pad, py, COL_ACCENT, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end
end

hook.Add("Think", "DBD_EditorThink", function()
    if DBD_CL_EDITOR_OPEN and not IsValid(editorFrame) then
        buildEditorUI()
    elseif not DBD_CL_EDITOR_OPEN and IsValid(editorFrame) then
        editorFrame:Remove()
        return
    end

    if not DBD_CL_EDITOR_OPEN then return end

    if keyPressed(KEY_F8) then DBD_CL_EDITOR_OPEN = false return end
    if keyPressed(KEY_R) then removeLast() end
    if keyPressed(KEY_C) then clearAll() end
    if keyPressed(KEY_H) then showHardcoded = not showHardcoded end
    if keyPressed(KEY_1) then toggleSide("front") end
    if keyPressed(KEY_2) then toggleSide("back") end
    if keyPressed(KEY_3) then toggleSide("left") end
    if keyPressed(KEY_4) then toggleSide("right") end

    if input.IsKeyDown(KEY_Q) then rotateAtAim(-ROTATE_STEP * FrameTime() * 3) end
    if input.IsKeyDown(KEY_E) then rotateAtAim(ROTATE_STEP * FrameTime() * 3) end
end)

hook.Add("PlayerBindPress", "DBD_EditorMouse", function(ply, bind, pressed)
    if not DBD_CL_EDITOR_OPEN or not pressed then return end
    if bind == "+attack" then
        addToAim()
        return true
    elseif bind == "+attack2" then
        removeAtAim()
        return true
    end
end)

hook.Add("PostDrawOpaqueRenderables", "DBD_EditorDraw", function()
    if not DBD_CL_EDITOR_OPEN then return end

    local previewPos, previewAng = getAimGroundPos()
    if previewPos then
        local pulse = math.sin(CurTime() * 8) * 35 + 120
        drawMarker(previewPos, previewAng, sideState, "+", Color(255, 255, 255), Color(255, 255, 255), pulse)
        drawGenModel(previewPos, previewAng, pulse)
    end

    local aimIdx = getEditorPointAtAim()
    for i, p in ipairs(DBD_CL_EDITOR_POINTS) do
        local sides = maskToSides(p.mask)
        if i == aimIdx then
            drawMarker(p.pos, p.ang, sides, ">> #" .. i .. " <<", COL_AIM, COL_AIM, 255)
            drawGenModel(p.pos, p.ang, 255)
        else
            drawMarker(p.pos, p.ang, sides, "#" .. i, COL_BOX_EDIT, COL_BOX_EDIT, 255)
            drawGenModel(p.pos, p.ang, 220)
        end
    end

    if showHardcoded then
        for i, p in ipairs(DBD_CL_EDITOR_HARDCODED) do
            drawMarker(p.pos, p.ang,
                { front = true, back = true, left = true, right = true },
                "H" .. i, COL_BOX_HARD, COL_BOX_HARD, 160)
            drawGenModel(p.pos, p.ang, 160)
        end
    end
end)
