function PLUGIN:CheckMenuInput()
	if input.IsKeyDown(KEY_F6) and not IsValid(PDA_MENU) and (LocalPlayer():GetTeamRank() or 0) != 0 and (LocalPlayer():Team() == TEAM_CP or LocalPlayer():Team() == TEAM_OTA) then
		PDA_MENU = vgui.Create("impulsePDAMenu")
	end
end

local updateWaiting = false
function PLUGIN:OnSyncUpdate(var, targ, val) -- live update for pda menu
	local squadVars = squadVars or {
		[SYNC_SQUAD_ID] = true,
		[SYNC_SQUAD_LEADER] = true
	}

	if not squadVars[var] then
		return
	end

	if not IsValid(PDA_MENU) then
		return
	end

	if updateWaiting then
		return
	end
	
	updateWaiting = true -- hacky fix because data is sent rapidly
	timer.Simple(0.1, function()
		updateWaiting = false

		if IsValid(PDA_MENU) then
			PDA_MENU:SetupPDA()
		end
	end)
end

function PLUGIN:PostDrawOpaqueRenderables(bDrawingDepth,bDrawingSkybox)
	if bDrawingDepth or bDrawingSkybox then return end
	local lp = LocalPlayer()
	if not lp:IsCP() then
		return
	end

	local squadId = lp:GetSyncVar(SYNC_SQUAD_ID, 0)
    local squadComp = {}

    for v,k in pairs(team.GetPlayers(lp:Team())) do
		if k == lp then continue end
		if k:GetMoveType() == MOVETYPE_NOCLIP then
                continue
            end
        if k:GetSyncVar(SYNC_SQUAD_ID, -1) == squadId then
            if k:GetSyncVar(SYNC_SQUAD_LEADER, false) then
                squadComp[#squadComp+1] = k
            else
                squadComp[#squadComp+1] = k
            end
        end
    end
	if #squadComp > 0 then
		halo.Add(squadComp,Color(75, 155, 45, 255), 0, 0, 1, nil, true)
	end
end