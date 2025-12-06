local ITEM = {}

ITEM.UniqueID = "alc_wine"
ITEM.Name = "Wine"
ITEM.Desc =  "A fancy bottle of rich red wine, aged to perfection. "
ITEM.Category = "Drugs"
ITEM.Model = Model("models/foodnhouseholditems/wine_red3.mdl")
ITEM.FOV = 35.275071633238
ITEM.CamPos = Vector(-5.5014328956604, 25.67335319519, 0)
ITEM.NoCenter = true
ITEM.Weight = 2


ITEM.Droppable = true 
ITEM.DropOnDeath = true
 
ITEM.Illegal = false
ITEM.CanStack = true

ITEM.DropIfRestricted = false
ITEM.DropOnDeathIfRestricted = false
ITEM.CraftIfRestricted = false

ITEM.UseName = "Drink"
ITEM.UseWorkBarTime = 6
ITEM.UseWorkBarName = "Drinking..."
ITEM.UseWorkBarFreeze = false
--ITEM.UseWorkBarSound = "needs/bottle/fill_bottle1.wav"

function ITEM:OnUse(ply)
	if ply:Team() == TEAM_OTA then
		ply:Notify("You can't drink this.")
		return
	end

    local insaneLvl = ply:GetSyncVar(SYNC_DRUGB, nil)

	local chance = math.random(150,350)

    if not insaneLvl then
	timer.Simple(60, function() ply:MakeDrugb()
    ply:FeedHunger(13)
	timer.Simple(chance, function() ply:StopDrugb()
		end)
	end)
end
	return true
end

impulse.RegisterItem(ITEM)