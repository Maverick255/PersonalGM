local WL_IDENTIFIERS = {
    [TEAM_CP] = {"CP_CS_LINE","CP_CS_NUM"},
    [TEAM_OTA] = {"OTA_CS_LINE","OTA_CS_NUM"}
}

function PLUGIN:PlayerSetCombineRank(ply,rank,div)
    if not ply:IsCP() then
        return
    end
    local wlName = WL_IDENTIFIERS[ply:Team()] or {"NULL","NULL"}
    local callSignLine = ply:GetTeamWhitelist(wlName[1]) or -1
    local callSignNum  = ply:GetTeamWhitelist(wlName[2]) or -1
    local callsigns = ply:Team() == TEAM_CP and CP_CALLSIGNS_LINES or OTA_CALLSIGNS_LINES

    if ply:Team() == TEAM_CP or ply:Team() == TEAM_OTA then
        
        if not callsigns[callSignLine] then -- LETS ME HAVE A FUNNY NAME :)
            return
        end

        --if not ply:IsCPCommand() then
        --    return
        --end
        
        local code
        local cpranktable = { "i4", "i3", "i2", "i1", "RL", "OfC", "DvL", "DcO", "CmD" }
        local otaranktable = {"OWS", "EOW", "LDR"}

        if ply:Team() == TEAM_CP then
            code = "I17"
        else
            code = "CTA"
        end
        local generatedName
        if ply:Team() == TEAM_CP then
            generatedName = code..":"..cpranktable[ply:GetTeamRank()].."."..tostring(callsigns[callSignLine or 1].NiceName or "SWAG").."-"..tostring(callSignNum)
        elseif ply:Team() == TEAM_OTA and ply:GetTeamRank() != RANK_ORD then
            generatedName = code..":"..otaranktable[ply:GetTeamRank()].."."..tostring(callsigns[callSignLine or 1].NiceName or "SWAG").."-"..tostring(callSignNum)
        elseif ply:Team() == TEAM_OTA and ply:GetTeamClass() == CLASS_APF then
            generatedName = code..":ADL."..tostring(callsigns[callSignLine or 1].NiceName or "SWAG").."-"..tostring(callSignNum)
        elseif ply:Team() == TEAM_OTA and ply:GetTeamClass() == CLASS_FIST then
            generatedName = code..":ETL."..tostring(callsigns[callSignLine or 1].NiceName or "SWAG").."-"..tostring(callSignNum)
        else
            generatedName = code..":ORD."..tostring(callsigns[callSignLine or 1].NiceName or "SWAG").."-"..tostring(callSignNum)
        end

        ply:SetRPName(generatedName)
        ply:SetSyncVar(SYNC_CALLSIGN_LINE,callSignLine or 1)
        ply:SetSyncVar(SYNC_CALLSIGN_NUM, callSignNum or 1)
        ply:Sync()

        local recipFilter = RecipientFilter()

		for v,k in pairs(player.GetAll()) do
			if k:IsCP() then
				recipFilter:AddPlayer(k)
			end
		end

		net.Start("impulseHL2RPJoinRank")
		net.WriteUInt(ply:EntIndex(), 8)
		net.Send(recipFilter)
        
    end
end