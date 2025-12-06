function PLUGIN:PlayerDeath(ply)
	ply:StopDrugY()
end

function PLUGIN:OnPlayerChangedTeam(ply, oldTeam, newTeam)
	if newTeam != TEAM_CITIZEN or newTeam != TEAM_CWU then
		ply:StopDrugY()
	end
end

function meta:StopDrugY()
	self:SetLocalSyncVar(SYNC_DRUGY, nil)
	self:SetRunSpeed(impulse.Config.JogSpeed)
						    self:IsDrunk(false)
						    self:StripWeapon("weapon_fists")						    
	if timer.Exists("impulseInsanityEvolution"..self:SteamID()) then
		timer.Remove("impulseInsanityEvolution"..self:SteamID())
	end
end

function meta:MakeDrugY(level)
	level = level or 1

	self:SetLocalSyncVar(SYNC_DRUGY, level)

	local lv = (5 - level)

	if lv != 0 then
		timer.Create("impulseInsanityEvolution"..self:SteamID(), 0, (5 - level), function()
			if IsValid(self) and self:GetSyncVar(SYNC_DRUGY, nil) and self:Alive() then
				self:SetLocalSyncVar(SYNC_DRUGY, math.Clamp(self:GetSyncVar(SYNC_DRUGY, 0) + 1, 1, 5))

				local i = self:GetSyncVar(SYNC_DRUGY, 0)
				if i == 5 then
					timer.Simple(math.random(0, 0), function()
						if IsValid(self) and self:GetSyncVar(SYNC_DRUGY, nil) and self:Alive() then
							self:SetLocalSyncVar(SYNC_DRUGY, 6)
							self:SetRunSpeed(175)
						    self:IsDrunk(true)							
						end
					end)
				elseif i == 2 then
					self:AchievementGive("ach_humanity")
				end
			end
		end)
	end
end