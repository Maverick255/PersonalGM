AddCSLuaFile( "cl_init.lua" ) -- Make sure clientside
AddCSLuaFile( "shared.lua" )  -- and shared scripts are sent.
 
include('shared.lua')

function ENT:Initialize()
 
	self:SetModel( "models/props_combine/suit_charger001.mdl" )
	self:PhysicsInit( SOLID_VPHYSICS )      -- Make us work with physics,
	self:SetMoveType( MOVETYPE_VPHYSICS )   -- after all, gmod is a physics
	self:SetSolid( SOLID_VPHYSICS )         -- Toolbox
	
    local phys = self:GetPhysicsObject()
	if (phys:IsValid()) then
		phys:Wake()
	end
end

function ENT:Use( activator, caller )
    if activator:Team() == TEAM_CP && !timer.Exists("briefarmorchargecooldown") then
        if activator:Team() == TEAM_CP && activator:GetTeamRank() != nil then
            if activator:GetTeamRank() == RANK_CDT then
                activator:Notify("You cannot use this at your rank.")
            elseif activator:GetTeamRank() == RANK_OFC then
                activator:SetArmor(30)
                self:EmitSound("items/suitchargeok1.wav")
                timer.Create("briefarmorchargecooldown", 2, 0, function() timer.Remove("briefarmorchargecooldown") end)
            elseif activator:GetTeamRank() == RANK_LCPL then
                activator:SetArmor(40)
                self:EmitSound("items/suitchargeok1.wav")
                timer.Create("briefarmorchargecooldown", 2, 0, function() timer.Remove("briefarmorchargecooldown") end)
            elseif activator:GetTeamRank() == RANK_CPL then
                activator:SetArmor(50)
                self:EmitSound("items/suitchargeok1.wav")
                timer.Create("briefarmorchargecooldown", 2, 0, function() timer.Remove("briefarmorchargecooldown") end)
            elseif activator:GetTeamRank() == RANK_SGT then
                activator:SetArmor(60)
                self:EmitSound("items/suitchargeok1.wav")
                timer.Create("briefarmorchargecooldown", 2, 0, function() timer.Remove("briefarmorchargecooldown") end)
            elseif activator:GetTeamRank() == RANK_LT then
                activator:SetArmor(70)
                self:EmitSound("items/suitchargeok1.wav")
                timer.Create("briefarmorchargecooldown", 2, 0, function() timer.Remove("briefarmorchargecooldown") end)
            elseif activator:GetTeamRank() == RANK_CPT then
                activator:SetArmor(100)
                self:EmitSound("items/suitchargeok1.wav")
                timer.Create("briefarmorchargecooldown", 2, 0, function() timer.Remove("briefarmorchargecooldown") end)
            elseif activator:GetTeamRank() == RANK_CMSR then
                activator:SetArmor(150)
                self:EmitSound("items/suitchargeok1.wav")
                timer.Create("briefarmorchargecooldown", 2, 0, function() timer.Remove("briefarmorchargecooldown") end)
            else
                activator:Notify("You must be ranked to use this.")
                self:EmitSound("items/suitchargeno1.wav")
            end
        else
            activator:Notify("You must be ranked to use this.")
            self:EmitSound("items/suitchargeno1.wav")
        end
    elseif activator:Team() == TEAM_CP && timer.Exists("briefarmorchargecooldown") then
        activator:Notify("Please wait a moment.")
        self:EmitSound("items/suitchargeno1.wav")
    else
        activator:Notify("You cannot interact with this on your current team.")
        self:EmitSound("items/suitchargeno1.wav")
    end

    return
end