if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s00_random"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/01dwight_fairfield/dwight_ref.mdl"
}

-- The same code is used that spawns the random killer from the "DBD Nextbot Pack" by Jmar. But now it's for survivors.
if SERVER then

    function ENT:CustomInitialize()
        local survivor = table.Random(self.DBDSurvivors)
        timer.Simple(0.01, function()
            if IsValid(self) then
                self:CreateRandomDBDNextbot(survivor)
            end
        end)
    end

    function ENT:CreateRandomDBDNextbot(survivor)
        local ent = ents.Create(survivor)
        ent:SetPos(self:GetPos())
        ent:SetAngles(self:GetAngles())

        if IsValid(self:GetCreator()) then
            local ply = self:GetCreator()
            ent:SetCreator(ply)
            undo.Create("#Survivor")
            undo.AddEntity(ent)
            undo.SetPlayer(ply)
            undo.Finish()
        end

        self:Remove()
        ent:Spawn()
    end

end

-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)