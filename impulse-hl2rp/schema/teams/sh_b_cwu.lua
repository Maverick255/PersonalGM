TEAM_CWU = impulse.Teams.Define({
	name = "Civic Workforce",
	color = Color(123, 147, 163, 255),
	-- Description should be on one single line or the formatting will die
	description = [[A citizen who has been recruited or signed up to work for the Combine. Civic Workforce employees receive many benefits, with access to better food and medical supplies. Most Civic Workforce employees operate business in the city, selling resources to other citizens in return for tokens, and some may be hired by the City Administrator to work for him. Most Civic Workforce employees believe that the goal of the Combine is good and do their best to support it.]],
	loadout = {"impulse_hands", "weapon_physgun", "gmod_tool"},
	salary = 150,
	doorGroup = {3},
	xp = 5,
	cp = false,
	canAdvert = true,

	classes = {
		{
			name = "Commercial",
			description = "Commercial employees sell food, alcohol, or other good within their buisnesses. WIP",
			itemsAdd = {
				{class = "clo_shirt11", amount = 1},
			},
			xp = 0,
			noMenu = true
		},
		{
			name = "Medical Employee",
			description = "Medical employees take care of injured or sick patients to keep the city's population healthy.",
			itemsAdd = {
				{class = "clo_shirt4", amount = 1},
			},
			xp = 0,
			percentLimit = false,
			limit = 0,
			noMenu = true
		},
			{
			name = "Industrial Worker",
			description = "Industrial workers are tasked with manufacturing multiple different goods for the Combine, they are the main means of distrobution for C.M.B. resources.",
			itemsAdd = {
				{class = "clo_shirt10", amount = 1},
			},
			xp = 0,
			percentLimit = false,
			noMenu = true
		},
	},

	ranks = {
		{
			name = "Worker",
			description = "intern",
			doorGroup = {3},
			xp = 0,
			onBecome = function(ply, rank)
				if ply:GetTeamClass() == CLASS_MEDIC then
					ply:SetBodygroup(1,9)
					ply:SetBodygroup(2,5)
			   else	
					ply:SetBodygroup(1,3)
					ply:SetBodygroup(2,1)
				end
				ply:SetRPName("Worker " .. ply:GetSavedRPName())
			end
		},
		{
			name = "Manager",
			description = "ows",
			doorGroup = {3},
			xp = 5,
			onBecome = function(ply, rank)
				if ply:GetTeamClass() == CLASS_MEDIC then
					ply:SetBodygroup(2,3)
					ply:SetBodygroup(3,0)
			   else
					ply:SetBodygroup(2,2)
					ply:SetBodygroup(3,0)
				end
				ply:SetRPName("Manager " .. ply:GetSavedRPName())
			end
		},
		{
			name = "Director",
			description = "eow",
			doorGroup = {3},
			xp = 5,
			onBecome = function(ply, rank)
				if ply:GetTeamClass() == CLASS_MEDIC then
					ply:SetBodygroup(2,3)
					ply:SetBodygroup(3,0)
			   else
					ply:SetBodygroup(2,2)
					ply:SetBodygroup(3,0)
				end
				ply:SetRPName("Director " .. ply:GetSavedRPName())
			end
		},
	}
})

CLASS_COMMERCE = 1
CLASS_MEDIC = 2
CLASS_INDUST = 3

RANK_INTERN = 1
RANK_EMPLOYEE = 2
RANK_SUPERVISOR = 3