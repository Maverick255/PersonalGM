local VENDOR = {}

VENDOR.UniqueID = "food"
VENDOR.Name = "Food vendor"
VENDOR.Desc = "Sells basic foods."

VENDOR.Model = "models/Humans/Group02/Female_01.mdl"
VENDOR.Skin = 0
VENDOR.Gender = "female" -- male, female, cp
VENDOR.Talk = true

VENDOR.Sell = {
	["food_bread"] = {
		Cost = 15,
		BuyMax = 10,
		TempCooldown = 1200
	},
	["food_noodles"] = {
		Cost = 20,
		BuyMax = 10,
		TempCooldown = 1200
	},
	["food_cheese"] = {
		Cost = 50,
		BuyMax = 5,
		TempCooldown = 1200
	},
	["food_sardines"] = {
		Cost = 50,
		BuyMax = 5,
		TempCooldown = 1200
	}
}

VENDOR.Buy = {
	
}

function VENDOR:CanUse(ply)
	if ply:Team() == TEAM_CWU then
		return true
	else
		return false
	end
end

impulse.RegisterVendor(VENDOR)