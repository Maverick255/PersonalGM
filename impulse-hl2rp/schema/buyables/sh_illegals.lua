impulse.Business.Define("Moonshine Barrel", {
    entity = "impulse_hl2rp_brewingbarrel_moonshine",
    model = "models/props_c17/woodbarrel001.mdl",
    description = "A barrel to brew moonshine.",
    category = "Alcohol",
    price = 100,
    refundAdd = 80,
    refund = true,
    removeOnTeamSwitch = true,
    postSpawn = function(ent, ply)
    	ply.BarrelCount = (ply.BarrelCount or 0) + 1
    end,
    customCheck = function(ply)
        if (ply:Team() != TEAM_CITIZEN and ply:Team() != TEAM_CWU and ply:Team() != TEAM_VORT) then
            return false
        end
        
    	local barrelCount = ply.BarrelCount or 0

    	if barrelCount >= impulse.Config.MaxBarrels then
    		ply:Notify("You have reached the max amount of brewing barrels.")
    		return false
    	else
    		return true
    	end
    end
})

impulse.Business.Define("Whiskey Barrel", {
    entity = "impulse_hl2rp_brewingbarrel_whiskey",
    model = "models/props_c17/woodbarrel001.mdl",
    description = "A barrel to brew whiskey.",
    category = "Alcohol",
    price = 80,
    refundAdd = 80,
    refund = true,
    removeOnTeamSwitch = true,
    postSpawn = function(ent, ply)
    	ply.BarrelCount = (ply.BarrelCount or 0) + 1
    end,
    customCheck = function(ply)
        if (ply:Team() != TEAM_CITIZEN and ply:Team() != TEAM_CWU and ply:Team() != TEAM_VORT) then
            return false
        end
        
    	local barrelCount = ply.BarrelCount or 0

    	if barrelCount >= impulse.Config.MaxBarrels then
    		ply:Notify("You have reached the max amount of brewing barrels.")
    		return false
    	else
    		return true
    	end
    end
})

impulse.Business.Define("Malt Liquor Barrel", {
    entity = "impulse_hl2rp_brewingbarrel_malt",
    model = "models/props_c17/woodbarrel001.mdl",
    description = "A barrel to brew malt liqour.",
    category = "Alcohol",
    price = 90,
    refundAdd = 80,
    refund = true,
    removeOnTeamSwitch = true,
    postSpawn = function(ent, ply)
    	ply.BarrelCount = (ply.BarrelCount or 0) + 1
    end,
    customCheck = function(ply)
        if (ply:Team() != TEAM_CITIZEN and ply:Team() != TEAM_CWU and ply:Team() != TEAM_VORT) then
            return false
        end
        
    	local barrelCount = ply.BarrelCount or 0

    	if barrelCount >= impulse.Config.MaxBarrels then
    		ply:Notify("You have reached the max amount of brewing barrels.")
    		return false
    	else
    		return true
    	end
    end
})

impulse.Business.Define("Wine Barrel", {
    entity = "impulse_hl2rp_brewingbarrel_wine",
    model = "models/props_c17/woodbarrel001.mdl",
    description = "A barrel to brew wine.",
    category = "Alcohol",
    price = 70,
    refundAdd = 45,
    refund = true,
    removeOnTeamSwitch = true,
    postSpawn = function(ent, ply)
    	ply.BarrelCount = (ply.BarrelCount or 0) + 1
    end,
    customCheck = function(ply)
        if (ply:Team() != TEAM_CITIZEN and ply:Team() != TEAM_CWU and ply:Team() != TEAM_VORT) then
            return false
        end
        
    	local barrelCount = ply.BarrelCount or 0

    	if barrelCount >= impulse.Config.MaxBarrels then
    		ply:Notify("You have reached the max amount of brewing barrels.")
    		return false
    	else
    		return true
    	end
    end
})

impulse.Business.Define("Beer Barrel", {
    entity = "impulse_hl2rp_brewingbarrel_beer",
    model = "models/props_c17/woodbarrel001.mdl",
    description = "A barrel to brew beer.",
    category = "Alcohol",
    price = 50,
    refundAdd = 45,
    refund = true,
    removeOnTeamSwitch = true,
    postSpawn = function(ent, ply)
    	ply.BarrelCount = (ply.BarrelCount or 0) + 1
    end,
    customCheck = function(ply)
        if (ply:Team() != TEAM_CITIZEN and ply:Team() != TEAM_CWU and ply:Team() != TEAM_VORT) then
            return false
        end
        
    	local barrelCount = ply.BarrelCount or 0

    	if barrelCount >= impulse.Config.MaxBarrels then
    		ply:Notify("You have reached the max amount of brewing barrels.")
    		return false
    	else
    		return true
    	end
    end
})

impulse.Business.Define("Bullet Press [Electricity & 10 Players Required]", {
    entity = "deep_bulletpress",
    model = "models/props_lab/reciever_cart.mdl",
    description = "A machine to make bullets.",
    category = "Illegal Activities",
    price = 130,
    refundAdd = 120,
    refund = true,
    removeOnTeamSwitch = true,
    postSpawn = function(ent, ply)
    	ply.BPCount = (ply.BPCount or 0) + 1
    end,
    customCheck = function(ply)
        if ply:Team() != TEAM_CITIZEN and ply:Team() != TEAM_CWU then
            return false
        end
        
    	local bpcount = ply.BPCount or 0

    	if bpcount >= 2 then
    		ply:Notify("You have reached the max amount of bullet presses.")
    		return false
    	else
    		return true
    	end
    end
})

--[[impulse.Business.Define("Refinery [Electricity & 10 Players Required]", {
    entity = "deep_refinery",
    model = "models/props_wasteland/laundry_washer001a.mdl",
    description = "A machine to make bullets.",
    category = "Illegal Activities",
    price = 70,
    refundAdd = 60,
    refund = true,
    removeOnTeamSwitch = true,
    postSpawn = function(ent, ply)
    	ply.RefineryCount = (ply.RefineryCount or 0) + 1
    end,
    customCheck = function(ply)
        if ply:Team() != TEAM_CITIZEN and ply:Team() != TEAM_CWU then
            return false
        end
        
    	local refinerycount = ply.RefineryCount or 0

    	if refinerycount >= 1 then
    		ply:Notify("You have reached the max amount of refineries.")
    		return false
    	else
    		return true
    	end
    end
})

impulse.Business.Define("Biolink Removal Station [Electricity & 15 Players Required]", {
    entity = "deep_blremovalstation",
    model = "models/props_c17/TrapPropeller_Engine.mdl",
    description = "A machine that removals biolinks from combine weapons.",
    category = "Illegal Activities",
    price = 50,
    refundAdd = 40,
    refund = true,
    removeOnTeamSwitch = true,
    postSpawn = function(ent, ply)
    	ply.BRStation = (ply.BRStation or 0) + 1
    end,
    customCheck = function(ply)
        if ply:Team() != TEAM_CITIZEN and ply:Team() != TEAM_CWU then
            return false
        end
        
    	local brstations = ply.BRStation or 0

    	if brstations >= 1 then
    		ply:Notify("You have reached the max amount of biolink removal station.")
    		return false
    	else
    		return true
    	end
    end
})

impulse.Business.Define("Fishing Cage", {
    entity = "deep_fishing_crate",
    model = "models/props_junk/wood_crate002a.mdl",
    description = "Teach a man to fish, you feed him for life.",
    category = "Business",
    price = 90,
    refundAdd = 80,
    refund = true,
    removeOnTeamSwitch = true,
    postSpawn = function(ent, ply)
    	ply.FishCrate = (ply.FishCrate or 0) + 1
    end,
    customCheck = function(ply)
        if ply:Team() != TEAM_CITIZEN and ply:Team() != TEAM_CWU then
            return false
        end
        
    	local fishcrates = ply.FishCrate or 0

    	if fishcrates >= 2 then
    		ply:Notify("You have reached the max amount of fishing cages.")
    		return false
    	else
    		return true
    	end
    end
})

impulse.Business.Define("Generator", {
    entity = "deep_generator",
    model = "models/props_vehicles/generatortrailer01.mdl",
    description = "Uses fuel. Used in place of a power outlet.",
    category = "Business",
    price = 450,
    refundAdd = 400,
    refund = true,
    removeOnTeamSwitch = true,
    postSpawn = function(ent, ply)
    	ply.Generator = (ply.Generator or 0) + 1
    end,
    customCheck = function(ply)
        if ply:Team() != TEAM_CITIZEN and ply:Team() != TEAM_CWU then
            return false
        end
        
    	local generators = ply.Generator or 0

    	if generators >= 1 then
    		ply:Notify("You can only have 1 generator at a time.")
    		return false
    	else
    		return true
    	end
    end
})

impulse.Business.Define("Wine Brewery", {
    entity = "deep_winebrew",
    model = "models/props_vehicles/generatortrailer01.mdl",
    description = "Uses electricty. Make some wine.",
    category = "Business",
    price = 60,
    refundAdd = 60,
    refund = true,
    removeOnTeamSwitch = true,
    postSpawn = function(ent, ply)
    	ply.Generator = (ply.Generator or 0) + 1
    end,
    customCheck = function(ply)
        if ply:Team() != TEAM_CWU and ply:Team() != CLASS_COMMERCE then
            return false
        end
        
    	local wineries = ply.Winery or 0

    	if wineries >= 2 then
    		ply:Notify("You can only have 2 wineries at a time.")
    		return false
    	else
    		return true
    	end
    end
})]]