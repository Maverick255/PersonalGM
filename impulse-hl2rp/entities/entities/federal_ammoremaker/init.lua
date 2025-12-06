AddCSLuaFile( "cl_init.lua" ) -- Make sure clientside
AddCSLuaFile( "shared.lua" )  -- and shared scripts are sent.
 
include('shared.lua')
 
function ENT:Initialize()
	self:SetModel( "models/props_lab/reciever_cart.mdl" )
	self:PhysicsInit( SOLID_VPHYSICS )      -- Make us work with physics,
	self:SetMoveType( MOVETYPE_VPHYSICS )   -- after all, gmod is a physics
	self:SetSolid( SOLID_VPHYSICS )         -- Toolbox
	self.finished = false
    local phys = self:GetPhysicsObject()
	if (phys:IsValid()) then
		phys:Wake()
	end
end

function ENT:Use( activator, caller )
	local id = self:GetCreationID()
	local droppos = self:GetPos() + Vector(0, 0, 50)
	local selfpos = self:GetPos()
    
    if activator:Team() == TEAM_CWU and activator:GetTeamClass() == CLASS_INDUST then
		if self.finished == true then
			local result = ents.Create("federal_ammoitem")
            if not IsValid(result) then 
                return 
            end
            result:SetPos(self:GetPos() + Vector(0, 20, 0)) 
            result:Spawn()
			self.finished = false
		elseif timer.Exists(id .. "ammo") then
			activator:Notify("The maker is already running.")
		elseif activator:HasInventoryItem("util_cmbmetalplate") and activator:HasInventoryItem("util_cmbgunpowder") then
			activator:Notify("Making process underway, return in 15 seconds.")
			self:EmitSound("ambient/machines/spinup.wav")
			timer.Simple(2, function() 
                if IsValid(self) then
                    self:EmitSound("ambient/machines/spin_loop.wav") 
                end
            end)
            
			activator:TakeInventoryItemClass("util_cmbgunpowder")
			activator:TakeInventoryItemClass("util_cmbmetalplate")
			timer.Create(id .. "ammo", 15, 1, function()
                if IsValid(self) then
				    self:EmitSound("ambient/machines/spindown.wav")
				    self:StopSound("ambient/machines/spin_loop.wav")
				    self.finished = true
                end
			end)
		else
			activator:Notify("You need to input metalplate and gunpowder.")
		end
	else
		activator:Notify("You cannot interact with this item.")
	end
end