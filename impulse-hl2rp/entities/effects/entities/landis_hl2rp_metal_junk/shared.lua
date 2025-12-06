ENT.Base = "base_gmodentity"
ENT.Type = "anim"

ENT.PrintName		= "Metal Junk"
ENT.Category 		= "Landis - factory"

ENT.Spawnable = true
ENT.AdminOnly = true

ENT.MaxCapacity = 6

ENT.HUDName = "Laundry"

function ENT:SetupDataTables()
	self:NetworkVar("Int", 0, "Stage")
end