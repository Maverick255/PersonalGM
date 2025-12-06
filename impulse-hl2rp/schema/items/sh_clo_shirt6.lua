local ITEM = {}
-- Legacy code, taken from SilvRP's remains
-- Glad to put it to good use -Silverdude
ITEM.UniqueID = "clo_shirt6"
ITEM.Name = "White polo"
ITEM.Desc =  "A white polo."
ITEM.Model = Model("models/props_junk/cardboard_box002a.mdl")
ITEM.Category = "Clothing"
ITEM.FOV = 30
ITEM.CamPos = Vector(0, 75, 75)
ITEM.NoCenter = true
ITEM.Weight = 0.1

ITEM.Droppable = true
ITEM.DropOnDeath = true

ITEM.Illegal = false
ITEM.CanStack = false

ITEM.Equipable = true

function ITEM:OnEquip(ply)
    ply:Notify("You put the polo on...")
    ply:SetBodygroup(1,11)
end

function ITEM:UnEquip(ply)
    ply:Notify("You took the polo off...")
    ply:SetBodygroup(1,0)
end

impulse.RegisterItem(ITEM)