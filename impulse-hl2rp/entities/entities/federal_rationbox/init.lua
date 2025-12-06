-- init.lua
AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

function ENT:Initialize()
    self:SetModel("models/props_junk/cardboard_box003a.mdl")
    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)

    local phys = self:GetPhysicsObject()
    if IsValid(phys) then 
        phys:Wake() 
    end

    self:SetItemCount(0)
    self:SetIsFull(false)
    
    self:SetTrigger(true)
end

function ENT:StartTouch(ent)
    if self:GetIsFull() then return end

    if IsValid(ent) and ent:GetClass() == "federal_rationitem" then
        ent:Remove()
        self:SetItemCount(self:GetItemCount() + 1)

        if self:GetItemCount() >= 5 then
            self:SetIsFull(true)
        end
    end
end