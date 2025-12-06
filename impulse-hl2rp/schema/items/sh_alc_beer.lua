local ITEM = {}

ITEM.UniqueID = "alc_beer"
ITEM.Name = "Beer."
ITEM.Desc =  "A sealed bottle of Eastern European grain beer."
ITEM.Category = "Drugs"
ITEM.Model = Model("models/props_junk/garbage_glassbottle001a.mdl")
ITEM.FOV = 0.412607449857
ITEM.CamPos = Vector(-10, 25.257879257202, 9)
ITEM.NoCenter = true
ITEM.Weight = 1
--ITEM.Rarity = 3

ITEM.Droppable = true
ITEM.DropOnDeath = true

ITEM.Illegal = false
ITEM.CanStack = true

ITEM.DropIfRestricted = false
ITEM.DropOnDeathIfRestricted = false
ITEM.CraftIfRestricted = false

ITEM.UseName = "Drink"
ITEM.UseWorkBarTime = 3
ITEM.UseWorkBarName = "Drinking..."
ITEM.UseWorkBarFreeze = false
--ITEM.UseWorkBarSound = "willardnetworks/inventory/inv_pills.wav"
function ITEM:OnUse(ply)
	if ply:Team() == TEAM_OTA then
		ply:Notify("You can't drink this, clanker.")
		return
	end

    local insaneLvl = ply:GetSyncVar(SYNC_DRUG, nil)
	local chance = math.random(120,350)

    if not insaneLvl then
	timer.Simple(30, function() ply:MakeDrug()
    ply:FeedHunger(10)    
    	    ply:Give("weapon_fists") 
    ply:Say("/me begins to stumble around.")
	timer.Simple(chance, function() ply:StopDrug()
			   ply:StripWeapon("weapon_fists") 
		end)
	end)
end
	return true
end

impulse.RegisterItem(ITEM)