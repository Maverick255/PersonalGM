local ITEM = {}
-- Legacy code, taken from SilvRP's remains
-- Glad to put it to good use -Silverdude
ITEM.UniqueID = "clo_beanie1"
ITEM.Name = "Green Beanie"
ITEM.Desc =  "A fine crafted green beanie"
ITEM.Model = Model("models/props_junk/cardboard_box004a.mdl")
ITEM.Category = "Clothing"
ITEM.FOV = 38.644699140401
ITEM.CamPos = Vector(0, 25, 18.91117477417)
ITEM.NoCenter = true
ITEM.Weight = 0.1

ITEM.Droppable = true
ITEM.DropOnDeath = false

ITEM.Illegal = false
ITEM.CanStack = false

ITEM.Equipable = true

function ITEM:OnEquip(ply)
    ply:Notify("You put the beanie on...")
    ply:SetBodygroup(4,2)
end

function ITEM:UnEquip(ply)
    ply:Notify("You took the beanie off...")
    ply:SetBodygroup(4,0)
end

impulse.RegisterItem(ITEM)