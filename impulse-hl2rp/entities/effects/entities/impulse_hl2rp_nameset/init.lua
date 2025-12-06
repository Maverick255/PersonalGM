AddCSLuaFile( "cl_init.lua" ) -- Make sure clientside
AddCSLuaFile( "shared.lua" )  -- and shared scripts are sent.
 
include('shared.lua')

function ENT:Initialize()
  
	self:SetModel( "models/props_lab/monitor01b.mdl" )
	self:PhysicsInit( SOLID_VPHYSICS )      -- Make us work with physics,
	self:SetMoveType( MOVETYPE_VPHYSICS )   -- after all, gmod is a physics
	self:SetSolid( SOLID_VPHYSICS )         -- Toolbox
	
    local phys = self:GetPhysicsObject()
	if (phys:IsValid()) then
		phys:Wake()
	end
end 

function ENT:Use( activator, caller )
    if activator:Team() == TEAM_CP && !timer.Exists("nameentcooldown") then
        local identifier = math.random(100, 999)
        local svid = math.random(10, 99)
        local cpid = math.random(2, 9)
		if activator:GetTeamRank() == RANK_CDT then
            activator:SetRPName("BIF.CDT." .. identifier)
            activator:Notify("You have finalized your character name transfer.")
        elseif activator:GetTeamRank() == RANK_OFC then
            activator:SetRPName("BIF.OFC." .. identifier)
            activator:Notify("You have finalized your character name transfer.")
        elseif activator:GetTeamRank() == RANK_LCPL then
            activator:SetRPName("BIF.LCPL." .. identifier)
            activator:Notify("You have finalized your character name transfer.")
        elseif activator:GetTeamRank() == RANK_CPL then
            activator:SetRPName("BIF.CPL." .. identifier)
            activator:Notify("You have finalized your character name transfer.")
        elseif activator:GetTeamRank() == RANK_SGT then
            activator:SetRPName("BIF.SGT.0" .. svid)
            activator:Notify("You have finalized your character name transfer.")
        elseif activator:GetTeamRank() == RANK_LT then
            activator:SetRPName("BIF.LT.0" .. svid)
            activator:Notify("You have finalized your character name transfer.")
        elseif activator:GetTeamRank() == RANK_CPT then
            activator:SetRPName("BIF.CPT.00" .. cpid)
            activator:Notify("You have finalized your character name transfer.")
        elseif activator:GetTeamRank() == RANK_CMSR then
            activator:SetRPName("BIF.CMSR.001")
            activator:Notify("You have finalized your character name transfer.")
        else
            activator:Notify("You cannot use this unless you have a rank.")
        end
        timer.Create("nameentcooldown", 3, 0, function() timer.Remove("nameentcooldown") end)
    elseif activator:Team() == TEAM_RAIDER && !timer.Exists("nameentcooldown") then
        local codenames = { "The Executioner", "The Tyrant", "The Arsonist", "The Anarchist", "The Pyromancer", "The Ruthless", "The Violent", "The Tax Collector", "The Liberator", "The Reaper", "The Ruthless", "The Sniper", "The Invader", "The Guerilla", "The Titan", "The Liquidator", "The Slayer", "The Merciless", "The Cruel", "The Cold-Blooded", "The Heartless", "The Terrorist", "The Dreadful"}
        if activator:GetTeamRank() != RANK_BOSS && activator:GetTeamRank() != nil then
            activator:SetRPName(codenames[math.random(0, 22)])
        elseif activator:GetTeamRank() == RANK_BOSS then
            activator:SetRPName("The Boss")
        else
            activator:Notify("You must be ranked to use this.")
        end
        timer.Create("nameentcooldown", 3, 0, function() timer.Remove("nameentcooldown") end)
    elseif (activator:Team() == TEAM_RAIDER or activator:Team() == TEAM_CP or activator:Team() == TEAM_EXPLORER) && timer.Exists("nameentcooldown") then
        activator:Notify("Please wait one moment.")
    elseif activator:Team() == TEAM_EXPLORER && !timer.Exists("nameentcooldown") then
        activator:SetRPName(activator:GetSavedRPName())
        timer.Create("nameentcooldown", 3, 0, function() timer.Remove("nameentcooldown") end)
    else
        activator:Notify("You cannot interact with this on your current team.")
    end

    return
end 