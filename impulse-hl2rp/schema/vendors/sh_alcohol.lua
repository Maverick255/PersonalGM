local VENDOR = {}

VENDOR.UniqueID = "alcohol"
VENDOR.Name = "Alcohol seller"
VENDOR.Desc = "Sells alcoholic beverages."

VENDOR.Model = "models/Humans/Group02/Female_04.mdl"
VENDOR.Skin = 0
VENDOR.Gender = "female" -- male, female, cp
VENDOR.Talk = true

VENDOR.Sell = {
	["alc_beer"] = {
		Cost = 50,
		BuyMax = 10,
		TempCooldown = 1200
	},
	["alc_gin"] = {
		Cost = 45,
		BuyMax = 10,
		TempCooldown = 1200
	},
	["alc_malt"] = {
		Cost = 55,
		BuyMax = 10,
		TempCooldown = 1200
	},
	["alc_whiskey"] = {
		Cost = 50,
		BuyMax = 10,
		TempCooldown = 1200
	},
	["alc_wine"] = {
		Cost = 60,
		BuyMax = 10,
		TempCooldown = 1200
	}
}

VENDOR.Buy = {
	
}

-- This was the only way to make it work :broken_heart:
function VENDOR:CanUse(ply)
	if ply:Team() == TEAM_CWU then
		return true
	elseif ply:Team() == TEAM_CP or ply:Team() == TEAM_CITIZEN then
		return false
	end
end

impulse.RegisterVendor(VENDOR)