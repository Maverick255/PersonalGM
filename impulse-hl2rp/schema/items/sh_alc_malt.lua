local ITEM = {}

ITEM.UniqueID = "alc_malt"
ITEM.Name = "Malt Liquor"
ITEM.Desc =  "A bottle of strong ale with a high alcohol percentage."
ITEM.Category = "Drugs"
ITEM.Model = Model("models/props/cs_militia/bottle01.mdl")
ITEM.FOV = 31.624641833811
ITEM.CamPos = Vector(-10, 25, 9)
ITEM.NoCenter = true
ITEM.Weight = 1


ITEM.Droppable = true 
ITEM.DropOnDeath = true
 
ITEM.Illegal = false
ITEM.CanStack = true

ITEM.DropIfRestricted = false
ITEM.DropOnDeathIfRestricted = false
ITEM.CraftIfRestricted = false

ITEM.UseName = "Drink"
ITEM.UseWorkBarTime = 4
ITEM.UseWorkBarName = "Drinking..."
ITEM.UseWorkBarFreeze = false
--ITEM.UseWorkBarSound = "needs/bottle/fill_bottle1.wav"

function ITEM:OnUse(ply)
	if ply:Team() == TEAM_OTA then
		ply:Notify("You can't drink this.")
		return
	end

    local insaneLvl = ply:GetSyncVar(SYNC_DRUGC, nil)

	local chance = math.random(250,350)

    if not insaneLvl then
	timer.Simple(60, function() ply:MakeDrugc()
    ply:FeedHunger(15)  
        ply:Say("/me begins to stumble around.")    
	timer.Simple(chance, function() ply:StopDrugc()
		end)
	end)
end
	return true
end

impulse.RegisterItem(ITEM)