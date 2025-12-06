AddCSLuaFile( "cl_init.lua" ) -- Make sure clientside
AddCSLuaFile( "shared.lua" )  -- and shared scripts are sent.
 
include('shared.lua')
 
function ENT:Initialize()
 
	self:SetModel( "models/blacksnow/supplycrate.mdl" )
	self:PhysicsInit( SOLID_VPHYSICS )      -- Make us work with physics,
	self:SetMoveType( MOVETYPE_VPHYSICS )   -- after all, gmod is a physics
	self:SetSolid( SOLID_VPHYSICS )         -- Toolbox
 
        local phys = self:GetPhysicsObject()
	if (phys:IsValid()) then
		phys:Wake()
	end
end

function ENT:Use( activator, caller )
	local activebif = 0
    local activesvs = 0
    local spawnpos = self:GetPos() + Vector( 50, 0, 50 )
    for k, v in pairs(player.GetAll()) do
        if v:Team() == TEAM_CP && v:GetTeamRank() > RANK_CDT then
            activebif = activebif + 1
        end
        if v:Team() == TEAM_CP && v:GetTeamRank() >= RANK_SGT then
            activesvs = activesvs + 1
        end
    end
    if activator:Team() == TEAM_BIF && !timer.Exists("supplycachetimer") then
        activator:Notify("A supply cache raid is not active, pressing E on this entity as a B.I.F. only stops supply cache raids.")
    elseif activator:Team() == TEAM_BIF && timer.Exists("supplycachetimer") then
        for k, v in pairs(player.GetAll()) do
            v:Notify(activator:GetName() .. " has stopped an attack on the B.I.F. supply cache!")
        end
        timer.Remove("supplycachetimer")
    elseif activator:Team() == TEAM_EXPLORER && timer.Exists("supplycachecooldown") then
        activator:Notify("You cannot attack the supply cache while there is an active cooldown.")
    elseif activator:Team() == TEAM_EXPLORER && timer.Exists("supplycachetimer") then
        activator:Notify("The supply cache is already being raided, " .. timer.TimeLeft("supplycachetimer") .. " seconds remain.")
    elseif activator:Team() == TEAM_EXPLORER && !activator:HasInventoryItem("wep_c4", 1) then
        activator:Notify("You need a C4 explosive to blow open the supply cache.")
    elseif activator:Team() == TEAM_EXPLORER && !timer.Exists("supplycachetimer") && !timer.Exists("supplycachecooldown") && activebif < 6 then
        activator:Notify("There must be at least 9 B.I.F. operatives active to begin an attack on the supply cache.")
    elseif activator:Team() == TEAM_EXPLORER && !timer.Exists("supplycachetimer") && !timer.Exists("supplycachecooldown") && activebif >= 6 && activesvs < 1 then
        activator:Notify("There must be at least 1 B.I.F. supervisor active to begin an attack on the supply cache.")
    elseif activator:Team() == TEAM_EXPLORER && !timer.Exists("supplycachetimer") && !timer.Exists("supplycachecooldown") && activebif >= 6 && activesvs >= 1 then
        for k, v in pairs(player.GetAll()) do
            v:Notify(activator:GetName() .. " has launched an attack on the B.I.F. supply cache!")  
        end
        activator:Notify("You have started the detonation sequence the supply cache. Hold your position for 10 minutes.")
        self:EmitSound("ambient/alarms/alarm_citizen_loop1.wav")
        local dropchance = math.random(1, 10)
        activator:TakeInventoryItemClass("wep_c4", 1, 1)
        timer.Create("supplycachecooldown", 3600, 0, function() timer.Remove("supplycachecooldown") end)
        timer.Create("supplycachetimer", 600, 0, function()
            self:EmitSound("ambient/explosions/explode_2.wav")
            if dropchance >= 1 then    
                timer.Simple(0.3, function()
                    impulse.Inventory.SpawnItem("ammo_smg", spawnpos, 300)
                    impulse.Inventory.SpawnItem("ammo_smg", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 1 then    
                timer.Simple(0.4, function()
                    impulse.Inventory.SpawnItem("item_mixedmetal", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 1 then
                timer.Simple(0.5, function()
                    impulse.Inventory.SpawnItem("ammo_rifle", spawnpos, 300)
                    impulse.Inventory.SpawnItem("ammo_rifle", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 1 then
                timer.Simple(0.6, function()
                    impulse.Inventory.SpawnItem("wep_m3", spawnpos, 300)
                    impulse.Inventory.SpawnItem("wep_m3", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 1 then
                timer.Simple(0.7, function()
                    impulse.Inventory.SpawnItem("wep_thompson", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 1 then
                timer.Simple(0.75, function()
                    impulse.Inventory.SpawnItem("item_lightvest", spawnpos, 300)
                    impulse.Inventory.SpawnItem("item_lightvest", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 1 then
                timer.Simple(0.8, function()
                    impulse.Inventory.SpawnItem("wep_mp7", spawnpos, 300)
                end)
            end
            if dropchance >= 2 then
                timer.Simple(0.9, function()
                    impulse.Inventory.SpawnItem("ammo_rifle", spawnpos, 300)
                    impulse.Inventory.SpawnItem("ammo_rifle", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 2 then
                timer.Simple(1, function()
                    impulse.Inventory.SpawnItem("wep_python", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 3 then
                timer.Simple(1.1, function()
                    impulse.Inventory.SpawnItem("food_mre", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 3 then
                timer.Simple(1.2, function()
                    impulse.Inventory.SpawnItem("ammo_sniper", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 3 then
                timer.Simple(1.3, function()
                    impulse.Inventory.SpawnItem("wep_mp5a4", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 4 then
                timer.Simple(1.4, function()
                    impulse.Inventory.SpawnItem("drop_lr300", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 4 then
                timer.Simple(1.5, function()
                    impulse.Inventory.SpawnItem("item_heavyvest", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 5 then
                timer.Simple(1.6, function()
                    impulse.Inventory.SpawnItem("item_remotedetonator", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 5 then
                timer.Simple(1.7, function()
                    impulse.Inventory.SpawnItem("wep_spas12", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 6 then
                timer.Simple(1.8, function()
                    impulse.Inventory.SpawnItem("wep_mp7", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 6 then
                timer.Simple(1.9, function()
                    impulse.Inventory.SpawnItem("ammo_ar2", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 7 then
                timer.Simple(2, function()
                    impulse.Inventory.SpawnItem("drop_fp6", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 8 then
                timer.Simple(2.1, function()
                    impulse.Inventory.SpawnItem("wep_satchel", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 8 then
                timer.Simple(2.2, function()
                    impulse.Inventory.SpawnItem("wep_c4", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance >= 9 then
                timer.Simple(2.3, function()
                    impulse.Inventory.SpawnItem("wep_m39", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance == 10 then
                timer.Simple(2.4, function()
                    impulse.Inventory.SpawnItem("item_ied", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            if dropchance == 10 then
                timer.Simple(2.5, function()
                    impulse.Inventory.SpawnItem("wep_m249", spawnpos, 300)
                    self:EmitSound("items/ammocrate_open.wav")
                end)
            end
            
            activator:Notify("The supply cache has been opened, grab the loot while you can.")
            timer.Remove("supplycachetimer")
        end)
        for k, v in pairs(player.GetAll()) do
            if v:Team() == TEAM_CP then
                BroadcastLua( "sound.Play('buttons/button14.wav', LocalPlayer():GetPos(), 75, 100, 0.5)")
                BroadcastLua( "sound.Play('ambient/machines/thumper_shutdown1.wav', LocalPlayer():GetPos(), 75, 100, 0.5)" )
                v:SendCombineMessage("UNAUTHORIZED SUPPLY CACHE ACCESS DETECTED, ALL UNITS RESPOND.", Color(60, 0, 0))
            end
            impulse.AddCombineWaypoint("PRIORITY OBJECTIVE ", self:GetPos(), 90, 2, 9, 9, "SUPPLY CACHE")
        end
    end
end