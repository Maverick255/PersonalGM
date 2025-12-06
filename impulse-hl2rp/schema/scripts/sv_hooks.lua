local _currentTrainType = nil
local _trainScheduled = false
local _lastTrainSpawnTime = 0
local _debugEnabled = true

if SERVER then
    util.AddNetworkString("trainspawnration")
    util.AddNetworkString("trainspawnlaundry")
    util.AddNetworkString("trainspawnammo")
    util.AddNetworkString("rationterm")
    util.AddNetworkString("ration_announce")
    util.AddNetworkString("TeamSoundPlay")
    util.AddNetworkString("Play3DSoundForAll")
    util.AddNetworkString("UpdateDrunkState")
    util.AddNetworkString("trainspawnammo")
    util.AddNetworkString("trainspawnlaundry")
    util.AddNetworkString("trainspawnration")

    local function DebugPrint(msg)
        if _debugEnabled then
            print("[TRAIN SYSTEM] "..msg)
            for _, ply in pairs(player.GetAll()) do
                if ply:IsSuperAdmin() then
                    ply:ChatPrint("[TRAIN DEBUG] "..msg)
                end
            end
        end
    end

    concommand.Add("train_debug", function(ply)
        if IsValid(ply) and not ply:IsSuperAdmin() then return end
        local status = "Train Status:\n"
        status = status.."Currently Scheduled: "..tostring(_trainScheduled).."\n"
        status = status.."Last Train Type: "..(_currentTrainType or "None").."\n"
        status = status.."Last Spawn Time: "..(_lastTrainSpawnTime > 0 and os.date("%H:%M:%S", _lastTrainSpawnTime) or "Never").."\n"
        local timerStatus = "Timer Status:\n"
        timerStatus = timerStatus.."Combine Warning: "..(timer.Exists("TrainWarningCombine") and "Running" or "STOPPED").."\n"
        timerStatus = timerStatus.."Public Warning: "..(timer.Exists("TrainWarningTimer") and "Running" or "STOPPED").."\n"
        timerStatus = timerStatus.."Spawn Timer: "..(timer.Exists("TrainSpawnTimer") and "Running" or "STOPPED").."\n"
        DebugPrint("\n"..status..timerStatus)
        if IsValid(ply) then
            print(status..timerStatus)
        else
            print(status..timerStatus)
        end
    end)

    local function NotifyAllPlayers(message)
        DebugPrint("Sending notification to all players: "..message)
        for _, ply in ipairs(player.GetAll()) do
            ply:Notify(message)
        end
    end

    DebugPrint("Initializing train system timers...")
    timer.Create("TrainWarningCombine", 3900, 0, function()
        if not _trainScheduled then
            DebugPrint("Triggering Combine warning (30 min notice)")
            for _, ply in ipairs(player.GetAll()) do
                if ply:IsCP() then
                    timer.Simple(2, function()
                        if IsValid(ply) then
                            ply:SendCombineMessage("ATTENTION, A RAZOR-TRAIN WILL ARRIVE IN: 30 MINUTES", Color(6, 2, 112))
                            DebugPrint("Sent Combine message to "..ply:Nick())
                        end
                    end)
                end
            end
        end
    end)

    timer.Create("TrainWarningTimer", 5100, 0, function()
        if not _trainScheduled then
            DebugPrint("Triggering public warning (horns heard)")
            NotifyAllPlayers("The horns of a razor train can be heard in the distance...")
        end
    end)

    timer.Create("TrainSpawnTimer", 1, 0, function()
        if not _trainScheduled then
            _trainScheduled = true
            _currentTrainType = math.random(1, 3)
            _lastTrainSpawnTime = os.time()
            DebugPrint("Spawning train type #".._currentTrainType)
            if _currentTrainType == 1 then
                net.Start("trainspawnration")
                net.SendToServer()
                DebugPrint("Sent ration train spawn request")
            elseif _currentTrainType == 2 then
                net.Start("trainspawnlaundry")
                net.SendToServer()
                DebugPrint("Sent laundry train spawn request")
            else
                net.Start("trainspawnammo")
                net.SendToServer()
                DebugPrint("Sent ammo train spawn request")
            end
            timer.Simple(300, function()
                _trainScheduled = false
                _currentTrainType = nil
                DebugPrint("Train cooldown ended - ready for next spawn")
            end)
        end
    end)

    DebugPrint("Train system initialized successfully!")
    DebugPrint("Use 'train_debug' in console to check status")

    net.Receive("rationterm", function(len, ply)
        if not IsValid(ply) or timer.Exists("rationclosetime") then return end
        if rationsAnnounced then return end
        rationsAnnounced = true
        for _, v in ipairs(player.GetAll()) do
            net.Start("ration_announce")
            net.WriteString("[OVERWATCH] Attention, City-17, rations are now available for: 10 CYCLES.")
            net.Send(v)
        end
        for _, v in ipairs(player.GetAll()) do
            v:SetSyncVar(SYNC_RATION, 0, -25)
        end
        for _, dispenser in ipairs(ents.FindByClass("impulse_hl2rp_rationmachine")) do
            dispenser.RationsOpen = true
            dispenser.RationCloseTime = CurTime() + 600
            timer.Create("ration_close_" .. dispenser:EntIndex(), 600, 1, function()
                if IsValid(dispenser) then
                    dispenser.RationsOpen = false
                    for _, v in ipairs(player.GetAll()) do
                        net.Start("ration_announce")
                        net.WriteString("[OVERWATCH] Attention, City-17, rations are now closed.")
                        net.Send(v)
                    end
                end
            end)
        end
    end)

    net.Receive("trainspawnammo", function(_, ply)
        if not TEAM_CP or #team.GetPlayers(TEAM_CP) <= 4 then
            if IsValid(ply) then
                ply:Notify("Cannot call train: no Combine units online.")
            end
            return
        end
        if CurTime() - TRAIN_LAST_SPAWN < TRAIN_COOLDOWN then
            if IsValid(ply) then
                local remaining = TRAIN_COOLDOWN - (CurTime() - TRAIN_LAST_SPAWN)
                ply:Notify("Train is on cooldown: " .. math.ceil(remaining) .. "s")
            end
            return
        end
        if TRAIN_ACTIVE then
            if IsValid(ply) then
                ply:Notify("Train is already active or preparing to arrive.")
            end
            return
        end
        local requester = IsValid(ply) and ply:Nick() or "Console"
        TRAIN_ACTIVE = true
        TRAIN_LAST_SPAWN = CurTime()
        local cps = team.GetPlayers(TEAM_CP)
        for _, cp in ipairs(cps) do
            cp:EmitSound("npc/overwatch/radiovoice/attention.wav")
            cp:SendCombineMessage("INCOMING TRANSMISSION FROM DISPATCH...", Color(255, 50, 0))
        end
        timer.Simple(1, function()
            if not TRAIN_ACTIVE then return end
            local chanceton = math.random(1,3)
            if chanceton == 1 then
                    train = ents.Create("federal_trainration")
            elseif chanceton == 2 then
                train = ents.Create("federal_trainlaundry")
            elseif chanceton = 3 then
                train = ents.Create("federal_trainammo")
            else 
                train = ents.Create("federal_trainration")
            end
            if not IsValid(train) then
                TRAIN_ACTIVE = false
                return
            end
            train:Spawn()
            train:SetAngles(Angle(0, 0, 0))
            TRAIN_ACTIVE = false
        end)
    end)
end