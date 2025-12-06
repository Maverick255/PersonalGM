AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

util.AddNetworkString("impulseHL2RPAmmoRaid")
util.AddNetworkString("ammobox")

local ammoValues = {
    ["Pistol"] = 160,
    ["357"] = 18,
    ["SMG1"] = 500,
    ["slam"] = 3,
    ["Grenade"] = 1,
    ["AR2"] = 300,
    ["Buckshot"] = 52,
    ["SniperPenetratedRound"] = 45,
    ["AlyxGun"] = 600,
    ["XBowBolt"] = 45
}

function ENT:Initialize()
    self:SetModel("models/items/ammocrate_smg1.mdl")
    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)

    local phys = self:GetPhysicsObject()
    if phys:IsValid() then
        phys:Wake()
    end

    self:SetUseType(SIMPLE_USE)
    self.Drilling = false
    self.openSequence = self:LookupSequence("Open")
    self.cooldown = 0

    self.playerUses = {}
    self.maxUses = 2
    self.nextResetTime = CurTime() + 1800
    self.isUpgraded = false
    self.upgradeEndTime = 0

    self:SetupUsageReset()
end

function ENT:SetupUsageReset()
    local timerName = "ammobox_reset_" .. self:EntIndex()

    timer.Create(timerName, 1800, 0, function()
        if not IsValid(self) then
            timer.Remove(timerName)
            return
        end

        self.playerUses = {}
        self.nextResetTime = CurTime() + 1800

        if self.isUpgraded and CurTime() >= self.upgradeEndTime then
            self.isUpgraded = false
            self.maxUses = 2
        end
    end)
end

function ENT:HandleAmmoboxUpgrade()
    self.isUpgraded = true
    self.maxUses = 4
    self.upgradeEndTime = CurTime() + 5400
    self.playerUses = {}
end

function ENT:Use(caller, activator)
    if self.cooldown > CurTime() then return end
    self.cooldown = CurTime() + 1.2

    local steamID = activator:SteamID()
    local playerUses = self.playerUses[steamID] or 0

    if playerUses >= self.maxUses then
        local timeLeft = math.max(0, self.nextResetTime - CurTime())
        local minutes = math.floor(timeLeft / 60)
        local seconds = math.floor(timeLeft % 60)
        return activator:Notify(string.format("You have used the ammo box enough. Resets in %d:%02d", minutes, seconds))
    end

    if not activator:IsCP() then
        return activator:Notify("The box is locked. You'll need something more powerful to open it...")
    elseif self.Drilling then
        return activator:Notify("You can't use the ammo box right now.")
    end

    self.playerUses[steamID] = playerUses + 1

    self:ResetSequence(self.openSequence)
    self:EmitBudgetSound("items/ammocrate_open.wav")

    timer.Simple(self:SequenceDuration(self.openSequence), function()
        if not IsValid(self) then return end
        self:ResetSequence(0)
        self:EmitBudgetSound("items/ammocrate_close.wav")
    end)

    timer.Simple(0.1, function()
        if not IsValid(self) or not IsValid(activator) then return end
        activator:EmitBudgetSound("items/ammo_pickup.wav")
    end)

    for _, weapon in ipairs(activator:GetWeapons()) do
        local ammoName = game.GetAmmoName(weapon:GetPrimaryAmmoType())
        if ammoValues[ammoName] then
            local ammoCount = activator:GetAmmoCount(ammoName)
            if ammoCount and ammoCount < ammoValues[ammoName] then
                activator:SetAmmo(ammoValues[ammoName], weapon:GetPrimaryAmmoType())
            end
        end
    end

    local usesLeft = self.maxUses - self.playerUses[steamID]
    local statusMsg = string.format("Your ammo has been restocked. (%d uses remaining)", usesLeft)
    if self.isUpgraded then
        local timeLeft = math.max(0, self.upgradeEndTime - CurTime())
        local hours = math.floor(timeLeft / 3600)
        local minutes = math.floor((timeLeft % 3600) / 60)
        statusMsg = statusMsg .. string.format(" [UPGRADE WILL LAST FOR: %d:%02dh]", hours, minutes)
    end

    activator:Notify(statusMsg)
end

function ENT:StartDrill()
    self.Drilling = true
    self:SetDrillEndTime(CurTime() + impulse.Config.AmmoDrillTime)
    self:EmitSound("vehicles/digger_grinder_loop1.wav", 75, 120)

    local rf = RecipientFilter()
    for _, ply in ipairs(player.GetAll()) do
        if ply:IsCP() then
            rf:AddPlayer(ply)
        end
    end

    net.Start("impulseHL2RPAmmoRaid")
    net.WriteVector(self:GetPos())
    net.Send(rf)

    timer.Simple(impulse.Config.AmmoDrillTime + 1, function()
        if not IsValid(self) then return end

        self:StopSound("vehicles/digger_grinder_loop1.wav")
        self:SetDrillEndTime(0)
        self.Drilling = false
        self:ResetSequence(self.openSequence)
        self:EmitBudgetSound("items/ammocrate_open.wav")

        local items, count = impulse.Loot.GenerateFromPool("ammobox")
        local total = count * 0.9
        local delay = 0.5
        local f, r, u = self:GetForward(), self:GetRight(), self:GetUp()
        local pos = self:GetPos() + Vector(0, 0, 19)

        for class, amount in pairs(items) do
            for i = 1, amount do
                timer.Simple(delay, function()
                    if IsValid(self) then
                        impulse.Inventory.SpawnItem(class, pos, nil, 300)
                    end
                end)
                delay = delay + 0.9
            end
        end

        timer.Simple(total, function()
            if IsValid(self) then
                self:ResetSequence(0)
                self.LastRaided = CurTime() + 600
            end
        end)
    end)
end