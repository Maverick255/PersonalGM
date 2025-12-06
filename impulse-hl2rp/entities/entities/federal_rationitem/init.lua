AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")


include("Shared.lua")


 ENT.ModelList = {

    "models/props_junk/garbage_milkcarton002a.mdl",
    "models/props_junk/garbage_takeoutcarton001a.mdl",
    "models/props_junk/garbage_metalcan002a.mdl",
    "models/props_junk/garbage_takeoutcarton001a.mdl",
    "models/foodnhouseholditems/bread-1.mdl",
    "models/foodnhouseholditems/pie.mdl",
    "models/foodnhouseholditems/potato.mdl",
    "models/props_junk/garbage_plasticbottle003a.mdl",
    "models/props_junk/PopCan01a.mdl",    
    "models/props_junk/garbage_bag001a.mdl"


}


function ENT:Initialize()
   local chance = math.random(1,1000)
   local randomModel = self.ModelList[math.random(1, #self.ModelList)]
   if chance == 1000 then
   	self:SetModel("models/foodnhouseholditems/eggplant.mdl")
   else
	self:SetModel(randomModel)
   end
	self:PhysicsInit(SOLID_VPHYSICS)
	self:SetMoveType(MOVETYPE_VPHYSICS)
	self:SetSolid(SOLID_VPHYSICS)
	self:SetUseType( SIMPLE_USE )

	local phys = self:GetPhysicsObject()
	if(phys:IsValid()) then
		phys:Wake()
	end
end