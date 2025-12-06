local VENDOR = {}

VENDOR.UniqueID = "cmbupgrade"
VENDOR.Name = "Combine Upgrade Vendor"
VENDOR.Desc = "A vendor for when the Combine grant upgrades."

VENDOR.Model = "models/props_combine/combine_intmonitor003.mdl"
VENDOR.Skin = 0
VENDOR.Bodygroups = "0" 
VENDOR.Gender = "male"
VENDOR.Talk = false

VENDOR.upgradeEndTime = 0 
VENDOR.IsUpgraded = false
VENDOR.IsUpgradedLaundry = false

VENDOR.Sell = {
    ["item_healthvial"] = {
        Cost = 0,
        Max = 3,
        Restricted = true,
        CanBuy = function(ply, vendor)
            if not VENDOR.IsUpgraded == true then
                if SERVER then
                    ply:Notify("This upgrade isn't active, please try again later.")
                end
                return false
            end
            return true
        end
    },
        ["cos_riothelmet"] = {
        Cost = 0,
        Max = 1,
        Restricted = true,
        CanBuy = function(ply, vendor)
            if not VENDOR.IsUpgraded == true then
                if SERVER then
                    ply:Notify("This upgrade isn't active, please try again later.")
                end
                return false
            end
            return true
        end
    },
        ["cos_cpvest"] = {
        Cost = 0,
        Max = 1,
        Restricted = true,
        CanBuy = function(ply, vendor)
            if not VENDOR.IsUpgradedLaundry == true then
                if SERVER then
                    ply:Notify("This upgrade isn't active, please try again later.")
                end
                return false
            end
            return true
        end
    }
}

VENDOR.Buy = {}

function VENDOR:CmbUpgrade()
    self.IsUpgraded = true
end

function VENDOR:CmbUpgradeLaundry()
    self.IsUpgradedLaundry = true
end

function VENDOR:Initialize(ply)
    if not IsValid(ply) then return end 

    local statusMsg = "Vendor is online." 

    if self.IsUpgraded then
        local timeLeft = math.max(0, self.upgradeEndTime - CurTime())
        local hours = math.floor(timeLeft / 3600)
        local minutes = math.floor((timeLeft % 3600) / 60)
        statusMsg = statusMsg .. string.format(" [UPGRADE WILL LAST FOR: %d:%02dh]", hours, minutes)
    end
        if self.IsUpgradedLaundry then
        local timeLeft = math.max(0, self.upgradeEndTime - CurTime())
        local hours = math.floor(timeLeft / 3600)
        local minutes = math.floor((timeLeft % 3600) / 60)
        statusMsg = statusMsg .. string.format(" [UPGRADE WILL LAST FOR: %d:%02dh]", hours, minutes)
    end

    ply:Notify(statusMsg)
end


function VENDOR:CanUse(ply)
    return (ply:Team() == TEAM_CP or ply:Team() == TEAM_OTA) and ply:GetTeamClass() != nil
end

function VENDOR:OnItemPurchased(class, ply)
end

function VENDOR:Think()
        timer.Create("Crackdick", 1800, 0, function()
        if not IsValid(self) then
            timer.Remove("Crackdick")
            return
        end

        if self.IsUpgraded and CurTime() >= self.upgradeEndTime then
            self.IsUpgraded = false
        end
        end)
        timer.Create("dickCrack", 1800, 0, function()
        if not IsValid(self) then
            timer.Remove("dickCrack")
            return
        end

        if self.IsUpgradedLaundry and CurTime() >= self.upgradeEndTime then
            self.IsUpgraded = false
        end
    end)
end

impulse.RegisterVendor(VENDOR)