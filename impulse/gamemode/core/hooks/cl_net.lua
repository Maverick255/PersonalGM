net.Receive("impulseJoinData", function()
	impulse_isNewPlayer = net.ReadBool() -- this is saved as a normal global variable cuz impulse or localplayer have not loaded yet on the client
end)

net.Receive("impulseNotify", function(len)
	local message = net.ReadString()

	if not LocalPlayer() or not LocalPlayer().Notify then
		return
	end
	
	LocalPlayer():Notify(message)
end)

net.Receive("impulseATMOpen", function()
	vgui.Create("impulseATMMenu")
end)

net.Receive("impulseGATMOpen", function()
	vgui.Create("impulseGroupATMMenu")
end)

net.Receive("impulseReadNote", function()
	local text = net.ReadString()

	local mainFrame = vgui.Create("DFrame")
	mainFrame:SetSize(300, 500)
	mainFrame:Center()
	mainFrame:MakePopup()
	mainFrame:SetTitle("Letter")

	local textFrame = vgui.Create( "DTextEntry", mainFrame ) 
	textFrame:SetPos(25, 50)
	textFrame:Dock(FILL)
	textFrame:SetText(text)
	textFrame:SetEditable(false)
	textFrame:SetMultiline(true)
end)

net.Receive("impulseChatNetMessage", function(len)
	local id = net.ReadUInt(8)
	local message = net.ReadString()
	local target = net.ReadUInt(8)
	local chatClass = impulse.chatClasses[id]
	local plyTarget = Entity(target)

	if target == 0 then
		chatClass(message)
	elseif IsValid(plyTarget) then
		chatClass(message, plyTarget)
	end
end)

net.Receive("impulseSendJailInfo", function()
	local endTime = net.ReadUInt(16)
	local hasJailData = net.ReadBool()
	local jailData

	if hasJailData then
		jailData = net.ReadTable()
	end

	impulse_JailDuration = endTime
	impulse_JailTimeEnd = CurTime() + endTime
	impulse_JailData = jailData or nil

	hook.Run("PlayerGetJailData", endTime, jailData)
end)

net.Receive("impulseBudgetSound", function()
	local ent = Entity(net.ReadUInt(16))
	local snd = net.ReadString()

	if IsValid(ent) then
		ent:EmitSound(snd)
	end
end)

net.Receive("impulseBudgetSoundExtra", function()
	local ent = Entity(net.ReadUInt(16))
	local snd = net.ReadString()
	local level = net.ReadUInt(8)
	local pitch = net.ReadUInt(8)

	if level == 0 then
		level = 75
	end

	if pitch == 0 then
		pitch = 100
	end

	if IsValid(ent) then
		ent:EmitSound(snd, level, pitch)
	end
end)

net.Receive("impulseCinematicMessage", function()
	local title = net.ReadString()

	impulse.CinematicIntro = true
	impulse.CinematicTitle = title
end)

net.Receive("impulseZoneUpdate", function()
	local zone = net.ReadUInt(8)

	impulse.ShowZone = true
	LocalPlayer().impulseZone = zone
end)

net.Receive("impulseQuizForce", function()
	local team = net.ReadUInt(8)
	local quiz = vgui.Create("impulseQuiz")
	quiz:SetQuiz(team)
end)

net.Receive("impulseGroupMaxStorage", function()
	local maxstorage = net.ReadFloat()

	impulse.Group.Groups[1] = impulse.Group.Groups[1] or {}
	
	impulse.Group.Groups[1].MaxStorage = maxstorage
end)

net.Receive("impulseGroupUsedStorage", function()
	local usedstorage = net.ReadFloat()

	impulse.Group.Groups[1] = impulse.Group.Groups[1] or {}
	
	impulse.Group.Groups[1].UsedStorage = usedstorage
end)

net.Receive("impulseInvGive", function()
	local netid = net.ReadUInt(16)
	local invid = net.ReadUInt(16)
	local strid = net.ReadUInt(4)
	local restricted = net.ReadBool()

	if not impulse.Inventory.Data[0][strid] then
		impulse.Inventory.Data[0][strid] = {}
	end

	impulse.Inventory.Data[0][strid][invid] = {
		equipped = false,
		restricted = restricted,
		id = netid
	}

	if impulse_inventory and IsValid(impulse_inventory) then
		impulse_inventory:SetupItems()
	end
	
	if impulse_storage and IsValid(impulse_storage) then
		local invScroll = impulse_storage.invScroll:GetVBar():GetScroll()
		local invStorageScroll = impulse_storage.invStorageScroll:GetVBar():GetScroll()

		impulse_storage:SetupItems(invScroll, invStorageScroll)

		if (NEXT_MOVENOISE or 0) < CurTime() then -- to stop ear rape when mass moving items
			surface.PlaySound("physics/wood/wood_crate_impact_hard2.wav")
		end

		NEXT_MOVENOISE = CurTime() + 0.2
	end
end)

net.Receive("impulseGroupStore", function()
	local netid = net.ReadUInt(16)
	local invid = net.ReadUInt(16)
	local restricted = net.ReadBool()

	if not impulse.Group.Groups[1].GroupInv then
		impulse.Group.Groups[1].GroupInv = {}
	end

	impulse.Group.Groups[1].GroupInv[invid] = {
		equipped = false,
		restricted = restricted,
		id = netid
	}
	
	if impulse.Group.Groups[1].UsedStorage then
		impulse.Group.Groups[1].UsedStorage = impulse.Group.Groups[1].UsedStorage + (impulse.Inventory.Items[netid].Weight or 0)
	end

	if impulse_inventory and IsValid(impulse_inventory) then
		impulse_inventory:SetupItems()
	end
	
	if impulse_storage and IsValid(impulse_storage) then
		local invScroll = impulse_storage.invScroll:GetVBar():GetScroll()
		local invStorageScroll = impulse_storage.invStorageScroll:GetVBar():GetScroll()

		impulse_storage:SetupItems(invScroll, invStorageScroll)

		if (NEXT_MOVENOISE or 0) < CurTime() then -- to stop ear rape when mass moving items
			surface.PlaySound("physics/wood/wood_crate_impact_hard2.wav")
		end

		NEXT_MOVENOISE = CurTime() + 0.2
	end
end)

net.Receive("impulseInvMove", function()
	local invid = net.ReadUInt(16)
	local newinvid = net.ReadUInt(16)
	local from = net.ReadUInt(4)
	local to = net.ReadUInt(4)
	local netid

	local take = impulse.Inventory.Data[0][from][invid]

	netid = take.id

	impulse.Inventory.Data[0][from][invid] = nil
	impulse.Inventory.Data[0][to][newinvid] = {
		id = netid
	}

	if impulse_storage and IsValid(impulse_storage) then
		local invScroll = impulse_storage.invScroll:GetVBar():GetScroll()
		local invStorageScroll = impulse_storage.invStorageScroll:GetVBar():GetScroll()

		impulse_storage:SetupItems(invScroll, invStorageScroll)

		if (NEXT_MOVENOISE or 0) < CurTime() then -- to stop ear rape when mass moving items
			surface.PlaySound("physics/wood/wood_crate_impact_hard2.wav")
		end

		NEXT_MOVENOISE = CurTime() + 0.2
	end
end)

net.Receive("impulseGroupInvMove", function()
	local invid = net.ReadUInt(16)
	local newinvid = net.ReadUInt(16)
	local from = net.ReadUInt(4)
	local to = net.ReadUInt(4)
	local netid
	local take
	
	if from == 1 then
		take = impulse.Inventory.Data[0][from][invid]
	elseif from == 3 then
		take = impulse.Group.Groups[1].GroupInv[invid]
	end

	netid = take.id

	if from == 1 and to == 3 then
		impulse.Inventory.Data[0][1][invid] = nil
		impulse.Group.Groups[1].GroupInv[newinvid] = {
			id = netid
		}
	elseif from == 3 and to == 1 then
		impulse.Group.Groups[1].GroupInv[invid] = nil
		impulse.Inventory.Data[0][1][newinvid] = {
			id = netid
		}
	end

	if impulse_storage and IsValid(impulse_storage) then
		local invScroll = impulse_storage.invScroll:GetVBar():GetScroll()
		local invStorageScroll = impulse_storage.invStorageScroll:GetVBar():GetScroll()

		impulse_storage:SetupItems(invScroll, invStorageScroll)

		if (NEXT_MOVENOISE or 0) < CurTime() then -- to stop ear rape when mass moving items
			surface.PlaySound("physics/wood/wood_crate_impact_hard2.wav")
		end

		NEXT_MOVENOISE = CurTime() + 0.2
	end
end)

net.Receive("impulseInvRemove", function()
	local invid = net.ReadUInt(16)
	local strid = net.ReadUInt(4)
	local item = impulse.Inventory.Data[0][strid][invid]

	if item then
		impulse.Inventory.Data[0][strid][invid] = nil

		if impulse_inventory and IsValid(impulse_inventory) then
			impulse_inventory:SetupItems()
		end
		
		if impulse_storage and IsValid(impulse_storage) then
			local invScroll = impulse_storage.invScroll:GetVBar():GetScroll()
			local invStorageScroll = impulse_storage.invStorageScroll:GetVBar():GetScroll()

			impulse_storage:SetupItems(invScroll, invStorageScroll)

			if (NEXT_MOVENOISE or 0) < CurTime() then -- to stop ear rape when mass moving items
				surface.PlaySound("physics/wood/wood_crate_impact_hard2.wav")
			end

			NEXT_MOVENOISE = CurTime() + 0.2
		end
	end
end)

net.Receive("impulseGroupTake", function()
	local invid = net.ReadUInt(16)
	local item = impulse.Group.Groups[1].GroupInv[invid]
	local netid = item.id

	if item then
		impulse.Group.Groups[1].GroupInv[invid] = nil
		
		if impulse.Group.Groups[1].UsedStorage then
			impulse.Group.Groups[1].UsedStorage = impulse.Group.Groups[1].UsedStorage - (impulse.Inventory.Items[netid].Weight or 0)
		end

		if impulse_inventory and IsValid(impulse_inventory) then
			impulse_inventory:SetupItems()
		end
		
		if impulse_storage and IsValid(impulse_storage) then
			local invScroll = impulse_storage.invScroll:GetVBar():GetScroll()
			local invStorageScroll = impulse_storage.invStorageScroll:GetVBar():GetScroll()

			impulse_storage:SetupItems(invScroll, invStorageScroll)

			if (NEXT_MOVENOISE or 0) < CurTime() then -- to stop ear rape when mass moving items
				surface.PlaySound("physics/wood/wood_crate_impact_hard2.wav")
			end

			NEXT_MOVENOISE = CurTime() + 0.2
		end
	end
end)

net.Receive("impulseInvClear", function()
	local storetype = net.ReadUInt(4)

	if impulse.Inventory.Data[0][storetype] then
		impulse.Inventory.Data[0][storetype] = {}
	end
end)

net.Receive("impulseInvClearRestricted", function()
	local storetype = net.ReadUInt(4)

	if impulse.Inventory.Data[0][storetype] then
		for v,k in pairs(impulse.Inventory.Data[0][storetype]) do
			if k.restricted then
				impulse.Inventory.Data[0][storetype][v] = nil
			end
		end
	end
end)

net.Receive("impulseInvUpdateEquip", function()
	local invid = net.ReadUInt(16)
	local state = net.ReadBool()
	local item = impulse.Inventory.Data[0][1][invid]

	item.equipped = state or false

	if impulse_inventory and IsValid(impulse_inventory) then
		impulse_inventory:FindItemPanelByID(invid).IsEquipped = state or false
	end
end)

net.Receive("impulseInvDoSearch", function()
	local searchee = Entity(net.ReadUInt(8))
	local invSize = net.ReadUInt(16)
	local invCompiled = {}

	if not IsValid(searchee) then return end

	for i=1,invSize do
		local itemnetid = net.ReadUInt(10)
		local item = impulse.Inventory.Items[itemnetid]
		
		table.insert(invCompiled, item)
	end


	impulse.MakeWorkbar(5, "Searching...", function()
		if not IsValid(searchee) then return end

		local searchMenu = vgui.Create("impulseSearchMenu")
		searchMenu:SetInv(invCompiled)
		searchMenu:SetPlayer(searchee)
	end, true)
end)

net.Receive("impulseInvStorageOpen", function(len, ply)
	impulse_storage = vgui.Create("impulseInventoryStorage")
end)

net.Receive("impulseInvStorageGroupOpen", function(len, ply)
	impulse_storage = vgui.Create("impulseGroupInventoryStorage")
end)

net.Receive("impulseRagdollLink", function()
	local ragdoll = net.ReadEntity()

	if IsValid(ragdoll) then
		LocalPlayer().Ragdoll = ragdoll
	end
end)

net.Receive("impulseUpdateOOCLimit", function()
	local time = net.ReadUInt(16)
	local reset = net.ReadBool()

	if LocalPlayer():IsAdmin() then
		LocalPlayer().OOCLimit = 100
		return
	end

	if reset then
		LocalPlayer().OOCLimit = ((LocalPlayer():IsDonator() and impulse.Config.OOCLimitVIP) or impulse.Config.OOCLimit)
		return
	end
	
	LocalPlayer().OOCLimit = (LocalPlayer().OOCLimit and LocalPlayer().OOCLimit - 1) or ((LocalPlayer():IsDonator() and impulse.Config.OOCLimitVIP) or impulse.Config.OOCLimit)
	LocalPlayer():Notify("You have "..LocalPlayer().OOCLimit.." OOC messages left for "..string.NiceTime(time)..".")
end)

net.Receive("impulseCharacterEditorOpen", function()
	local vo = impulse.GetRandomAmbientVO("female")
	surface.PlaySound(vo)

	vgui.Create("impulseCharacterEditor")
end)

net.Receive("impulseUpdateDefaultModelSkin", function()
	impulse_defaultModel = net.ReadString()
	impulse_defaultSkin = net.ReadUInt(8)
end)

net.Receive("impulseConfiscateCheck", function()
	local item = net.ReadEntity()

	if IsValid(item) then
		local request = Derma_Query("Would you like to confiscate this "..item.HUDName.."?", 
			"impulse",
			"Confiscate",
			function()
				net.Start("impulseDoConfiscate")
				net.SendToServer()
			end,
			"Cancel")

		function request:Think()
			if not item or not IsValid(item) then
				self:Remove()
			end
		end
	end
end)

net.Receive("impulseSkillUpdate", function()
	local skillid = net.ReadUInt(4)
	local xp = net.ReadUInt(16)
	local name = table.KeyFromValue(impulse.Skills.Skills, skillid)

	if not impulse_IsReady then -- in setup
		impulse.Skills.Data[name] = xp
		return
	end

	local oldLevel = LocalPlayer():GetSkillLevel(name)
	impulse.Skills.Data[name] = xp
	local newLevel = LocalPlayer():GetSkillLevel(name)

	if oldLevel != newLevel then
		LocalPlayer():Notify("You have reached skill level "..newLevel.." for the "..impulse.Skills.GetNiceName(name).." skill.")
	end
end)

net.Receive("impulseBenchUse", function()
	if impulse_craft and IsValid(impulse_craft) then
		impulse_craft:Remove()
	end

	impulse_craft = vgui.Create("impulseCraftingMenu")
	impulse_craft:SetupCrafting()
end)

net.Receive("impulseMixDo", function()
	if impulse_craft and IsValid(impulse_craft) and impulse_craft.UseItem and impulse_craft.UseMix then
		impulse_craft:DoCraft(impulse_craft.UseItem, impulse_craft.UseMix)
	end
end)

net.Receive("impulseVendorUse", function()
	if impulse_vendor and IsValid(impulse_vendor) then
		return
	end

	impulse_vendor = vgui.Create("impulseVendorMenu")
	impulse_vendor:SetupVendor()
end)

net.Receive("impulseVendorUseDownload", function()
	local vendor = net.ReadString()
	local buyLen = net.ReadUInt(32)
	local buy = pon.decode(net.ReadData(buyLen))
	local sellLen = net.ReadUInt(32)
	local sell = pon.decode(net.ReadData(sellLen))

	impulse.Vendor.Data[vendor].Buy = buy
	impulse.Vendor.Data[vendor].Sell = sell

	if impulse_vendor and IsValid(impulse_vendor) then
		return
	end

	impulse_vendor = vgui.Create("impulseVendorMenu")
	impulse_vendor:SetupVendor()
end)

net.Receive("impulseViewWhitelists", function()
	local targ = impulse_WhitelistReqTarg

	if not targ or not IsValid(targ) then
		return
	end

	local count = net.ReadUInt(4)
	local top = targ:SteamName().."'s whitelist(s):\n\n"
	local mid = ""

	for i=1, count do
		local teamid = net.ReadUInt(8)
		local level = net.ReadUInt(8)
		local teamname = team.GetName(teamid)
		mid = mid..teamname.."   Level: "..level.."\n"
	end

	if mid == "" then
		mid = "None"
	end

	Derma_Message(top..mid, targ:SteamName().."'s whitelist(s)", "Close")
end)

net.Receive("impulseInvContainerCodeTry", function()
	Derma_StringRequest("impulse", "Enter container passcode (numerics only):", nil, function(text)
		local code = tonumber(text)

		if code then
			code = math.floor(code)

			if code < 0 then
				return LocalPlayer():Notify("Passcode can not be negative.")
			end

			net.Start("impulseInvContainerCodeReply")
			net.WriteUInt(code, 16)
			net.SendToServer()
		else
			LocalPlayer():Notify("Passcode must only contain numeric characters.")
		end
	end, nil, "Enter")
end)

net.Receive("impulseInvContainerOpen", function()
	local count = net.ReadUInt(8)
	local containerInv = {}

	for i=1,count do
		local itemid = net.ReadUInt(10)
		local amount = net.ReadUInt(8)

		containerInv[itemid] = {amount = amount}
	end

	if impulse_container and IsValid(impulse_container) then
		impulse_container:Remove()
	end

	impulse_container = vgui.Create("impulseInventoryContainer")
	impulse_container:SetupContainer()
	impulse_container:SetupItems(containerInv)
end)

net.Receive("impulseInvContainerUpdate", function()
	local count = net.ReadUInt(8)
	local containerInv = {}

	for i=1,count do
		local itemid = net.ReadUInt(10)
		local amount = net.ReadUInt(8)

		containerInv[itemid] = {amount = amount}
	end
	
	if impulse_container and IsValid(impulse_container) then
		local invScroll = impulse_container.invScroll:GetVBar():GetScroll()
		local invStorageScroll = impulse_container.invStorageScroll:GetVBar():GetScroll()

		impulse_container:SetupItems(containerInv, invScroll, invStorageScroll)
		surface.PlaySound("physics/wood/wood_crate_impact_hard2.wav")
	end
end)

net.Receive("impulseInvContainerSetCode", function()
	Derma_StringRequest("impulse", 
		"Enter new container passcode:",
		nil, function(text)
			if not tonumber(text) then
				return LocalPlayer():Notify("Passcode must be a number.")
			end

			local passcode = tonumber(text)
			passcode = math.floor(passcode)

			if passcode < 1000 or passcode > 9999 then
				return LocalPlayer():Notify("Passcode must have 4 digits.")
			end

			net.Start("impulseInvContainerDoSetCode")
			net.WriteUInt(passcode, 16)
			net.SendToServer()
		end, nil, "Set Passcode")
end)

net.Receive("impulseAchievementGet", function()
	local achievementCode = net.ReadString()

	if not impulse.Achievements then
		return
	end

	local get = vgui.Create("impulseAchievementNotify")
	get:SetAchivement(achievementCode)

	impulse.Achievements[achievementCode] = math.floor(os.time())
end)

net.Receive("impulseAchievementSync", function()
	impulse.Achievements = {}
	local count = net.ReadUInt(8)

	for i=1, count do
		local id = net.ReadString()
		local time = net.ReadUInt(32)

		impulse.Achievements[id] = time
	end
end)

net.Receive("impulseGetRefund", function()
	local messageTop = "You have been refunded for a server crash/restart.\nThe funds will be deposited into your bank.\n\nDetails:"
	local details = ""

	local count = net.ReadUInt(8)
	local amount = net.ReadUInt(16)

	for i = 1, count do
		local name = net.ReadString()
		local amount = net.ReadUInt(8)

		details = details.."\n"..amount.."x".." "..name
	end

	details = details.."\nTOTAL REFUND: "..impulse.Config.CurrencyPrefix..amount

	REFUND_MSG = messageTop..details
end)

net.Receive("impulseGroupMember", function()
	local sid = net.ReadString()
	local name = net.ReadString()
	local rank = net.ReadString()

	impulse.Group.Groups[1] = impulse.Group.Groups[1] or {}
	impulse.Group.Groups[1].Members = impulse.Group.Groups[1].Members or {}

	impulse.Group.Groups[1].Members[sid] = {Name = name, Rank = rank}

	if IsValid(impulse.groupEditor) then
		impulse.groupEditor:Refresh()
	end
end)

net.Receive("impulseGroupRanks", function()
	local len = net.ReadUInt(32)
	local ranks = pon.decode(net.ReadData(len))

	impulse.Group.Groups[1] = impulse.Group.Groups[1] or {}
	impulse.Group.Groups[1].Ranks = ranks

	if IsValid(impulse.groupEditor) then
		impulse.groupEditor:Refresh()
	end
end)

net.Receive("impulseGroupRank", function()
	local name = net.ReadString()
	local len = net.ReadUInt(32)
	local rank = pon.decode(net.ReadData(len))

	if name then
		return
	end

	if not impulse.Group.Groups[1] then
		impulse.Group.Groups[1] = {}
	end

	if not impulse.Group.Groups[1].Ranks then
		impulse.Group.Groups[1].Ranks = {}
	end

	impulse.Group.Groups[1].Ranks[name] = rank

	if IsValid(impulse.groupEditor) then
		impulse.groupEditor:Refresh()
	end
end)

net.Receive("impulseGroupMemberRemove", function()
	local sid = net.ReadString()

	impulse.Group.Groups[1] = impulse.Group.Groups[1] or {}
	impulse.Group.Groups[1].Members = impulse.Group.Groups[1].Members or {}

	impulse.Group.Groups[1].Members[sid] = nil

	if IsValid(impulse.groupEditor) then
		impulse.groupEditor:Refresh()
	end
end)

net.Receive("impulseGroupInvite", function()
	local groupName = net.ReadString()
	local inviterName = net.ReadString()

	impulse.Group.Groups[1] = {}
	impulse.Group.Invites[groupName] = inviterName

	if IsValid(impulse.groupEditor) then
		impulse.groupEditor:Refresh()
	end

	LocalPlayer():Notify("You have been invited to a group. Press F6 to accept it.")
end)

net.Receive("impulseGroupMoney", function()
	local money = net.ReadUInt(32)
	
	impulse.Group.Groups[1] = impulse.Group.Groups[1] or {}
	
	if not impulse.Group.Groups[1].GroupMoney then
		impulse.Group.Groups[1].GroupMoney = {}
	end
	
	impulse.Group.Groups[1].GroupMoney = money
	
	if IsValid(impulse.groupEditor) then
		impulse.groupEditor:Refresh()
	end
end)

net.Receive("impulseZoneUpdate", function()
    local zone = net.ReadUInt(8)
	local zoneName = impulse.Config.Zones[zone] and impulse.Config.Zones[zone].name or "Unknown Zone"

    impulse.ShowZone = true
    LocalPlayer().impulseZone = zone
    --LocalPlayer():Notify("You have entered "..zoneName..".")
end)

net.Receive("impulseRebelZoneUpdate", function()
    local rz = net.ReadUInt(8)
	local rzName = impulse.Config.RebelZones[rz] and impulse.Config.RebelZones[rz].name or "Unknown Rebel Zone"

    LocalPlayer().impulseRebelZone = rz
	-- print("Received RZ update, new rebel zone is "..LocalPlayer().impulseRebelZone.." aka "..rzName)
end)

net.Receive("impulseRebelZoneAdd", function()
	local rz = net.ReadUInt(8)
	local expiry = net.ReadUInt(32)
	local notify = net.ReadBool()
	local rzName = impulse.Config.RebelZones[rz]
	
	impulse.Group.Groups[1] = impulse.Group.Groups[1] or {}
	
	if not impulse.Group.Groups[1].OwnedZones then
		impulse.Group.Groups[1].OwnedZones = {}
	end
	
	if rzName then
		table.insert(impulse.Group.Groups[1].OwnedZones, {
			["Zone"] = rz,
			["Expiry"] = expiry
		})
		if IsValid(impulse.groupEditor) then
			impulse.groupEditor:Refresh()
		end
		
		if notify then
			LocalPlayer():Notify("Your group has purchased "..rzName.name.." for "..impulse.Config.CurrencyPrefix..rzName.price..".")
		end
	end
end)

net.Receive("impulseRebelZoneRemove", function()
	local rz = net.ReadUInt(8)
	local rzName = impulse.Config.RebelZones[rz]
	
	local grp = impulse.Group.Groups[1]
	
	if not grp.OwnedZones then
		return
	end
	
	if rzName then
		for v, k in pairs(grp.OwnedZones) do
			if k.Zone == rz then
				table.remove(grp.OwnedZones, v)
				LocalPlayer():Notify("Your group's ownership of "..rzName.name.." has expired.")
			end
		end
	end
	
	if IsValid(impulse.groupEditor) then
		impulse.groupEditor:Refresh()
	end
end)
