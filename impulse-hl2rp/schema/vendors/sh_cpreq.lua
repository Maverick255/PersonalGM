local VENDOR = {}

VENDOR.UniqueID = "cpreq"
VENDOR.Name = "Requisition Supply Officer"
VENDOR.Desc = "Can supply Civil Protection officers with equipment."

VENDOR.Model = "models/dpfilms/metropolice/elite_police.mdl"
VENDOR.Skin = 0
VENDOR.Bodygroups = "01" -- manhack
VENDOR.Gender = "cp" -- male, female, cp
VENDOR.Talk = true

VENDOR.Sell = {
	["food_noodles"] = {
		Desc = "1/10 Minutes",
		Restricted = true,
		Max = 1,
		Cooldown = 600
	},	
	["item_ziptie"] = {
		Restricted = true,
		Max = 4
	},
	["item_healthvial"] = {
		Desc = "i3+ only",
		Restricted = true,
		Max = 1,
		Cooldown = 600,
		CanBuy = function(ply)
			return ply:GetTeamRank() >= RANK_I3
		end
	},
	["item_breath"] = {
		Desc = "JURY/ OFC+ only",
		Restricted = true,
		Max = 1,
		Cooldown = 600,
		CanBuy = function(ply)
			return ply:GetTeamClass() == CLASS_JURY or ply:GetTeamRank() >= RANK_OFC
		end
	},

	["wep_smg"] = {
		Desc = "JW & i2+ only",
		Restricted = true,
		Max = 1,
		Cooldown = 600,
		CanBuy = function(ply)
			if impulse.Dispatch.GetCityCode() >= 3 and ply:GetTeamRank() and ply:GetTeamRank() >= RANK_I3 or ply:GetTeamRank() >= RANK_I2 then 
				return true
			end

			return false
		end
	},
	["cos_riothelmet"] = {
		Desc = "Civil Unrest only",
		Restricted = true,
		Max = 1,
		CanBuy = function(ply)
			if impulse.Dispatch.GetCityCode() >= 2 then
				return true
			end

			return false
		end
	},
	["item_manhack"] = {
		Desc = "JUDGEMENT WAIVER & GRID + JURY i2+ only",
		Restricted = true,
		Max = 1,
		Cooldown = 600,
		CanBuy = function(ply)
			if impulse.Dispatch.GetCityCode() >= 4 or (ply:GetTeamClass() == CLASS_GRID and ply:GetTeamClass() == CLASS_JURY) and ply:GetTeamRank() >= RANK_I2 then
				return true
			end

			return false
		end
	},
	["wep_teargas"] = {
		Desc = "JURY i1 & GRID i3+ only",
		Restricted = true,
		Max = 1,
		Cooldown = 600,
		CanBuy = function(ply)
			if (ply:GetTeamClass() == CLASS_JURY and ply:GetTeamRank() >= RANK_I1) or ply:GetTeamClass() == CLASS_GRID and ply:GetTeamRank() >= RANK_I3 or ply:GetTeamClass() == CLASS_VICE then
				if SERVER then
					ply:Notify("You may only use Tear Gas for non-lethal situations when Civil Unrest is enabled.")
				end

				return true
			end

			return false
		end
	},
	["item_camerarepairkit"] = {
		Desc = "GRID only",
		Restricted = true,
		Max = 2,
		CanBuy = function(ply)
			if ply:GetTeamClass() == CLASS_GRID then
				return true
			end

			return false
		end
	},
	["wep_medkit"] = {
		Desc = "HELIX only",
		Restricted = true,
		Max = 1,
		CanBuy = function(ply)
			if ply:GetTeamClass() == CLASS_HELIX then
				return true
			end

			return false
		end
	},
	["item_splint"] = {
		Desc = "HELIX only",
		Restricted = false,
		Max = 3,
		CanBuy = function(ply)
			if ply:GetTeamClass() == CLASS_HELIX then
				return true
			end

			return false
		end
	},
	["wep_357"] = {
		Desc = "DcO+ only",
		Restricted = true,
		Max = 1,
		CanBuy = function(ply)
			return ply:GetTeamRank() >= RANK_DCO
		end
	},
	["wep_shotgun"] = {
		Desc = "OfC Union+ or DcO+ only",
		Restricted = true,
		Max = 1,
		CanBuy = function(ply)
			return ply:GetTeamRank() >= RANK_OFC
		end
	},
	["wep_mp7-V"] = {
		Desc = "i2 Blade+ or DcO+ only",
		Restricted = true,
		Max = 1,
		CanBuy = function(ply)
			return ply:GetTeamRank() >= RANK_OFC and ply:GetTeamClass() == CLASS_UNION or ply:GetTeamRank() >= RANK_DCO
		end
	},
	["item_breachingcharge"] = {
		Desc = "UNION/i2+",
		Restricted = true,
		Max = 2,
		CanBuy = function(ply)
			return ply:GetTeamClass() == CLASS_UNION or ply:GetTeamClass() == CLASS_JURY or ply:GetTeamRank() >= RANK_I2
		end
	}
}

VENDOR.Buy = {}

function VENDOR:CanUse(ply)
	return ply:Team() == TEAM_CP and ply:GetTeamClass() != nil
end

function VENDOR:OnItemPurchased(class, ply)
	if class == "wep_357" and ply:HasInventoryItem("wep_pistol") then
		ply:TakeInventoryItemClass("wep_pistol")
	end
	if class == "wep_shotgun" and ply:HasInventoryItem("wep_smg") then 
		ply:TakeInventoryItemClass("wep_smg")
		end
end

impulse.RegisterVendor(VENDOR)