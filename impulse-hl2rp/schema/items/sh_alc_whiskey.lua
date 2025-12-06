local ITEM = {}

ITEM.UniqueID = "alc_whiskey"
ITEM.Name = "Whiskey"
ITEM.Desc =  "A bottle of fermented grain whiskey."
ITEM.Category = "Drugs"
ITEM.Model = Model("models/mosi/skyrim/fooddrink/wine1b.mdl")
ITEM.FOV = 29.097421203438
ITEM.CamPos = Vector(-10, 25, 9)
ITEM.NoCenter = true
ITEM.Weight = 1.5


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

    local insaneLvl = ply:GetSyncVar(SYNC_DRUGD, nil)

	local chance = math.random(250,400)

    if not insaneLvl then
	timer.Simple(45, function() ply:MakeDrugd()
    ply:FeedHunger(25)
        ply:Say("/me begins to stumble around.")  
        ply:SetRunSpeed(400)
        ply:SetWalkSpeed(200)
        ply:SetSlowWalkSpeed(150)
	timer.Simple(chance, function() ply:StopDrugd()
		end)
	end)
end
	return true
end

impulse.RegisterItem(ITEM)