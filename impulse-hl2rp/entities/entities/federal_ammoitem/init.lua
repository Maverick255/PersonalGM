AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")


include("Shared.lua")


 ENT.ModelList = {

    "models/items/boxmrounds.mdl",
    "models/items/boxsrounds.mdl",
    "models/Items/item_item_crate.mdl",
    "models/items/boxbuckshot.mdl",
    "models/items/combine_rifle_cartridge01.mdl",
    "models/items/357ammo.mdl"


}


function ENT:Initialize()
   local randomModel = self.ModelList[math.random(1, #self.ModelList)]
	self:SetModel(randomModel)
	self:PhysicsInit(SOLID_VPHYSICS)
	self:SetMoveType(MOVETYPE_VPHYSICS)
	self:SetSolid(SOLID_VPHYSICS)
	self:SetUseType( SIMPLE_USE )

	local phys = self:GetPhysicsObject()
	if(phys:IsValid()) then
		phys:Wake()
	end
end