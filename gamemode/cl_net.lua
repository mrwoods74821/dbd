DBD_CL_STATE = ROUND_WAITING
DBD_CL_WINNER = WIN_NONE
DBD_CL_ROLE = 0
DBD_CL_GENS_DONE = 0
DBD_CL_GENS_REQ = 5
DBD_CL_GENS_POWERED = false
DBD_CL_ZONES = {}

net.Receive("DBD_RoundState", function()
    DBD_CL_STATE = net.ReadUInt(3)
    DBD_CL_WINNER = net.ReadUInt(3)
end)

net.Receive("DBD_Role", function()
    DBD_CL_ROLE = net.ReadUInt(2)
end)

net.Receive("DBD_GenProgress", function()
    DBD_CL_GENS_DONE = net.ReadUInt(4)
    DBD_CL_GENS_REQ = net.ReadUInt(4)
    DBD_CL_GENS_POWERED = net.ReadBool()
end)

net.Receive("DBD_EscapeZones", function()
    DBD_CL_ZONES = {}
    local n = net.ReadUInt(3)
    for _ = 1, n do
        table.insert(DBD_CL_ZONES, net.ReadVector())
    end
end)

local messages = {}
net.Receive("DBD_Message", function()
    local text = net.ReadString()
    table.insert(messages, { text = text, t = CurTime() })
    chat.AddText(Color(255, 180, 60), "[DBD] ", Color(255, 255, 255), text)
end)

hook.Add("HUDPaint", "DBD_Messages", function()
    local y = ScrH() * 0.18
    for i = #messages, 1, -1 do
        local m = messages[i]
        local age = CurTime() - m.t
        if age > 6 then table.remove(messages, i) else
            local alpha = age > 4 and (1 - (age - 4) / 2) * 255 or 255
            draw.SimpleTextOutlined(m.text, "DermaLarge", ScrW() / 2, y, Color(255, 230, 150, alpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER, 1, Color(0, 0, 0, alpha))
            y = y + 36
        end
    end
end)
