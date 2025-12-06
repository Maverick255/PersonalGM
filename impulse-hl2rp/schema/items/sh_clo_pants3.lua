local ITEM = {}
-- Legacy code, taken from SilvRP's remains
-- Glad to put it to good use -Silverdude
ITEM.UniqueID = "clo_pants3"
ITEM.Name = "Light Jeans"
ITEM.Desc =  "A pair of Light blue jeans."
ITEM.Model = Model("models/props_junk/cardboard_box003a.mdl")
ITEM.Category = "Clothing"
ITEM.FOV = 30
ITEM.CamPos = Vector(0, 50, 50)
ITEM.NoCenter = true
ITEM.Weight = 0.1

ITEM.Droppable = true
ITEM.DropOnDeath = false

ITEM.Illegal = false
ITEM.CanStack = false

ITEM.Equipable = true

function ITEM:OnEquip(ply)
    ply:Notify("You put the pants on...")
    ply:SetBodygroup(2,2)
end

function ITEM:UnEquip(ply)
    ply:Notify("You took the pants off...")
    ply:SetBodygroup(2,0)
end

impulse.RegisterItem(ITEM)