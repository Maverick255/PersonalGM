--[[ hook.Add("PlayerDeath", "cpdropsystem", function(victim, inflictor, attacker)
    if attacker:IsPlayer() and (victim:Team() == TEAM_CP && !attacker:IsNPC()) then
        local dropchance = math.random(0, 100)
        local SpawnPos = victim:GetPos() + Vector(math.random(-50,50), math.random(-50,50), 50)
        if victim:GetTeamRank() != nil then
            if dropchance >= 10 && victim:GetTeamRank() > RANK_CDT then
                impulse.Inventory.SpawnItem("ammo_pistol", SpawnPos, 120)
            end 
            if dropchance <= 20 && victim:GetTeamRank() > RANK_CDT then
                impulse.Inventory.SpawnItem("ammo_pistol", SpawnPos, 120)
            end
            if dropchance >= 85 && victim:GetTeamRank() >= RANK_SGT then
                impulse.Inventory.SpawnItem("ammo_buckshot", SpawnPos, 120)
            end
            if dropchance <= 33 && victim:GetTeamRank() >= RANK_CPL then
                impulse.Inventory.SpawnItem("ammo_smg", SpawnPos, 120)
            end
            if dropchance >= 25 && dropchance <= 33 && victim:GetTeamRank() >= RANK_CPL then
                impulse.Inventory.SpawnItem("ammo_smg", SpawnPos, 120)
            end
            if dropchance >= 20 && dropchance <= 35 && victim:GetTeamRank() >= RANK_LCPL && victim:GetTeamClass() == CLASS_PATROL then
                impulse.Inventory.SpawnItem("drop_mp5", SpawnPos, 120)
            end
            if dropchance >= 50 && dropchance <= 60 && ((victim:GetTeamRank() >= RANK_LT && victim:GetTeamClass() == CLASS_PATROL) or victim:GetTeamClass() == CLASS_SHOCK) then
                impulse.Inventory.SpawnItem("drop_spas12", SpawnPos, 120)
            end
            if dropchance >= 75 && !victim:GetTeamClass() == CLASS_PATROL && victim:GetTeamRank() >= RANK_LT then
                impulse.Inventory.SpawnItem("drop_mp5mk2", SpawnPos, 120)
            end
            if dropchance >= 33 && victim:GetTeamRank() > RANK_CDT then
                impulse.Inventory.SpawnItem("drop_m9", SpawnPos, 120)
            end
            if dropchance >= 90 && victim:GetTeamRank() > RANK_CDT && victim:GetTeamClass() == CLASS_INVESTIGATOR then
                impulse.Inventory.SpawnItem("drop_m9", SpawnPos, 120)
            end
            if dropchance <= 25 && victim:GetTeamRank() >= RANK_CPT then
                impulse.Inventory.SpawnItem("drop_python", SpawnPos, 120)
            end
            if (dropchance <= 10 or dropchance >= 90) && victim:GetTeamRank() >= RANK_CPL then
                impulse.Inventory.SpawnItem("item_lightvest", SpawnPos, 120)
            end
            if dropchance >= 10 && victim:GetTeamRank() > RANK_CDT then
                impulse.Inventory.SpawnItem("util_steel", SpawnPos, 120)
            end
            if dropchance >= 50 && victim:GetTeamRank() > RANK_CDT then
                impulse.Inventory.SpawnItem("util_steel", SpawnPos, 120)
            end
            if (dropchance >= 10 and dropchance <= 20) and victim:GetTeamRank() > RANK_CDT then
                impulse.Inventory.SpawnItem("food_mre", SpawnPos, 120)
            end
            if dropchance <= 80 && victim:GetTeamRank() > RANK_CDT then
                impulse.Inventory.SpawnItem("util_steel", SpawnPos, 120)
            end
            if (dropchance == 19 or dropchance == 81) && victim:GetTeamRank() > RANK_OFC then
                impulse.Inventory.SpawnItem("food_limsodapop13", SpawnPos, 120)
            end
            if victim:GetTeamRank() >= RANK_CMSR && dropchance >= 90 then
                impulse.Inventory.SpawnItem("drop_fp6", SpawnPos, 120)
            end
        end
    end
end)

hook.Add("PlayerDeath", "raiderdropsystem", function(victim, inflictor, attacker)
    if victim:GetTeamRank() != nil then
        if attacker:IsPlayer() and (victim:Team() == TEAM_RAIDER && !attacker:IsNPC()) then
            local dropchance = math.random(0, 100)
            local SpawnPos = victim:GetPos() + Vector(math.random(-50,50), math.random(-50,50), 50)
            if victim:GetTeamRank() >= RANK_BOSS && dropchance >= 97 then
                impulse.Inventory.SpawnItem("drop_m249", SpawnPos, 120)
            end
            if victim:GetTeamRank() >= RANK_RDR && victim:GetTeamClass() == CLASS_MARKSMAN && dropchance <= 10 then
                impulse.Inventory.SpawnItem("drop_l96", SpawnPos, 120)
            end
            if victim:GetTeamRank() >= RANK_RDR && victim:GetTeamClass() == CLASS_ASSAULT && (dropchance >= 30 && dropchance <= 45) then
                impulse.Inventory.SpawnItem("drop_m39", SpawnPos, 120)
            end
            if victim:GetTeamRank() > RANK_TRN && victim:GetTeamClass() == CLASS_ASSAULT && (dropchance >= 66 && dropchance <= 80) then
                impulse.Inventory.SpawnItem("drop_lr300", SpawnPos, 120)
            end
            if victim:GetTeamRank() > RANK_TRN && victim:GetTeamClass() == CLASS_PILLAGER && (dropchance >= 50 && dropchance <= 60) then
                impulse.Inventory.SpawnItem("wep_molotov", SpawnPos, 120)
            end
            if victim:GetTeamRank() >= RANK_MDR && dropchance >= 75 then
                impulse.Inventory.SpawnItem("item_heavyvest", SpawnPos, 120)
            end
            if victim:GetTeamRank() > RANK_TRN && dropchance >= 30 then
                impulse.Inventory.SpawnItem("ammo_smg", SpawnPos, 120)
            end
            if victim:GetTeamRank() > RANK_TRN && dropchance >= 70 then
                impulse.Inventory.SpawnItem("ammo_smg", SpawnPos, 120)
            end
            if victim:GetTeamRank() > RANK_TRN && victim:GetTeamClass() == CLASS_ASSAULT && dropchance <= 75 then
                impulse.Inventory.SpawnItem("ammo_ar2", SpawnPos, 120)
            end
            if victim:GetTeamRank() > RANK_TRN && victim:GetTeamClass() == CLASS_ASSAULT && dropchance <= 35 then
                impulse.Inventory.SpawnItem("ammo_ar2", SpawnPos, 120)
            end
            if victim:GetTeamRank() > RANK_TRN && victim:GetTeamClass() == CLASS_BREACHER && dropchance <= 35 then
                impulse.Inventory.SpawnItem("ammo_buckshot", SpawnPos, 120)
            end
            if victim:GetTeamRank() > RANK_TRN && victim:GetTeamClass() == CLASS_MARKSMAN && dropchance >= 67 then
                impulse.Inventory.SpawnItem("ammo_sniper", SpawnPos, 120)
            end
            if victim:GetTeamRank() == RANK_BOSS then
                impulse.Inventory.SpawnItem("ammo_ar2", SpawnPos, 120)
            end
            if victim:GetTeamRank() >= RANK_RDR && dropchance <= 60 then
                impulse.Inventory.SpawnItem("util_refinedmetal", SpawnPos, 120)
            end
            if victim:GetTeamRank() >= RANK_TRN && dropchance >= 60 then
                impulse.Inventory.SpawnItem("util_refinedmetal", SpawnPos, 120)
            end
            if victim:GetTeamRank() >= RANK_ENF && dropchance <= 20 then
                impulse.Inventory.SpawnItem("util_refinedmetal", SpawnPos, 120)
            end
            if victim:GetTeamRank() >= RANK_ENF && dropchance <= 20 then
                impulse.Inventory.SpawnItem("util_refinedmetal", SpawnPos, 120)
            end
            if victim:GetTeamClass() == CLASS_PILLAGER && victim:GetTeamRank() > RANK_TRN && dropchance <= 60 then
                impulse.Inventory.SpawnItem("wep_makeshiftgrenade", SpawnPos, 120)
            end
            if victim:GetTeamRank() >= RANK_RDR && dropchance >= 25 && dropchance <= 50 then
                impulse.Inventory.SpawnItem("util_boxofgears", SpawnPos, 120)
            end
            if victim:GetTeamRank() >= RANK_RDR && dropchance >= 50 && dropchance <= 60 then
                impulse.Inventory.SpawnItem("util_plastic", SpawnPos, 120)
            end
            if victim:GetTeamRank() >= RANK_RDR && dropchance >= 90 then
                impulse.Inventory.SpawnItem("util_plastic", SpawnPos, 120)
            end
            if victim:GetTeamRank() >= RANK_RDR && dropchance == 76 then
                impulse.Inventory.SpawnItem("food_limsodapop13", SpawnPos, 120)
            end
            if victim:GetTeamClass() == CLASS_LIBERATOR && dropchance >= 75 then
                impulse.Inventory.SpawnItem("wep_m4a1", SpawnPos, 120)
            end
        end
    end
end)

hook.Add("PlayerDeath", "entitydropsystem", function(victim, inflictor, attacker)
    if attacker:IsPlayer() and (victim:Team() == TEAM_ENTITY or victim:Team() == TEAM_CULTIST) then
        if victim:GetTeamRank() != nil then
            local dropchance = math.random(0, 100)
            local SpawnPos = victim:GetPos() + Vector(math.random(-50,50), math.random(-50,50), 50)
            if victim:GetTeamClass() != nil && dropchance >= 10 then
                impulse.Inventory.SpawnItem("food_flesh", SpawnPos, 120)
            end
            if victim:GetTeamClass() != nil && dropchance >= 40 then
                impulse.Inventory.SpawnItem("food_flesh", SpawnPos, 120)
            end
            if victim:GetTeamClass() != nil && dropchance >= 70 then
                impulse.Inventory.SpawnItem("food_flesh", SpawnPos, 120)
            end
            if victim:GetTeamClass() != nil && dropchance <= 90 then
                impulse.Inventory.SpawnItem("drops_bonefragment", SpawnPos, 120)
            end
            if victim:GetTeamClass() != nil && dropchance <= 60 then
                impulse.Inventory.SpawnItem("drops_bonefragment", SpawnPos, 120)
            end
            if victim:GetTeamClass() != nil && dropchance <= 20 then
                impulse.Inventory.SpawnItem("drops_bone", SpawnPos, 120)
            end
            if victim:GetTeamClass() != nil && dropchance <= 10 then
                impulse.Inventory.SpawnItem("item_bonearmor", SpawnPos, 120)
            end
            if victim:GetTeamClass() != nil && dropchance == 91 then
                impulse.Inventory.SpawnItem("food_limsodapop1", SpawnPos, 120)
            end
            if victim:GetTeamClass() != nil && dropchance >= 33 then
                impulse.Inventory.SpawnItem("util_hides", SpawnPos, 120)
            end
            if victim:GetTeamClass() != nil && dropchance >= 90 then
                impulse.Inventory.SpawnItem("util_hides", SpawnPos, 120)
            end
            if victim:GetTeamClass() != nil && dropchance >= 70 then
                impulse.Inventory.SpawnItem("item_entityskin", SpawnPos, 120)
            end
            if victim:GetTeamClass() != nil && dropchance >= 30 then
                impulse.Inventory.SpawnItem("item_entityskin", SpawnPos, 120)
            end
            if victim:Team() != TEAM_CULTIST && dropchance >= 70 then
                impulse.Inventory.SpawnItem("wep_boneknife", SpawnPos, 120)
            end
            if victim:Team() != TEAM_CULTIST && dropchance >= 90 then
                impulse.Inventory.SpawnItem("item_cleaver", SpawnPos, 120)
            end
            if victim:Team() == TEAM_ENTITY then
                attacker:AddSkillXP("hunting", 22.5)
            end
            if victim:Team() == TEAM_ENTITY and victim:GetTeamRank() == RANK_CORRUPT and dropchance >= 80 then
                impulse.Inventory.SpawnItem("item_corruptedheart", SpawnPos, 240)
            end
            if victim:Team() == TEAM_CULTIST and victim:GetTeamRank() >= RANK_SEEKER and dropchance >= 20 then
                impulse.Inventory.SpawnItem("item_cultessence", SpawnPos, 240)
            end
        end
    end
end)

hook.Add("OnNPCKilled", "NPCDropSystem", function(npc, attacker, inflictor)
    if attacker:IsPlayer() then
        if attacker:Team() == TEAM_EXPLORER then
            local npcclass = npc:GetClass()
            local SpawnPos = npc:GetPos() + Vector(0,0,50)
            local attackername = attacker:KnownName()
            local validnpcs = {"npc_vj_gc_pack",
            "npc_vj_gc_miner_slasher",
            "npc_vj_gc_hospital_slasher",
            "npc_vj_gc_waster",
            "npc_vj_gc_uniwaster",
            "npc_vj_gc_waster2",
            "npc_vj_gc_slasher6",
            "npc_vj_gc_drag_tentacle"}
            for i = 1, 7, 1 do
                if npcclass == validnpcs[i] then
                    local chance = math.random(1,10)
                    if attacker:GetSkillLevel("hunting") < 4 then 
                        if chance >= 1 and chance <= 4 then 
                            impulse.Inventory.SpawnItem("drops_bonefragment", SpawnPos, 60)
                            print(attackername .. " has killed " .. npcclass .. ", bone fragments have dropped  [LVL 1-3 DROPS].")
                        elseif chance == 5 or chance == 6 then
                            impulse.Inventory.SpawnItem("food_flesh", SpawnPos, 60)
                            print(attackername .. " has killed " .. npcclass .. ", flesh has dropped [LVL 1-3 DROPS].")
                        elseif chance == 7 or chance == 8 then
                            impulse.Inventory.SpawnItem("drops_bonefragment", SpawnPos, 60)
                            print(attackername .. " has killed " .. npcclass .. ", bone fragments have dropped [LVL 1-3 DROPS].")
                            
                        else
                            impulse.Inventory.SpawnItem("util_hides", SpawnPos, 60)
                            print(attackername .. " has killed " .. npcclass .. ", hides have dropped [LVL 1-3 DROPS].")
                        end
                    elseif attacker:GetSkillLevel("hunting") < 8 && ply:GetSkillLevel("hunting") >= 4 then 
                        if chance >= 1 and chance <= 4 then 
                            impulse.Inventory.SpawnItem("drops_bonefragment", SpawnPos, 60)
                            impulse.Inventory.SpawnItem("drops_bonefragment", SpawnPos, 60)
                            print(attackername .. " has killed " .. npcclass .. ", bone fragments have dropped [LVL 4-7 DROPS].")
                        elseif chance == 5 or chance == 6 then
                            impulse.Inventory.SpawnItem("food_flesh", SpawnPos, 60)
                            impulse.Inventory.SpawnItem("food_flesh", SpawnPos, 60)
                            print(attackername .. " has killed " .. npcclass .. ", flesh has dropped [LVL 4-7 DROPS].")
                        elseif chance == 7 or chance == 8 then
                            impulse.Inventory.SpawnItem("drops_bonefragment", SpawnPos, 60)
                            impulse.Inventory.SpawnItem("drops_bonefragment", SpawnPos, 60)
                            print(attackername .. " has killed " .. npcclass .. ", bone fragments have dropped [LVL 4-7 DROPS].")
                        else
                            impulse.Inventory.SpawnItem("util_hides", SpawnPos, 60)
                            impulse.Inventory.SpawnItem("util_hides", SpawnPos, 60)
                            print(attackername .. " has killed " .. npcclass .. ", hides have dropped [LVL 4-7 DROPS].")
                        end
                    else
                        if chance >= 1 and chance <= 4 then 
                            impulse.Inventory.SpawnItem("drops_bonefragment", SpawnPos, 60)
                            impulse.Inventory.SpawnItem("drops_bonefragment", SpawnPos, 60)
                            impulse.Inventory.SpawnItem("drops_bonefragment", SpawnPos, 60)
                            print(attackername .. " has killed " .. npcclass .. ", bone fragments have dropped [LVL 8+ DROPS].")
                        elseif chance == 5 or chance == 6 then
                            impulse.Inventory.SpawnItem("food_flesh", SpawnPos, 60)
                            impulse.Inventory.SpawnItem("food_flesh", SpawnPos, 60)
                            impulse.Inventory.SpawnItem("food_flesh", SpawnPos, 60)
                            print(attackername .. " has killed " .. npcclass .. ", flesh has dropped [LVL 8+ DROPS].")
                        elseif chance == 7 or chance == 8 then
                            impulse.Inventory.SpawnItem("drops_bonefragment", SpawnPos, 60)
                            impulse.Inventory.SpawnItem("drops_bonefragment", SpawnPos, 60)
                            impulse.Inventory.SpawnItem("drops_bonefragment", SpawnPos, 60)
                            print(attackername .. " has killed " .. npcclass .. ", bone fragments have dropped [LVL 8+ DROPS].")
                        else
                            impulse.Inventory.SpawnItem("util_hides", SpawnPos, 60)
                            impulse.Inventory.SpawnItem("util_hides", SpawnPos, 60)
                            impulse.Inventory.SpawnItem("util_hides", SpawnPos, 60)
                            print(attackername .. " has killed " .. npcclass .. ", hides have dropped [LVL 8+ DROPS].")
                        end
                    end
                    attacker:AddSkillXP("hunting", 7.5)
                end
            end
        end
    end
end)
]]