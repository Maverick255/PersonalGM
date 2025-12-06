AddCSLuaFile( "cl_init.lua" ) -- Make sure clientside
AddCSLuaFile( "shared.lua" )  -- and shared scripts are sent.
 
include('shared.lua')

function ENT:Initialize()
 
	self:SetModel( "models/props_combine/health_charger001.mdl" )
	self:PhysicsInit( SOLID_VPHYSICS )      -- Make us work with physics,
	self:SetMoveType( MOVETYPE_VPHYSICS )   -- after all, gmod is a physics
	self:SetSolid( SOLID_VPHYSICS )         -- Toolbox
	
    local phys = self:GetPhysicsObject()
	if (phys:IsValid()) then
		phys:Wake()
	end
end

function ENT:Use( activator, caller )
    if activator:Team() != TEAM_ENTITY && activator:Team() != TEAM_PASSIVEENTITY && !timer.Exists("briefhpchargecooldown") then
		activator:SetHealth(activator:GetMaxHealth())
        timer.Create("briefhpchargecooldown", 2, 0, function() timer.Remove("briefhpchargecooldown") end)
        self:EmitSound("items/medshot4.wav")
    elseif activator:Team() != TEAM_ENTITY && timer.Exists("briefhpchargecooldown") && activator:Team() != TEAM_PASSIVEENTITY then
        activator:Notify("Please wait a moment.")
        self:EmitSound("items/medshotno1.wav")
    else
        activator:Notify("You cannot interact with this on your current team.")
    end

    return
end