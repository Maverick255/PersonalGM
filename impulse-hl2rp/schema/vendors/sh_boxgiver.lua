local VENDOR = {}

VENDOR.UniqueID = "boxgiver"
VENDOR.Name = "Industrial Vendor"
VENDOR.Desc = "Can use money to but materials needed for production."

VENDOR.Model = "models/willardnetworks/citizens/male10.mdl"
VENDOR.Skin = 0
VENDOR.Bodygroups = "0"
VENDOR.Gender = "male" -- male, female, cp
VENDOR.Talk = true

VENDOR.Sell = {
	["item_box"] = {
		Restricted = true,
		Max = 10,
		Cost = 15
	},
	["util_cmbmetalplate"] = {
		Restricted = true,
		Max = 10,
		Cost = 8
	},
	["util_cmbgunpowder"] = {
		Restricted = true,
		Max = 10,
		Cost = 8
	}
}

VENDOR.Buy = {
        }

function VENDOR:CanUse(ply)
	return ((ply:Team() == TEAM_CWU) and (ply:GetTeamClass() == CLASS_INDUST))
end

function VENDOR:OnItemPurchased(class, ply)
end

impulse.RegisterVendor(VENDOR)