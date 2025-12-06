CreateConVar( "buttondebugmode", "0", FCVAR_NOTIFY, "Sets the use hook to debug mode.", 0, 1 )

--elseif statement, timer for hacking does not return true after timer ends, but instead as soon as the use key is hit on the button

hook.Add("PlayerUse", "buttontest", function(ply, ent)
    level1cracktime = 3
    level2cracktime = 6
    level3cracktime = 9
    level4cracktime = 12
    level5cracktime = 15
    level6cracktime = 18
    level1buttons = { --sulfurasv2
        [1555] = true,
    }
    level2buttons = {
        --[] = true,
    }
    level3buttons = {
        --[] = true,
    }
    level4buttons = {
        --[] = true,
    }
    level5buttons = { 
        --[] = true,
    }
    level6buttons = {
        --[] = true,
    }
    if ent:GetClass() == "func_button" then
        if level1buttons[ent:EntIndex()] then
            if ply:HasInventoryItem("ditem_keycard1") or ply:HasInventoryItem("ditem_keycard2") or ply:HasInventoryItem("ditem_keycard3") or ply:HasInventoryItem("ditem_keycard4") or ply:HasInventoryItem("ditem_keycard5") or ply:HasInventoryItem("ditem_keycard6") then
                ent:EmitSound("buttons/button14.wav")
                return true
            elseif ply:HasInventoryItem("ditem_hackingkeycard") then
				ent:EmitSound("ambient/levels/canals/headcrab_canister_open1.wav")
                if !timer.Exists(ent:EntIndex() .. "crack") then
                    timer.Create(ent:EntIndex() .. "crack", level1cracktime, 0, function()
                        print("Received")
                        ent:EmitSound("buttons/button17.wav")
                        timer.Remove(ent:EntIndex() .. "crack")
                        return true
                    end)
                end
            else
                if !timer.Exists(ply:SteamID64() .. "buttoncd") then
                    ply:Notify("You do not have proper clearance to use this door.")
                    ent:EmitSound("buttons/button8.wav")
                    timer.Create(ply:SteamID64() .. "buttoncd", 0.25, 0, function()
                        timer.Remove(ply:SteamID64() .. "buttoncd")
                    end)
                end
                return false
            end
        elseif level2buttons[ent:EntIndex()] then
            if ply:HasInventoryItem("ditem_keycard2") or ply:HasInventoryItem("ditem_keycard3") or ply:HasInventoryItem("ditem_keycard4") or ply:HasInventoryItem("ditem_keycard5") or ply:HasInventoryItem("ditem_keycard6") then
                ent:EmitSound("buttons/button14.wav")
                return true
            elseif ply:HasInventoryItem("ditem_hackingkeycard") then
				ent:EmitSound("ambient/levels/canals/headcrab_canister_open1.wav")
				timer.Simple(level2cracktime, function()
					ply:Notify("Override sequence completed.")
					ent:EmitSound("buttons/button17.wav")
					return true
				end)
            else
                if !timer.Exists(ply:SteamID64() .. "buttoncd") then
                    ply:Notify("You do not have proper clearance to use this door.")
                    ent:EmitSound("buttons/button8.wav")
                    timer.Create(ply:SteamID64() .. "buttoncd", 0.25, 0, function()
                        timer.Remove(ply:SteamID64() .. "buttoncd")
                    end)
                end
                return false
            end
        elseif level3buttons[ent:EntIndex()] then
            if ply:HasInventoryItem("ditem_keycard3") or ply:HasInventoryItem("ditem_keycard4") or ply:HasInventoryItem("ditem_keycard5") or ply:HasInventoryItem("ditem_keycard6") then
                ent:EmitSound("buttons/button14.wav")
                return true
            elseif ply:HasInventoryItem("ditem_hackingkeycard") then
				ent:EmitSound("ambient/levels/canals/headcrab_canister_open1.wav")
				timer.Simple(level3cracktime, function()
					ply:Notify("Override sequence completed.")
					ent:EmitSound("buttons/button17.wav")
					return true
				end)
            else
                if !timer.Exists(ply:SteamID64() .. "buttoncd") then
                    ply:Notify("You do not have proper clearance to use this door.")
                    ent:EmitSound("buttons/button8.wav")
                    timer.Create(ply:SteamID64() .. "buttoncd", 0.25, 0, function()
                        timer.Remove(ply:SteamID64() .. "buttoncd")
                    end)
                end
                return false
            end
        elseif level4buttons[ent:EntIndex()] then
            if ply:HasInventoryItem("ditem_keycard4") or ply:HasInventoryItem("ditem_keycard5") or ply:HasInventoryItem("ditem_keycard6") then
                ent:EmitSound("buttons/button14.wav")
                return true
            elseif ply:HasInventoryItem("ditem_hackingkeycard") then
				ent:EmitSound("ambient/levels/canals/headcrab_canister_open1.wav")
				timer.Simple(level4cracktime, function()
					ply:Notify("Override sequence completed.")
					ent:EmitSound("buttons/button17.wav")
					return true
				end)
            else
                if !timer.Exists(ply:SteamID64() .. "buttoncd") then
                    ply:Notify("You do not have proper clearance to use this door.")
                    ent:EmitSound("buttons/button8.wav")
                    timer.Create(ply:SteamID64() .. "buttoncd", 0.25, 0, function()
                        timer.Remove(ply:SteamID64() .. "buttoncd")
                    end)
                end
                return false
            end
        elseif level5buttons[ent:EntIndex()] then
            if ply:HasInventoryItem("ditem_keycard5") or ply:HasInventoryItem("ditem_keycard6") then
                ent:EmitSound("buttons/button14.wav")
                return true
            elseif ply:HasInventoryItem("ditem_hackingkeycard") then
				ent:EmitSound("ambient/levels/canals/headcrab_canister_open1.wav")
				timer.Simple(level5cracktime, function()
					ply:Notify("Override sequence completed.")
					ent:EmitSound("buttons/button17.wav")
					return true
				end)
            else
                if !timer.Exists(ply:SteamID64() .. "buttoncd") then
                    ply:Notify("You do not have proper clearance to use this door.")
                    ent:EmitSound("buttons/button8.wav")
                    timer.Create(ply:SteamID64() .. "buttoncd", 0.25, 0, function()
                        timer.Remove(ply:SteamID64() .. "buttoncd")
                    end)
                end
                return false
            end
        elseif level6buttons[ent:EntIndex()] then
            if ply:HasInventoryItem("ditem_keycard6") then
                ent:EmitSound("buttons/button14.wav")
                return true
            elseif ply:HasInventoryItem("ditem_hackingkeycard") then
				ent:EmitSound("ambient/levels/canals/headcrab_canister_open1.wav")
				timer.Simple(level1cracktime, function()
					ply:Notify("Override sequence completed.")
					ent:EmitSound("buttons/button17.wav")
					return true
				end)
            else
                if !timer.Exists(ply:SteamID64() .. "buttoncd") then
                    ply:Notify("You do not have proper clearance to use this door.")
                    ent:EmitSound("buttons/button8.wav")
                    timer.Create(ply:SteamID64() .. "buttoncd", 0.25, 0, function()
                        timer.Remove(ply:SteamID64() .. "buttoncd")
                    end)
                end
                return false
            end
        end
    end
    if GetConVarNumber("buttondebugmode") == 1 then
        if ent:GetClass() == "func_button" then
            print("Button - Index: " .. ent:EntIndex())
            print("Debug mode enabled, to disable use 'buttondebugmode 0' in the server's console.")
        else
            print("Not a valid Button")
            print("Debug mode enabled, to disable use 'buttondebugmode 0' in the server's console.")
        end
    end
end) 