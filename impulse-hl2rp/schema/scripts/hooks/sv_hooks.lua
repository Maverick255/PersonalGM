function SCHEMA:ChatClassMessageSend(classID, message, sender)
	if not impulse.Voice.ChatTypes[classID] then
		return
	end
	
	for _, definition in ipairs(impulse.Voice.GetClass(sender)) do
		local sounds, message = impulse.Voice.GetVoiceList(definition.class, message)

		if (sounds) then
			local volume = 80

			if classID == 7 then -- whisper
				volume = 60
			elseif classID == 6 then -- yell
				volume = 150
			end
			
			if (definition.onModify) then
				if (definition.onModify(sender, sounds, classID, message) == false) then
					continue
				end
			end

			if (definition.isGlobal) then
				netstream.Start(nil, "voicePlay", sounds, volume)
			else
				netstream.Start(nil, "voicePlay", sounds, volume, sender:EntIndex())

				if classID == 8 then -- radio
					for v,k in pairs(player.GetAll()) do
						if k:IsCP() and k != client then
							netstream.Start(k, "voicePlay", sounds, volume * 0.5)
						end
					end
				end
			end

			return message
		end
	end
end

function SCHEMA:PlayerSpawn(ply)
	ply.NextStorage = 0
end

function SCHEMA:OnPlayerChangedTeam(ply, oldTeam, newTeam)
	if (oldTeam == TEAM_CP or oldTeam == TEAM_OTA) and (newTeam != TEAM_CP or newTeam != TEAM_OTA) then
		ply:SetRPName(ply:GetSavedRPName())
	end
end


local nextThink = 0
function SCHEMA:Think()
	if nextThink > CurTime() then return end

	for v,k in pairs(player.GetAll()) do
		if k.NextRation and not k.RationNotified and k.NextRation < CurTime() then
			k:Notify("Your ration is now ready to be collected at the ration distribution center.")
			k:SurfacePlaySound("buttons/blip1.wav")
			k.RationNotified = true
		end
	end

	nextThink = CurTime() + 2
end

local rationSave = {}
function SCHEMA:PlayerInitialSpawn(ply)
	if rationSave[ply:SteamID()] then
		ply.NextRation = CurTime() + rationSave[ply:SteamID()]
	else
		ply.NextRation = CurTime() + 300
	end
end

function SCHEMA:PlayerDisconnected(ply)
	if ply.NextRation then
		rationSave[ply:SteamID()] = math.Clamp(ply.NextRation - CurTime(), 120, impulse.Config.RationTime)
	end
end

function SCHEMA:CanPlayerChangeTeam(ply, newTeam)
	if impulse.Teams.Data[newTeam].cp and ply.impulseData and ply.impulseData.CombineBan then
		local endTime = ply.impulseData.CombineBan
		local curTime = os.time()

		if endTime > curTime then
			ply:Notify("You can not become this team as you have an active combine ban that will remain for "..string.NiceTime(endTime - curTime)..".")
			return false
		else
			ply.impulseData.CombineBan = nil -- garbage cleanup
			ply:SaveData()
		end
	end
end


--local dealerSavePos
--local dealerSaveAng

-- hook.Add("PostCleanupMap", "impulseHL2RPPostClean", function()
-- 	if not impulse_DealerNPC or not IsValid(impulse_DealerNPC) then
-- 		if dealerSavePos then
-- 			impulse_DealerNPC = ents.Create("impulse_hl2rp_dealer")
-- 			impulse_DealerNPC:SetPos(dealerSavePos)
-- 			impulse_DealerNPC:SetAngles(dealerSaveAng)
-- 			impulse_DealerNPC:Spawn()
-- 		else
-- 			impulse_DealerNPC = ents.Create("impulse_hl2rp_dealer")
-- 			impulse_DealerNPC:MoveToNextPosition()
-- 			impulse_DealerNPC:Spawn()
-- 		end
-- 	end
-- end)

-- hook.Add("PreCleanupMap", "impulseHL2RPPreClean", function()
-- 	if impulse_DealerNPC and IsValid(impulse_DealerNPC) then
-- 		dealerSavePos = impulse_DealerNPC:GetPos()
-- 		dealerSaveAng = impulse_DealerNPC:GetAngles()
-- 	end
-- end)

function SCHEMA:DoInventorySearch(searcher, searchee)
	if searcher:Team() == TEAM_CP then
		searcher:ForceSequence("spreadwall")
	end
end

function SCHEMA:ChatStateChanged(ply, oldState, newState)
	if (ply.CPBeepCooldown or 0) > CurTime() then
		return
	end

	if ply:GetNoDraw() or not ply:Alive() then
		return
	end

	if ply:Team() == TEAM_CP then
		if newState then
			ply:EmitSound("NPC_MetroPolice.Radio.On")
		else
			ply:EmitSound("NPC_MetroPolice.Radio.Off")
		end

		ply.CPBeepCooldown = CurTime() + 1
	elseif ply:Team() == TEAM_OTA then
		if newState then
			ply:EmitSound("npc/combine_soldier/vo/on"..math.random(1, 2)..".wav")
		else
			ply:EmitSound("npc/combine_soldier/vo/off"..math.random(1, 3)..".wav")
		end
	end
end

function SCHEMA:PlayerDeath(ply)
	ply.lastDeath = CurTime()
	if ply:GetSyncVar(SYNC_DISPATCH_BOL, nil) then
		ply:RemoveDispatchBOL()
	end
end

function SCHEMA:CalculateMeleeDamage(ply, dmg, ent)
	if ent:IsPlayer() and ent.HasRiotHelmet then -- if has riot helmet
		return dmg * 0.5
	end
end

function SCHEMA:ScalePlayerDamage(ply, hitgroup, dmginfo)
	if hitgroup == HITGROUP_HEAD then
		dmginfo:ScaleDamage(1.5)
	end
	
	if ply:GetBodygroup(1) == 6 and (hitgroup == HITGROUP_CHEST or hitgroup == HITGROUP_STOMACH) then 
		dmginfo:ScaleDamage(0.9)
		-- Checks if player is wearing rebel suit, then subtracts damage
	end
end

function SCHEMA:PlayerUnRestrain(ply)
	ply:GiveInventoryItem("item_ziptie", 1, true)
end

local DONT_DROP = {
	["impulse_hands"] = true,
	["weapon_physgun"] = true,
	["gmod_tool"] = true
}

-- Repeats for things that should be more common
local OTA_DROPS = {
	"ammo_smg",
	"ammo_smg",
	"ammo_pistol",
	"ammo_pistol",
	"util_refinedmetal",
	"util_metalplate",
	"util_metalplate",
	"util_metalplate",
	"util_pipe",
	"util_electronics"
}

--[[function SCHEMA:PlayerDropDeathItems(ply, killer, pos, dropped, inv)
	if ply:Team() == TEAM_CP or ply:Team() == TEAM_OTA then
		if killer == Entity(0) then
			return
		end

		if killer == ply then
			return
		end

		if not ply:GetTeamClass() then
			return
		end

		local ran = math.random(1, 100)
		local weps = {}
		local drop

		for v,k in pairs(inv) do
			if not k.restricted then
				continue
			end

			local itemclass = impulse.Inventory.ClassToNetID(k.class)
			local item = impulse.Inventory.Items[itemclass]

			if impulse.Scrap then-- disabled for some public playtests as this is in development
				if item.ScrapClass then
					table.insert(weps, item.ScrapClass) -- Weapons have scrap class property with the scrapping systems
				end
			elseif item.DropOnDeathIfRestricted and item.Category and item.Category == "Weapons" then
				table.insert(weps, k.class)
			end
		end

		if ply.ConfiscatedItems then
			for v,k in ipairs(ply.ConfiscatedItems) do
				impulse.Inventory.SpawnItem(k.class, pos, ply, impulse.Config.BodyDeSpawnTime)
			end
			ply.ConfiscatedItems = {}
		end

		if impulse.Scrap then

			if ply:Team() == TEAM_OTA and ran >= 92 then
				impulse.Inventory.SpawnItem("util_ruinedotavest", pos, ply, impulse.Config.BodyDeSpawnTime)
			end

			-- OTA give a LOT more drops
			if ply:Team() == TEAM_OTA and ply:GetTeamClass() != nil then
				for i = 1, math.random(2,5) do
					local drop = table.Random(OTA_DROPS)
					impulse.Inventory.SpawnItem(drop, pos, ply, impulse.Config.BodyDeSpawnTime)
				end
			end

			if ran >= 60 and #weps > 0 then
				drop = weps[math.random(1, #weps)]
			elseif ran >= 45 then
				drop = "ammo_smg"
			else
				drop = "util_combinescrap"
			end

			if drop then
				impulse.Inventory.SpawnItem(drop, pos, ply, impulse.Config.BodyDeSpawnTime)
			end

		else

			if ply:Team() == TEAM_OTA and ran >= 92 then
				drop = "util_ruinedotavest"
			elseif ran >= 75 and #weps > 0 then
				drop = weps[math.random(1, #weps)]
			elseif ran >= 55 then
				drop = "ammo_smg"
			else
				drop = "util_combinescrap"
			end

			if drop then
				impulse.Inventory.SpawnItem(drop, pos, ply, impulse.Config.BodyDeSpawnTime)
			end
		end
	end
end]]

function SCHEMA:PlayerCanEquipItem(ply, itemclass, item)
	if ply:Team() == TEAM_VORT then
		return false
	end
end

function SCHEMA:ContainerPasscodeSet(ply, container)
	if ply:HasInventoryItem("item_padlock") then
		ply:TakeInventoryItemClass("item_padlock")
	end
end

function SCHEMA:CanStoreItem(ply, container, itemclass, from)
	if from != 1 then
		return
	end

	if container:GetClass() == "impulse_storage_public" then
		return true
	end

	if not container.impulseSaveKeyValue or not container.impulseSaveKeyValue["MasterDoor"] then
		local can = impulse.Dispatch.GetCityCode() < CODE_JW

		if not can then
			ply:Notify("Items can not be stored here when Judgement Waiver is active.")
		end

		return can
	end
end

function SCHEMA:PlayerJailed(ply)
	if ply:Team() == TEAM_VORT and ply:GetModel() == "models/vortigaunt.mdl" then
		ply:SetModel("models/vortigaunt_slave.mdl")
	end

	if ply:GetSyncVar(SYNC_DISPATCH_BOL, nil) then
		ply:RemoveDispatchBOL()
	end
end

function SCHEMA:PlayerShouldGetHungry(ply)
	return ply.Team(ply) != TEAM_OTA and ply.Team(ply) != TEAM_ZOMBIE
end

function SCHEMA:PlayerRagdollPreSpawn(rag, dier, killer)
	if IsValid(killer) and killer:IsPlayer() and killer.HasFaceCover then -- has facewrap
		rag.NoBodycamID = true -- no bdycam
	end
end

function SCHEMA:PlayerShouldBreakLegs(ply)
	return ply:Team() != TEAM_OTA and ply:Team() != TEAM_ZOMBIE
end

function SCHEMA:PlayerShouldTakeDamage(ply, att)
	if not att:IsPlayer() then
		return
	end
	
	if IsValid(ply.activeManhack) and ply:IsCP() then
		if not IsValid(ply.activeManhack.mainTarget) or not ply.activeManhack.mainTarget:Alive() then
			ply.activeManhack.mainTarget = att
		end
	end

	if IsValid(att.activeManhack) and att:IsCP() then
		if not IsValid(att.activeManhack.mainTarget) or not att.activeManhack.mainTarget:Alive() then
			att.activeManhack.mainTarget = ply
		end
	end
end

-- PLAYER hook
meta.__DefaultGetHandsModel = meta.__DefaultGetHandsModel or meta.GetHandsModel
meta.GetHandsModel = function(self)

end

-- New c_hands model in 1.10 content pack.
function SCHEMA:PlayerSetHandsModel(ply,hands)
	if ply:Team() == TEAM_CITIZEN or ply:Team() == TEAM_CWU then
		local simplemodel = player_manager.TranslateToPlayerModelName( ply:GetModel() )
		local info = player_manager.TranslatePlayerHands( simplemodel )
		if ( info ) then
			hands:SetModel( info.model )
			hands:SetSkin( info.skin )
			hands:SetBodyGroups( info.body )
		end 
		return true
	end
end