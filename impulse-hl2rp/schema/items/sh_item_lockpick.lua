local ITEM = {}

ITEM.UniqueID = "item_lockpick"
ITEM.Name = "Lockpick"
ITEM.Desc = "Can be used to bypass the locks of most doors, with some skill. Can also be used to raid Combine trains."
ITEM.Category = "Tools"
ITEM.Model = Model("models/weapons/w_crowbar.mdl")
ITEM.FOV = 16.568767908309
ITEM.CamPos = Vector(-17.191976547241, 16.618911743164, 100)
ITEM.Weight = 0.5

ITEM.Droppable = true
ITEM.DropOnDeath = false

ITEM.Illegal = true
ITEM.CanStack = true

ITEM.UseName = "Use"
ITEM.UseWorkBarTime = 6
ITEM.UseWorkBarName = "Lockpicking..."
ITEM.UseWorkBarFreeze = true
ITEM.UseWorkBarSound = "weapons/357/357_reload1.wav"

function ITEM:OnUse(ply, door)
    if not IsValid(ply) or not IsValid(door) then
        return false
    end
    
    local chance = math.random(1, 100)
    local skill = (ply.GetSkillLevel and ply:GetSkillLevel("lockpick")) or 0
    local id = (door.GetCreationID and door:GetCreationID()) or tostring(door:EntIndex())
    local duration = 45

    -- Handle train entities
    if door:GetClass() == "federal_trainration" or door:GetClass() == "federal_trainammo" or door:GetClass() == "federal_trainlaundry" then
        if not timer.Exists("trainlockcooldown") then
            if GetPlayerCount() >= 10 and GetCombineCount() >= 5 then
                -- Alert Combine forces
                for v,k in pairs(team.GetPlayers(TEAM_CP)) do
                    timer.Simple(0.5, function()
                        if IsValid(k) then
                            k:EmitSound("npc/overwatch/radiovoice/attention.wav")
                            k:SendCombineMessage("INCOMING TRANSMISSION FROM DISPATCH...", Color(255, 50, 0))
                        end
                    end)
                    timer.Simple(2, function()
                        if IsValid(k) then
                            k:SendCombineMessage("ATTENTION: A COMBINE TRAIN IS BEING TAMPERED WITH", Color(255, 50, 0))
                            k:EmitSound("npc/overwatch/radiovoice/restrictedincursioninprogress.wav")
                        end
                    end)
                end

                ply:Notify("You have lockpicked the train.")
                door:EmitSound("ambient/alarms/alarm_citizen_loop1.wav")

                -- Mark train as raided
                door.IsRaided = true
                SetGlobalBool("TRAIN_RAIDED", true)

                timer.Create(id .. "trainpick", duration, 1, function()
                    -- Timer completion logic can go here
                end)

                timer.Create("trainration" .. id, duration + 0.5, 1, function()
                    if IsValid(door) then
                        local spawnPos = door:GetPos() + Vector(-40, -70, 0)
                        
                        if door:GetClass() == "federal_trainration" then
                            -- Spawn health vials for ration train
                            for i = 1, 20 do
                                impulse.Inventory.SpawnItem("item_healthvial", spawnPos)
                            end
                        elseif door:GetClass() == "federal_trainlaundry" then
                            -- Spawn ceramic plates for laundry train
                            for i = 1, 4 do
                                impulse.Inventory.SpawnItem("util_ceramicplate", spawnPos)
                            end
                        elseif door:GetClass() == "federal_trainammo" then
                            -- Spawn gunpowder for ammo train
                            for i = 1, 30 do
                                impulse.Inventory.SpawnItem("util_gunpowder", spawnPos)
                            end
                        end
                        
                        -- Stop the train alarm
                        door:StopSound("ambient/alarms/alarm_citizen_loop1.wav")
                    end
                end)

                timer.Create("trainlockcooldown", 6, 1, function()
                    -- Cooldown timer
                end)
                
                return true
            else
                ply:Notify("There must be at least 10 players and 5 Combine online to start a train raid.")
                return false
            end
        else
            ply:Notify("Train lockpicking is on cooldown.")
            return false
        end
    else
        -- Handle regular doors
        local successChance = 75 + ((skill * 2) * 1.4)
        
        if chance <= successChance then
            if door.SetLocked then
                door:SetLocked(false)
            --elseif door.SetNoDraw then
            --    door:SetNoDraw(true)
            --    door:SetSolid(SOLID_NONE)
            end
			
			door:DoorUnlock()
            
            ply:EmitSound("weapons/357/357_reload4.wav") 
            ply:Notify("Successfully picked the lock!")
            
            if ply.AddSkillXP then
                ply:AddSkillXP("lockpick", math.random(25, 45))
            end
			
			if door:IsPlayer() then
				if door:Team() == TEAM_VORT and not door:GetTeamClass() then
					door:SetTeamClass(CLASS_FREE)
					door:Notify(ply:Nick().." has freed you from your shackles.")
				end
			end
            
            return false
        else
            ply:EmitSound("weapons/357/357_reload3.wav")
            ply:Notify("The lockpick broke.")
            
            if ply.AddSkillXP then
                ply:AddSkillXP("lockpick", math.random(45, 65))
            end
            
            return true 
        end
    end
end

function ITEM:ShouldTraceUse(ply, ent)
    -- Allow use on train entities
    if ent:GetClass() == "federal_trainration" or ent:GetClass() == "federal_trainammo" or ent:GetClass() == "federal_trainlaundry" then
        return true
    end
    
    -- Allow use on prop doors
    if ent:IsPropDoor() then
        return true
    end
    
    -- Allow use on arrested players
    if ent:IsPlayer() and ent:GetSyncVar(SYNC_ARRESTED, false) then
        return true
    end

    -- Allow use on vortigaunts
    if ent:IsPlayer() and ent:GetModel() == "models/vortigaunt_slave.mdl" then
        return true
    end

    -- Check if it's a valid door
    if not ent:IsDoor() then
        return false
    end

    local group = ent:GetSyncVar(SYNC_DOOR_GROUP, nil)

    if not ent:GetSyncVar(SYNC_DOOR_BUYABLE, true) and not group then
        return false
    end 

    if (group == 1 or group == 2) then
        if ent:GetClass() == "func_door" then
            return false
        else
            return true
        end
    elseif SERVER and (not ent:GetSyncVar(SYNC_DOOR_BUYABLE, true) and not ent.IsApartmentDoor) then
        return false
    end

    return true
end

impulse.RegisterItem(ITEM)