function PLUGIN:PlayerDeath(ply)
	ply:StopDrug()
end

function PLUGIN:OnPlayerChangedTeam(ply, oldTeam, newTeam)
	if newTeam != TEAM_CITIZEN or newTeam != TEAM_CWU then
		ply:StopDrug()
	end
end

function meta:StopDrug()
	self:SetLocalSyncVar(SYNC_DRUG, nil)
	self:SetRunSpeed(impulse.Config.JogSpeed)
						    self:SetDrunk(false)
						    self:StripWeapon("weapon_fists")						    
	if timer.Exists("impulseInsanityEvolution"..self:SteamID()) then
		timer.Remove("impulseInsanityEvolution"..self:SteamID())
	end
end

function meta:MakeDrug(level)
	level = level or 1
	
	self:SetLocalSyncVar(SYNC_DRUG, level)

	local lv = (5 - level)

	if lv != 0 then
		timer.Create("impulseInsanityEvolution"..self:SteamID(), 0, (5 - level), function()
			if IsValid(self) and self:GetSyncVar(SYNC_DRUG, nil) and self:Alive() then
				self:SetLocalSyncVar(SYNC_DRUG, math.Clamp(self:GetSyncVar(SYNC_DRUG, 0) + 1, 1, 5))

				local i = self:GetSyncVar(SYNC_DRUG, 0)
				if i == 5 then
					timer.Simple(math.random(0, 0), function()
						if IsValid(self) and self:GetSyncVar(SYNC_DRUG, nil) and self:Alive() then
						    self:SetRunSpeed(200)
										    self:SetDrunk(true)
						    self:Give("weapon_fists")
							self:SetLocalSyncVar(SYNC_DRUG, 6)
						end
					end)
				end
			end
		end)
	end
end