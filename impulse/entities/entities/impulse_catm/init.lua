AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")

include("shared.lua")

function ENT:Initialize()
	self:SetModel(impulse.Config.ATMModel)
	self:PhysicsInit(SOLID_VPHYSICS)
	self:SetMoveType(SOLID_VPHYSICS)
	self:SetSolid(SOLID_VPHYSICS)
	self:SetUseType(SIMPLE_USE)
	self:DrawShadow(false)

    local phys = self:GetPhysicsObject()
	if (phys:IsValid()) then
		phys:Wake()
		phys:EnableMotion(false)
	end
end

function ENT:OnTakeDamage(dmg) 
	return false
end

function ENT:Use(activator, caller)
	if activator:IsPlayer() and activator:Alive() and activator:Team() != TEAM_CITIZEN and activator:Team() != TEAM_VORT and activator:Team() != TEAM_CWU then
		activator:EmitSound("buttons/combine_button1.wav")
		net.Start("impulseATMOpen")
		net.Send(activator)
		activator.currentATM = self
		else
		activator:Notify("This ATM is restricted to Combine personel only.")
		activator:EmitSound("npc/roller/mine/rmine_tossed1.wav")
	end
end

