local ITEM = {}
-- Legacy code, taken from SilvRP's remains
-- Glad to put it to good use -Silverdude
ITEM.UniqueID = "clo_shirt4"
ITEM.Name = "Medical shirt"
ITEM.Desc =  "A combine shirt to be used by the Medical Workforce."
ITEM.Model = Model("models/props_junk/cardboard_box002a.mdl")
ITEM.Category = "Clothing"
ITEM.FOV = 30
ITEM.CamPos = Vector(0, 75, 75)
ITEM.NoCenter = true
ITEM.Weight = 0

ITEM.Droppable = false
ITEM.DropOnDeath = false

ITEM.Illegal = false
ITEM.CanStack = false

ITEM.Equipable = true

function ITEM:OnEquip(ply)
    ply:Notify("You put the medical shirt on...")
    ply:SetBodygroup(1,9)
end

function ITEM:UnEquip(ply)
    ply:Notify("You took the medical shirt off...")
    ply:SetBodygroup(1,0)
end

impulse.RegisterItem(ITEM)