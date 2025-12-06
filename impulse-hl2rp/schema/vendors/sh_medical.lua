local VENDOR = {}

VENDOR.UniqueID = "medical"
VENDOR.Name = "Medical Supplier"
VENDOR.Desc = "Can sell medical supplies to the members of the C.M.U."

VENDOR.Model = "models/Humans/Group03m/Female_02.mdl"
VENDOR.Skin = 0
VENDOR.Gender = "female" -- male, female, cp
VENDOR.Talk = true

VENDOR.Sell = {
	["item_healthkit"] = {
		Cost = 15,
		BuyMax = 4,
		Restricted = true,
		TempCooldown = 300
	},
	["item_morphine"] = {
		Cost = 50,
		BuyMax = 2,
		Restricted = true,
		TempCooldown = 300
	},
	["item_stimshot"] = {
		Cost = 75,
		BuyMax = 2,
		Restricted = true,
		TempCooldown = 300
	},
	["item_splint"] = {
		Cost = 8,
		BuyMax = 4,
		Restricted = false,
		TempCooldown = 300
	}
}

VENDOR.Buy = {
}

function VENDOR:CanUse(ply)
	return ply:Team() == TEAM_CWU && ply:GetTeamClass() == CLASS_MEDIC
end

impulse.RegisterVendor(VENDOR)
