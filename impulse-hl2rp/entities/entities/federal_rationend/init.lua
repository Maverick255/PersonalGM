AddCSLuaFile("cl_init.lua") 
AddCSLuaFile("shared.lua")  

include('shared.lua')
util.AddNetworkString("ration")
util.AddNetworkString("suedoration")

function ENT:Initialize()
    self:SetModel("models/props_wasteland/laundry_cart002.mdl")
    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)
    self:SetUseType(SIMPLE_USE)
end

function ENT:Think()
    local pos = self:GetPos()

    for _, k in pairs(ents.FindByClass("federal_rationcomplete")) do
        if IsValid(k) and k:GetPos():DistToSqr(pos) < 20 ^ 2 then 
            local reward = math.floor(impulse.Config.FactoryRationReward or 0)
            local owner = k:GetOwner()
            print("Found ration nearby. Owner:", owner) -- Debug

            if IsValid(owner) and owner:IsPlayer() and owner:Team() == TEAM_CWU and owner:GetTeamClass() == CLASS_INDUST then
                if owner.GiveBankMoney then
                    owner:GiveBankMoney(reward)
                end
                if owner.Notify then
                    owner:Notify("You have received " .. (impulse.Config.CurrencyPrefix) .. reward .. " for working in the factory.")
                end
            SetGlobalSyncVar("RATION", GetGlobalSyncVar("RATION") + 1)
            k:Remove()

    
            
                print("Reward given to", owner) -- Debug

                local targetPly = nil
                for _, ply in ipairs(team.GetPlayers(TEAM_CP)) do
                    if IsValid(ply) then
                        targetPly = ply
                        break
                    end
                end

        end
    end

    self:NextThink(CurTime() + 2)
    return true
end
end