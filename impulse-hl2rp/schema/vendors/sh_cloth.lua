local VENDOR = {}

VENDOR.UniqueID = "cloth"
VENDOR.Name = "Cloth seller"
VENDOR.Desc = "Sells Cloth and other things."

VENDOR.Model = "models/Humans/Group02/Female_01.mdl"
VENDOR.Skin = 0
VENDOR.Gender = "female" -- male, female, cp
VENDOR.Talk = true

VENDOR.Sell = {
	["util_cloth"] = {
		Cost = 15,
		BuyMax = 20,
		TempCooldown = 1200
	},
	["util_fabric"] = {
		Cost = 30,
		BuyMax = 10,
		TempCooldown = 1200
	}
}

VENDOR.Buy = {
	
}

-- I love recycling code :D
function VENDOR:CanUse(ply)
	if ply:Team() == TEAM_CWU then
		return true
	elseif ply:Team() == TEAM_CP or ply:Team() == TEAM_CITIZEN then
		return false
	end
end

impulse.RegisterVendor(VENDOR)