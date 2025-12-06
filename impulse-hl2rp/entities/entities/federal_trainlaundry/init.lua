AddCSLuaFile("cl_init.lua") 
AddCSLuaFile("shared.lua")

include("Shared.lua")

local WAYPOINTS = {
    Vector(-616.53656005859, 1936.3441162109, 384.03125),  -- all
    Vector(-339.87390136719, 2076.0393066406, 384.03125),   -- these
    Vector(949.93792724609, 2065.7783203125, 384.03125),    -- fuck 
    Vector(1217.5797119141, 2083.1354980469, 384.03125), -- ass 
    Vector(1424.8542480469, 2081.2072753906, 384.26364135742), --vectors
    Vector(1488.8145751953, 2080.279296875, 401.58618164063), -- and 
    Vector(1557.7816162109, 2080.1242675781, 420.26473999023), -- for 
    Vector(1606.4688720703, 2079.8352050781, 433.45083618164), -- what
    Vector(1700.5853271484, 2079.5859375, 458.9407043457), -- better
    Vector(1784.3280029297, 2079.58203125, 481.62094116211), -- movement
    Vector(1843.6457519531, 2079.697265625, 497.68612670898), -- smh
    Vector(1930.8999023438, 2079.7697753906, 521.31732177734),
    Vector(2035.7652587891, 2079.8176269531, 549.71838378906),
    Vector(2145.5053710938, 2079.1477050781, 579.43963623047),
    Vector(2224.0375976563, 2087.6604003906, 592.03076171875),
    Vector(2306.9099121094, 2122.1135253906, 592.03076171875),
    Vector(2373.3608398438, 2150.7922363281, 592.03076171875),
    Vector(2409.8334960938, 2166.357421875, 592.03076171875),
    Vector(2446.4331054688, 2180.1306152344, 592.03076171875),
    Vector(2503.5241699219, 2194.8828125, 592.03076171875),
    Vector(2570.5107421875, 2211.2907714844, 592.03076171875),
    Vector(2656.6599121094, 2232.1201171875, 592.03076171875),
    Vector(2728.7683105469, 2250.0344238281, 592.03076171875),
    Vector(2790.8481445313, 2265.4575195313, 592.03076171875),
    Vector(2878.8212890625, 2287.3134765625, 592.03076171875),
    Vector(2919.86328125, 2297.5100097656, 592.03076171875),
    Vector(2920.3500976563, 2297.5358886719, 592.03076171875),
    Vector(2963.7678222656, 2299.8415527344, 592.03076171875),
    Vector(2992.6435546875, 2297.5144042969, 592.03076171875),
    Vector(3020.9399414063, 2291.3041992188, 592.03076171875),
    Vector(3048.6115722656, 2282.7385253906, 592.03076171875),
    Vector(3071.0803222656, 2274.3967285156, 592.03076171875),
    Vector(3097.3220214844, 2262.0603027344, 592.03076171875),
    Vector(3117.8586425781, 2249.7529296875, 592.03076171875),
    Vector(3142.68359375, 2234.8264160156, 592.03076171875),
    Vector(3178.5378417969, 2209.9208984375, 592.03076171875),
    Vector(3212.7927246094, 2182.4294433594, 592.03076171875),
    Vector(3230.0158691406, 2154.9143066406, 592.03076171875),
    Vector(3230.9282226563, 2102.3708496094, 592.03076171875),
    Vector(3232.0278320313, 1960.6160888672, 592.03076171875),
    Vector(3233.6042480469, 523.80310058594, 576.83221435547)
}

local TRAIN_SPEED = 150
local STOP_DURATION = 180
local SPAWN_COOLDOWN = 600 --600

local TRAIN_MOVING_SOUND = "ambient/machines/train_freight_loop1.wav"
local TRAIN_STOP_SOUND = "ambient/machines/station_train_squeel.wav"

if SERVER then
    TRAIN_LAST_SPAWN = TRAIN_LAST_SPAWN or 0
    TRAIN_ACTIVE = TRAIN_ACTIVE or false
end

function ENT:Initialize()
    if CLIENT then return end
    
    self:SetModel("models/props_combine/combinetrain01a.mdl") 
	self:PhysicsInit(SOLID_VPHYSICS)
	self:SetMoveType(MOVETYPE_NONE)
	self:SetSolid(SOLID_VPHYSICS)
    
    self.CurrentWaypoint = 1
    self.IsMoving = true
    self.StopStartTime = 0
    self.MovementStartTime = CurTime()
    self.MovingSoundPlaying = false
    self.IsRaided = false
    
    self:SetPos(WAYPOINTS[1])
    
    -- Start playing the moving sound
    self:PlayMovingSound()
    
    print("Train spawned and moving to waypoint 1")
end

function ENT:PlayMovingSound()
    if not self.MovingSoundPlaying then
        self:EmitSound(TRAIN_MOVING_SOUND, 75, 100, 1, CHAN_AUTO)
        self:EmitSound("ambient/alarms/train_horn2.wav", 100, 100, 2, CHAN_AUTO)
        self.MovingSoundPlaying = true
    end
end

function ENT:StopMovingSound()
    if self.MovingSoundPlaying then
        self:StopSound(TRAIN_MOVING_SOUND)
        self.MovingSoundPlaying = false
    end
end

function ENT:PlayStopSound()
    self:EmitSound(TRAIN_STOP_SOUND, 75, 100, 1, CHAN_AUTO)
end

function ENT:StopAllSounds()
    self:StopMovingSound()
    self:StopSound(TRAIN_STOP_SOUND)
end

function ENT:Think()
    if CLIENT then return end
    
    if not self.IsMoving then
        if self.CurrentWaypoint == 3 then
            if CurTime() - self.StopStartTime >= STOP_DURATION then
                print("Train resuming movement from waypoint 3")
                self.IsMoving = true
                self.CurrentWaypoint = self.CurrentWaypoint + 1
                self.MovementStartTime = CurTime()
                self:PlayMovingSound()
            end
        end
        self:NextThink(CurTime() + 0.1)
        return true
    end
    
    local targetPos = WAYPOINTS[self.CurrentWaypoint]
    local currentPos = self:GetPos()
    local direction = (targetPos - currentPos):GetNormalized()
    local distance = currentPos:Distance(targetPos)
    
    if distance > 10 then
        local newPos = currentPos + direction * TRAIN_SPEED * FrameTime()
        self:SetPos(newPos)
        
        local angle = direction:Angle()
        self:SetAngles(angle)
    else
        print("Train reached waypoint " .. self.CurrentWaypoint)
        
        if self.CurrentWaypoint == 3 then
            print("Train stopping at waypoint 3 for 3 minutes")
            self.IsMoving = false
            self.StopStartTime = CurTime()
            
            self:StopMovingSound()
            self:PlayStopSound()
            
        elseif self.CurrentWaypoint >= #WAYPOINTS then
            print("Train completed route, despawning")
            TRAIN_ACTIVE = false
            
            self:StopAllSounds()
            
            timer.Simple(0.1, function()
                if IsValid(self) then
                    self:Remove()
                end
            end)
            return
        else
            self.CurrentWaypoint = self.CurrentWaypoint + 1
            self.MovementStartTime = CurTime()
        end
    end
    
    self:NextThink(CurTime() + 0.01)
    return true
end

function ENT:OnRemove()
    if SERVER then
        self:StopAllSounds()
        TRAIN_ACTIVE = false
        print("Train entity removed")
    if not self.IsRaided then   
        for _, ent in pairs(ents.FindByClass("impulse_vendor")) do
            if ent.Vendor and ent.Vendor.UniqueID == "cmbupgrade" then
            if ent.Vendor.CmbUpgradeLaundry then
                ent.Vendor:CmbUpgradeLaundry()
        end
    end
end
    

    for _, k in pairs(team.GetPlayers(TEAM_CP)) do
        k:EmitSound("npc/overwatch/radiovoice/attention.wav")
        k:SendCombineMessage("OVERWATCH GRANTS ADDITIONAL ARMOR FOR RECENT ACTIVITES.", Color(255, 50, 0))
    end
end
    end
end

if SERVER then
    util.AddNetworkString("train")
    util.AddNetworkString("ration_announce")
    util.AddNetworkString("ration")
    util.AddNetworkString("trainspawnlaundry")
    
    -- Network receiver for train spawn requests
    net.Receive("trainspawnlaundry", function(len, ply)
        local requester = IsValid(ply) and ply:Nick() or "Server"
        print("Received train spawn request from " .. requester)
        
        local timeSinceLastSpawn = CurTime() - TRAIN_LAST_SPAWN
        if timeSinceLastSpawn < SPAWN_COOLDOWN then
            local remainingTime = SPAWN_COOLDOWN - timeSinceLastSpawn
            local hours = math.floor(remainingTime / 3600)
            local minutes = math.floor((remainingTime % 3600) / 60)
            local seconds = math.floor(remainingTime % 60)
            
            local message = "Train is on cooldown. Time remaining: " .. 
                           string.format("%02d:%02d:%02d", hours, minutes, seconds)
            
            if IsValid(ply) then
                ply:ChatPrint(message)
            else
                print(message)
            end
            return
        end
        
        if TRAIN_ACTIVE then
            local message = "Train is already active!"
            if IsValid(ply) then
                ply:ChatPrint(message)
            else
                print(message)
            end
            return
        end
        
if GetPlayerCount() >= 10 and GetCombineCount() >= 5 then
    timer.Simple(0.5, function()
        for _, k in pairs(team.GetPlayers(TEAM_CP)) do
            if IsValid(k) then
                k:EmitSound("npc/overwatch/radiovoice/attention.wav")
                k:SendCombineMessage("INCOMING TRANSMISSION FROM DISPATCH...", Color(255, 50, 0))
            end
        end
    end)

    timer.Simple(2, function()
        for _, k in pairs(team.GetPlayers(TEAM_CP)) do
            if IsValid(k) then
                k:SendCombineMessage("ATTENTION: A COMBINE TRAIN WILL BE HERE IN 10 CYCLES", Color(255, 50, 0))
            end
        end
    end)
end
        
  timer.Create("train_spawn_delay_laundry", 30, 1, function()
        local train = ents.Create("federal_trainlaundry")
        if IsValid(train) then
            train:Spawn()
            train:SetAngles(Angle(-3.2240557670593, -0.049319982528687, 0))
            TRAIN_LAST_SPAWN = CurTime()
            TRAIN_ACTIVE = true

            print("Train spawned successfully by " .. requester)
        else
            print("Failed to spawn train!")
        end
    end)
end)
    
    
    concommand.Add("server_spawn_train_laundry", function(ply, cmd, args)
        if IsValid(ply) and not ply:IsSuperAdmin() then return end
        
        local train = ents.Create("federal_trainlaundry")
        if IsValid(train) then
            train:Spawn()
            train:SetAngles(Angle(-3.2240557670593, -0.049319982528687, 0))
            TRAIN_LAST_SPAWN = CurTime()
            TRAIN_ACTIVE = true
            print("Train spawned successfully by Console")
        else
            print("Failed to spawn train!")
        end
    end)
    
    concommand.Add("reset_train_cooldown_ration", function(ply, cmd, args)
        if not IsValid(ply) or not ply:IsSuperAdmin() then return end
        
        TRAIN_LAST_SPAWN = 0
        TRAIN_ACTIVE = false
        ply:ChatPrint("Train cooldown reset!")
    end)
end

    function ENT:CmbUpgradeLaundry() 
        VENDOR.IsUpgradedLaundry = true
    end