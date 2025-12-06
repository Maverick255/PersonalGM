function impulse.Dispatch.AnnounceBlockSearch(block)
    impulse.Dispatch.Announce(3)
    block:Notify("Your block is under civil inspection, Assume your inspection position.")

    for v,k in pairs(team.GetPlayers(TEAM_CP)) do
        timer.Simple(2, function()
            k:SendCombineMessage("ALL AVAILABLE PROTECTION TEAMS, PREPARE FOR RESIDENTIAL INSPECTION OF ".. string.upper(block.name), Color(216, 159, 45))
        end)
    end

    timer.Simple(30, function() 
        impulse.Dispatch.Announce(4)  
    end)
end
 
function impulse.Dispatch.Manhunt(ply)  
    if !IsValid(ply) then return end
    ply.IsWanted = true
   -- ply:Notify("You are being hunted. Report yourself to civil authorities or attempt to hide.") don't think its appropriate to notify the player
    impulse.Dispatch.Announce(5)
    for v,k in pairs(team.GetPlayers(TEAM_CP)) do
        timer.Simple(2, function()
            k:SendCombineMessage("ALL PROTECTION TEAM MEMBERS, ".. string.upper(ply:GetName()) .." HAS BEEN MARKED 'POS', BOL FOR TARGET.")
        end)
    end
    timer.Simple(60, function()
        if IsValid(ply) && ply.IsWanted then 
            impulse.Dispatch.Announce(6)
        end
    end)  
end
 
impulse.Dispatch.CityCodes = {
    [1] = {"STABLE", Color(0, 255, 0)}, 
    [2] = {"MARGINAL", Color(255, 165, 0)},
    [3] = {"FRACTURED", Color(255, 0, 0)},
    [4] = {"COLLAPSED", Color(139, 0, 0)},
    [5] = {"LOST", Color(50, 0, 0)} 
}

CODE_CIVIL = 1
CODE_UNREST = 2 
CODE_JW = 3
CODE_AJ = 4
CODE_LOST = 5
    
function impulse.Dispatch.GetCityCode()
    return GetGlobalInt("CityCode", 1)
end

local function findAndFire(pos)
    for v,k in pairs(ents.FindByClass("func_button")) do
        if pos:DistToSqr(k:GetPos()) < (9 ^ 2) then
            k:Fire("use")
        end
    end
end

local LoadedSounds
if CLIENT then
	LoadedSounds = {} -- this table caches existing CSoundPatches
end


function globalsound(FileName)
    local sound
    local filter
    local volume 
    if SERVER then
        filter = RecipientFilter()
        filter:AddAllPlayers()
    end
    if SERVER or !LoadedSounds[FileName] then
		-- The sound is always re-created serverside because of the RecipientFilter.
		sound = CreateSound( game.GetWorld(), FileName, filter ) -- create the new sound, parented to the worldspawn (which always exists)
		if sound then
			sound:SetSoundLevel( 0 ) -- play everywhere
			if CLIENT then
				LoadedSounds[FileName] = { sound, filter } -- cache the CSoundPatch
			end
		end
	else
		sound = LoadedSounds[FileName][1]
		filter = LoadedSounds[FileName][2]
	end
	if sound then
		if CLIENT then
			sound:Stop() -- it won't play again otherwise
		end
		sound:Play()
	end
    return sound 
end  
 
local nextCityCodeSetup = 0
function impulse.Dispatch.SetupCityCode(code)
    local lastCityCode = LAST_CITYCODE or 1

    if code == lastCityCode then
        return
    end

    if nextCityCodeSetup > CurTime() then
        return
    end

    local doWait = false 
  
    if lastCityCode == 3 then
        if impulse.Config.JWDirectOff then
            ents.FindByName(impulse.Config.JWDirectOff)[1]:Fire("use")
        elseif impulse.Config.JWButtonPos then
            findAndFire(impulse.Config.JWOffButtonPos or impulse.Config.JWButtonPos)
            doWait = true
        end
    elseif lastCityCode == 4 or lastCityCode == 5 then
        for k, v in pairs(player.GetAll()) do
            v:ConCommand("stopsound")
        end
        timer.Remove("ajbuzzer")
        timer.Remove("ajbuzzer1")
        timer.Remove("lostbuzzer1")
        timer.Remove("lostbuzzer2")
        timer.Simple(4.5, function()
            globalsound("ambient/levels/labs/machine_stop1.wav" )
        end)
        timer.Simple(6, function() globalsound( "ambient/machines/wall_move1.wav") end)
        timer.Simple(7, function()
            globalsound( "ambient/levels/labs/machine_stop1.wav" )
        end)
        timer.Simple(10, function() 
            globalsound( "ambient/levels/labs/machine_stop1.wav")
        end)
        timer.Simple(12, function() globalsound( "ambient/machines/wall_move1.wav") end)
    end     
          
    timer.Simple(2, function()  
        if code == 2 then
            globalsound("ambient/alyx_alert.wav") 
            timer.Simple(6, function() globalsound("ambient/alyx_alert.wav") end)
            timer.Simple(12, function() globalsound("ambient/alyx_alert.wav") end)
            timer.Simple(18, function() globalsound("ambient/alyx_alert.wav") end)
            timer.Simple(24, function() globalsound("ambient/alyx_alert.wav") end)
            timer.Simple(30, function() globalsound("ambient/alyx_alert.wav") end)
            timer.Simple(8, function() 
                for k, v in pairs(player.GetAll()) do
                    if v:Team() == TEAM_CP then
                        v:EmitSound("npc/overwatch/radiovoice/politistablizationmarginal.wav")
                    end 
                end
            end)
        end
          
        if code == 3 then
            if impulse.Config.JWDirectOn then
                ents.FindByName(impulse.Config.JWDirectOn)[1]:Fire("use")
            elseif impulse.Config.JWButtonPos then
                findAndFire(impulse.Config.JWButtonPos)
            end
        end   
         
        if code == 4 then
            globalsound( "ambient/machines/wall_move1.wav" )
            timer.Simple(3,  function() globalsound("ambient/alyx_alert.wav") end)
            timer.Simple(5, function() globalsound("npc/overwatch/cityvoice/f_protectionresponse_4_spkr.wav") end)
            timer.Simple(8, function() globalsound( "ambient/machines/wall_move1.wav") end)
            timer.Simple(12, function() globalsound( "ambient/levels/citadel/weaponstrip1_adpcm.wav") end)
            timer.Simple(26, function() globalsound( "ambient/levels/citadel/portal_open1_adpcm.wav") end)
            timer.Create("ajbuzzer1", 30.5, 1000, function() 
                globalsound( "ambient/levels/citadel/zapper_ambient_loop1.wav" )
                globalsound( "ambient/citadel_alert_loop2.wav" )  
            end)
            timer.Simple(60, function() 
                for k, v in pairs(ents.FindByClass("forcefield_new")) do
                    v:SetNWBool("Plugged", true)
                    TurnOn(v)
                    v:SetColor(255, 255, 255, 255)
                    v.mode = 1
                end
            end)
        end 
 
        if code == 5 then 
            globalsound( "ambient/machines/wall_move1.wav" ) 
            timer.Create("lostbuzzer2", 6, 1000, function() 
                globalsound( "city8/city8-jwbuzzer.wav" )
            end)
            timer.Simple(8, function() globalsound( "ambient/levels/labs/machine_stop1.wav" ) end)
            timer.Simple(12, function() globalsound( "ambient/machines/wall_move1.wav" ) end)
            timer.Simple(3,  function() globalsound("ambient/levels/labs/machine_stop1.wav") end)
            timer.Simple(8, function() globalsound( "npc/overwatch/cityvoice/fprison_restrictorsdisengaged.wav") end)
            timer.Simple(12, function() globalsound( "ambient/levels/labs/machine_stop1.wav") end)
            timer.Simple(17, function() globalsound( "ambient/levels/labs/machine_stop1.wav") end)
            timer.Simple(27, function() globalsound( "ambient/levels/labs/machine_stop1.wav") end)
            timer.Simple(29, function() globalsound( "ambient/machines/wall_move1.wav" ) end)
            timer.Simple(32, function() globalsound( "ambient/levels/labs/machine_stop1.wav") end)
            timer.Create("lostbuzzer1", 31.5, 1000, function() 
                globalsound( "ambient/levels/citadel/zapper_ambient_loop1.wav" )
            end)
        end
    end) 

    if code == 2 then
        timer.Simple(5, function() 
            for k, v in pairs(ents.FindByClass("forcefield_new")) do
                v:SetNWBool("Plugged", true)
                TurnOn(v)
                v:SetColor(Color(255, 0, 0, 255))
                v.mode = 2
            end
        end)
    end

    if code == 3 or code == 4 or code == 5 then
        timer.Simple(5, function() 
            for k, v in pairs(ents.FindByClass("forcefield_new")) do
                v:SetNWBool("Plugged", true)
                TurnOn(v)
                v:SetColor(255, 255, 255, 255)
                v.mode = 1
            end
        end)
    end

    if code == 1 then
        timer.Simple(5, function() 
            for k, v in pairs(ents.FindByClass("forcefield_new")) do
                v:SetNWBool("Plugged", false)
                TurnOff(v)
                v:SetColor(255, 255, 255, 255)
                v.mode = 0
            end
        end) 
    end 

 
    LAST_CITYCODE = code
    nextCityCodeSetup = CurTime() + 10
end 

function impulse.Dispatch.SetCityCode(code)
    return SetGlobalInt("CityCode", code)
end
  