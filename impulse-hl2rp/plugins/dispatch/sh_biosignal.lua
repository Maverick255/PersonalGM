if SERVER then
	util.AddNetworkString("impulseHL2RPBioDeath")

	hook.Add("PlayerDeath", "impulseHL2RPBiosignal", function(victim)
		if victim:IsCP() then
			local recipFilter = RecipientFilter()

			for v,k in pairs(player.GetAll()) do
				if k:IsCP() then
					recipFilter:AddPlayer(k)
				end
			end

			net.Start("impulseHL2RPBioDeath")
			net.WriteUInt(victim:EntIndex(), 8)
			net.WriteUInt(victim:Team(), 8)
			net.WriteUInt(victim:GetTeamRank(), 8)
			net.Send(recipFilter)
		end
	end)
else
	net.Receive("impulseHL2RPBioDeath", function(len, ply)
		local unit = net.ReadUInt(8)
		local team = net.ReadUInt(8)
		local rank = net.ReadUInt(8)
		unit = Entity(unit)
		-- this is literally all i had to do to fix it lol



		local zoneTable = {
			-- First value is the delay time, second value is the location, third is the number for it
			["Transit Block 1"] = 		 {time = 4.75, location = "npc/overwatch/radiovoice/transitblock.wav", number = "npc/overwatch/radiovoice/one.wav"},
			["Transit Block 2"] = 		 {time = 4.75, location = "npc/overwatch/radiovoice/transitblock.wav", number = "npc/overwatch/radiovoice/two.wav"},
			["Politi-Control Section 3"] = {time = 5.25, location = "npc/overwatch/radiovoice/controlsection.wav", number = "npc/overwatch/radiovoice/three.wav"},
			["Politi-Control Section 2"] = {time = 5.25, location = "npc/overwatch/radiovoice/controlsection.wav", number = "npc/overwatch/radiovoice/two.wav"},
			["Politi-Control Section 1"] = {time = 5.25, location = "npc/overwatch/radiovoice/controlsection.wav", number = "npc/overwatch/radiovoice/one.wav"},
			["Politi-Control Section 5"] = {time = 5.25, location = "npc/overwatch/radiovoice/controlsection.wav", number = "npc/overwatch/radiovoice/five.wav"},
			["Distributions Block 1"]=    {time = 5, location = "npc/overwatch/radiovoice/distributionblock.wav", number = "npc/overwatch/radiovoice/one.wav"},
			["Repurposed Area 6"] = 		 {time = 5, location = "npc/overwatch/radiovoice/repurposedarea.wav", number = "npc/overwatch/radiovoice/six.wav"},
			["Repurposed Area 1"] = 		 {time = 5, location = "npc/overwatch/radiovoice/repurposedarea.wav", number = "npc/overwatch/radiovoice/one.wav"},
			["Residential Block 1"] = 	 {time = 5, location = "npc/overwatch/radiovoice/residentialblock.wav", number = "npc/overwatch/radiovoice/one.wav"},
			["Residential Block 2"] = 	 {time = 5, location = "npc/overwatch/radiovoice/residentialblock.wav", number = "npc/overwatch/radiovoice/two.wav"},
			["Residential Block 3"] = 	 {time = 5, location = "npc/overwatch/radiovoice/residentialblock.wav", number = "npc/overwatch/radiovoice/three.wav"},
			["Residential Block 4"] = 	 {time = 5, location = "npc/overwatch/radiovoice/residentialblock.wav", number = "npc/overwatch/radiovoice/four.wav"},
			["Residential Block 5"] = 	 {time = 5, location = "npc/overwatch/radiovoice/residentialblock.wav", number = "npc/overwatch/radiovoice/five.wav"},
			["Residential Block 6"] = 	 {time = 5, location = "npc/overwatch/radiovoice/residentialblock.wav", number = "npc/overwatch/radiovoice/six.wav"},
			["Residential Block 7"] = 	 {time = 5, location = "npc/overwatch/radiovoice/residentialblock.wav", number = "npc/overwatch/radiovoice/seven.wav"},
			["Residential Block 8"] = 	 {time = 5, location = "npc/overwatch/radiovoice/residentialblock.wav", number = "npc/overwatch/radiovoice/eight.wav"},
			["Production Block 1"] = 		 {time = 5, location = "npc/overwatch/radiovoice/productionblock.wav", number = "npc/overwatch/radiovoice/one.wav"},
			["Production Block 2"] = 		 {time = 5, location = "npc/overwatch/radiovoice/productionblock.wav", number = "npc/overwatch/radiovoice/two.wav"},
			["Production Block 3"] = 		 {time = 5, location = "npc/overwatch/radiovoice/productionblock.wav", number = "npc/overwatch/radiovoice/three.wav"},
			["Production Block 4"] = 		 {time = 5, location = "npc/overwatch/radiovoice/productionblock.wav", number = "npc/overwatch/radiovoice/four.wav"},
			["Production Block 5"] = 		 {time = 5, location = "npc/overwatch/radiovoice/productionblock.wav", number = "npc/overwatch/radiovoice/five.wav"},
			["Production Block 6"] = 		 {time = 5, location = "npc/overwatch/radiovoice/productionblock.wav", number = "npc/overwatch/radiovoice/six.wav"},
			["Distributions Block 2"] = 	 {time = 5, location = "npc/overwatch/radiovoice/distributionblock.wav", number = "npc/overwatch/radiovoice/two.wav"},
			["Distributions Block 3"] = 	 {time = 5, location = "npc/overwatch/radiovoice/distributionblock.wav", number = "npc/overwatch/radiovoice/three.wav"},
			["External Jurisdiction 1"] =  {time = 5, location = "npc/overwatch/radiovoice/externaljurisdiction.wav", number = "npc/overwatch/radiovoice/one.wav"},
			["External Jurisdiction 2"] =  {time = 5, location = "npc/overwatch/radiovoice/externaljurisdiction.wav", number = "npc/overwatch/radiovoice/two.wav"},
			["External Jurisdiction 3"] =  {time = 5, location = "npc/overwatch/radiovoice/externaljurisdiction.wav", number = "npc/overwatch/radiovoice/three.wav"},
			["Outlands Tunnel"] = 		 {time = 5, location = "npc/overwatch/radiovoice/outlandzone.wav", number = "npc/overwatch/radiovoice/two.wav"},
			["Repurposed Area 1"] = 		 {time = 5, location = "npc/overwatch/radiovoice/repurposedarea.wav", number = "npc/overwatch/radiovoice/one.wav"},
			["Repurposed Area 2"] = 		 {time = 5, location = "npc/overwatch/radiovoice/repurposedarea.wav", number = "npc/overwatch/radiovoice/two.wav"},
			["Repurposed Area 3"] = 		 {time = 5, location = "npc/overwatch/radiovoice/repurposedarea.wav", number = "npc/overwatch/radiovoice/three.wav"},
			["Repurposed Area 4"] = 		 {time = 5, location = "npc/overwatch/radiovoice/repurposedarea.wav", number = "npc/overwatch/radiovoice/four.wav"},
			["Repurposed Area 5"] = 		 {time = 5, location = "npc/overwatch/radiovoice/repurposedarea.wav", number = "npc/overwatch/radiovoice/five.wav"},
			["High Priority Region 1"] =   {time = 5, location = "npc/overwatch/radiovoice/highpriorityregion.wav", number = "npc/overwatch/radiovoice/one.wav"},
			["High Priority Region 2"] =   {time = 5, location = "npc/overwatch/radiovoice/highpriorityregion.wav", number = "npc/overwatch/radiovoice/two.wav"},
			["High Priority Region 3"] =   {time = 5, location = "npc/overwatch/radiovoice/highpriorityregion.wav", number = "npc/overwatch/radiovoice/three.wav"},
			["High Priority Region 4"] =   {time = 5, location = "npc/overwatch/radiovoice/highpriorityregion.wav", number = "npc/overwatch/radiovoice/four.wav"},
			["High Priority Region 5"] =   {time = 5, location = "npc/overwatch/radiovoice/highpriorityregion.wav", number = "npc/overwatch/radiovoice/five.wav"},
			["High Priority Region 6"] =   {time = 5, location = "npc/overwatch/radiovoice/highpriorityregion.wav", number = "npc/overwatch/radiovoice/six.wav"},
			["High Priority Region 7"] =   {time = 5, location = "npc/overwatch/radiovoice/highpriorityregion.wav", number = "npc/overwatch/radiovoice/seven.wav"},
			["High Priority Region 8"] =   {time = 5, location = "npc/overwatch/radiovoice/highpriorityregion.wav", number = "npc/overwatch/radiovoice/eight.wav"},
			["High Priority Region 9"] =   {time = 5, location = "npc/overwatch/radiovoice/highpriorityregion.wav", number = "npc/overwatch/radiovoice/nine.wav"},
			["Deserviced Area 2"] = 		 {time = 5, location = "npc/overwatch/radiovoice/deservicedarea.wav", number = "npc/overwatch/radiovoice/two.wav"},
			["Stabilization Jurisdiction 1"] = {time = 6, location = "npc/overwatch/radiovoice/stabilizationjurisdiction.wav", number = "npc/overwatch/radiovoice/one.wav"},
			["Stabilization Jurisdiction 2"] = {time = 6, location = "npc/overwatch/radiovoice/stabilizationjurisdiction.wav", number = "npc/overwatch/radiovoice/two.wav"},
			["Stabilization Jurisdiction 3"] = {time = 6, location = "npc/overwatch/radiovoice/stabilizationjurisdiction.wav", number = "npc/overwatch/radiovoice/three.wav"},
			["Stabilization Jurisdiction 4"] = {time = 6, location = "npc/overwatch/radiovoice/stabilizationjurisdiction.wav", number = "npc/overwatch/radiovoice/four.wav"},
			["Stabilization Jurisdiction 5"] = {time = 6, location = "npc/overwatch/radiovoice/stabilizationjurisdiction.wav", number = "npc/overwatch/radiovoice/five.wav"},
			["Station Block 1"] = 		 {time = 5, location = "npc/overwatch/radiovoice/stationblock.wav", number = "npc/overwatch/radiovoice/one.wav"},
			["Station Block 2"] = 		 {time = 5, location = "npc/overwatch/radiovoice/stationblock.wav", number = "npc/overwatch/radiovoice/two.wav"},
			["Station Block 3"] = 		 {time = 5, location = "npc/overwatch/radiovoice/stationblock.wav", number = "npc/overwatch/radiovoice/three.wav"},
			["Station Block 4"] = 		 {time = 5, location = "npc/overwatch/radiovoice/stationblock.wav", number = "npc/overwatch/radiovoice/four.wav"},
			["Station Block 5"] = 		 {time = 5, location = "npc/overwatch/radiovoice/stationblock.wav", number = "npc/overwatch/radiovoice/five.wav"},
			["Canal Block 1"] = 			 {time = 5, location = "npc/overwatch/radiovoice/canalblock.wav", number = "npc/overwatch/radiovoice/one.wav"},
			["Canal Block 2"] = 			 {time = 5, location = "npc/overwatch/radiovoice/canalblock.wav", number = "npc/overwatch/radiovoice/two.wav"},
			["Canal Block 3"] = 			 {time = 5, location = "npc/overwatch/radiovoice/canalblock.wav", number = "npc/overwatch/radiovoice/three.wav"},
			["Canal Block 4"] = 			 {time = 5, location = "npc/overwatch/radiovoice/canalblock.wav", number = "npc/overwatch/radiovoice/four.wav"},
			["Outland Zone 2"] = 			 {time = 5, location = "npc/overwatch/radiovoice/outlandzone.wav", number = "npc/overwatch/radiovoice/two.wav"},
			["Outland Zone 3"] = 			 {time = 5, location = "npc/overwatch/radiovoice/outlandzone.wav", number = "npc/overwatch/radiovoice/three.wav"},
			["Outland Zone 4"] = 			 {time = 5, location = "npc/overwatch/radiovoice/outlandzone.wav", number = "npc/overwatch/radiovoice/four.wav"},
			["Industrial Zone 1"] = 		 {time = 5, location = "npc/overwatch/radiovoice/industrialzone.wav", number = "npc/overwatch/radiovoice/one.wav"},
			["Industrial Zone 2"] = 		 {time = 5, location = "npc/overwatch/radiovoice/industrialzone.wav", number = "npc/overwatch/radiovoice/two.wav"},
			["Industrial Zone 3"] = 		 {time = 5, location = "npc/overwatch/radiovoice/industrialzone.wav", number = "npc/overwatch/radiovoice/three.wav"},
			["Infested Zone 1"] = 		 {time = 5, location = "npc/overwatch/radiovoice/infestedzone.wav", number = "npc/overwatch/radiovoice/one.wav"},
			["Non Patrol Region 1"] = 	 {time = 5, location = "npc/overwatch/radiovoice/nonpatrolregion.wav", number = "npc/overwatch/radiovoice/one.wav"},
			["Non Patrol Region 2"] = 	 {time = 5, location = "npc/overwatch/radiovoice/nonpatrolregion.wav", number = "npc/overwatch/radiovoice/two.wav"},
			["Non Patrol Region 3"] = 	 {time = 5, location = "npc/overwatch/radiovoice/nonpatrolregion.wav", number = "npc/overwatch/radiovoice/three.wav"},
			["Non Patrol Region 4"] = 	 {time = 5, location = "npc/overwatch/radiovoice/nonpatrolregion.wav", number = "npc/overwatch/radiovoice/four.wav"},
			["Non Patrol Region 5"] = 	 {time = 5, location = "npc/overwatch/radiovoice/nonpatrolregion.wav", number = "npc/overwatch/radiovoice/five.wav"},
			["Storm System 1"] = 			 {time = 5, location = "npc/overwatch/radiovoice/stormsystem.wav", number = "npc/overwatch/radiovoice/one.wav"},
			["Storm System 2"] = 			 {time = 5, location = "npc/overwatch/radiovoice/stormsystem.wav", number = "npc/overwatch/radiovoice/two.wav"},
			["Storm System 3"] = 			 {time = 5, location = "npc/overwatch/radiovoice/stormsystem.wav", number = "npc/overwatch/radiovoice/three.wav"},
			["Storm System 4"] = 			 {time = 5, location = "npc/overwatch/radiovoice/stormsystem.wav", number = "npc/overwatch/radiovoice/four.wav"},
			["Storm System 5"] = 			 {time = 5, location = "npc/overwatch/radiovoice/stormsystem.wav", number = "npc/overwatch/radiovoice/five.wav"},
			["Workforce Intake Hub"] =	 {time = 5, location = "npc/overwatch/radiovoice/workforceintake.wav", number = ""}
		}


		if unit and IsValid(unit) and unit:IsPlayer() and unit:IsCP() then
			local readTime = 0
			
			surface.PlaySound("npc/overwatch/radiovoice/attention.wav")
			timer.Simple(0.75, function() surface.PlaySound("npc/overwatch/radiovoice/lostbiosignalforunit.wav") end)

			--[[timer.Simple(2.75, function() surface.PlaySound("npc/overwatch/radiovoice/unitdownat.wav") end)
			timer.Simple(3.75, function() surface.PlaySound(zoneTable[zone.name].location) end)]]

			if rank == RANK_CMD and team == TEAM_CP then
				LocalPlayer():SendCombineMessage("LOST BIOSIGNAL FOR MPF COMMANDER: "..unit:Name(), Color(50, 0, 0))
				impulse.AddCombineWaypoint("COMMANDER GRADE UNIT KILLED", unit:GetPos(), 120, 3, 6, 6, unit)
				timer.Simple(4, function() globalsound("ambient/alyx_alert.wav") end)
				timer.Simple(8, function() globalsound("ambient/alyx_alert.wav") end)
			elseif rank >= RANK_DVL and team == TEAM_CP then
				LocalPlayer():SendCombineMessage("LOST BIOSIGNAL FOR MPF COMMAND UNIT: "..unit:Name(), Color(150, 0, 0))
				impulse.AddCombineWaypoint("HIGH COMMAND UNIT KILLED", unit:GetPos(), 120, 3, 4, 4, unit)
			elseif rank == RANK_OSC and team == TEAM_OTA then
				LocalPlayer():SendCombineMessage("LOST BIOSIGNAL FOR TRANSHUMAN COMMANDER: "..unit:Name(), Color(50, 0, 0))
				impulse.AddCombineWaypoint("COMMANDER GRADE UNIT KILLED", unit:GetPos(), 120, 3, 6, 6, unit)
				timer.Simple(4, function() globalsound("ambient/alyx_alert.wav") end)
				timer.Simple(8, function() globalsound("ambient/alyx_alert.wav") end)
			elseif team == TEAM_CA then
				LocalPlayer():SendCombineMessage("LOST BIOSIGNAL FOR CITY ADMINISTRATOR: "..unit:Name(), Color(150, 0, 0))
				impulse.AddCombineWaypoint("HIGH COMMAND UNIT KILLED", unit:GetPos(), 120, 3, 4, 4, unit)
			elseif rank == RANK_ORD and team == TEAM_OTA then
				LocalPlayer():SendCombineMessage("LOST BIOSIGNAL FOR ORDINAL GRADE UNIT: "..unit:Name(), Color(150, 0, 0))
				impulse.AddCombineWaypoint("HIGH COMMAND UNIT KILLED", unit:GetPos(), 120, 3, 4, 4, unit)
			else
				LocalPlayer():SendCombineMessage("LOST BIOSIGNAL FOR UNIT: "..unit:Name(), Color(255, 0, 0))
				impulse.AddCombineWaypoint("BIOSIGNAL LOSS", unit:GetPos(), 120, 3, 4, 4, unit)
			end
		end

		--[[if zone then
				timer.Simple(zoneTable[zone.name].time, function() surface.PlaySound(zoneTable[zone.name].number) end)
			else
				timer.Simple(3.75, function() surface.PlaySound("npc/overwatch/radiovoice/404zone.wav") end)
			end]]

	end)
end