function PLUGIN:PlayerDeath(ply)
	ply:StopDrugc()
end

function PLUGIN:OnPlayerChangedTeam(ply, oldTeam, newTeam)
	if newTeam != TEAM_CITIZEN or newTeam != TEAM_CWU then
		ply:StopDrugc()
	end
end

function meta:StopDrugc()
	self:SetLocalSyncVar(SYNC_DRUGC, nil)
	self:SetRunSpeed(impulse.Config.JogSpeed)
						    self:StripWeapon("weapon_fists")
						    self:SetDrunk(false)						    
	if timer.Exists("impulseInsanityEvolution"..self:SteamID()) then
		timer.Remove("impulseInsanityEvolution"..self:SteamID())
	end
end

function meta:MakeDrugc(level)
	level = level or 1

	self:SetLocalSyncVar(SYNC_DRUGC, level)

	local lv = (5 - level)

	if lv != 0 then
		timer.Create("impulseInsanityEvolution"..self:SteamID(), 0, (5 - level), function()
			if IsValid(self) and self:GetSyncVar(SYNC_DRUGC, nil) and self:Alive() then
				self:SetLocalSyncVar(SYNC_DRUGC, math.Clamp(self:GetSyncVar(SYNC_DRUGC, 0) + 1, 1, 5))

				local i = self:GetSyncVar(SYNC_DRUGC, 0)
				if i == 5 then
					timer.Simple(math.random(0, 0), function()
						if IsValid(self) and self:GetSyncVar(SYNC_DRUGC, nil) and self:Alive() then
							self:SetLocalSyncVar(SYNC_DRUGC, 6)
							self:SetRunSpeed(165)
						    self:Give("weapon_fists")
						    self:SetDrunk(true)
						end
					end)
				elseif i == 2 then
					self:AchievementGive("ach_humanity")
				end
			end
		end)
	end
end