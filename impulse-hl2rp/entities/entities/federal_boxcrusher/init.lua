AddCSLuaFile("shared.lua")
AddCSLuaFile("cl_init.lua")
include("shared.lua")

function ENT:Initialize()
    self:SetModel("models/props_combine/combine_tptimer.mdl")
    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)
    self:SetUseType(SIMPLE_USE)
    self:SetTrigger(true)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    
    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
        phys:Wake()
    end
    
    self.processing = false
    self.nextUse = 0 
end

function ENT:Think()
    if self.processing then
        local effectData = EffectData()
        effectData:SetOrigin(self:GetPos() + Vector(0, 0, 20))
        util.Effect("cball_bounce", effectData)
    end
    
    self:NextThink(CurTime() + 1)
    return true
end

function ENT:Touch(ent)
    
    if not IsValid(ent) or ent:GetClass() ~= "federal_rationbox" or ent:GetItemCount() ~= 5 then return end
    if self.processing then return end
    if CurTime() < self.nextUse then return end
    
    self.processing = true
    self.nextUse = CurTime() + 6
    
    SafeRemoveEntity(ent)
    
    for i = 1, 4 do
        self:EmitSound("physics/metal/metal_barrel_impact_soft" .. math.random(1, 4) .. ".wav", 75, 100, 1, CHAN_STATIC)
    end
    
    self:EmitSound("ambient/machines/spin_loop.wav", 75, 100, 1, CHAN_STATIC)
    
    local effectData = EffectData()
    effectData:SetOrigin(self:GetPos())
    util.Effect("ManhackSparks", effectData)
    
    timer.Simple(2, function()
        if not IsValid(self) then return end
        
        
        local result = ents.Create("federal_rationcomplete")
        if not IsValid(result) then 
            self.processing = false
            return 
        end
        self:StopSound("ambient/machines/spin_loop.wav")
        local Limit = 0
        result:SetPos(self:GetPos() + Vector(-80, 20, 20)) 
        result:SetOwner(ply)
        result:Spawn()
        Limit = Limit + 1
        if Limit >= 10 then
         result:Remove()
        end        
        
        
                    timer.Simple(120, function()    
                if IsValid(result) then
                    result:Remove()
                end
            end)
        

        local phys = result:GetPhysicsObject()
        if IsValid(phys) then
            phys:ApplyForceCenter(VectorRand() * 50)
        end
        
        self:EmitSound("items/battery_pickup.wav", 75, 100, 1, CHAN_STATIC)
        
        self.processing = false
    end)
end