local ITEM = {}
-- Legacy code, taken from SilvRP's remains
-- Glad to put it to good use -Silverdude
ITEM.UniqueID = "clo_shirt1"
ITEM.Name = "Blank shirt"
ITEM.Desc =  "A blank blue combine shirt."
ITEM.Model = Model("models/props_junk/cardboard_box002a.mdl")
ITEM.Category = "Clothing"
ITEM.FOV = 30
ITEM.CamPos = Vector(0, 75, 75)
ITEM.NoCenter = true
ITEM.Weight = 0.1

ITEM.Droppable = true
ITEM.DropOnDeath = false

ITEM.Illegal = false
ITEM.CanStack = false

ITEM.Equipable = true

function ITEM:OnEquip(ply)
    ply:Notify("You put the shirt on...")
    ply:SetBodygroup(1,2)
end

function ITEM:UnEquip(ply)
    ply:Notify("You took the shirt off...")
    ply:SetBodygroup(1,0)
end

impulse.RegisterItem(ITEM)