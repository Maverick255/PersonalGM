-- Put your Lua here
util.AddNetworkString("TeamSoundPlay")
util.AddNetworkString("Play3DSoundForAll")
util.AddNetworkString("ration_announce")
util.AddNetworkString("trainspawnration")
util.AddNetworkString("seudolaundry")
util.AddNetworkString("seudoration")
util.AddNetworkString("UpdateDrunkState")
util.AddNetworkString("trainspawnammo")

local PLAYER = FindMetaTable("Player")

function PLAYER:SetDrunk(state)
    self:SetNWBool("IsDrunk", state)
    self.isDrunk = state
end

function PLAYER:IsDrunk()
    return self:GetNWBool("IsDrunk", false) or self.isDrunk == true
end

if SERVER then
else
    net.Receive("UpdateDrunkState", function()
        local ply = net.ReadEntity()
        local state = net.ReadBool()
        ply.isDrunk = state
    end)
end

function PlayClientSoundForTeam(teamID, soundPath)
    for _, ply in ipairs(team.GetPlayers(teamID)) do
        net.Start("TeamSoundPlay")
        net.WriteString(soundPath)
        net.Send(ply)
    end
end

hook.Add("PlayerInitialSpawn", "retardfix", function(ply)
    timer.Simple(2, function()
        ply:SetRunSpeed(220)
        ply:SetWalkSpeed(110)
        ply:SetHunger(25)
    end)
end)

hook.Add("PlayerSpawn", "deathtimer", function(ply)
    ply.oldTeam = ply:Team()
    ply.endTime = os.time() + 180
    if ply.UsedEnrichedVortessence then
        ply.UsedEnrichedVortessence = false
        local normalcol = Color(255, 255, 255, 255)
        ply:SetColor(normalcol)
    elseif ply.UsedVortessence then
        ply.UsedVortessence = false
        local normalcol = Color(255, 255, 255, 255)
        ply:SetColor(normalcol)
    end
end)

hook.Add("CanPlayerChangeTeam", "deathtimer2", function(ply, newTeam)
    if newTeam == ply.oldTeam then
        if ply.endTime > os.time() then
            ply:Notify("You've recently died on this team. Please wait " .. string.NiceTime(ply.endTime - os.time()) .. ".")
            return false
        end
    end
end)

hook.Add("OnPhysgunPickup", "letterfix", function(ply, ent)
    if ent:GetClass() == "impulse_letter" then
        ent:SetCollisionGroup(COLLISION_GROUP_WORLD)
    end
end)

hook.Add("PlayerDeath", "dropsystem", function(victim, inflictor, attacker)
    local pos = victim:GetPos() + Vector(0, 0, 20)
    local chance = math.random(1, 100)
    if IsValid(attacker) and attacker:IsPlayer() then
        if victim:Team() == TEAM_OTA then
            if chance > 5 then
                impulse.Inventory.SpawnItem("util_combinescrap", pos)
            end
            if victim:GetTeamClass() == CLASS_ECHO then
                if victim:GetTeamRank() == RANK_OWS then
                    if chance > 60 then impulse.Inventory.SpawnItem("scrap_mp7", pos) end
                    if chance > 25 then impulse.Inventory.SpawnItem("ammo_smg", pos) end
                    if chance > 55 then impulse.Inventory.SpawnItem("item_healthvial", pos) end
                    if chance < 15 then impulse.Inventory.SpawnItem("util_electronics", pos) end
                    if chance > 90 then impulse.Inventory.SpawnItem("wep_smg", pos) end
                    if chance >= 70 then impulse.Inventory.SpawnItem("util_refinedmetalplate", pos) end
                    if chance >= 30 and chance <= 60 then impulse.Inventory.SpawnItem("util_metalplate", pos) end
                    impulse.Inventory.SpawnItem("util_pipe", pos)
                    impulse.Inventory.SpawnItem("util_metalplate", pos)
                elseif victim:GetTeamRank() == RANK_EOW then
                    if chance > 20 then impulse.Inventory.SpawnItem("scrap_ar2", pos) end
                    if chance < 15 then
                        impulse.Inventory.SpawnItem("util_electronics", pos)
                        impulse.Inventory.SpawnItem("util_refinedmetalplate", pos)
                        impulse.Inventory.SpawnItem("util_metalplate", pos)
                    end
                    if chance > 25 then impulse.Inventory.SpawnItem("item_healthvial", pos) end
                    if chance > 55 then impulse.Inventory.SpawnItem("util_electronics", pos) end
                    if chance >= 95 then impulse.Inventory.SpawnItem("wep_ar2", pos) end
                    if chance >= 50 then impulse.Inventory.SpawnItem("item_healthvial", pos) end
                    if chance >= 30 and chance <= 60 then impulse.Inventory.SpawnItem("ammo_ar2", pos) end
                    impulse.Inventory.SpawnItem("util_refinedmetalplate", pos)
                    impulse.Inventory.SpawnItem("util_electronics", pos)
                    impulse.Inventory.SpawnItem("util_metalplate", pos)
                    impulse.Inventory.SpawnItem("ammo_ar2", pos)
                end
            elseif victim:GetTeamRank() == RANK_LDR then
                if chance > 20 then impulse.Inventory.SpawnItem("scrap_ar2", pos) end
                if chance < 15 then
                    impulse.Inventory.SpawnItem("util_electronics", pos)
                    impulse.Inventory.SpawnItem("util_refinedmetalplate", pos)
                    impulse.Inventory.SpawnItem("util_metalplate", pos)
                end
                if chance > 25 then impulse.Inventory.SpawnItem("item_healthvial", pos) end
                if chance > 55 then impulse.Inventory.SpawnItem("util_electronics", pos) end
                if chance >= 95 then impulse.Inventory.SpawnItem("wep_ar2", pos) end
                if chance >= 50 then impulse.Inventory.SpawnItem("item_healthvial", pos) end
                if chance >= 30 and chance <= 60 then impulse.Inventory.SpawnItem("ammo_ar2", pos) end
                impulse.Inventory.SpawnItem("util_refinedmetalplate", pos)
                impulse.Inventory.SpawnItem("util_electronics", pos)
                impulse.Inventory.SpawnItem("util_metalplate", pos)
                impulse.Inventory.SpawnItem("ammo_smg", pos)
            elseif victim:GetTeamClass() == CLASS_MACE then
                if victim:GetTeamRank() == RANK_OWS then
                    if chance > 60 then impulse.Inventory.SpawnItem("scrap_shotgun", pos) end
                    if chance > 25 then impulse.Inventory.SpawnItem("ammo_buckshot", pos) end
                    if chance > 55 then impulse.Inventory.SpawnItem("item_healthvial", pos) end
                    if chance < 15 then impulse.Inventory.SpawnItem("util_electronics", pos) end
                    if chance > 90 then impulse.Inventory.SpawnItem("wep_buckshot", pos) end
                    if chance >= 70 then impulse.Inventory.SpawnItem("util_refinedmetalplate", pos) end
                    if chance >= 30 and chance <= 60 then impulse.Inventory.SpawnItem("util_metalplate", pos) end
                    impulse.Inventory.SpawnItem("util_pipe", pos)
                    impulse.Inventory.SpawnItem("util_metalplate", pos)
                    impulse.Inventory.SpawnItem("util_metalplate", pos)
                elseif victim:GetTeamRank() >= RANK_EOW then
                    if chance > 20 then impulse.Inventory.SpawnItem("scrap_shotgun", pos) end
                    if chance < 15 then
                        impulse.Inventory.SpawnItem("util_electronics", pos)
                        impulse.Inventory.SpawnItem("util_refinedmetalplate", pos)
                        impulse.Inventory.SpawnItem("util_metalplate", pos)
                    end
                    if chance > 25 then impulse.Inventory.SpawnItem("item_healthvial", pos) end
                    if chance > 55 then impulse.Inventory.SpawnItem("util_electronics", pos) end
                    if chance >= 95 then impulse.Inventory.SpawnItem("scrap_shotgun", pos) end
                    if chance >= 50 then impulse.Inventory.SpawnItem("item_healthvial", pos) end
                    if chance >= 30 and chance <= 60 then impulse.Inventory.SpawnItem("ammo_buckshot", pos) end
                    impulse.Inventory.SpawnItem("util_refinedmetalplate", pos)
                    impulse.Inventory.SpawnItem("util_electronics", pos)
                    impulse.Inventory.SpawnItem("util_metalplate", pos)
                    impulse.Inventory.SpawnItem("ammo_buckshot", pos)
                end
            end
        elseif victim:Team() == TEAM_CP then
            if chance > 5 then impulse.Inventory.SpawnItem("util_combinescrap", pos) end
            if victim:GetTeamRank() < RANK_I3 then
                if chance > 50 then impulse.Inventory.SpawnItem("scrap_pistol", pos) end
                if chance > 20 then impulse.Inventory.SpawnItem("ammo_pistol", pos) end
                if chance > 80 then impulse.Inventory.SpawnItem("ammo_pistol", pos) end
                if chance < 50 then impulse.Inventory.SpawnItem("util_pipe", pos) end
            elseif victim:GetTeamClass() == CLASS_UNION then
                if victim:GetTeamRank() >= RANK_DCO then
                    if chance > 90 then impulse.Inventory.SpawnItem("scrap_357", pos) end
                    if chance < 50 then impulse.Inventory.SpawnItem("wep_smg", pos) end
                    if chance < 20 then impulse.Inventory.SpawnItem("ammo_buckshot", pos)
                    elseif chance > 80 then impulse.Inventory.SpawnItem("ammo_357", pos)
                    else impulse.Inventory.SpawnItem("ammo_smg", pos) end
                elseif victim:GetTeamRank() >= RANK_OFC then
                    if chance > 60 then impulse.Inventory.SpawnItem("scrap_shotgun", pos) end
                elseif victim:GetTeamRank() >= RANK_I2 then
                    if chance < 30 then impulse.Inventory.SpawnItem("scrap_mp7", pos) end
                end
                if chance > 20 then impulse.Inventory.SpawnItem("scrap_pistol", pos) end
                if chance >= 10 then impulse.Inventory.SpawnItem("util_pipe", pos) end
                if chance > 50 then impulse.Inventory.SpawnItem("ammo_smg", pos) end
                impulse.Inventory.SpawnItem("util_metalplate", pos)
            elseif victim:GetTeamClass() == CLASS_HELix then
                if victim:GetTeamRank() >= RANK_DCO then
                    if chance > 90 then impulse.Inventory.SpawnItem("scrap_357", pos) end
                    if chance < 50 then impulse.Inventory.SpawnItem("wep_smg", pos) end
                    if chance < 20 then impulse.Inventory.SpawnItem("ammo_buckshot", pos)
                    elseif chance > 80 then impulse.Inventory.SpawnItem("ammo_357", pos)
                    else impulse.Inventory.SpawnItem("ammo_smg", pos) end
                end
                if victim:GetTeamRank() >= RANK_I1 and chance <= 20 then
                    impulse.Inventory.SpawnItem("scrap_mp7", pos)
                end
                if chance > 20 then impulse.Inventory.SpawnItem("scrap_pistol", pos) end
                if chance >= 10 then impulse.Inventory.SpawnItem("util_pipe", pos) end
                if chance >= 90 then impulse.Inventory.SpawnItem("item_morphine", pos) end
                if chance <= 5 then impulse.Inventory.SpawnItem("item_stimshot", pos) end
                if chance > 50 then impulse.Inventory.SpawnItem("ammo_smg", pos)
                else impulse.Inventory.SpawnItem("ammo_pistol", pos) end
                impulse.Inventory.SpawnItem("util_metalplate", pos)
            elseif victim:GetTeamClass() == CLASS_GRID then
                if victim:GetTeamRank() >= RANK_DCO then
                    if chance > 90 then impulse.Inventory.SpawnItem("scrap_357", pos) end
                    if chance < 50 then impulse.Inventory.SpawnItem("wep_smg", pos) end
                    if chance < 20 then impulse.Inventory.SpawnItem("ammo_buckshot", pos)
                    elseif chance > 80 then impulse.Inventory.SpawnItem("ammo_357", pos)
                    else impulse.Inventory.SpawnItem("ammo_smg", pos) end
                end
                if victim:GetTeamRank() >= RANK_I2 and chance <= 5 then
                    impulse.Inventory.SpawnItem("util_combinescrap", pos)
                end
                if chance <= 90 then impulse.Inventory.SpawnItem("ammo_smg", pos) end
                if chance >= 50 then impulse.Inventory.SpawnItem("ammo_smg", pos) end
                if chance <= 15 then impulse.Inventory.SpawnItem("ammo_buckshot", pos) end
                if chance > 50 then impulse.Inventory.SpawnItem("util_metalplate", pos) end
                if chance >= 80 then impulse.Inventory.SpawnItem("item_healthvial", pos) end
                if victim:GetTeamRank() >= RANK_SQL and chance < 30 then
                    impulse.Inventory.SpawnItem("scrap_shotgun", pos)
                elseif chance >= 80 then
                    impulse.Inventory.SpawnItem("scrap_pistol", pos)
                else
                    impulse.Inventory.SpawnItem("scrap_mp7", pos)
                end
                impulse.Inventory.SpawnItem("util_pipe", pos)
            elseif victim:GetTeamClass() == CLASS_SWORD then
                if victim:GetTeamRank() >= RANK_DCO then
                    if chance > 90 then impulse.Inventory.SpawnItem("scrap_357", pos) end
                    if chance < 50 then impulse.Inventory.SpawnItem("wep_mp7_V", pos) end
                    if chance < 20 then impulse.Inventory.SpawnItem("ammo_smg", pos)
                    elseif chance > 80 then impulse.Inventory.SpawnItem("ammo_357", pos)
                    else impulse.Inventory.SpawnItem("ammo_smg", pos) end
                end
                if chance >= 60 and chance <= 70 then impulse.Inventory.SpawnItem("scrap_mp7_V", pos) end
                if chance < 50 then impulse.Inventory.SpawnItem("scrap_shotgun", pos) end
                if chance > 10 then impulse.Inventory.SpawnItem("ammo_smg", pos) end
                if chance > 80 then impulse.Inventory.SpawnItem("ammo_smg", pos) end
                if chance <= 10 then impulse.Inventory.SpawnItem("util_electronics", pos) end
                if chance <= 80 then impulse.Inventory.SpawnItem("util_pipe", pos) end
                impulse.Inventory.SpawnItem("util_refinedmetalplate", pos)
            end
        end
    end
end)

hook.Add("EntityTakeDamage", "vehicledmgbuffs", function(target, dmginfo)
    if (target:IsVehicle() or target:GetModel() == "models/hunter.mdl") and dmginfo:IsExplosionDamage() then
        if dmginfo:GetAttacker():GetActiveWeapon():GetClass() != "ls_vort" and dmginfo:GetAttacker():GetActiveWeapon():GetClass() != "weapon_braaains" then
            dmginfo:ScaleDamage(10)
        else
            dmginfo:ScaleDamage(2)
        end
    elseif (target:IsVehicle() or target:GetModel() == "models/hunter.mdl") and dmginfo:GetAttacker():GetActiveWeapon():GetClass() == "ls_ptrs" then
        dmginfo:AddDamage(810)
    end
end)

local rationsAnnounced = false

net.Receive("rationterm", function(len, ply)
    if not IsValid(ply) or timer.Exists("rationclosetime") then return end
    if rationsAnnounced then return end
    rationsAnnounced = true
    for _, v in ipairs(player.GetAll()) do
        net.Start("ration_announce")
        net.WriteString("[OVERWATCH] Attention, City-17, rations are now available for: 10 CYCLES.")
        net.Send(v)
    end
    for _, v in ipairs(player.GetAll()) do
        v:SetSyncVar(SYNC_RATION, 0, -25)
    end
    for _, dispenser in ipairs(ents.FindByClass("impulse_hl2rp_rationmachine")) do
        dispenser.RationsOpen = true
        dispenser.RationCloseTime = CurTime() + 600
        timer.Create("ration_close_" .. dispenser:EntIndex(), 600, 1, function()
            if IsValid(dispenser) then
                dispenser.RationsOpen = false
                for _, v in ipairs(player.GetAll()) do
                    net.Start("ration_announce")
                    net.WriteString("[OVERWATCH] Attention, City-17, rations are now closed.")
                    net.Send(v)
                end
            end
        end)
    end
end)

TRAIN_LAST_SPAWN = TRAIN_LAST_SPAWN or 0
TRAIN_ACTIVE = TRAIN_ACTIVE or false
local TRAIN_COOLDOWN = 10
local TRAIN_ENTITY_CLASS = "federal_trainammo"

net.Receive("trainspawnammo", function(_, ply)
    if not TEAM_CP or #team.GetPlayers(TEAM_CP) <= 4 then
        if IsValid(ply) then
            ply:Notify("Cannot call train: no Combine units online.")
        end
        return
    end
    if CurTime() - TRAIN_LAST_SPAWN < TRAIN_COOLDOWN then
        if IsValid(ply) then
            local remaining = TRAIN_COOLDOWN - (CurTime() - TRAIN_LAST_SPAWN)
            ply:Notify("Train is on cooldown: " .. math.ceil(remaining) .. "s")
        end
        return
    end
    if TRAIN_ACTIVE then
        if IsValid(ply) then
            ply:Notify("Train is already active or preparing to arrive.")
        end
        return
    end
    local requester = IsValid(ply) and ply:Nick() or "Console"
    TRAIN_ACTIVE = true
    TRAIN_LAST_SPAWN = CurTime()
    local cps = team.GetPlayers(TEAM_CP)
    for _, cp in ipairs(cps) do
        cp:EmitSound("npc/overwatch/radiovoice/attention.wav")
        cp:SendCombineMessage("INCOMING TRANSMISSION FROM DISPATCH...", Color(255, 50, 0))
    end
    timer.Simple(600, function()
        if not TRAIN_ACTIVE then return end
        local train = ents.Create(TRAIN_ENTITY_CLASS)
        if not IsValid(train) then
            TRAIN_ACTIVE = false
            return
        end
        train:Spawn()
        train:SetAngles(Angle(-3.224, -0.0493, 0))
        TRAIN_ACTIVE = false
    end)
end)