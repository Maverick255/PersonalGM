function PLUGIN:PlayerDeath(ply)
	ply:StopDruge()
end

function PLUGIN:OnPlayerChangedTeam(ply, oldTeam, newTeam)
	if newTeam != TEAM_CITIZEN or newTeam != TEAM_CWU then
		ply:StopDruge()
	end
end

function meta:StopDruge()
	self:SetLocalSyncVar(SYNC_DRUGE, nil)
	self:SetRunSpeed(impulse.Config.JogSpeed)
										    self:SetDrunk(false)
						   						    self:StripWeapon("weapon_fists") 
						   						    
	if timer.Exists("impulseInsanityEvolution"..self:SteamID()) then
		timer.Remove("impulseInsanityEvolution"..self:SteamID())
	end
end

function meta:MakeDruge(level)
	level = level or 1

	self:SetLocalSyncVar(SYNC_DRUGE, level)

	local lv = (5 - level)

	if lv != 0 then
		timer.Create("impulseInsanityEvolution"..self:SteamID(), 0, (5 - level), function()
			if IsValid(self) and self:GetSyncVar(SYNC_DRUGE, nil) and self:Alive() then
				self:SetLocalSyncVar(SYNC_DRUGE, math.Clamp(self:GetSyncVar(SYNC_DRUGE, 0) + 1, 1, 5))

				local i = self:GetSyncVar(SYNC_DRUGE, 0)
				if i == 5 then
					timer.Simple(math.random(0, 0), function()
						if IsValid(self) and self:GetSyncVar(SYNC_DRUGE, nil) and self:Alive() then
							self:SetLocalSyncVar(SYNC_DRUGE, 6)
							self:SetRunSpeed(80)
						   						    self:SetDrunk(true)	
						    self:Give("weapon_fists")						    
						end
					end)
				elseif i == 2 then
					self:AchievementGive("ach_humanity")
				end
			end
		end)
	end
end