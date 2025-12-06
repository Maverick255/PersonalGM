local ITEM = {}

ITEM.UniqueID = "alc_gin"
ITEM.Name = "Gin"
ITEM.Desc =  "A bottle of weak, watered-down gin given out by the Combine."
ITEM.Category = "Drugs"
ITEM.Model = Model("models/props_junk/garbage_glassbottle003a.mdl")
ITEM.FOV = 33.309455587393
ITEM.CamPos = Vector(-10, 25, 9)
ITEM.NoCenter = true
ITEM.Weight = 0.5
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

    local insaneLvl = ply:GetSyncVar(SYNC_DRUGY, nil)
	local chance = math.random(120,350)

    if not insaneLvl then
	timer.Simple(30, function() ply:MakeDrugY()
    ply:FeedHunger(5)    
	timer.Simple(chance, function() ply:StopDrugY()
		end)
	end)
end
	return true
end

impulse.RegisterItem(ITEM)