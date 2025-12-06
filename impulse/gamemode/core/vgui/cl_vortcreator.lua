local lastDamageTime = {}

hook.Add("PlayerHurt", "TrackPlayerDamage", function(victim, inflictor, attacker, amount)
    if victim:IsPlayer() then
        lastDamageTime[victim:SteamID()] = CurTime() -- Store the current time when the player takes damage
    end
end)

local function CanUseCommand(player)
    local teamToCheck = TEAM_VORT
    local currentTime = CurTime()
    
    if player:Team() != teamToCheck then
        print("You cannot use this command on your current team.")
        return false
    end

    if lastDamageTime[player:SteamID()] and (currentTime - lastDamageTime[player:SteamID()]) < 60 then
        print("You cannot use this command for one minute after taking damage.")
        return false
    end

    return true
end

-- Create a new VGUI Panel
local function CreateSliderPanel(ply)
    -- Check if the player can use the command
    local canUse, message = CanUseCommand(ply)
    if not canUse then
        ply:Notify("You cannot use this command right now.")
        return
    end

    -- Create a frame
    local frame = vgui.Create("DFrame")
    frame:SetSize(300, 200) -- Increased height for the button
    frame:SetTitle("Vortigaunt Creator")
    frame:Center()
    frame:MakePopup()

    -- Create a slider
    local slider = vgui.Create("DNumSlider", frame)
    slider:SetPos(25, 50) -- Position the slider
    slider:SetSize(250, 50) -- Size of the slider
    slider:SetText("Select Skin") -- Text above the slider
    slider:SetMin(0) -- Minimum skin index (0 for the first skin)
    slider:SetMax(60) -- Maximum skin index (adjust based on the model's skins)
    slider:SetDecimals(0) -- Number of decimal places
    slider:SetValue(0) -- Default value (first skin)

    -- Variable to store the selected skin index
    local selectedSkinIndex = 0

    -- Function to handle slider value change
    function slider:OnValueChanged(value)
        selectedSkinIndex = math.floor(value) -- Store the selected skin index (0-based)
    end

    -- Create a button to apply the skin
    local applyButton = vgui.Create("DButton", frame)
    applyButton:SetPos(25, 110) -- Position the button
    applyButton:SetSize(250, 30) -- Size of the button
    applyButton:SetText("Apply Skin") -- Button text

    -- Function to handle button click
    applyButton.DoClick = function()
        local player = LocalPlayer() -- Get the local player

        -- Check if the selected skin is locked
        if selectedSkinIndex == 1 then
            player:Notify("You cannot use this skin. (Skin 1)")
            return
        else
            player:SetSkin(selectedSkinIndex) -- Set the player's skin to the selected index
            player:Notify("Skin changed to index: " .. selectedSkinIndex)
        end
    end

    -- Set the slider's value change callback
    slider.OnValueChanged = slider.OnValueChanged
end

-- Bind the function to a command to open the panel
concommand.Add("impulse_vortcreator", CreateSliderPanel)
