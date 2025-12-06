--[[local commsdisabled = false

net.Receive("combinecommsnetwork", function(len, ply)
	commsdisabled = net.ReadBool()
	print("Received")
end)

hook.Add("OnPlayerChat", "ratttr", function(ply, strText, bTeam, bDead)
   for _, dispenser in ipairs(ents.FindByClass("impulse_hl2rp_rationmachine")) do
        dispenser.RationsOpen = true
        dispenser.RationCloseTime = CurTime() + 600

        timer.Create("ration_close_" .. dispenser:EntIndex(), 600, 1, function()
            if IsValid(dispenser) then
                dispenser.RationsOpen = false
            end
end)
]]
local rattCommand = {
    description = "Reset sync commands.",
    requiresArg = false,
    requiresAlive = true,
    onRun = function(ply, arg, rawText)
        if not ply:IsSuperAdmin() then
			ply:Notfiy("you cant")
		else
			for _, v in ipairs(player.GetAll()) do
                    if IsValid(v) and v:IsPlayer() then
                        v:SetSyncVar(SYNC_RATION, 0, true)
                        v:SetSyncVar(SYNC_LAUNDRY, 0, true)          
                        v:SetSyncVar(SYNC_AMMO, 0, true)                           
                    end
                end
        ply:Notify("Ration:" ..ply:GetSyncVar(SYNC_RATION))
        ply:Notify("Laundry:" ..ply:GetSyncVar(SYNC_LAUNDRY))
        ply:Notify("Ammo:" ..ply:GetSyncVar(SYNC_AMMO))    
        end
end
}

impulse.RegisterChatCommand("/syncreset", rattCommand)

local ddCommand = {
    description = "Prints your current synced amounts for industrial jobs.",
    requiresArg = false,
    requiresAlive = true,
    onRun = function(ply, arg, rawText)
        if not ply:IsSuperAdmin() then
			ply:Notfiy("you cant")
		else
        ply:Notify("Ration:" ..ply:GetSyncVar(SYNC_RATION))
        ply:Notify("Laundry:" ..ply:GetSyncVar(SYNC_LAUNDRY))
        ply:Notify("Ammo:" ..ply:GetSyncVar(SYNC_AMMO))        
        end
end
}

impulse.RegisterChatCommand("/syncdump", ddCommand)

local broadcastCommand = {
	description = "Send a message over the city broadcast system.",
	requiresArg = true,
	requiesAlive = true,
	onRun = function(ply, arg, rawText)
		if (ply:GetPos() - impulse.Config.BroadcastPos):LengthSqr() <= ((impulse.Config.BroadcastDistance or impulse.Config.WhisperDistance) ^ 2) then
			for v,k in pairs(player.GetAll()) do
				k:SendChatClassMessage(50, rawText, ply)
			end
		else
			ply:Notify("You are not near the broadcasting station.")
		end

	end
}

impulse.RegisterChatCommand("/broadcast", broadcastCommand)

--[[local nameCommand = {
	description = "Change your RP Name to something else.",
	requiresArg = true,
	requiesAlive = true,
	onRun = function(ply, arg, rawText)
		if ply:Team() == TEAM_DCLASS or ply:Team() == TEAM_SCP then
			ply:Notify("You cannot use this command as your current team.")
		else
			ply:SetRPName(rawText)
			ply:Notify("You have set your name to " .. rawText)
		end
	end
}

impulse.RegisterChatCommand("/name", nameCommand)]]

local applyCommand = {
	description = "Shows your citizen ID to nearby players.",
	requiresArg = false,
	requiresAlive = true,
	onRun = function(ply)
		for v,k in pairs(player.GetAll()) do
			if (ply:GetPos() - k:GetPos()):LengthSqr() <= (impulse.Config.TalkDistance ^ 2) then
				k:SendChatClassMessage(51, "", ply)
			end
		end
	end
}

impulse.RegisterChatCommand("/apply", applyCommand)

local radioCmdCommand = {
	description = "Send a radio message to all commanding units.",
	requiresArg = true,
	requiresAlive = true,
	onRun = function(ply, arg, rawText)
		if ply:IsCP() then
			if (ply:Team() == TEAM_CP and ply:GetTeamRank() < RANK_OFC) or (ply:Team() == TEAM_OTA and ply:GetTeamRank() < RANK_OCP) then 
				ply:Notify("You must be a supervisor to use this.")
			elseif commsdisabled then 
				ply:Notify("The comms network is currently offline.")
			else

				rawText = hook.Run("ChatClassMessageSend", 8, rawText, ply) or rawText
				
				for v,k in pairs(player.GetAll()) do
           	   		if (k:Team() == TEAM_CP and k:GetTeamRank() >= RANK_OFC) or (k:Team() == TEAM_OTA and k:GetTeamRank() >= RANK_OCP) then

						k:SendChatClassMessage(53, rawText, ply)
           	   		end
				end
			end
		end
	end
}

impulse.RegisterChatCommand("/radiocmd", radioCmdCommand)
impulse.RegisterChatCommand("/rcmd", radioCmdCommand)

local radioSquadCommand = {
	description = "Send a radio message to your squad.",
	requiresArg = true,
	requiresAlive = true,
	onRun = function(ply, arg, rawText)
		local mySquad = ply:GetSyncVar(SYNC_SQUAD_ID)
		if ply:IsCP() and mySquad then
			if commsdisabled then return ply:Notify("The comms network is currently offline.") end
			rawText = hook.Run("ChatClassMessageSend", 8, rawText, ply) or rawText

			for v,k in pairs(team.GetPlayers(ply:Team())) do
				if k:GetSyncVar(SYNC_SQUAD_ID, -1) == mySquad then 
					k:SendChatClassMessage(55, rawText, ply)
				end
			end
		end
	end
}

impulse.RegisterChatCommand("/radiosquad", radioSquadCommand)
impulse.RegisterChatCommand("/rs", radioSquadCommand)

local radioTeamCommand = {
	description = "Send a message to your team.",
	requiresArg = true,
	requiresAlive = true,
	onRun = function(ply, arg, rawText)
		if not ply:IsCP() then
			return
		end

		if ply:Team() == TEAM_CA then
			for v,k in pairs(team.GetPlayers(TEAM_CA)) do
				k:SendChatClassMessage(59, rawText, ply)
			end
		end

		if ply:Team() == TEAM_CP then
			for v,k in pairs(team.GetPlayers(TEAM_CP)) do
				k:SendChatClassMessage(57, rawText, ply)
			end
		end

		if ply:Team() == TEAM_OTA then
			for v,k in pairs(team.GetPlayers(TEAM_OTA)) do
				k:SendChatClassMessage(58, rawText, ply)
			end
		end

	end
}

impulse.RegisterChatCommand("/rt", radioTeamCommand)
impulse.RegisterChatCommand("/radioteam", radioTeamCommand)

local vortCallCommand = {
	description = "Sends a long range message to all vortigaunts.",
	requiresArg = true,
	requiresAlive = true,
	onRun = function(ply, arg, rawText)

		for v,k in pairs(player.GetAll()) do
			if k:Team() == TEAM_VORT  then 
				k:SendChatClassMessage(54, rawText, ply)
			end
		end

	end
}

impulse.RegisterChatCommand("/vortcall", vortCallCommand)

local zombieCommand = {
	description = "Sends a long range message to all zombies.",
	requiresArg = true,
	requiresAlive = true,
	onRun = function(ply, arg, rawText)

		for v,k in pairs(player.GetAll()) do
			if k:Team() == TEAM_ZOMBIE  then 
				k:SendChatClassMessage(100, rawText, ply)
			end
		end

	end
}

impulse.RegisterChatCommand("/zomcomms", zombieCommand)

--[[local tagset = {
	description = "Sets your name to a special tagline. EX: /tag BLADE-1. Misuse of this command to use non-authorized tags will result in demotion.",
	requiresArg = true,
	requiresAlive = true,
	onRun = function(ply, arg)
		local sid = ply:SteamID()
		local tag = arg[1]
		if !timer.Exists(sid .. "tagcooldown") then
			if ply:Team() == TEAM_CP and ply:GetTeamRank() >= RANK_OFC then
				local ranks = {"OfC", "OfC", "OfC", "OfC", "OfC", "OfC", "SqL", "DvL", "DcO", "CmD"}
				ply:Notify("Tagline set.")
				ply:SetRPName("MPF:" .. ranks[ply:GetTeamRank()] .. "." .. tag)
				timer.Create(sid .. "tagcooldown", 40, 0, function() timer.Remove(sid .. "tagcooldown") end)
				for k, v in pairs(player.GetAll()) do
					if v:IsCP() then
						v:SendCombineMessage(ply:Name().." IS 10-8", Color(100, 100, 200))
					end
				end
			elseif ply:Team() == TEAM_OTA and ply:GetTeamRank() >= RANK_OCP then
				local ranks = {"Grunt", "Soldier", "Enhanced", "CCP", "CTL", "ORD", "CSC"}
				ply:SetRPName("CTA:" .. ranks[ply:GetTeamRank()] .. "." .. tag)
				ply:Notify("Tagline set.")
				timer.Create(sid .. "tagcooldown", 40, 0, function() timer.Remove(sid .. "tagcooldown") end)
				for k, v in pairs(player.GetAll()) do
					if v:IsCP() then
						v:SendCombineMessage(ply:Name().." IS FULL ACTIVE", Color(100, 100, 100))
					end
				end
			else
				ply:Notify("Only combine command can use this feature.")
			end
		else
			ply:Notify("Please wait " .. math.floor(timer.TimeLeft(sid .. "tagcooldown")) ..  " seconds before setting your tagline again.")
		end
	end
}

impulse.RegisterChatCommand("/tag", tagset)]]

local bladeWhitelistCommand = {
    description = "(Supervisor only) Whitelists a player for the BLADE division.",
    requiresArg = true,
    onRun = function(ply, arg, rawText)
    	if ply:GetTeamWhitelist("TEAM_CP") < 6 then 
			ply:Notify("You cannot use this command.")
			return
		end

        local steamid = arg[1]
		local level = arg[2]

		if level then
			level = tonumber(level)

			if not level or (level < 0 or level > 1) then
				return ply:Notify("The level must be a number 0-1.")
			end

			level = math.floor(level)
		else
			level = 1
		end

		if steamid:len() > 25 then
			return ply:Notify("SteamID too long.")
		end

		local query = mysql:Select("impulse_players")
		query:Select("id")
		query:Where("steamid", steamid)
		query:Callback(function(result)
			if not IsValid(ply) then
				return
			end

			local teamName = "CP_BLADE"

			if not type(result) == "table" or #result == 0 then
				ply:Notify("This Steam account has not joined the server yet or the SteamID is invalid.")
			else
				local inTable = impulse.Teams.GetWhitelist(steamid, teamName, function(exists)
					if not IsValid(ply) then
						return
					end

					if exists then
						if level == 0 then
							local query = mysql:Delete("impulse_whitelists")
							query:Where("steamid", steamid)
							query:Where("team", teamName)
							query:Execute()

							ply:Notify(steamid.." was removed from the SWORD successfully.")
						else
							ply:Notify(steamid.." is already whitlisted for SWORD.")
						end
					else
						local query = mysql:Insert("impulse_whitelists")
						query:Insert("level", 1)
						query:Insert("team", teamName)
						query:Insert("steamid", steamid)
						query:Execute()	

						ply:Notify(steamid.." has been added to the SWORD whitelist.")
					end

					local targ = player.GetBySteamID(steamid)

					if targ and IsValid(targ) then
						targ:SetupWhitelists()
						targ:Notify("Your BLADE division whitelist has been edited by faction leader "..ply:SteamName()..".")
					end
				end)
			end
		end)

		query:Execute()
    end
}

impulse.RegisterChatCommand("/bladewhitelist", bladeWhitelistCommand)


local fistWhitelistCommand = {
    description = "(Supervisor only) Whitelists a player for the FIST division.",
    requiresArg = true,
    onRun = function(ply, arg, rawText)
    	if not ply:IsSuperAdmin() then
			if ply:GetTeamWhitelist("TEAM_OTA") < 5 then
				ply:Notify("You cannot use this command.")
				return
			end
		end --

        local steamid = arg[1]
		local level = arg[2]

		if level then
			level = tonumber(level)

			if not level or (level < 0 or level > 1) then
				return ply:Notify("The level must be a number 0-1.")
			end

			level = math.floor(level)
		else
			level = 1
		end

		if steamid:len() > 25 then
			return ply:Notify("SteamID too long.")
		end

		local query = mysql:Select("impulse_players")
		query:Select("id")
		query:Where("steamid", steamid)
		query:Callback(function(result)
			if not IsValid(ply) then
				return
			end

			local teamName = "CTA_FIST"

			if not type(result) == "table" or #result == 0 then
				ply:Notify("This Steam account has not joined the server yet or the SteamID is invalid.")
			else
				local inTable = impulse.Teams.GetWhitelist(steamid, teamName, function(exists)
					if not IsValid(ply) then
						return
					end

					if exists then
						if level == 0 then
							local query = mysql:Delete("impulse_whitelists")
							query:Where("steamid", steamid)
							query:Where("team", teamName)
							query:Execute()

							ply:Notify(steamid.." was removed from the FIST successfully.")
						else
							ply:Notify(steamid.." is already whitlisted for FIST.")
						end
					else
						local query = mysql:Insert("impulse_whitelists")
						query:Insert("level", 1)
						query:Insert("team", teamName)
						query:Insert("steamid", steamid)
						query:Execute()	

						ply:Notify(steamid.." has been added to the FIST whitelist.")
					end

					local targ = player.GetBySteamID(steamid)

					if targ and IsValid(targ) then
						targ:SetupWhitelists()
						targ:Notify("Your FIST division whitelist has been edited by faction leader "..ply:SteamName()..".")
					end
				end)
			end
		end)

		query:Execute()
    end
}

impulse.RegisterChatCommand("/fistwhitelist", fistWhitelistCommand)

--[[local giWhitelistCommand = {
    description = "(Supervisor only) Whitelists a player to Grand Inquisitor. SteamID then 1 for add or 0 for remove. Supervisor only command.",
    requiresArg = true,
    onRun = function(ply, arg, rawText)
    	if not ply:IsSuperAdmin() then end-- wtf is lua doing idk

        local steamid = arg[1]
		local level = arg[2]

		if level then
			level = tonumber(level)

			if not level or (level < 0 or level > 1) then
				return ply:Notify("The level must be a number 0-1.")
			end

			level = math.floor(level)
		else
			level = 1
		end

		if steamid:len() > 25 then
			return ply:Notify("SteamID too long.")
		end

		local query = mysql:Select("impulse_players")
		query:Select("id")
		query:Where("steamid", steamid)
		query:Callback(function(result)
			if not IsValid(ply) then
				return
			end

			local teamName = "PT_GI"

			if not type(result) == "table" or #result == 0 then
				ply:Notify("This Steam account has not joined the server yet or the SteamID is invalid.")
			else
				local inTable = impulse.Teams.GetWhitelist(steamid, teamName, function(exists)
					if not IsValid(ply) then
						return
					end

					if exists then
						if level == 0 then
							local query = mysql:Delete("impulse_whitelists")
							query:Where("steamid", steamid)
							query:Where("team", teamName)
							query:Execute()

							ply:Notify(steamid.." was removed from the GI whitelist successfully.")
						else
							ply:Notify(steamid.." is already whitlisted for GI.")
						end
					else
						local query = mysql:Insert("impulse_whitelists")
						query:Insert("level", 1)
						query:Insert("team", teamName)
						query:Insert("steamid", steamid)
						query:Execute()	

						ply:Notify(steamid.." has been added to the GI whitelist.")
					end

					local targ = player.GetBySteamID(steamid)

					if targ and IsValid(targ) then
						targ:SetupWhitelists()
						targ:Notify("Your GI faction whitelist has been edited by faction leader "..ply:SteamName()..".")
					end
				end)
			end
		end)

		query:Execute()
    end
}

impulse.RegisterChatCommand("/giwhitelist", giWhitelistCommand)
--[[
local beastWhitelistCommand = {
    description = "(Supervisor only) Whitelists a player for the beast job. SteamID then 1 for add or 0 for remove. Supervisor only command.",
    requiresArg = true,
    onRun = function(ply, arg, rawText)
    	if not ply:IsSuperAdmin() or not ply:IsAdmin() or ply:GetTeamWhitelist("TEAM_CULTIST") < 4 then end -- wtf is lua doing idk

        local steamid = arg[1]
		local level = arg[2]

		if level then
			level = tonumber(level)

			if not level or (level < 0 or level > 1) then
				return ply:Notify("The level must be a number 0-1.")
			end

			level = math.floor(level)
		else
			level = 1
		end

		if steamid:len() > 25 then
			return ply:Notify("SteamID too long.")
		end

		local query = mysql:Select("impulse_players")
		query:Select("id")
		query:Where("steamid", steamid)
		query:Callback(function(result)
			if not IsValid(ply) then
				return
			end

			local teamName = "CU_Beast"

			if not type(result) == "table" or #result == 0 then
				ply:Notify("This Steam account has not joined the server yet or the SteamID is invalid.")
			else
				local inTable = impulse.Teams.GetWhitelist(steamid, teamName, function(exists)
					if not IsValid(ply) then
						return
					end

					if exists then
						if level == 0 then
							local query = mysql:Delete("impulse_whitelists")
							query:Where("steamid", steamid)
							query:Where("team", teamName)
							query:Execute()

							ply:Notify(steamid.." was removed from the Beast whitelist successfully.")
						else
							ply:Notify(steamid.." is already whitlisted for Beast.")
						end
					else
						local query = mysql:Insert("impulse_whitelists")
						query:Insert("level", 1)
						query:Insert("team", teamName)
						query:Insert("steamid", steamid)
						query:Execute()	

						ply:Notify(steamid.." has been added to the Beast whitelist.")
					end

					local targ = player.GetBySteamID(steamid)

					if targ and IsValid(targ) then
						targ:SetupWhitelists()
						targ:Notify("Your Beast job whitelist has been edited by faction leader "..ply:SteamName()..".")
					end
				end)
			end
		end)

		query:Execute()
    end
}

impulse.RegisterChatCommand("/beastwhitelist", beastWhitelistCommand)

local inquisitorWhitelistCommand = {
    description = "(Supervisor only) Whitelists a player for the inquisitor job. SteamID then 1 for add or 0 for remove. Supervisor only command.",
    requiresArg = true,
    onRun = function(ply, arg, rawText)
    	if not ply:IsSuperAdmin() or not ply:IsAdmin() or ply:GetTeamWhitelist("TEAM_CULTIST") < 4 then end -- wtf is lua doing idk

        local steamid = arg[1]
		local level = arg[2]

		if level then
			level = tonumber(level)

			if not level or (level < 0 or level > 1) then
				return ply:Notify("The level must be a number 0-1.")
			end

			level = math.floor(level)
		else
			level = 1
		end

		if steamid:len() > 25 then
			return ply:Notify("SteamID too long.")
		end

		local query = mysql:Select("impulse_players")
		query:Select("id")
		query:Where("steamid", steamid)
		query:Callback(function(result)
			if not IsValid(ply) then
				return
			end

			local teamName = "CU_Inquisitor"

			if not type(result) == "table" or #result == 0 then
				ply:Notify("This Steam account has not joined the server yet or the SteamID is invalid.")
			else
				local inTable = impulse.Teams.GetWhitelist(steamid, teamName, function(exists)
					if not IsValid(ply) then
						return
					end

					if exists then
						if level == 0 then
							local query = mysql:Delete("impulse_whitelists")
							query:Where("steamid", steamid)
							query:Where("team", teamName)
							query:Execute()

							ply:Notify(steamid.." was removed from the Inquisitor whitelist successfully.")
						else
							ply:Notify(steamid.." is already whitlisted for Inquisitor.")
						end
					else
						local query = mysql:Insert("impulse_whitelists")
						query:Insert("level", 1)
						query:Insert("team", teamName)
						query:Insert("steamid", steamid)
						query:Execute()	

						ply:Notify(steamid.." has been added to the Inquisitor whitelist.")
					end

					local targ = player.GetBySteamID(steamid)

					if targ and IsValid(targ) then
						targ:SetupWhitelists()
						targ:Notify("Your Inquisitor job whitelist has been edited by faction leader "..ply:SteamName()..".")
					end
				end)
			end
		end)

		query:Execute()
    end
}

impulse.RegisterChatCommand("/inquisitorwhitelist", inquisitorWhitelistCommand)

local handlerWhitelistCommand = {
    description = "(Supervisor only) Whitelists a player for the Handler job. SteamID then 1 for add or 0 for remove. Supervisor only command.",
    requiresArg = true,
    onRun = function(ply, arg, rawText)
    	if not ply:IsSuperAdmin() or not ply:IsAdmin() or ply:GetTeamWhitelist("TEAM_CULTIST") < 4 then end -- wtf is lua doing idk

        local steamid = arg[1]
		local level = arg[2]

		if level then
			level = tonumber(level)

			if not level or (level < 0 or level > 1) then
				return ply:Notify("The level must be a number 0-1.")
			end

			level = math.floor(level)
		else
			level = 1
		end

		if steamid:len() > 25 then
			return ply:Notify("SteamID too long.")
		end

		local query = mysql:Select("impulse_players")
		query:Select("id")
		query:Where("steamid", steamid)
		query:Callback(function(result)
			if not IsValid(ply) then
				return
			end

			local teamName = "CU_Handler"

			if not type(result) == "table" or #result == 0 then
				ply:Notify("This Steam account has not joined the server yet or the SteamID is invalid.")
			else
				local inTable = impulse.Teams.GetWhitelist(steamid, teamName, function(exists)
					if not IsValid(ply) then
						return
					end

					if exists then
						if level == 0 then
							local query = mysql:Delete("impulse_whitelists")
							query:Where("steamid", steamid)
							query:Where("team", teamName)
							query:Execute()

							ply:Notify(steamid.." was removed from the Handler whitelist successfully.")
						else
							ply:Notify(steamid.." is already whitlisted for Handler.")
						end
					else
						local query = mysql:Insert("impulse_whitelists")
						query:Insert("level", 1)
						query:Insert("team", teamName)
						query:Insert("steamid", steamid)
						query:Execute()	

						ply:Notify(steamid.." has been added to the Handler whitelist.")
					end

					local targ = player.GetBySteamID(steamid)

					if targ and IsValid(targ) then
						targ:SetupWhitelists()
						targ:Notify("Your Handler job whitelist has been edited by faction leader "..ply:SteamName()..".")
					end
				end)
			end
		end)

		query:Execute()
    end
}

impulse.RegisterChatCommand("/handlerwhitelist", handlerWhitelistCommand)

local researcherWhitelistCommand = {
    description = "(Staff only) Whitelists a player for the Priest job. SteamID then 1 for add or 0 for remove. Supervisor only command.",
    requiresArg = true,
    onRun = function(ply, arg, rawText)
    	if not ply:IsSuperAdmin() or not ply:IsAdmin() then end -- wtf is lua doing idk

        local steamid = arg[1]
		local level = arg[2]

		if level then
			level = tonumber(level)

			if not level or (level < 0 or level > 1) then
				return ply:Notify("The level must be a number 0-1.")
			end

			level = math.floor(level)
		else
			level = 1
		end

		if steamid:len() > 25 then
			return ply:Notify("SteamID too long.")
		end

		local query = mysql:Select("impulse_players")
		query:Select("id")
		query:Where("steamid", steamid)
		query:Callback(function(result)
			if not IsValid(ply) then
				return
			end

			local teamName = "MEG_Researcher"

			if not type(result) == "table" or #result == 0 then
				ply:Notify("This Steam account has not joined the server yet or the SteamID is invalid.")
			else
				local inTable = impulse.Teams.GetWhitelist(steamid, teamName, function(exists)
					if not IsValid(ply) then
						return
					end

					if exists then
						if level == 0 then
							local query = mysql:Delete("impulse_whitelists")
							query:Where("steamid", steamid)
							query:Where("team", teamName)
							query:Execute()

							ply:Notify(steamid.." was removed from the Researcher whitelist successfully.")
						else
							ply:Notify(steamid.." is already whitlisted for Researcher.")
						end
					else
						local query = mysql:Insert("impulse_whitelists")
						query:Insert("level", 1)
						query:Insert("team", teamName)
						query:Insert("steamid", steamid)
						query:Execute()	

						ply:Notify(steamid.." has been added to the Researcher whitelist.")
					end

					local targ = player.GetBySteamID(steamid)

					if targ and IsValid(targ) then
						targ:SetupWhitelists()
						targ:Notify("Your Researcher job whitelist has been edited by faction leader "..ply:SteamName()..".")
					end
				end)
			end
		end)

		query:Execute()
    end
}

impulse.RegisterChatCommand("/researcherwhitelist", researcherWhitelistCommand)
]]
local scoutWhitelistCommand = {
    description = "(Supervisor only) Whitelists a player for the NOMAD job. SteamID then 1 for add or 0 for remove. Supervisor only command.",
    requiresArg = true,
    onRun = function(ply, arg, rawText)
    	if not ply:IsSuperAdmin() or not ply:IsAdmin() or ply:GetTeamWhitelist("TEAM_OTA") < 5 then end -- wtf is lua doing idk

        local steamid = arg[1]
		local level = arg[2]

		if level then
			level = tonumber(level)

			if not level or (level < 0 or level > 1) then
				return ply:Notify("The level must be a number 0-1.")
			end

			level = math.floor(level)
		else
			level = 1
		end

		if steamid:len() > 25 then
			return ply:Notify("SteamID too long.")
		end

		local query = mysql:Select("impulse_players")
		query:Select("id")
		query:Where("steamid", steamid)
		query:Callback(function(result)
			if not IsValid(ply) then
				return
			end

			local teamName = "CTA_NOMAD"

			if not type(result) == "table" or #result == 0 then
				ply:Notify("This Steam account has not joined the server yet or the SteamID is invalid.")
			else
				local inTable = impulse.Teams.GetWhitelist(steamid, teamName, function(exists)
					if not IsValid(ply) then
						return
					end

					if exists then
						if level == 0 then
							local query = mysql:Delete("impulse_whitelists")
							query:Where("steamid", steamid)
							query:Where("team", teamName)
							query:Execute()

							ply:Notify(steamid.." was removed from the NOMAD whitelist successfully.")
						else
							ply:Notify(steamid.." is already whitlisted for NOMAD.")
						end
					else
						local query = mysql:Insert("impulse_whitelists")
						query:Insert("level", 1)
						query:Insert("team", teamName)
						query:Insert("steamid", steamid)
						query:Execute()	

						ply:Notify(steamid.." has been added to the NOMAD whitelist.")
					end

					local targ = player.GetBySteamID(steamid)

					if targ and IsValid(targ) then
						targ:SetupWhitelists()
						targ:Notify("Your NOMAD job whitelist has been edited by faction leader "..ply:SteamName()..".")
					end
				end)
			end
		end)

		query:Execute()
    end
}

impulse.RegisterChatCommand("/nomadwhitelist", scoutWhitelistCommand)

--[[local securityWhitelistCommand = {
    description = "(Supervisor only) Changes a player's security whitelist level. Args STEAMID NUMBER.",
    requiresArg = true,
    onRun = function(ply, arg, rawText)
    	if not ply:IsSuperAdmin() or not ply:IsAdmin() then
    		if not ply:GetTeamWhitelist("TEAM_CP") >= 9 then
    			return
    		end
    	end

		local ranktable = { "Cadet", "Officer", "Senior Officer", "Specialist", "Corporal", "Sergeant", "Staff Sergeant", "Lieutenant", "Captain", "Deputy Chief", "Chief" }

        local steamid = arg[1]
		local level = arg[2]

		if level then
			level = tonumber(level)

			level = math.floor(level)
		end

		if steamid:len() > 25 then
			return ply:Notify("SteamID too long.")
		end

		local query = mysql:Select("impulse_players")
		query:Select("id")
		query:Where("steamid", steamid)
		query:Callback(function(result)
			if not IsValid(ply) then
				return
			end

			local teamName = "TEAM_CP"

			if not type(result) == "table" or #result == 0 then
				ply:Notify("This Steam account has not joined the server yet or the SteamID is invalid.")
			else
				local inTable = impulse.Teams.GetWhitelist(steamid, teamName, function(exists)
					if not IsValid(ply) then
						return
					end
					if exists then
						if level == 0 then
							local query = mysql:Delete("impulse_whitelists")
							query:Where("steamid", steamid)
							query:Where("team", teamName)
							query:Execute()

							ply:Notify(steamid.." was removed from the Security whitelist successfully.")
						else
							local query = mysql:Update("impulse_whitelists")
							query:Where("steamid", steamid)
							query:Where("team", teamName)
							query:Update("level", level)
							query:Execute()
							if level < 11 then
								ply:Notify(steamid.." has been set to the " .. ranktable[level + 1] .. " whitelist.")
							else
								ply:Notify(steamid.." has been set to Security level " .. level .. ".")
							end
						end
					else
						local query = mysql:Insert("impulse_whitelists")
						query:Insert("steamid", steamid)
						query:Insert("team", teamName)
						query:Insert("level", level)
						query:Execute()	

						if level < 11 && level != 0 then
							ply:Notify(steamid.." has been set to the " .. ranktable[level + 1] .. " whitelist.")
						else
							ply:Notify(steamid.." has been set to Security level " .. level .. ".")
						end
					end

					local targ = player.GetBySteamID(steamid)

					if targ and IsValid(targ) then
						targ:SetupWhitelists()
						if level < 11 && level != 0 then
							targ:Notify("Your Security faction rank has been edited to " .. ranktable[level + 1] .. " by supervisor "..ply:SteamName()..".")
						elseif level == 0 then
							targ:Notify("Your Security faction rank has been removed.")
						else
							targ:Notify("Your Security faction rank has been edited to level " .. level .. " by supervisor "..ply:SteamName()..".")
						end
					end
				end)
			end
		end)

		query:Execute()
    end
}

impulse.RegisterChatCommand("/securitywhitelist", securityWhitelistCommand)]]

local cwWhitelistCommand = {
    description = "(Supervisor only) Changes a player's Civic Workforce whitelist level. Args STEAMID NUMBER.",
    requiresArg = true,
    onRun = function(ply, arg, rawText)
    	if ply:GetTeamWhitelist("TEAM_CW") < 4 then
			if !ply:IsSuperAdmin() then
    			ply:Notify("You cannot use this command.")
				return
			end
    	end
		local ranktable = { "Intern", "Employee", "Supervisor", "Director", "Minister" }

        local steamid = arg[1]
		local level = arg[2]
		

		if level then
			level = tonumber(level)

			level = math.floor(level)
		else
			level = 0
		end

		if !ply:IsSuperAdmin() then			
			if ply:GetTeamWhitelist("TEAM_CW") == 4 then
				if level > 2 then
					ply:Notify("You cannot whitelist higher than i4 at this rank.")
					return
				end
			elseif ply:GetTeamWhitelist("TEAM_CW") == 5 then
				if level > 4 then
					ply:Notify("You cannot whitelist higher than i3 at this rank.")
					return
				end
			end
		end

		if steamid:len() > 25 then
			return ply:Notify("SteamID too long.")
		end

		local query = mysql:Select("impulse_players")
		query:Select("id")
		query:Where("steamid", steamid)
		query:Callback(function(result)
			if not IsValid(ply) then
				return
			end

			local teamName = "TEAM_CW"

			if not type(result) == "table" or #result == 0 then
				ply:Notify("This Steam account has not joined the server yet or the SteamID is invalid.")
			else
				local inTable = impulse.Teams.GetWhitelist(steamid, teamName, function(exists)
					if not IsValid(ply) then
						return
					end
					
					if exists then
						if level == 0 then
							local query = mysql:Delete("impulse_whitelists")
							query:Where("steamid", steamid)
							query:Where("team", teamName)
							query:Execute()

							ply:Notify(steamid.." was removed from the MPF whitelist successfully.")
						else
							local query = mysql:Update("impulse_whitelists")
							query:Where("steamid", steamid)
							query:Where("team", teamName)
							query:Update("level", level)
							query:Execute()
							if level < 10 then
								ply:Notify(steamid.." has been set to the " .. ranktable[level + 1] .. " whitelist.")
							else
								ply:Notify(steamid.." has been set to CW level " .. level .. ".")
							end
						end
					else
						if level != 0 then
							local query = mysql:Insert("impulse_whitelists")
							query:Insert("level", level)
							query:Insert("team", teamName)
							query:Insert("steamid", steamid)
							query:Execute()	

							if level < 6 then
								ply:Notify(steamid.." has been set to the " .. ranktable[level + 1] .. " whitelist.")
							else
								ply:Notify(steamid.." has been set to CW level " .. level .. ".")
							end
						end
					end

					local targ = player.GetBySteamID(steamid)

					if targ and IsValid(targ) then
						targ:SetupWhitelists()
						if level < 6 && level != 0 then
							targ:Notify("Your CW faction rank has been edited to " .. ranktable[level + 1] .. " by supervisor "..ply:SteamName()..".")
						elseif level == 0 then
							targ:Notify("Your CW faction rank has been removed, you are now an Intern.")
						else
							targ:Notify("Your CW faction rank has been edited to level " .. level .. " by supervisor "..ply:SteamName()..".")
						end
					end
				end)
			end
		end)

		query:Execute()
    end
}

impulse.RegisterChatCommand("/cwwhitelist", cwWhitelistCommand)

local cpWhitelistCommand = {
    description = "(Supervisor only) Changes a player's Civil Protection whitelist level. Args STEAMID NUMBER.",
    requiresArg = true,
    onRun = function(ply, arg, rawText)
    	if ply:GetTeamWhitelist("TEAM_CP") < 4 then
			if !ply:IsSuperAdmin() then
    			ply:Notify("You cannot use this command.")
				return
			end
    	end
		local ranktable = { "i4", "i3", "i2", "i1", "RL", "OfC", "DvL", "DcO", "CmD" }

        local steamid = arg[1]
		local level = arg[2]
		

		if level then
			level = tonumber(level)

			level = math.floor(level)
		else
			level = 0
		end

		if steamid:len() > 25 then
			return ply:Notify("SteamID too long.")
		end

		local query = mysql:Select("impulse_players")
		query:Select("id")
		query:Where("steamid", steamid)
		query:Callback(function(result)
			if not IsValid(ply) then
				return
			end

			local teamName = "TEAM_CP"

			if not type(result) == "table" or #result == 0 then
				ply:Notify("This Steam account has not joined the server yet or the SteamID is invalid.")
			else
				local inTable = impulse.Teams.GetWhitelist(steamid, teamName, function(exists)
					if not IsValid(ply) then
						return
					end
					
					if exists then
						if level == 0 then
							local query = mysql:Delete("impulse_whitelists")
							query:Where("steamid", steamid)
							query:Where("team", teamName)
							query:Execute()

							ply:Notify(steamid.." was removed from the MPF whitelist successfully.")
						else
							local query = mysql:Update("impulse_whitelists")
							query:Where("steamid", steamid)
							query:Where("team", teamName)
							query:Update("level", level)
							query:Execute()
							if level < 10 then
								ply:Notify(steamid.." has been set to the " .. ranktable[level + 4] .. " whitelist.")
							else
								ply:Notify(steamid.." has been set to CP level " .. level .. ".")
							end
						end
					else
						if level != 0 then
							local query = mysql:Insert("impulse_whitelists")
							query:Insert("level", level)
							query:Insert("team", teamName)
							query:Insert("steamid", steamid)
							query:Execute()	

							if level < 10 then
								ply:Notify(steamid.." has been set to the " .. ranktable[level + 4] .. " whitelist.")
							else
								ply:Notify(steamid.." has been set to CP level " .. level .. ".")
							end
						end
					end

					local targ = player.GetBySteamID(steamid)

					if targ and IsValid(targ) then
						targ:SetupWhitelists()
						if level < 10 && level != 0 then
							targ:Notify("Your CP faction rank has been edited to " .. ranktable[level + 4] .. " by supervisor "..ply:SteamName()..".")
						elseif level == 0 then
							targ:Notify("Your CP faction rank has been removed.")
						else
							targ:Notify("Your CP faction rank has been edited to level " .. level .. " by supervisor "..ply:SteamName()..".")
						end
					end
				end)
			end
		end)

		query:Execute()
    end
}

impulse.RegisterChatCommand("/cpwhitelist", cpWhitelistCommand)

local otaWhitelistCommand = {
    description = "(Supervisor only) Changes a player's CTA whitelist level. Args STEAMID NUMBER.",
    requiresArg = true,
    onRun = function(ply, arg, rawText)
    	if not ply:IsSuperAdmin() then end

		local ranktable = { "CGR", "CSO", "ECS", "CCP", "CTL", "ORD", "CSC" }

        local steamid = arg[1]
		local level = arg[2]

		if level then
			level = tonumber(level)

			level = math.floor(level)
		else
			level = 0
		end

		if !ply:IsSuperAdmin() then			
			if ply:GetTeamWhitelist("TEAM_OTA") < 3 then
				ply:Notify("You cannot use this command.")
				return
			elseif ply:GetTeamWhitelist("TEAM_OTA") == 3 then
				if level > 1 then
					ply:Notify("You cannot whitelist higher than CSO at this rank.")
					return
				end
			elseif ply:GetTeamWhitelist("TEAM_OTA") == 4 then
				if level > 2 then
					ply:Notify("You cannot whitelist higher than ECS at this rank.")
					return
				end
			elseif ply:GetTeamWhitelist("TEAM_OTA") == 5 then
				if level > 3 then
					ply:Notify("You cannot whitelist higher than CCP at this rank.")
					return
				end
			elseif ply:GetTeamWhitelist("TEAM_OTA") == 6 then
				if level > 5 then
					ply:Notify("You cannot whitelist higher than ORD at this rank.")
					return
				end
			end
		end

		if steamid:len() > 25 then
			return ply:Notify("SteamID too long.")
		end

		local query = mysql:Select("impulse_players")
		query:Select("id")
		query:Where("steamid", steamid)
		query:Callback(function(result)
			if not IsValid(ply) then
				return
			end

			local teamName = "TEAM_OTA"

			if not type(result) == "table" or #result == 0 then
				ply:Notify("This Steam account has not joined the server yet or the SteamID is invalid.")
			else
				local inTable = impulse.Teams.GetWhitelist(steamid, teamName, function(exists)
					if not IsValid(ply) then
						return
					end
					if exists then
						if level == 0 then
							local query = mysql:Delete("impulse_whitelists")
							query:Where("team", teamName)
							query:Where("steamid", steamid)
							query:Execute()

							ply:Notify("CTA Whitelist removed. " .. steamid)
						else
							local query = mysql:Update("impulse_whitelists")
							query:Where("steamid", steamid)
							query:Where("team", teamName)
							query:Update("level", level)
							query:Execute()
							ply:Notify(steamid .. " has been set to CTA rank " .. ranktable[level + 1] .. ".")
						end
					else
						if level != 0 then
							local query = mysql:Insert("impulse_whitelists")
							query:Insert("level", level)
							query:Insert("team", teamName)
							query:Insert("steamid", steamid)
							query:Execute()
							ply:Notify(steamid .. " has been set to CTA rank " .. ranktable[level + 1] .. ".")
						else
							ply:Notify("This user does not have a whitelist, setting it to 0 will do nothing.")
						end
					end

					local targ = player.GetBySteamID(steamid)

					if targ and IsValid(targ) then
						targ:SetupWhitelists()
						targ:Notify("Your rank has been updated to " .. ranktable[level + 1] .. ".")
					end
				end)
			end
		end)

		query:Execute()
    end
}

impulse.RegisterChatCommand("/otawhitelist", otaWhitelistCommand)

--[[local caWhitelistCommand = {
    description = "(Supervisor only) Changes a player's Civil Protection whitelist level. Args STEAMID NUMBER.",
    requiresArg = true,
    onRun = function(ply, arg, rawText)
    	if ply:GetTeamWhitelist("TEAM_CA") < 3 then
			if !ply:IsSuperAdmin() then
    			ply:Notify("You cannot use this command.")
				return
			end
    	end
		local ranktable = { "Intern", "Representative", "Councilman", "Deputy City Administrator", "City Administrator" }

        local steamid = arg[1]
		local level = arg[2]
		

		if level then
			level = tonumber(level)

			level = math.floor(level)
		else
			level = 0
		end

		if steamid:len() > 25 then
			return ply:Notify("SteamID too long.")
		end

		local query = mysql:Select("impulse_players")
		query:Select("id")
		query:Where("steamid", steamid)
		query:Callback(function(result)
			if not IsValid(ply) then
				return
			end

			local teamName = "TEAM_CA"

			if not type(result) == "table" or #result == 0 then
				ply:Notify("This Steam account has not joined the server yet or the SteamID is invalid.")
			else
				local inTable = impulse.Teams.GetWhitelist(steamid, teamName, function(exists)
					if not IsValid(ply) then
						return
					end
					
					if exists then
						if level == 0 then
							local query = mysql:Delete("impulse_whitelists")
							query:Where("steamid", steamid)
							query:Where("team", teamName)
							query:Execute()

							ply:Notify(steamid.." was removed from the OCA whitelist successfully.")
						else
							local query = mysql:Update("impulse_whitelists")
							query:Where("steamid", steamid)
							query:Where("team", teamName)
							query:Update("level", level)
							query:Execute()
							if level < 5 then
								ply:Notify(steamid.." has been set to the " .. ranktable[level + 1] .. " whitelist.")
							else
								ply:Notify(steamid.." has been set to OCA level " .. level .. ".")
							end
						end
					else
						if level != 0 then
							local query = mysql:Insert("impulse_whitelists")
							query:Insert("level", level)
							query:Insert("team", teamName)
							query:Insert("steamid", steamid)
							query:Execute()	

							if level < 5 then
								ply:Notify(steamid.." has been set to the " .. ranktable[level + 1] .. " whitelist.")
							else
								ply:Notify(steamid.." has been set to OCA level " .. level .. ".")
							end
						end
					end

					local targ = player.GetBySteamID(steamid)

					if targ and IsValid(targ) then
						targ:SetupWhitelists()
						if level < 10 && level != 0 then
							targ:Notify("Your OCA faction rank has been edited to " .. ranktable[level + 1] .. " by supervisor "..ply:SteamName()..".")
						elseif level == 0 then
							targ:Notify("Your OCA faction rank has been removed, you are now an Assistant.")
						else
							targ:Notify("Your OCA faction rank has been edited to level " .. level .. " by supervisor "..ply:SteamName()..".")
						end
					end
				end)
			end
		end)

		query:Execute()
    end
}

impulse.RegisterChatCommand("/cawhitelist", caWhitelistCommand)]]

impulse.RegisterChatCommand("/addxp", {
    description = "Adds xp to the specified player.",
    requiresArg = true,
    adminOnly = true,
    onRun = function(ply, arg, text)
        local target = impulse.FindPlayer(arg[1])
        local amount = arg[2]

        if not ( amount or tonumber(amount) ) then
            return
        end

        if ( target and IsValid(target) ) then
            target:AddXP(amount)
            ply:Notify("You have added "..target:Nick().."'s XP to "..amount..".")

            if target == ply then
                for v,k in pairs(player.GetAll()) do
                    if k:IsSuperAdmin() then
                        k:AddChatText(Color(135, 206, 235), "[ops] Moderator "..ply:SteamName().." added xp to themselves with the amount "..amount..".")
                    end
                end
            end
        else
            return ply:Notify("Could not find player: "..tostring(arg[1]))
        end
    end
})

local setcXPCommand = {
	description = "Sends a long range message to all vortigaunts.",
	requiresArg = true,
	requiresAlive = true,
	onRun = function(ply, arg, rawText)
		if ply:SteamID64() != 76561198170183094 then
			ply:Notify("You cannot use this command.")
		else
			local steamid = arg[1]
			local amount = arg[2]
			local targ = player.GetBySteamID(steamid)
			targ:SetSkillXP("craft", amount)
		end
	end
}

impulse.RegisterChatCommand("/setcxp", setcXPCommand)

local callTrainCommand = {
    description = "(RL+ only) Calls a specific upgrade train.",
    requiresArg = true,
    onRun = function(ply, arg)
    	if ply:GetTeamWhitelist("TEAM_CP") < 5 then
			if !ply:IsSuperAdmin() then
    			ply:Notify("You cannot use this command.")
				return
			end
    	end
		
		-- Cooldown should be 4800, feel free to lower it for debug purposes
		COOLDOWN = 10
		
		SPAWN_WAIT1 = 6
		SPAWN_WAIT2 = 2
		TOTAL_TIME = SPAWN_WAIT1 + SPAWN_WAIT2
		
		SPAWN_COOLDOWN = COOLDOWN * 60
		
		local timeSinceLastSpawn = CurTime() - TRAIN_LAST_SPAWN
        if timeSinceLastSpawn < SPAWN_COOLDOWN then
            local remainingTime = SPAWN_COOLDOWN - timeSinceLastSpawn
            local hours = math.floor(remainingTime / 3600)
            local minutes = math.floor((remainingTime % 3600) / 60)
            local seconds = math.floor(remainingTime % 60)
            
            local message = "Train is on cooldown. Time remaining: " .. 
                           string.format("%02d:%02d:%02d", hours, minutes, seconds)
            
            if IsValid(ply) then
		    	ply:Notify(message) 
            else
                print(message)
            end
            return
    	elseif timeSinceLastSpawn > SPAWN_COOLDOWN then

		TRAIN_LAST_SPAWN = CurTime()
            TRAIN_ACTIVE = true

        local traintype = arg[1]
		
		if traintype then -- Doing the timer before launching a command works better than trying to net it over
			if traintype == "ammo" or traintype == "1" then
				print("Called Ammo Train, timer start")
				for v,k in pairs(player.GetAll()) do
					k:SendChatClassMessage(14, "A Combine Train has been called and will arrive in "..TOTAL_TIME.." minutes.", ply)
				end
				timer.Simple( SPAWN_WAIT1*60, function()
					for v,k in pairs(player.GetAll()) do
						k:SendChatClassMessage(14, "A Combine Train will arrive in "..SPAWN_WAIT2.." minutes.", ply)
					end
    				timer.Simple( SPAWN_WAIT2*60, function()
					for v,k in pairs(player.GetAll()) do
						k:SendChatClassMessage(14, "A Combine Train has arrived.", ply)
					end
						RunConsoleCommand("server_spawn_train_ammo")
					end)
				end)
			    return
		elseif traintype == "laundry" or traintype == "2" then
				print("Called Laundry Train")
				for v,k in pairs(player.GetAll()) do
					k:SendChatClassMessage(14, "A Combine Train has been called and will arrive in "..TOTAL_TIME.." minutes.", ply)
				end
				timer.Simple( SPAWN_WAIT1*60, function()
					for v,k in pairs(player.GetAll()) do
						k:SendChatClassMessage(14, "A Combine Train will arrive in "..SPAWN_WAIT2.." minutes.", ply)
					end
    				timer.Simple( SPAWN_WAIT2*60, function()
					for v,k in pairs(player.GetAll()) do
						k:SendChatClassMessage(14, "A Combine Train has arrived.", ply)
					end
						RunConsoleCommand("server_spawn_train_laundry")
					end)
				end)
			    return
		elseif traintype == "ration" or traintype == "3" then
				print("Called Ration Train")
				for v,k in pairs(player.GetAll()) do
					k:SendChatClassMessage(14, "A Combine Train has been called and will arrive in "..TOTAL_TIME.." minutes.", ply)
				end
				timer.Simple( SPAWN_WAIT1*60, function()
    				print("First timer complete!")
					for v,k in pairs(player.GetAll()) do
						k:SendChatClassMessage(14, "A Combine Train will arrive in "..SPAWN_WAIT2.." minutes.", ply)
					end
    				timer.Simple( SPAWN_WAIT2*60, function()
					for v,k in pairs(player.GetAll()) do
						k:SendChatClassMessage(14, "A Combine Train has arrived.", ply)
					end
						RunConsoleCommand("server_spawn_train_ration")
					end)
				end)
			    return
			else 
		    	ply:Notify("Invalid train type") 
		    	return
		    end
		end
		
		end
    end
}

impulse.RegisterChatCommand("/calltrain", callTrainCommand)

local resetTrainCooldownCommand = {
    description = "Resets the train cooldown",
    requiresArg = false,
    adminOnly = true,
    onRun = function(ply, arg)
		if !ply:IsSuperAdmin() then
    		ply:Notify("You cannot use this command.")
			return
		end
		
		-- easier than lua_run
            TRAIN_ACTIVE = false
		TRAIN_LAST_SPAWN = CurTime() - CurTime() - SPAWN_COOLDOWN
    	ply:Notify("Cooldown reset.")
		
    end
}

impulse.RegisterChatCommand("/resettraincooldown", resetTrainCooldownCommand)

local razorSpawnCar = {
	description = "(NOMAD Only) Spawns the APC.",
    requiresArg = false,
    onRun = function(ply, arg, rawText)
    	if (ply:Team() == TEAM_OTA) and (ply:GetTeamClass() == CLASS_NOMAD) then -- wtf is lua doing idk
			if IsValid(ply.RazorVehicle) then
				ply.RazorVehicle:Remove()
			end
			ply:Notify("Spawning vehicle.")
			timer.Simple(3, function()
				ply.RazorVehicle =  simfphys.SpawnVehicleSimple( "sim_fphys_combineapc_armed", ply:GetEyeTrace().HitPos, Angle(0,0,0) )
			end)
    	end
	end
}
impulse.RegisterChatCommand("/apcspawn", razorSpawnCar)

local razorCarRemove = {
	description = "(NOMAD Only) Despawns the APC.",
    requiresArg = false,
    onRun = function(ply, arg, rawText)
    	if (ply:Team() == TEAM_OTA) and (ply:GetTeamClass() == CLASS_NOMAD) then -- wtf is lua doing idk
			if IsValid(ply.RazorVehicle) then
				ply.RazorVehicle:Remove()
			end
			ply:Notify("Removing vehicle.")
    	end
	end
}
impulse.RegisterChatCommand("/apcremove", razorCarRemove)


local dangerLevelChange = {
    description = "(Supervisor Only) Updates the city code (1-4). DO NOT MISUSE.",
    requiresArg = true,
    onRun = function(ply, arg)
        local code = tonumber(arg[1])
			if (ply:Team() == TEAM_CP and ply:GetTeamRank() > RANK_I1) or (ply:Team() == TEAM_OTA and ply:GetTeamRank() > RANK_EOW) or ply:IsSuperAdmin() then
            if code == 1 then
				if timer.Exists("code4siren") or timer.Exists("code3siren") then
					timer.Remove("code4siren")
					timer.Remove("code3siren")
				end
				timer.Simple(0.5, function() sound.Play("buttons/button24.wav", Vector(1207.0758056641, 3568.4821777344, 956.82775878906), 180, 100, 1) end)
				for k, v in pairs(player.GetAll()) do
                    v:ConCommand("stopsound")
                    if v:IsCP() then
                        v:SendCombineMessage(ply:Nick() .. " HAS RETURNED THE POLITI-STABILIZATION LEVEL TO: STABLE", Color(0, 255, 0))
                    end
                end
                impulse.Dispatch.SetCityCode(1)
            elseif code == 2 then
				if timer.Exists("code4siren") or timer.Exists("code3siren") then
					timer.Remove("code4siren")
					timer.Remove("code3siren")
				end
				timer.Simple(0.5, function() sound.Play("npc/overwatch/cityvoice/f_unrestprocedure1_spkr.wav", Vector(1207.0758056641, 3568.4821777344, 956.82775878906), 180, 100, 1) end)
                for k, v in pairs(player.GetAll()) do
                    v:ConCommand("stopsound")
                    if v:IsCP() then
                        v:SendCombineMessage(ply:Nick() .. " HAS UPDATED THE POLITI-STABILIZATION LEVEL TO: MARGINAL", Color(255, 255, 0))
                    end
                end
                impulse.Dispatch.SetCityCode(2)
            elseif code == 3 then
				if timer.Exists("code3siren") then
					timer.Remove("code3siren")
				end
				timer.Simple(0.5, function() sound.Play("dispatch/jw_main.mp3", Vector(-8618.349609375, 4612.1752929688, 365.13729858398), 180, 100, 1) end)
				timer.Create("code4siren", 26, 1000, function() 
					sound.Play("dispatch/jw_main.mp3", Vector(-8618.349609375, 4612.1752929688, 365.13729858398), 180, 100, 1)
                end)
                if ply:GetTeamRank() > RANK_DVL or ply:IsSuperAdmin() then
					sound.Play("star-wars-siren.mp3", Vector(-8618.349609375, 4612.1752929688, 365.13729858398), 180, 100, 1)
                    for k, v in pairs(player.GetAll()) do
                        v:ConCommand("stopsound")
                        if v:IsCP() then
                            v:SendCombineMessage(ply:Nick() .. " HAS ENABLED JUDGEMENT WAIVER", Color(255, 0, 0))
                        end
                    end
                    impulse.Dispatch.SetCityCode(3)
                else
                    ply:Notify("You are not a high enough rank to use this command.")
                end
			elseif code == 4 then
				if timer.Exists("code4siren") or timer.Exists("code3siren") then
					timer.Remove("code4siren")
					timer.Remove("code3siren")
				end
				timer.Simple(0.5, function() sound.Play("ambient/levels/citadel/zapper_ambient_loop1.wav", Vector(1207.0758056641, 3568.4821777344, 956.82775878906), 180, 100, 1) end)
				if ply:IsSuperAdmin() then
                    for k, v in pairs(player.GetAll()) do
                        v:ConCommand("stopsound")
                        if v:IsCP() then
                            v:SendCombineMessage(ply:Nick() .. " HAS ENABLED AUTONOMOUS JUDGEMENT WAIVER", Color(139, 0, 0))
                        end
                    end
                    impulse.Dispatch.SetCityCode(4)
                else
                    ply:Notify("You cannot use this command.")
                end
			end
        else
            ply:Notify("You cannot use this command unless you are a supervisor")
        end
    end
}   

impulse.RegisterChatCommand("/codechange", dangerLevelChange)



--[[local dangerLevelChange = {
    description = "(Supervisor Only) Updates the sector code (1-5). DO NOT MISUSE.",
    requiresArg = true,
    onRun = function(ply, arg)
        local code = tonumber(arg[1])
        if (ply:Team() == TEAM_CP and ply:GetTeamRank() >= RANK_JOC) or ply:IsSuperAdmin() then
            if code == 1 then
				if timer.Exists("code4siren") or timer.Exists("code3siren") then
					timer.Remove("code4siren")
					timer.Remove("code3siren")
				end
				timer.Simple(0.5, function() sound.Play("buttons/button24.wav", Vector(-8618.349609375, 4612.1752929688, 365.13729858398), 180, 100, 1) end)
				for k, v in pairs(player.GetAll()) do
                    v:ConCommand("stopsound")
                    if v:IsCP() then
                        v:SendCombineMessage(ply:Nick() .. " HAS UPDATED THE STABILIZATION LEVEL TO: STABLE", Color(0, 255, 0))
                    end
                end
                impulse.Dispatch.SetCityCode(1)
            elseif code == 2 then
				if timer.Exists("code4siren") or timer.Exists("code3siren") then
					timer.Remove("code4siren")
					timer.Remove("code3siren")
				end
				timer.Simple(0.5, function() sound.Play("buttons/button24.wav", Vector(-8618.349609375, 4612.1752929688, 365.13729858398), 180, 100, 1) end)
                for k, v in pairs(player.GetAll()) do
                    v:ConCommand("stopsound")
                    if v:IsCP() then
                        v:SendCombineMessage(ply:Nick() .. " HAS UPDATED THE STABILIZATION LEVEL TO: ONGOING INCURSION", Color(255, 255, 0))
                    end
                end
                impulse.Dispatch.SetCityCode(2)
            elseif code == 3 then
				if timer.Exists("code4siren") then
					timer.Remove("code4siren")
				end
				timer.Simple(0.5, function() sound.Play("star-wars-siren.mp3", Vector(-8618.349609375, 4612.1752929688, 365.13729858398), 180, 100, 1) end)
				timer.Create("code3siren", 26, 1000, function() 
					sound.Play("star-wars-siren.mp3", Vector(-8618.349609375, 4612.1752929688, 365.13729858398), 180, 100, 1)
					sound.Play("buttons/button24.wav", Vector(-8618.349609375, 4612.1752929688, 365.13729858398), 180, 100, 1)
				end)
                for k, v in pairs(player.GetAll()) do
					if v:IsCP() then
                        v:SendCombineMessage(ply:Nick() .. " HAS UPDATED THE STABILIZATION LEVEL TO: MARTIAL LAW", Color(255, 50, 0))
                    end
                end
                impulse.Dispatch.SetCityCode(3)
            elseif code == 4 then
				if timer.Exists("code3siren") then
					timer.Remove("code3siren")
				end
				timer.Simple(0.5, function() sound.Play("star-wars-siren.mp3", Vector(-8618.349609375, 4612.1752929688, 365.13729858398), 180, 100, 1) end)
				timer.Create("code4siren", 26, 1000, function() 
					sound.Play("star-wars-siren.mp3", Vector(-8618.349609375, 4612.1752929688, 365.13729858398), 180, 100, 1)
                end)
                if ply:GetTeamRank() >= RANK_LT or ply:IsSuperAdmin() then
					sound.Play("star-wars-siren.mp3", Vector(-8618.349609375, 4612.1752929688, 365.13729858398), 180, 100, 1)
                    for k, v in pairs(player.GetAll()) do
                        v:ConCommand("stopsound")
                        if v:IsCP() then
                            v:SendCombineMessage(ply:Nick() .. " HAS UPDATED THE STABILIZATION LEVEL TO: IMPERIAL ESCALATION", Color(255, 0, 0))
                        end
                    end
                    impulse.Dispatch.SetCityCode(4)
                else
                    ply:Notify("You are not a high enough rank to use this command.")
                end
			elseif code == 5 then
				if timer.Exists("code4siren") or timer.Exists("code3siren") then
					timer.Remove("code4siren")
					timer.Remove("code3siren")
				end
				timer.Simple(0.5, function() sound.Play("ambient/levels/citadel/zapper_ambient_loop1.wav", Vector(-8618.349609375, 4612.1752929688, 365.13729858398), 180, 100, 1) end)
				if ply:IsSuperAdmin() then
                    for k, v in pairs(player.GetAll()) do
                        v:ConCommand("stopsound")
                        if v:IsCP() then
                            v:SendCombineMessage(ply:Nick() .. " HAS UPDATED THE STABILIZATION LEVEL TO: SOCIETAL COLLAPSE", Color(139, 0, 0))
                        end
                    end
                    impulse.Dispatch.SetCityCode(5)
                else
                    ply:Notify("You cannot use this command.")
                end
			end
        else
            ply:Notify("You cannot use this command unless you are a supervisor of the Galactic Empire.")
        end
    end
}   

impulse.RegisterChatCommand("/dangerlevel", dangerLevelChange)]]

local banCommand = {
    description = "Bans the specified player from the server. (time in minutes)",
    requiresArg = true,
    adminOnly = true,
    onRun = function(ply, arg, rawText)
        if ply:IsAdmin() or ply:IsLeadAdmin() or ply:IsSuperAdmin() then
            local name = arg[1]
            local plyTarget = impulse.FindPlayer(name)
            local time = arg[2]
            if not time or not tonumber(time) then
                return ply:Notify("No time value supplied.")
            end
            time = tonumber(time)
            if time < 0 then
                return ply:Notify("Negative time values are not allowed.")
            end
            if time > 10000000 then
                time = 0
            end
            local reason = ""
            for v,k in pairs(arg) do
                if v > 2 then
                    reason = reason.." "..k
                end
            end
            reason = string.Trim(reason)
            if plyTarget and ply != plyTarget then
                if plyTarget:IsSuperAdmin() then
                    return ply:Notify("You can not ban this user.")
                end
                VyHub.Ban:create(plyTarget:SteamID64(), time, reason, ply:SteamID64())
                ply:Notify("You have banned "..plyTarget:SteamName().." for "..time.." minutes.")
            else
                return ply:Notify("Could not find player: "..tostring(name))
            end
        end
    end
}

impulse.RegisterChatCommand("/ban", banCommand)

local warnCommand = {
    description = "Warns the specified player (reason is required).",
    requiresArg = true,
    adminOnly = true,
    onRun = function(ply, arg, rawText)
        if ply:IsAdmin() or ply:IsLeadAdmin() or ply:IsSuperAdmin() then
            local name = arg[1]
            local plyTarget = impulse.FindPlayer(name)
            local reason = ""
            for v,k in pairs(arg) do
                if v > 1 then
                    reason = reason.." "..k
                end
            end
            reason = string.Trim(reason)
            if reason == "" then
                return ply:Notify("No reason provided.")
            end
            if plyTarget and ply != plyTarget then
                VyHub.Warning:create(plyTarget:SteamID64(), reason, ply:SteamID64())                
                ply:Notify("You have warned "..plyTarget:SteamName().." for "..reason..".")
            end
        end
    end
}
impulse.RegisterChatCommand("/warn", warnCommand)

if CLIENT then
	local broadcastColor = Color(153, 0, 0)
	local talkCol = Color(255, 255, 100)
	local dispatchCol = Color(30, 125, 137)
	local commandCol = Color(255, 150, 0)
	local vortCol = Color(153, 52, 255)
	local squadCol = Color(75, 155, 45)

	surface.CreateFont("Impulse-ChatBroadcast", {
		font = "Linux Libertine Slanted",
		size = 19,
		weight = 800,
		antialias = true,
		shadow = true
    })

   	surface.CreateFont("Impulse-VortCall", {
		font = "Anyong",
		size = 19,
		weight = 700,
		antialias = true,
		shadow = true
    })

	impulse.RegisterChatClass(50, function(message, speaker)
		impulse.customChatFont = "Impulse-ChatBroadcast"
		chat.AddText(broadcastColor, "[CITY BROADCAST] ", speaker:Name(), ": ", talkCol, message)
	end)

	impulse.RegisterChatClass(51, function(message, speaker)
		if speaker:Team() == TEAM_CWU then
			local cwuclasses = {"Ministry of Labor - Maintenance", "Ministry of Commerce", "Ministry of Health - Medicine", "Ministry of Labor - Refinery", "Ministry of Health - I.C.T."}
			if speaker:GetTeamRank() >= 1 then
				chat.AddText(team.GetColor(speaker:Team()), speaker:Name(), " shows ID: ", speaker:Name(), ", ", team.GetName(speaker:Team()) .. ", Branch: " .. cwuclasses[speaker:GetTeamClass()])
			else
				chat.AddText(team.GetColor(speaker:Team()), speaker:Name(), " shows ID: ", speaker:Name(), ", ", team.GetName(speaker:Team()) .. ", Branch: Unassigned")
			end
		else
			chat.AddText(team.GetColor(speaker:Team()), speaker:Name(), " shows ID: ", speaker:Name(), ", ", team.GetName(speaker:Team()))
		end
	end)

	impulse.RegisterChatClass(52, function(message, speaker)
		impulse.customChatFont = "Impulse-ChatRadio"
		chat.AddText(dispatchCol, "Dispatch says over the radio of ", speaker:Name(), ": Attention, you have been charged with: ", message, " You are judged guilty by civil protection teams.")
	end)

	impulse.RegisterChatClass(53, function(message, speaker)
		impulse.customChatFont = "Impulse-ChatRadio"
		chat.AddText(commandCol, "[COMMAND RADIO] ", speaker:Name(), ": ", message)
	end)

	impulse.RegisterChatClass(54, function(message, speaker)
		impulse.customChatFont = "Impulse-VortCall"

		chat.AddText(vortCol, "[VORT CHAT] ", speaker:Name(), ": ", message)
	end)

	impulse.RegisterChatClass(100, function(message, speaker)
		impulse.customChatFont = "Impulse-VortCall"

		chat.AddText(Color(150, 0, 0), "[ZOMB COMMS] ", speaker:Name(), ": ", message)
	end)

	impulse.RegisterChatClass(55, function(message, speaker)
		impulse.customChatFont = "Impulse-ChatRadio"
		chat.AddText(squadCol, "[SQUAD RADIO] ", speaker:Name(), ": ", message)
	end)
end

local function StationaryRadioCommand(ply, message)
	local trace = {}
	trace.start = ply:EyePos()
	trace.endpos = trace.start + ply:GetAimVector() * 85
	trace.filter = ply

	local tr = util.TraceLine(trace)
	local ent = tr.Entity

	if ent and IsValid(ent) and ent:GetClass() == "impulse_hl2rp_rebelradio" then
		ent:Transmit(ply, message)
	end
end

hook.Add("RadioMessageFallback", "impulseStationaryRadio", StationaryRadioCommand)

impulse.RegisterChatCommand("/addmoney", {
    description = "Add money to the specified player.",
    requiresArg = true,
    superAdminOnly = true,
    onRun = function(ply, arg, rawText)
        local targ = player.GetBySteamID(arg[1])
        local money = arg[2]

        if not ( money or tonumber(money) ) then
            ply:Notify("Invalid Value!")
            return
        end

        if not ( targ or IsValid(targ) ) then
            ply:Notify("Could not find player: "..tostring(arg[1]).." (needs SteamID value)")
        end
    
        if ( targ and IsValid(targ) ) then
            targ:GiveMoney(money)
            ply:Notify("You have given "..targ:SteamName().."  "..money.." Tokens.")
            if ( target == ply ) then
                for k, v in pairs(player.GetAll()) do
                    if not ( v:IsLeadAdmin() ) then
                        continue
                    end

                    v:AddChatText(Color(241, 111, 3), "[ops] Moderator "..ply:SteamName().." has given "..targ:SteamName().." "..money.." Tokens.")
                end
            end
        end
    end
})