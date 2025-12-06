local ITEM = {}

ITEM.UniqueID = "alc_grapes"
ITEM.Name = "Grapes"
ITEM.Desc = "A bag of grapes used in the brewing of wine."
ITEM.Model = Model("models/foodnhouseholditems/grapes1.mdl")
ITEM.Category = "Drugs"
--ITEM.ItemColour = Color(127, 111, 63)
ITEM.FOV = 7.1948424068768
ITEM.CamPos = Vector(-40.343837738037, 36.676216125488, 86.991401672363)
ITEM.Weight = 0.5

ITEM.Droppable = true
ITEM.DropOnDeath = false

ITEM.Illegal = true
ITEM.CanStack = true

ITEM.UseName = "Pour into barrel"
ITEM.UseWorkBarTime = 2
ITEM.UseWorkBarName = "Pouring grapes..."
ITEM.UseWorkBarFreeze = true
ITEM.UseWorkBarSound = "impulse/craft/powder/1.wav"

function ITEM:OnUse(ply, barrel)
    if barrel:AddIngredient("Grapes") then
        return true
    else
        ply:Notify("You are unable to add more grapes.")
    end
end

function ITEM:ShouldTraceUse(ply, ent)
    return ent:GetClass() == "impulse_hl2rp_brewingbarrel_wine" and ent:GetEndTime() == 0
end

impulse.RegisterItem(ITEM)