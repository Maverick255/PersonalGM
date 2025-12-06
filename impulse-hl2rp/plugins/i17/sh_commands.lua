if string.find(game.GetMap(), "industrial") == nil then return end

local elevatorCommand = {
	description = "Calls the Plaza elevator. (Combine only)",
	requiesAlive = true,
	onRun = function(ply, arg, rawText)
		if not ply:IsCP() then
			return	
		end

		if (ply:GetPos() - Vector(1858.6030273438, 3585.53125, 125.53125)):LengthSqr() <= (800 ^ 2) then
			for v,k in pairs(ents.FindByName("nexus_tunnel_elevator1")) do
				k:Fire("Open")
			end

			ply:Notify("You have called the Plaza elevator.")
		else
			ply:Notify("You are not near the Plaza elevator.")
		end

	end
}

impulse.RegisterChatCommand("/plazaelevator", elevatorCommand)

local outlandsdoorCommand = {
	description = "Opens the Outlands Gate. (Combine only)",
	requiesAlive = true,
	onRun = function(ply, arg, rawText)
		if ply:Team() != TEAM_OTA and ply:Team() != TEAM_CP then
			ply:Notify("You must be a member of the OTA or CP Supervisor to use this.")
			return	
		elseif ply:Team() == TEAM_CP && ply:GetTeamRank() <= RANK_OFC then 
			ply:Notify("You must be a member of the OTA or CP Supervisor to use this.")
			return
		end

		if (ply:GetPos() - Vector(-1065.0389404297, 3573.0354003906, 128.03125)):LengthSqr() <= (800 ^ 2) then
			for v,k in pairs(ents.FindByClass("func_button")) do
				if k:GetPos() == Vector(3131.5, 4063, 3450) then
					k:Fire("use")
				end
			end

			ply:Notify("You have opened the outlands gate.")
		else
			ply:Notify("You are not near the outlands gate.")
		end

	end
}

local outlandsgateCommand = {
	description = "Opens the Outlands Gate. (Combine only)",
	requiesAlive = true,
	onRun = function(ply, arg, rawText)
		if ply:Team() != TEAM_OTA and ply:Team() != TEAM_CP then
			ply:Notify("You must be a member of the OTA or CP Supervisor to use this.")
			return	
		elseif ply:Team() == TEAM_CP && ply:GetTeamRank() <= RANK_OFC then 
			ply:Notify("You must be a member of the OTA or CP Supervisor to use this.")
			return
		end

		if (ply:GetPos() - Vector(-1065.0389404297, 3573.0354003906, 128.03125)):LengthSqr() <= (800 ^ 2) then
			for v,k in pairs(ents.FindByClass("func_button")) do
				if k:GetPos() == Vector(3131.5, 4063, 3450) && !timer.Exists("ozgatecooldown") then
					k:Fire("use")
					timer.Create("ozgatecooldown", 30, 0, function() timer.Remove("ozgatecooldown") end)
					timer.Simple(20, function() k:Fire("use") end)
					for k, v in pairs(player.GetAll()) do
						if v:IsCP() then
							v:SendCombineMessage(ply:Name() .. " HAS OPENED THE WESTERN GATE.", Color(0, 100, 0))
						end
					end
					timer.Simple(20, function()
						for k, v in pairs(player.GetAll()) do
							if v:IsCP() then
								v:SendCombineMessage("THE WESTERN GATE HAS CLOSED.", Color(0, 100, 0))
							end
						end
					end)
				end
			end

			ply:Notify("You have opened the outlands gate.")
		else
			ply:Notify("You are not near the outlands gate.")
		end

	end
}

impulse.RegisterChatCommand("/outlandsgate", outlandsgateCommand)

local outlandsdoorCommand = {
	description = "Opens the Outlands Gate. (Combine only)",
	requiesAlive = true,
	onRun = function(ply, arg, rawText)
		if ply:Team() != TEAM_OTA and ply:Team() != TEAM_CP then
			ply:Notify("You must be a member of the OTA or CP Supervisor to use this.")
			return	
		elseif ply:Team() == TEAM_CP && ply:GetTeamRank() <= RANK_OFC then 
			ply:Notify("You must be a member of the OTA or CP Supervisor to use this.")
			return
		end

		if ((ply:GetPos() - Vector(-11511.002929688, 74.927604675293, 8184.03125)):LengthSqr() <= (800 ^ 2)) or (ply:GetPos() - Vector(-10383.18359375, -1910.3254394531, 8192.03125)):LengthSqr() <= (800 ^ 2) then
			for v,k in pairs(ents.FindByClass("func_button")) do
				if (k:GetPos() == Vector(-11343.5, -36, 8312) or k:GetPos() == Vector(-10465.09375, -1785.5, 8320)) && !timer.Exists("ozdoorcooldown") then
					k:Fire("use")
					timer.Create("ozdoorcooldown", 10, 0, function() timer.Remove("ozdoorcooldown") end)
				end
			end

			ply:Notify("You have opened the outlands base.")
		else
			ply:Notify("You are not near the outlands base.")
		end

	end
}

impulse.RegisterChatCommand("/outlandsbase", outlandsdoorCommand)

local shellbeachCommand = {
	description = "Opens the Shell Beach Gate. (Combine only)",
	requiesAlive = true,
	onRun = function(ply, arg, rawText)
		if ply:Team() != TEAM_OTA and ply:Team() != TEAM_CP then
			ply:Notify("You must be a member of the OTA or CP Supervisor to use this.")
			return	
		elseif ply:Team() == TEAM_CP && ply:GetTeamRank() < RANK_DVL then 
			ply:Notify("You must be a DVL to open the SB Gate remotely.")
			return
		elseif ply:Team() == TEAM_OTA && ply:GetTeamRank() < RANK_ORD then 
			ply:Notify("You must be an Ordinal to open the SB Gate remotely.")
			return
		end

		if (ply:GetPos() - Vector(3707.8176269531, 5632.4028320313, 320.03125)):LengthSqr() <= (800 ^ 2) then
			for v,k in pairs(ents.FindByClass("func_button")) do
				if (k:GetPos() == Vector(2886, 3997, 3611)) && !timer.Exists("sbdoorcooldown") then
					print("Found button")
					k:Fire("use")
					timer.Simple(20, function() k:Fire("use") end)
					timer.Create("sbdoorcooldown", 30, 0, function() timer.Remove("sbdoorcooldown") end)
				else
					print("Couldn't find button")
				end
			end
			for k, v in pairs(player.GetAll()) do
				if v:IsCP() then
					v:SendCombineMessage(ply:Name() .. " HAS OPENED THE NORTHERN GATE.", Color(200, 100, 0))
				end
			end
			timer.Simple(20, function() 
				for k, v in pairs(player.GetAll()) do
					if v:IsCP() then
						v:SendCombineMessage("THE NORTHERN GATE HAS CLOSED.", Color(200, 100, 0))
					end
				end
			end)

			ply:Notify("You have opened the Shell Beach gate.")
		else
			ply:Notify("You are not near the Shell Beach gate.")
		end

	end
}

impulse.RegisterChatCommand("/beachgate", shellbeachCommand)