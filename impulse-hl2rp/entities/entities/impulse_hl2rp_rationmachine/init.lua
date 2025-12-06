AddCSLuaFile("shared.lua")
AddCSLuaFile("cl_init.lua")
include("shared.lua")

function ENT:Initialize()
    self:SetModel("models/props_combine/combine_dispenser.mdl")
    self:SetSolid(SOLID_BBOX)
    self:SetUseType(SIMPLE_USE)
    self:SetPlaybackRate(1)
    self:SetLight(3)

    self.dispenseAnim = self:LookupSequence("dispense_package")

    self.RationsOpen = false
    self.RationCloseTime = 0
end

local rationModels = {
    [TEAM_CITIZEN] = "models/weapons/w_package.mdl",
    [TEAM_CWU] = "models/weapons/w_package.mdl",
    [TEAM_CP] = "models/weapons/w_package.mdl",
    [TEAM_OTA] = "models/weapons/w_package.mdl",
    [TEAM_CA] = "models/weapons/w_package.mdl",
    [TEAM_VORT] = "models/weapons/w_package.mdl"
}

local rationItemsMarginal = {
    [TEAM_CITIZEN] = "card_civ",
    [TEAM_CWU] = "card_cwu",
    [TEAM_CP] = "card_cp",
    [TEAM_OTA] = "card_ota",
    [TEAM_CA] = "card_ca",
    [TEAM_VORT] = "card_vort"
}

local rationFood = {
    [TEAM_CITIZEN] = "food_noodles",
    [TEAM_CWU] = "food_cheese",
    [TEAM_CP] = "food_ration",
    [TEAM_OTA] = "food_ration",
    [TEAM_CA] = "food_ration",
    [TEAM_VORT] = "food_pear"
}

local rationItems = {
    [TEAM_CITIZEN] = "card_civ",
    [TEAM_CWU] = "card_cwu",
    [TEAM_CP] = "card_cp",
    [TEAM_OTA] = "card_ota",
    [TEAM_CA] = "card_ca",
    [TEAM_VORT] = "card_vort"
}

local rationFoodMarginal = {
    [TEAM_CITIZEN] = "food_noodles",
    [TEAM_CWU] = "food_noodles",
    [TEAM_CP] = "food_ration",
    [TEAM_OTA] = "food_ration",
    [TEAM_CA] = "food_ration",
    [TEAM_VORT] = "food_apple"
}

function ENT:Use(activator, caller)
	if (activator:Team() == TEAM_CP or activator:Team() == TEAM_OTA) and timer.Exists(self:GetCreationID() .. "rationhack") then
		activator:Notify("You have successfully stopped a hack on the ration center. 500 credits awarded.")
		activator:GiveMoney(400)
		self:StopSound("ambient/alarms/alarm_citizen_loop1.wav")
		timer.Remove(self:GetCreationID() .. "rationhack")
		timer.Remove("rhackspawn1")
		timer.Remove("rhackspawn2")
		timer.Remove("rhackspawn3")
		timer.Remove("rhackspawn4")
		timer.Remove("rhackspawn5")
		timer.Remove("rhackspawn6")
		timer.Remove("rhackspawn7")
		timer.Remove("rhackspawn8")
	elseif (self.NextDispenseTime or 0) < CurTime() then
		self.NextDispenseTime = CurTime() + 3
		local pos = self:GetPos() + self:GetForward() * 15 + self:GetRight() * -6 + self:GetUp() * -6
		local ang = self:GetAngles()

		if caller.NextRation < CurTime() or caller.RewardRation then
			caller:Notify("Dispensing ration...")

			self:EmitBudgetSound("ambient/machines/combine_terminal_idle4.wav")
			self:ResetSequence(self.dispenseAnim)
			self:SetSequence(self.dispenseAnim)

			caller.RationNotified = false

			local reward
			local rationType

			if caller.RewardRation then
				reward = caller.RewardRation
				caller.RewardRation = nil
			else
				rationType = caller:Team()
				caller.NextRation = CurTime() + impulse.Config.RationTime
			end

			rationType = caller:Team()

			if (rationType == TEAM_CP or rationType == TEAM_OTA) and not caller:GetTeamClass() then -- prevent job switchers abusing rations
				rationType = TEAM_CITIZEN
			end

			local fake = ents.Create("prop_physics")
			
			if reward then
				fake:SetModel("models/weapons/w_packatp.mdl")
			elseif rationModels[rationType] then
				fake:SetModel(rationModels[rationType])
			else
				fake:SetModel("models/weapons/w_packatc.mdl")
			end

			fake:Spawn()
			fake:SetNotSolid(true)
			fake:SetParent(self)
			fake:Fire("SetParentAttachment", "package_attachment")

			self:SetLight(2)
			timer.Simple(1.8, function()
				if not IsValid(self) or not IsValid(fake) then
					return 
				end

				local fPos = fake:GetPos()
				local fAng = fake:GetAngles()

				fake:Remove()

				if not IsValid(activator) then
					return
				end
				local rationchance = math.random(0,10)
				if impulse.Dispatch.GetCityCode() >= 2 then 
					activator:Notify("You have received your ration. Due to the current politstabilization level, you have received reduced money and food.")
					activator:GiveInventoryItem(rationItemsMarginal[activator:Team()], 1, activator:IsCP())
					activator:GiveInventoryItem(rationFoodMarginal[activator:Team()], 1, activator:IsCP())
				elseif rationchance == 10 and (activator:Team(TEAM_CITIZEN) or activator:Team(TEAM_CWU) or activator:Team(TEAM_VORT)) and impulse.Dispatch.GetCityCode() == 1 then
					activator:Notify("You have received your ration and an additional bottle of gin.")
					activator:GiveInventoryItem(rationItems[activator:Team()], 1, activator:IsCP())
					activator:GiveInventoryItem(rationFood[activator:Team()], 1, activator:IsCP())	
					activator:GiveInventoryItem("alc_gin")						
				else
					activator:Notify("You have received your ration.")
					activator:GiveInventoryItem(rationItems[activator:Team()], 1, activator:IsCP())
					activator:GiveInventoryItem(rationFood[activator:Team()], 1, activator:IsCP())
				end
				--[[local ration = ents.Create("impulse_hl2rp_ration")
				ration.Owner = activator
				ration.Reward = reward or nil
				ration.Type = rationType
				ration:SetPos(fPos)
				ration:SetAngles(fAng)

				if reward then
					ration:SetModel("models/weapons/w_packatp.mdl")
				elseif rationModels[rationType] then
					ration:SetModel(rationModels[rationType])
				else
					ration:SetModel("models/weapons/w_packatc.mdl")
				end

				ration:Spawn()]]
			end)

			timer.Simple(2, function()
				if not IsValid(self) then return end
				self:SetLight(3)
			end)
		else
			self:SetLight(1)
			self:EmitBudgetSound("buttons/button19.wav")
			caller:Notify("You must wait "..string.NiceTime(caller.NextRation - CurTime()).." before getting your next ration.")

			timer.Simple(1, function()
				if not IsValid(self) then return end
				self:SetLight(3)
			end)
			self.NextDispenseTime = CurTime() + 2
		end
	end
end