local ITEM = {}

ITEM.UniqueID = "item_emp"
ITEM.Name = "EMP Tool"
ITEM.Desc =  "Can be used to bypass combine technology and defensive doors."
ITEM.Category = "Tools"
ITEM.Model = Model("models/weapons/w_emptool.mdl")
ITEM.FOV = 17.113180515759
ITEM.CamPos = Vector(-10, 25, 9)
ITEM.NoCenter = true
ITEM.Weight = 0.6

ITEM.Droppable = true
ITEM.DropOnDeath = false

ITEM.Illegal = true
ITEM.CanStack = false

ITEM.UseName = "Use on door"
ITEM.UseWorkBarTime = 2
ITEM.UseWorkBarName = "Overloading..."
ITEM.UseWorkBarFreeze = true
ITEM.UseWorkBarSound = "ambient/energy/weld1.wav"

function ITEM:OnUse(ply, door)
	local id = door:GetCreationID()
	local chance = math.random(1, 10)
	local pos = door:GetPos() + Vector(-20, 0, 0)
	local duration = 45
	if door:GetClass() != "deep_commsuplink" && door:GetModel() != "models/props_combine/combine_fence01b.mdl" && door:GetClass() != "impulse_hl2rp_rationmachine" then
		if chance > 0 then
			door:Fire("open")
		    ply:EmitSound("buttons/combine_button1.wav")
			ply:Notify("You have successfully overloaded the door.")
		else
			ply:EmitSound("ambient/energy/zap1.wav")
			ply:Notify("The EMP attempt failed.")
		end
	elseif door:GetClass() == "impulse_hl2rp_rationmachine" && !timer.Exists("rationhackcooldown") then
		if GetPlayerCount() >= 3 and GetCombineCount() >= 2 then
			for v,k in pairs(team.GetPlayers(TEAM_CP)) do
				timer.Simple(0.5, function()
					k:EmitSound("npc/overwatch/radiovoice/attention.wav")
					k:SendCombineMessage("INCOMING TRANSMISSION FROM DISPATCH...", Color(255, 50, 0))
				end)
				timer.Simple(2, function()
					k:SendCombineMessage("ATTENTION: RATION DISTRIBUTION TERMINAL COMPROMISED AT LOCATION", Color(255, 50, 0))
					k:EmitSound("npc/overwatch/radiovoice/restrictedincursioninprogress.wav")
				end)
				net.Start("rationwaypoint")
				net.WriteVector(pos)
				net.Broadcast()
			end
			ply:Notify("You have begun hacking the ration terminal. It will complete in 45 seconds.")
			door:EmitSound("ambient/alarms/alarm_citizen_loop1.wav")
			timer.Create(id .. "rationhack", duration, 0, function()
				door:StopSound("ambient/alarms/alarm_citizen_loop1.wav")
			end)
			timer.Create("rhackspawn1", duration + 0.5, 0, function() 
				impulse.Inventory.SpawnItem("card_civ", pos) 
				door:EmitSound("buttons/button14.wav")
				timer.Remove("rhackspawn1")
			end)
			timer.Create("rhackspawn2", duration + 1, 0, function() 
				impulse.Inventory.SpawnItem("card_vort", pos) 
				door:EmitSound("buttons/button14.wav")
				timer.Remove("rhackspawn2")
			end)
			timer.Create("rhackspawn3", duration + 1.5, 0, function()  
				impulse.Inventory.SpawnItem("card_civ", pos) 
				door:EmitSound("buttons/button14.wav")
				timer.Remove("rhackspawn3")
			end)
			timer.Create("rhackspawn4", duration + 2, 0, function() 
				impulse.Inventory.SpawnItem("card_ca", pos) 
				door:EmitSound("buttons/button14.wav")
				timer.Remove("rhackspawn4")
			end)
			timer.Create("rhackspawn5", duration + 2.5, 0, function() 
				impulse.Inventory.SpawnItem("food_applepie", pos) 
				door:EmitSound("buttons/button14.wav")
				timer.Remove("rhackspawn5")
			end)
			timer.Create("rhackspawn6", duration + 3, 0, function() 
				impulse.Inventory.SpawnItem("card_ict", pos) 
				door:EmitSound("buttons/button14.wav")
				timer.Remove("rhackspawn6")
			end)
			timer.Create("rhackspawn7", duration + 3.5, 0, function() 
				impulse.Inventory.SpawnItem("card_ca", pos) 
				door:EmitSound("buttons/button14.wav")
				timer.Remove("rhackspawn7")
			end)
			timer.Create("rhackspawn8", duration + 2.5, 0, function() 
				impulse.Inventory.SpawnItem("card_ca", pos) 
				door:EmitSound("buttons/button14.wav")
				timer.Remove("rhackspawn8")
			end)
			timer.Create("rationhackcooldown", 1800, 0, function()
				timer.Remove("rationhackcooldown")
			end)
		else
			ply:Notify("There must be at least 3 players and 2 Combine online to start a ration raid.")
		end
	elseif target:GetClass() == "suits_combine_lock" then
		if ply:CanHoldItem("item_fullbag") then
			ply:Notify("You have bagged the contaminant.")
			target:Remove()
			ply:GiveInventoryItem("item_fullbag")
			return true
		end
	else
		ply:Notify("You have successfully disabled the Combine comms network.")
		net.Start("combinecommsnetwork")
			net.WriteBool(true)
		net.Broadcast()
		print("Done")
	end
end

function ITEM:ShouldTraceUse(ply, ent)
	return (ent:GetClass() == "func_door" and (ent:GetSyncVar(SYNC_DOOR_GROUP) >= 2)) or ent:GetClass() == "deep_commsuplink" or ent:GetClass() == "impulse_hl2rp_rationmachine" or ent:GetClass() == "suits_combine_lock"
end

impulse.RegisterItem(ITEM)