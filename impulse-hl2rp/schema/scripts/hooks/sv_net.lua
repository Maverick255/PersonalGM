util.AddNetworkString("impulseHL2RPTerminalLeave")
util.AddNetworkString("impulseHL2RPRankUse")
util.AddNetworkString("impulseHL2RPRankBecome")
util.AddNetworkString("impulseHL2RPTerminalCharge")
util.AddNetworkString("impulseHL2RPOpenLocker")
util.AddNetworkString("impulseHL2RPUseLocker")
util.AddNetworkString("impulseHL2RPCombineOverlayBoot")
util.AddNetworkString("impulseHL2RPChargesRequest")
util.AddNetworkString("impulseHL2RPChargesGet")
util.AddNetworkString("impulseHL2RPChargesEdit")
util.AddNetworkString("impulseHL2RPDemoteCP")
util.AddNetworkString("impulseHL2RPTearGasFX")
util.AddNetworkString("impulseHL2RPInspectBody")
util.AddNetworkString("impulseHL2RPInspectBodyComplete")
util.AddNetworkString("impulseHL2RPVortessenceStart")
util.AddNetworkString("impulseHL2RPTheatreControls")
util.AddNetworkString("impulseHL2RPTheatreAction")
util.AddNetworkString("combinecommsnetwork")
util.AddNetworkString("callsignset")
util.AddNetworkString("deepdiscordwebhook")

    util.AddNetworkString("train")
    util.AddNetworkString("ration_announce")
    util.AddNetworkString("ration")
    util.AddNetworkString("trainspawnammo")
    util.AddNetworkString("trainspawnlaundry")
    util.AddNetworkString("trainspawnration")
    
if SERVER then
    util.AddNetworkString("StartDrunkEffect")
    
    -- Function to start the drunk effect
    function StartDrunkEffect(ply)
        if not IsValid(ply) then return end
        
        -- Send a message to the client to start the effect
        net.Start("StartDrunkEffect")
        net.Send(ply)
    end

    -- Example command to trigger the drunk effect
    concommand.Add("start_drunk", function(ply)
        StartDrunkEffect(ply)
    end)
end

if CLIENT then
    local isDrunk = false
    local drunkTimer = 0

    -- Receive the start drunk effect message
    net.Receive("StartDrunkEffect", function()
        isDrunk = true
        drunkTimer = CurTime() + 10 -- Duration of the drunk effect (10 seconds)
    end)

    -- Think hook to apply the drunk effect
    hook.Add("Think", "DrunkMovement", function()
        if isDrunk then
            if CurTime() > drunkTimer then
                isDrunk = false -- Stop the effect after the duration
                return
            end
            
            local ply = LocalPlayer()
            if IsValid(ply) then
                -- Randomly adjust the player's position
                local offsetX = math.random(-5, 5) * 0.1
                local offsetY = math.random(-5, 5) * 0.1
                local offsetZ = math.random(-1, 1) * 0.1

                -- Apply the offsets to the player's position
                ply:SetPos(ply:GetPos() + Vector(offsetX, offsetY, offsetZ))
                
                -- Optionally, you can also apply a random rotation to simulate stumbling
                local ang = ply:GetAngles()
                ang.pitch = ang.pitch + math.random(-1, 1)
                ang.yaw = ang.yaw + math.random(-1, 1)
                ang.roll = ang.roll + math.random(-1, 1)
                ply:SetAngles(ang)
            end
        end
    end)
end
function GetPlayerCount()
	local playercount = 0
	for k, v in pairs(player.GetAll()) do
		playercount = playercount + 1
	end
	return playercount
end
function GetCombineCount()
	local cps = 0
	for k, v in pairs(player.GetAll()) do
		if v:IsCP() then
			cps = cps + 1
		end
	end
	return cps
end
function GetCPCount()
	local cps = 0
	for k, v in pairs(player.GetAll()) do
		if v:Team() == TEAM_CP then
			cps = cps + 1
		end
	end
	return cps
end
function GetOTACount()
	local cps = 0
	for k, v in pairs(player.GetAll()) do
		if v:Team() == TEAM_OTA then
			cps = cps + 1
		end
	end
	return cps
end


net.Receive("impulseHL2RPTerminalLeave", function(len, ply)
	if IsValid(ply) and ply:IsCP() then
		local terminal = ply.Terminal

		if terminal and IsValid(terminal) then
			terminal:RemoveUser(ply)
		end
	end
end)

net.Receive("impulseHL2RPRankBecome", function(len, ply) -- needs more validation checks
    local division = net.ReadUInt(8)
	local rank = net.ReadUInt(8)
    local ply = net.ReadEntity()
	local div = division
    local team = ""
    local ranktwo = rank - 4
    if IsValid(ply) and ply:Team() == TEAM_OTA then
        team = "TEAM_OTA"
        local plyrank = ply:GetTeamWhitelist(team)
		if plyrank >= ranktwo && ply:GetTeamClass() == division then
			ply:SetTeamRank(rank)
		elseif rank == RANK_OWG and div > CLASS_MACE then
			ply:Notify("You cannot become anything other than MACE or ECHO as a Grunt.")
		elseif plyrank >= ranktwo then
			if ply:CanBecomeTeamClass(division, true) then
				--ply:ClearInventory(1)
                --Why are we clearing inventories?
                ply:SetTeamClass(division)
                ply:SetTeamRank(rank)
                ply:EmitSound( "ambient/levels/prison/radio_random12.wav", SNDLVL_NORM)
                ply:EmitSound( "items/suitchargeok1.wav", SNDLVL_NORM)
                ply:Notify( "You have changed your rank and division.")
                net.Start("impulseHL2RPCombineOverlayBoot")
				net.Send(ply)
				hook.Run("PlayerSetCombineRank", ply, rank, division)
			else
                ply:Notify("You cannot become this division or you already are this division.")
			end
		else
			ply:Notify("You do not occupy the correct whitelist level.")
		end
		 elseif IsValid(ply) and ply:Team() == TEAM_CP then
        team = "TEAM_CP"
        local plyrank = ply:GetTeamWhitelist(team)
        print(ply:GetTeamWhitelist(team))
        print(division)
        print(rank)
		if plyrank >= ranktwo && ply:GetTeamClass() == division then
			ply:SetTeamRank(rank)
		elseif rank == RANK_I5 and division != CLASS_UNION then
			ply:Notify("You cannot become anything other than UNION as an i5.")
        elseif plyrank >= ranktwo then
            if ply:CanBecomeTeamClass(division, true) then
				--ply:ClearInventory(1)
				--Seriously, why are we clearing inventories??
                ply:SetTeamClass(division)
                ply:SetTeamRank(rank)
                ply:EmitSound( "ambient/levels/prison/radio_random12.wav", SNDLVL_NORM)
                ply:EmitSound( "items/suitchargeok1.wav", SNDLVL_NORM)
                ply:Notify( "You have changed your rank and division.")
				net.Start("impulseHL2RPCombineOverlayBoot")
				net.Send(ply)
				hook.Run("PlayerSetCombineRank", ply, rank, division)
            else
                ply:Notify("You cannot become this division or you already are this division.")
            end
		else
			ply:Notify("You do not occupy the correct whitelist level.")
        end
	elseif IsValid(ply) and ply:Team() == TEAM_CA then
        team = "TEAM_CA"
        local plyrank = ply:GetTeamWhitelist(team)
        if plyrank >= ranktwo then
            if ply:CanBecomeTeamClass(division, true) then
				--ply:ClearInventory(1)
				--I'm not saying it again.
                ply:SetTeamClass(division)
                ply:SetTeamRank(rank)
                ply:EmitSound( "ambient/levels/prison/radio_random12.wav", SNDLVL_NORM)
                ply:EmitSound( "items/suitchargeok1.wav", SNDLVL_NORM)
                ply:Notify( "You have changed your rank and division.")
				net.Start("impulseHL2RPCombineOverlayBoot")
				net.Send(ply)
				hook.Run("PlayerSetCombineRank", ply, rank, division)
            else
                ply:Notify("You cannot become this division or you already are this division.")
            end
		else
			ply:Notify("You do not occupy the correct whitelist level.")
        end
	elseif IsValid(ply) and ply:Team() == TEAM_CWU then
        team = "TEAM_CW"
        local plyrank = ply:GetTeamWhitelist(team)
        if plyrank >= ranktwo then
            if ply:CanBecomeTeamClass(division, true) then
                ply:SetTeamClass(division)
                ply:SetTeamRank(rank)
                ply:EmitSound( "ambient/levels/prison/radio_random12.wav", SNDLVL_NORM)
                ply:EmitSound( "items/suitchargeok1.wav", SNDLVL_NORM)
                ply:Notify( "You have changed your rank and division.")
				net.Start("impulseHL2RPCombineOverlayBoot")
				net.Send(ply)
				hook.Run("PlayerSetCombineRank", ply, rank, division)
            else
                ply:Notify("You cannot become this division or you already are this division.")
            end
		else
			ply:Notify("You do not occupy the correct whitelist level.")
        end
	else
        ply:SetTeamClass(division)
        ply:SetTeamRank(rank)
        ply:EmitSound( "ambient/levels/prison/radio_random12.wav", SNDLVL_NORM)
        ply:EmitSound( "items/suitchargeok1.wav", SNDLVL_NORM)
        ply:Notify( "You have changed your rank and division.")
	end
end)

net.Receive("impulseHL2RPTerminalCharge", function(len, ply)
	if ply:Team() != TEAM_CP then
		return
	end

	local count = net.ReadUInt(4)

	if not isnumber(count) or count > impulse.Config.MaxArrestCharges then
		return
	end

	local target = ply.ArrestedDragging
	if not target or not IsValid(target) or not ply:CanArrest(target) or target.InJail or target.BeingArrested then -- see if target is real and can be arrested
		return
	end

	target = Entity(ply.ArrestedDragging:EntIndex()) -- fix for an issue?

	if target:GetSyncVar(SYNC_ARRESTED, false) == false then -- see if target is arrested
		return
	end
	
	local charges = {}
	local sounds = {"npc/overwatch/radiovoice/attentionyouhavebeenchargedwith.wav"}
	local chargeNames = ""
	local time = 0

	for i=1,count do
		local charge = net.ReadUInt(8)
		local chargeData = impulse.Config.ArrestCharges[charge]

		if chargeData then
			time = time + (chargeData.severity * 60)

			table.insert(charges, charge)
			table.insert(sounds, chargeData.sound)

			if i == count then
				chargeNames = chargeNames..chargeData.name
			else
				chargeNames = chargeNames..chargeData.name.." "
			end
		end
	end

	chargeNames = chargeNames.."."

	table.insert(sounds, "npc/overwatch/radiovoice/youarejudgedguilty.wav")

	local maxTime = impulse.Config.MaxJailTimeGrunt

	if ply:IsCPCommand() then
		maxTime = impulse.Config.MaxJailTime
	end

	time = math.Clamp(time, impulse.Config.MinJailTime, maxTime)

	target.BeingJailed = time
	local delay = ply:EmitQueuedSounds(sounds, 1)

	for v,k in pairs(player.GetAll()) do
		if (ply:GetPos() - k:GetPos()):LengthSqr() <= (impulse.Config.TalkDistance ^ 2) then 
			k:SendChatClassMessage(52, chargeNames, ply)
		end
	end

	timer.Simple(delay, function()
		if IsValid(target) and target:IsPlayer() then
			target:Jail(time, charges)
			target.BeingJailed = nil

			hook.Run("PlayerJailed", target, ply, time, charges)
		end
	end)
end)

net.Receive("impulseHL2RPChargesRequest", function(len, ply)
	if (ply.nextChargesRequest or 0) > CurTime() then return end
	ply.nextChargesRequest = CurTime() + 2

	if not IsValid(ply.Terminal) then
		return
	end

	if not ply.Terminal:GetConvictIndex() then
		return
	end

	if not ply:CanUseTerminalConvicts() then
		return
	end

	local id = net.ReadUInt(8)
	local targ = Entity(id)
	
	if IsValid(targ) and targ:IsPlayer() and targ.InJail then
		local jailInfo = impulse.Arrest.Prison[targ.InJail][id]

		if jailInfo then
			local charges = jailInfo.jailData

			if charges then
				net.Start("impulseHL2RPChargesGet")
				net.WriteTable(charges)
				net.Send(ply)
			else
				ply:Notify("No charges data for "..targ:Nick()..".")
			end
		end
	end
end)

net.Receive("impulseHL2RPChargesEdit", function(len, ply)
	if (ply.nextChargesEdit or 0) > CurTime() then return end
	ply.nextChargesEdit = CurTime() + 2

	if not IsValid(ply.Terminal) then
		return
	end

	if not ply.Terminal:GetConvictIndex() then
		return
	end

	if not ply:CanUseTerminalConvicts() then
		return
	end

	local cycles = net.ReadUInt(8)
	local id = net.ReadUInt(8)
	local target = Entity(id)

	cycles = math.Clamp(cycles, 1, (impulse.Config.MaxJailTime / 60))

	if target and IsValid(target) and target:IsPlayer() and target.InJail then
		local jailInfo = impulse.Arrest.Prison[target.InJail][target:EntIndex()]

		if jailInfo then
			local start = jailInfo.start
			local oldDur = jailInfo.duration
			local newDur = cycles * 60
			local delta = (newDur + start) - CurTime()
			delta = math.Clamp(delta, 0, impulse.Config.MaxJailTime)

			timer.Adjust(target:UserID().."impulsePrison", delta, function()
				if IsValid(target) and target.InJail then
					target:UnJail()
				end
			end)

			impulse.Arrest.Prison[target.InJail][target:EntIndex()].duration = newDur
			target:SendJailInfo(delta)

			target:Notify("Your sentence has been changed to "..cycles.." cycles by a Civil Protection officer.")
			ply:Notify(target:Nick().."'s sentence has been changed to "..cycles.." cycles.")

			hook.Run("PlayerJailSentenceEdit", ply, target, oldDur, newDur)
		end
	end
end)

net.Receive("impulseHL2RPDemoteCP", function(len, ply)
	if (ply.nextDemoteCP or 0) > CurTime() then return end
	ply.nextDemoteCP = CurTime() + 2

	if not IsValid(ply.Terminal) then
		return
	end

	if ply:Team() != TEAM_CP or not ply:GetTeamRank() or ply:GetTeamRank() < RANK_DVL then
		return
	end

	local targ = net.ReadEntity()

	if not targ or not IsValid(targ) or not targ:IsPlayer() or targ:Team() != TEAM_CP then
		return
	end

	if targ:GetTeamRank() and targ:GetTeamRank() >= RANK_DVL or targ:IsAdmin() then
		return
	end

	if ply:GetTeamRank() == RANK_DVL and (ply.totalCPDemotes or 0) > 3 then
		return ply:Notify("You've demoted too many units.")
	end

	if targ.impulseData.CombineBan then
		return ply:Notify("Target already has an active combine ban.")
	end

	local cTime = os.time()
	local length = 30 -- 30 min

	if ply:GetTeamRank() == RANK_CMD then
		length = 2880 -- 2 days
	end

	length = length * 60

	local eTime = cTime + length

	targ.impulseData.CombineBan = eTime
	targ:SaveData()

	targ:SetTeam(impulse.Config.DefaultTeam)

	local howLong = string.NiceTime(length)

	targ:Notify("You have been demoted from CP by "..ply:Nick().." you will be unable to access combine teams for "..howLong..".")
	ply:Notify("You have demoted "..targ:Nick()..". They will be unable to access combine teams for "..howLong..".")
	ply.totalCPDemotes = (ply.totalCPDemotes or 0) + 1

	hook.Run("OnCPDemoted", ply, targ)
end)

net.Receive("impulseHL2RPInspectBody", function(len, ply)
	if (ply.nextBodyCheck or 0) > CurTime() then return end
	ply.nextBodyCheck = CurTime() + 2

	if ply:Team() != TEAM_CP or ply:GetTeamClass() != CLASS_JURY then
		return
	end

	local body = net.ReadEntity()

	if not IsValid(body) or body:GetClass() != "prop_ragdoll" then
		return
	end

	if body:GetPos():DistToSqr(ply:GetPos()) > (400 ^ 2) then
		return
	end

	if not body.Killer or not body.DmgInfo then
		return
	end

	local isCp = false

	if impulse.Anim.GetModelClass(body:GetModel()) == "metrocop" then
		isCp = true
	end

	local wep = body.DmgWep or "unknown"
	local killer

	if isCp and math.random(1, 1) == 1 and IsValid(body.Killer) and body.Killer:IsPlayer() and not body.Killer:IsCP() and not body.Inspected then
		killer = body.Killer:Nick()
	end
	local cantBOL = false
	if (body.Killer.lastDeath or 0) > (body.creationTime or 0) then
		cantBOL = true
	end

	if (not body.NoBodycamID and killer and not body.Killer:IsDispatchBOL()) and (not cantBOL) then
		body.Killer:AddDispatchBOL(10, 1200) -- assault on pt and 20 mins
		ply:Notify(killer.." has been automatically added to the BOL index.")
	end

	net.Start("impulseHL2RPInspectBodyComplete")
	net.WriteBool(body.FallDeath or false)
	net.WriteString(wep)
	net.WriteString(killer or "")
	net.WriteBool(cantBOL)
	net.Send(ply)

	body.Inspected = true
end)

net.Receive( "impulseHL2RPUseLocker", function(ply, ent)
    if ent:GetBodygroup( 1 ) == 6 then
        ent:SetBodygroup( 1, 0 )
    elseif ent:GetBodygroup( 1 ) == 0 then
        ent:SetBodygroup( 1, 6 )
    end
end )