ENT.Type = "anim"
ENT.Base = "base_gmodentity"

ENT.PrintName = "Ration Box"
ENT.Category = "impulse"

ENT.Spawnable = true

----ENT.HUDName = "Ration Box"
--ENT.HUDDesc = "Can be filled with ration ingredients."

function ENT:SetupDataTables()
    self:NetworkVar("Int", 0, "ItemCount")
    self:NetworkVar("Bool", 0, "IsFull")
end