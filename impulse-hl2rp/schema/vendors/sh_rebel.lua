local VENDOR = {}

VENDOR.UniqueID = "rebel"
VENDOR.Name = "Rebel Vendor"
VENDOR.Desc = "Can supply rebels with equipment."

VENDOR.Model = "models/willardnetworks/citizens/male10.mdl"
VENDOR.Skin = 0
VENDOR.Bodygroups = "0"
VENDOR.Gender = "male" -- male, female, cp
VENDOR.Talk = true

VENDOR.Sell = {
	["cos_otavest"] = {
		Desc = "",
		Restricted = true,
		Max = 1,
		Cost = 0
	},
	["cos_parahelmet"] = {
		Desc = "",
		Restricted = true,
		Max = 1,
		Cost = 0
	},
	["item_emp"] = {
		Desc = "",
		Restricted = true,
		Max = 1,
		Cost = 0
	},
	["item_lockpick"] = {
		Desc = "",
		Restricted = true,
		Max = 1,
		Cost = 0
	},
	["wep_357"] = {
		Desc = "",
		Restricted = true,
		Max = 1,
		Cost = 0
	},
	["wep_ak47"] = {
		Desc = "",
		Restricted = true,
		Max = 1,
		Cost = 0
	},
	["wep_pistol"] = {
		Desc = "",
		Restricted = true,
		Max = 1,
		Cost = 0
	},
	["wep_shotgun"] = {
		Desc = "",
		Restricted = true,
		Max = 1,
		Cost = 0
	},
	["wep_smg"] = {
		Desc = "",
		Restricted = true,
		Max = 1,
		Cost = 0
	}
}

VENDOR.Buy = {
	["cos_otavest"] = {
		Restricted = true,
		Cost = 0
	},
	["cos_parahelmet"] = {
		Restricted = true,
		Cost = 0
	},
	["item_emp"] = {
		Restricted = true,
		Cost = 0
	},
	["item_lockpick"] = {
		Restricted = true,
		Cost = 0
	},
	["wep_357"] = {
		Restricted = true,
		Cost = 0
	},
	["wep_ak47"] = {
		Restricted = true,
		Cost = 0
	},
	["wep_pistol"] = {
		Restricted = true,
		Cost = 0
	},
	["wep_shotgun"] = {
		Restricted = true,
		Cost = 0
	},
	["wep_smg"] = {
		Restricted = true,
		Cost = 0
	}
        }

function VENDOR:CanUse(ply)
	return ((ply:Team() == TEAM_VORT) or (ply:Team() == TEAM_CITIZEN))
end

function VENDOR:OnItemPurchased(class, ply)
	if class == "wep_357" and ply:HasInventoryItem("wep_pistol") then
		ply:TakeInventoryItemClass("wep_pistol")
	end
	if class == "wep_smg" and ply:HasInventoryItem("wep_m870") then
		ply:TakeInventoryItemClass("wep_m870")
	elseif class == "wep_smg" and ply:HasInventoryItem("wep_shotgun") then
		ply:TakeInventoryItemClass("wep_shotgun")
	end
	if class == "wep_shotgun" and ply:HasInventoryItem("wep_smg") then
		ply:TakeInventoryItemClass("wep_smg")
	end
	if class == "wep_shotgun" and ply:HasInventoryItem("wep_bar") then
		ply:TakeInventoryItemClass("wep_bar")
	end
end

impulse.RegisterVendor(VENDOR)