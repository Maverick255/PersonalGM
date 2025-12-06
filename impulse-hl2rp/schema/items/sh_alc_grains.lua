local ITEM = {}

ITEM.UniqueID = "alc_grains"
ITEM.Name = "Grains"
ITEM.Desc = "A bag of mixed grains used in the brewing of certain alcohol."
ITEM.Model = Model("models/props_junk/garbage_bag001a.mdl")
ITEM.Category = "Drugs"
ITEM.ItemColour = Color(127, 111, 63)
ITEM.FOV = 11.968481375358
ITEM.CamPos = Vector(-1.8338109254837, 10.085959434509, 83.209167480469)
ITEM.NoCenter = true
ITEM.Weight = 2.5

ITEM.Droppable = true
ITEM.DropOnDeath = false

ITEM.Illegal = true
ITEM.CanStack = true

ITEM.UseName = "Pour into barrel"
ITEM.UseWorkBarTime = 3
ITEM.UseWorkBarName = "Pouring grains..."
ITEM.UseWorkBarFreeze = true
ITEM.UseWorkBarSound = "impulse/craft/powder/1.wav"

function ITEM:OnUse(ply, barrel)
    if barrel:AddIngredient("Grains") then
        return true
    else
        ply:Notify("You are unable to add more grains.")
    end
end

function ITEM:ShouldTraceUse(ply, ent)
    return (ent:GetClass() == "impulse_hl2rp_brewingbarrel_whiskey" or ent:GetClass() == "impulse_hl2rp_brewingbarrel_beer" or ent:GetClass() == "impulse_hl2rp_brewingbarrel_malt") and ent:GetEndTime() == 0
end

impulse.RegisterItem(ITEM)