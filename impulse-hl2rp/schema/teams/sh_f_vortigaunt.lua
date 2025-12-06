TEAM_VORT = impulse.Teams.Define({
	name = "Vortigaunt",
	color = Color(142, 138, 73),
	description = [[An ancient species that comes from an unknown dimension. The mortal aspect of the vortal omniscience.]],
	loadout = {"impulse_hands", "weapon_physgun", "gmod_tool", "ls_broom"},
	salary = 10,
	model = "models/vortigaunt_slave.mdl",
	handModel = "models/weapons/vortigaunt_junior_arms.mdl",
	blockNameChange = false,
	whitelisted = true,
	limit = 3,
	onBecome = function(ply)
		ply:SetRunSpeed(impulse.Config.JogSpeed)
		ply:AllowFlashlight(false)
        --ply:SetRPName("Vortigaunt", false)    
	end,
	xp = 0,

	classes = {
        {
            name = "Nonhuman Resistance",
            description = "With their shackles broken all the oppressed beings shall rise. Especially the most oppressed race of all- Vortigaunts.",
            model = "models/vortigaunt.mdl",
            loadout = {"impulse_hands", "weapon_physgun", "gmod_tool", "ls_broom", "ls_vortheal"},
            onBecome = function(ply)
                ply:AllowFlashlight(false)
            end,
            xp = 0
        },
        {
            name = "Ascended",
            description = "Antlion Extract has awakened your deepest connections to the vortessence. You exist for a brief time as an observer of the All-in-One.",
            model = "models/vortigaunt_blue.mdl",
            onBecome = function(ply)
                ply:SetRunSpeed(impulse.Config.JogSpeed)
				ply:AllowFlashlight(false)
            end
        }
    },
})

CLASS_FREE = 1
CLASS_ASCENDED = 2

hook.Add("OnPlayerChangedTeam", "vortset", function( ply, oldTeam, newTeam )
    if newTeam == TEAM_VORT then
		local chance = math.random(2,60)
		ply:SetSkin(chance)
        ply:SetBodygroup(7,1)
		ply:SetBodygroup(8,1)
    end
end)