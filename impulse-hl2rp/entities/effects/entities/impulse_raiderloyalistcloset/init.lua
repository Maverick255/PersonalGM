AddCSLuaFile( "cl_init.lua" ) -- Make sure clientside
AddCSLuaFile( "shared.lua" )  -- and shared scripts are sent.
 
include('shared.lua')
 
function ENT:Initialize()
 
	self:SetModel( "models/props_wasteland/controlroom_storagecloset001a.mdl" )
	self:PhysicsInit( SOLID_VPHYSICS )      -- Make us work with physics,
	self:SetMoveType( MOVETYPE_VPHYSICS )   -- after all, gmod is a physics
	self:SetSolid( SOLID_VPHYSICS )         -- Toolbox
 
        local phys = self:GetPhysicsObject()
	if (phys:IsValid()) then
		phys:Wake()
	end
end
 


function ENT:Use( activator, caller )
	local sid = activator:SteamID()
	if activator:Team() == TEAM_EXPLORER && activator:GetModel() == "models/player/darky_m/rust/nomad.mdl" then
		activator:Notify("You are already a raider loyalist.")	
	elseif activator:Team() == TEAM_EXPLORER && !timer.Exists(sid .. "changecooldown") then
		activator:SetModel("models/player/darky_m/rust/nomad.mdl")
		activator:Notify("You are now a raider loyalist. You are KOS to members of the B.I.F. However, raiders will spare you while they are active. You can freely kill B.I.F. operatives in any region. You cannot freely kill explorers like Raiders would.")
		self:EmitSound("physics/body/body_medium_impact_soft2.wav")
		timer.Create(sid .. "changecooldown", 600, 0, function() timer.Remove(sid .. "changecooldown") end)
	elseif activator:Team() == TEAM_EXPLORER && timer.Exists(sid .. "changecooldown") then
		local durationleft = math.Round(timer.TimeLeft(sid .. "changecooldown"), 0)
		activator:Notify("You have recently been a raider loyalist, you must wait " .. durationleft .. " seconds to become one again.")
	else
		activator:Notify("Your team cannot interact with this object.")
	end
    return
end