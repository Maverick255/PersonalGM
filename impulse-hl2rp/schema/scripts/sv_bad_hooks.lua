-- Playable Piano is shit at coding and always returns PlayerUse as true so we need THIS file to prevent this shit from happening
-- fuck you playable piano

-- Reworked to fix any bad addons that override core values

local BlacklistedHooks = {
    ["PlayerUse"] = {
        "InstrumentChairModelHook"
    },
    ["CanPlayerEnterVehicle"] = {
        "InstrumentChairHook"
    }
}

hook.Add("InitPostEntity","impulseRemoveBadHooks",function()
    for HookName, Identifiers in pairs(BlacklistedHooks) do
        for _, Identifier in ipairs(Identifiers) do
            hook.Remove(HookName, Identifier)
        end
    end
end)

hook.Add("OnReloaded","impulseRemoveBadHooks",function()
    for HookName, Identifiers in pairs(BlacklistedHooks) do
        for _, Identifier in ipairs(Identifiers) do
            hook.Remove(HookName, Identifier)
        end
    end
end)

function SCHEMA:ScalePlayerDamage(ply, hitgroup, dmginfo)
    local team = ply:Team()
    local class = ply:GetTeamClass()

    if hitgroup == HITGROUP_HEAD and ply.HasMKII then
        dmginfo:ScaleDamage(0.30)
        ply:EmitSound("player/bhit_helmet-1.wav")
    end

    if hitgroup == HITGROUP_HEAD and ply.HasRiot then
        dmginfo:ScaleDamage(0.90)
        ply:EmitSound("player/bhit_helmet-1.wav")
    end
    
        if ply.HasOTAVest and (hitgroup == HITGROUP_CHEST or hitgroup == HITGROUP_STOMACH or hitgroup == HITGROUP_GEAR or hitgroup == HITGROUP_GENERIC) then
        dmginfo:ScaleDamage(0.50)
        ply:EmitSound("physics/plastic/plastic_box_break" .. math.random(1, 3) .. ".wav")
    end

    if ply.HasEliteVest and (hitgroup == HITGROUP_CHEST or hitgroup == HITGROUP_STOMACH) then
        dmginfo:ScaleDamage(0.20)
        ply:EmitSound("physics/plastic/plastic_box_break" .. math.random(1, 3) .. ".wav")
    end
    if ply.HasCpVest and (hitgroup == HITGROUP_CHEST or hitgroup == HITGROUP_STOMACH) then
        dmginfo:ScaleDamage(0.70)
        ply:EmitSound("physics/plastic/plastic_box_break" .. math.random(1, 3) .. ".wav")
    end

    local damageModifiers = {
        [TEAM_CP] = {
            [HITGROUP_CHEST] = 0.6,
            [HITGROUP_STOMACH] = 0.6,
            [HITGROUP_GENERIC] = 0.6,
            [HITGROUP_HEAD] = 0.6
        },
        [TEAM_OTA] = {
            [CLASS_MACE] = {
                [HITGROUP_CHEST] = 0.4,
                [HITGROUP_STOMACH] = 0.4,
                [HITGROUP_GENERIC] = 0.4,
                [HITGROUP_HEAD] = 0.45
            },
            [CLASS_ECHO] = {
                [HITGROUP_CHEST] = 0.47,
                [HITGROUP_STOMACH] = 0.45,
                [HITGROUP_GENERIC] = 0.45,
                [HITGROUP_HEAD] = 0.50
            },
            [CLASS_ELITE] = {
                [HITGROUP_CHEST] = 0.35,
                [HITGROUP_STOMACH] = 0.35,
                [HITGROUP_GENERIC] = 0.35,
                [HITGROUP_HEAD] = 0.25
            },
            [CLASS_RANGER] = {
                [HITGROUP_CHEST] = 0.5,
                [HITGROUP_STOMACH] = 0.5,
                [HITGROUP_GENERIC] = 0.5,
                [HITGROUP_HEAD] = 0.55
            }
        },
        [TEAM_VORT] = {
            ["all"] = 0.75
        }
    }

    -- Safely check and apply team-specific damage modifiers
    if team == TEAM_OTA and class and damageModifiers[team] and damageModifiers[team][class] and damageModifiers[team][class][hitgroup] then
        local modifier = damageModifiers[team][class][hitgroup]
        if type(modifier) == "number" then
            dmginfo:ScaleDamage(modifier)
        end
    elseif damageModifiers[team] then
        if damageModifiers[team]["all"] then
            local modifier = damageModifiers[team]["all"]
            if type(modifier) == "number" then
                dmginfo:ScaleDamage(modifier)
            end
        elseif damageModifiers[team][hitgroup] then
            local modifier = damageModifiers[team][hitgroup]
            if type(modifier) == "number" then
                dmginfo:ScaleDamage(modifier)
            end
        end
    end

    -- Apply vest-specific damage modifiers
    if ply.HasOTAVest and (hitgroup == HITGROUP_CHEST or hitgroup == HITGROUP_STOMACH or hitgroup == HITGROUP_GEAR or hitgroup == HITGROUP_GENERIC) then
        dmginfo:ScaleDamage(0.50)
        ply:EmitSound("physics/plastic/plastic_box_break" .. math.random(1, 3) .. ".wav")
    end

    if ply.HasEliteVest and (hitgroup == HITGROUP_CHEST or hitgroup == HITGROUP_STOMACH) then
        dmginfo:ScaleDamage(0.80)
        ply:EmitSound("physics/plastic/plastic_box_break" .. math.random(1, 3) .. ".wav")
    end
end

--hook.Add("PlayerSpawn", "deathtimer", function(ply)
--        ply:IsDrunk(false)
--end) 

hook.Add("InitPostEntity", "ComiesDoorlocker", function()
    local targetDoorGroup = 2
    for v, k in pairs(ents.GetAll()) do
        if k:IsDoor() and k:CreatedByMap() then
            local doorGroup = k:SetSyncVar(SYNC_DOOR_GROUP, 0, true)
            if doorGroup == targetDoorGroup then
                k:Fire("lock", "", 0)
            end
        end
    end
end)