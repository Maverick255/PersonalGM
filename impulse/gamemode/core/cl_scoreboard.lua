local PANEL = {}

function PANEL:Init()
	self:SetSize(SizeW(900), SizeH(900))
	self:Center()
	self:SetTitle("Scoreboard")
	self:ShowCloseButton(false)
	self:SetDraggable(false)
	self:MakePopup()
 	self:MoveToFront()

 	self.scrollPanel = vgui.Create("DScrollPanel", self)
	self.scrollPanel:Dock(FILL)

	local playerList = player.GetAll()
	table.sort(playerList, function(a,b)
		return a:Team() > b:Team()
	end)
	
	for v,k in pairs(playerList) do
		if k:IsAdmin() and k:GetSyncVar(SYNC_INCOGNITO, false) then
			continue
		end

		local playerCard = self.scrollPanel:Add("impulseScoreboardCard")
		playerCard:SetPlayer(k)
		playerCard:SetHeight(60)
		playerCard:Dock(TOP)
		playerCard:DockMargin(0,0,0,0)
	end

	if not LocalPlayer():IsAdmin() then return end

	self.searchBar = vgui.Create("DTextEntry", self, "impulseSearchBar")
	self.searchBar:SetPos(100, 0)
	self.searchBar:SetSize(self:GetWide()-200, 25)
	self.searchBar:SetTabbingDisabled(true)
	self.searchBar:SetUpdateOnType(true)
	self.searchBar.OnValueChange = function()
		self:PopulateFromSearch()
	end

end


function PANEL:PopulateFromSearch()
	if not LocalPlayer():IsAdmin() then return end

	local key = self.searchBar:GetValue()

	if not key then return end

	key = key:lower()

	self.scrollPanel:Clear()

	local playerList = player.GetAll()
	table.sort(playerList, function(a,b)
		return a:Team() > b:Team()
	end)
	
	for v,k in pairs(playerList) do
		if k:IsAdmin() and k:GetSyncVar(SYNC_INCOGNITO, false) then
			continue
		end

		local steamname = k:SteamName():lower()
		local rpname = k:Name():lower()
		local steamid = k:SteamID():lower()

		local sw_SteamName = string.StartWith(steamname, key)
		local sw_RPName = string.StartWith(rpname, key)
		local sw_SteamID = string.StartWith(steamid, key)

		if (not (sw_SteamName)) and (not (sw_RPName)) and (not (sw_SteamID)) then
			continue
		end 

		local playerCard = self.scrollPanel:Add("impulseScoreboardCard")
		playerCard:SetPlayer(k)
		playerCard:SetHeight(60)
		playerCard:Dock(TOP)
		playerCard:DockMargin(0,0,0,0)
	end

end


vgui.Register("impulseScoreboard", PANEL, "DFrame")
