function PLUGIN:PlayerDeath(ply)
	ply:StopDrugb()
		ply:SetRunSpeed(impulse.Config.JogSpeed)	
end

function PLUGIN:OnPlayerChangedTeam(ply, oldTeam, newTeam)
	if newTeam != TEAM_CITIZEN or newTeam != TEAM_CWU then
		ply:StopDrugb()
						    ply:IsDrunk(false)	
		ply:SetRunSpeed(impulse.Config.JogSpeed)		
	end
end

function meta:StopDrugb()
	self:SetLocalSyncVar(SYNC_DRUGB, nil)
	self:SetRunSpeed(impulse.Config.JogSpeed)
	  						    self:SetDrunk(false)	
		    self:StripWeapon("weapon_fists") 	    
	if timer.Exists("impulseInsanityEvolution"..self:SteamID()) then
	self:SetRunSpeed(impulse.Config.JogSpeed)
	    self:IsDrunk(false)
	   						    self:StripWeapon("weapon_fists") 
		timer.Remove("impulseInsanityEvolution"..self:SteamID())
	end
end

function meta:MakeDrugb(level)
	level = level or 1

	self:SetLocalSyncVar(SYNC_DRUGB, level)

	local lv = (5 - level)

	if lv != 0 then
		timer.Create("impulseInsanityEvolution"..self:SteamID(), 0, (5 - level), function()
			if IsValid(self) and self:GetSyncVar(SYNC_DRUGB, nil) and self:Alive() then
				self:SetLocalSyncVar(SYNC_DRUGB, math.Clamp(self:GetSyncVar(SYNC_DRUGB, 0) + 1, 1, 5))
				local i = self:GetSyncVar(SYNC_DRUGB, 0)
				if i == 5 then
					timer.Simple(math.random(0, 0), function()
						if IsValid(self) and self:GetSyncVar(SYNC_DRUGB, nil) and self:Alive() then
							self:SetLocalSyncVar(SYNC_DRUGB, 6)
							self:SetRunSpeed(190)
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