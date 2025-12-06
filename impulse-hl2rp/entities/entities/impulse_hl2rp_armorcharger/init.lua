AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")

include("shared.lua")

function ENT:Initialize()
    self:SetModel("models/props_combine/suit_charger001.mdl")
    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(SOLID_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)
    self:SetUseType(SIMPLE_USE)
    self:DrawShadow(false)

    self.chargeSequence = self:LookupSequence("Open")
    self.cooldown = 0
end

function ENT:Use(caller, activator)
    if self.cooldown > CurTime() then return end

    if caller:IsCP() then
        if caller:Team() == TEAM_CP then
            if caller:GetTeamClass() == CLASS_UNION or caller:GetTeamClass() == CLASS_SWORD then 
                if caller:Armor() >= caller:GetMaxArmor() then
                    self:EmitBudgetSound("items/suitchargeno1.wav")
                    self.cooldown = CurTime() + 1
                    return
                else
                    self:ResetSequence(self.chargeSequence)
                    self:EmitBudgetSound("items/suitchargeok1.wav")
    
                    caller:SetArmor(caller:GetMaxArmor())
    
                    caller:SendCombineMessage("SUIT PROTECTION SYSTEM RECHARGED", Color(255, 150, 0))
                    self.cooldown = CurTime() + 3
                end
            else
                caller:Notify("You cannot use this unless you are a SWORD or UNION unit.")
            end
        elseif caller:Team() == TEAM_OTA then
            if caller:Armor() >= caller:GetMaxArmor() then
                self:EmitBudgetSound("items/suitchargeno1.wav")
                self.cooldown = CurTime() + 1
                return
            else
                self:ResetSequence(self.chargeSequence)
                self:EmitBudgetSound("items/suitchargeok1.wav")

                caller:SetArmor(caller:GetMaxArmor())

                caller:SendCombineMessage("SUIT PROTECTION SYSTEM RECHARGED", Color(255, 150, 0))
                self.cooldown = CurTime() + 3
            end
        else
            caller:Notify("You cannot use this on your current team.")
        end
    else
        caller:Notify("You cannot use this on your current team.")
        self.cooldown = CurTime() + 1
    end
end
