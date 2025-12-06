local ITEM = {}

ITEM.UniqueID = "util_moonshine"
ITEM.Name = "Moonshine"
ITEM.Desc =  "A jar of moonshine, straight from the barrel. Has an extremely high alcohol percentage."
ITEM.Category = "Drugs"
ITEM.Model = Model("models/props_junk/glassjug01.mdl")
ITEM.FOV = 15.899713467049
ITEM.CamPos = Vector(44.011463165283, 16.50429725647, 9)
ITEM.NoCenter = true
ITEM.Weight = 1.5


ITEM.Droppable = true 
ITEM.DropOnDeath = true
 
ITEM.Illegal = true
ITEM.CanStack = true

ITEM.DropIfRestricted = false
ITEM.DropOnDeathIfRestricted = false
ITEM.CraftIfRestricted = false

ITEM.UseName = "Drink"
ITEM.UseWorkBarTime = 5
ITEM.UseWorkBarName = "Drinking..."
ITEM.UseWorkBarFreeze = false
--ITEM.UseWorkBarSound = "needs/bottle/fill_bottle1.wav"

function ITEM:OnUse(ply)
	if ply:Team() == TEAM_OTA then
		ply:Notify("You can't drink this.")
		return
	end

    local insaneLvl = ply:GetSyncVar(SYNC_DRUGE, nil)

	local chance = math.random(300,600)

    if not insaneLvl then
    	ply:MakeDruge()
    ply:FeedHunger(50)  
        ply:Say("/me begins to stumble around, clearly intoxicated.")
	timer.Simple(chance, function() ply:StopDruge()
		end)
	end

	return true
end

impulse.RegisterItem(ITEM)