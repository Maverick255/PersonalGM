AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")

include("shared.lua")

function ENT:Initialize()
    self:SetModel("models/props_c17/TrapPropeller_Engine.mdl")
    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)
    self:SetUseType(SIMPLE_USE)
    self.useDelay = 0

    local phys = self:GetPhysicsObject()
    if phys:IsValid() then
        phys:Wake()
    end
end

function ENT:Use(caller, activator)
    if self.useDelay < CurTime() and caller:Team() == TEAM_CWU and caller:GetTeamClass() == CLASS_INDUST then
        self.useDelay = CurTime() + 2

        local rationcount = #ents.FindByClass("federal_rationitem")
        if rationcount > 15 then
            activator:Notify("Please package more ration items.")
            return
        end

        self:EmitSound("buttons/lever5.wav")
        timer.Simple(0.8, function()
            local ration = ents.Create("federal_rationitem")
            ration:SetPos(self:GetPos() + Vector(0, 0, -17))
            ration:Spawn()

            timer.Simple(120, function()    
                if IsValid(ration) then
                    ration:Remove()
                    if IsValid(activator) then
                        activator:Notify("Your ration ingredients have despawned.")
                    end
                end
            end)
        end)
    end
end