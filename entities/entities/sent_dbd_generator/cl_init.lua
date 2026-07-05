include("shared.lua")

local GEN_HALF_W = 48
local GEN_HALF_H = 38
local GEN_HEIGHT = 76

local function drawColoredSides(pos, ang, halfW, halfH, height, sides)
    sides = sides or { front = true, back = true, left = true, right = true }
    local onColor = Color(255, 255, 255, 40)
    local offColor = Color(40, 40, 40, 120)
    local edgeColors = {
        front = Color(255, 60, 60),
        back = Color(60, 120, 255),
        left = Color(60, 255, 100),
        right = Color(255, 220, 50),
    }
    local offEdge = Color(80, 80, 80)

    local fwd = ang:Forward()
    local right = ang:Right()
    local up = ang:Up()
    local zOff = up * (height * 0.5)

    local function face(normalDir, rightDir, sideName)
        local enabled = sides[sideName]
        local fc = pos + normalDir * halfW + zOff
        local r = rightDir * halfW
        local u = up * halfH
        local v1 = fc + r + u
        local v2 = fc - r + u
        local v3 = fc - r - u
        local v4 = fc + r - u

        render.SetColorMaterial()
        render.DrawQuad(v1, v2, v3, v4, enabled and onColor or offColor)

        local ec = enabled and edgeColors[sideName] or offEdge
        render.DrawLine(v1, v2, ec, true)
        render.DrawLine(v2, v3, ec, true)
        render.DrawLine(v3, v4, ec, true)
        render.DrawLine(v4, v1, ec, true)
    end

    face(fwd, right, "front")
    face(-fwd, -right, "back")
    face(right, -fwd, "right")
    face(-right, fwd, "left")
end

function ENT:Draw()
    if not self:GetVisible() then return end

    self:DrawModel()

    if self:GetEditorMode() then
        drawColoredSides(self:GetPos(), self:GetAngles(), GEN_HALF_W, GEN_HALF_H, GEN_HEIGHT, {
            front = self:GetSideFront(),
            back = self:GetSideBack(),
            left = self:GetSideLeft(),
            right = self:GetSideRight(),
        })
        return
    end

    if self.Completed then return end
    local pos = self:GetPos() + self:GetUp() * 60
    local ang = self:GetAngles()
    ang:RotateAroundAxis(ang:Up(), 180)
    cam.Start3D2D(pos, ang, 0.12)
        local w, h = 120, 14
        draw.RoundedBox(4, -w / 2 - 4, -h / 2 - 4, w + 8, h + 8, Color(0, 0, 0, 200))
        draw.RoundedBox(3, -w / 2, -h / 2, w, h, Color(30, 30, 30))
        local frac = math.Clamp(self:GetProgress() / 100, 0, 1)
        draw.RoundedBox(3, -w / 2, -h / 2, w * frac, h, self:GetRepairing() and Color(120, 230, 120) or Color(240, 180, 60))
    cam.End3D2D()
end
