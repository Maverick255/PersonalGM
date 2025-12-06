local ITEM_WhiteShirt = {}
-- Legacy code, taken from SilvRP's remains
-- Glad to put it to good use -Silverdude
ITEM_WhiteShirt.UniqueID = "clo_shirt2"
ITEM_WhiteShirt.Name = "White shirt"
ITEM_WhiteShirt.Desc =  "A white combine shirt."
ITEM_WhiteShirt.Model = Model("models/props_junk/cardboard_box002a.mdl")
ITEM_WhiteShirt.Category = "Clothing"
ITEM_WhiteShirt.FOV = 30
ITEM_WhiteShirt.CamPos = Vector(0, 75, 75)
ITEM_WhiteShirt.NoCenter = true
ITEM_WhiteShirt.Weight = 0.1

ITEM_WhiteShirt.Droppable = true
ITEM_WhiteShirt.DropOnDeath = false

ITEM_WhiteShirt.Illegal = false
ITEM_WhiteShirt.CanStack = false

ITEM_WhiteShirt.Equipable = true

function ITEM_WhiteShirt:OnEquip(ply)
    ply:Notify("You put the shirt on...")
    ply:SetBodygroup(1,3)
end

function ITEM_WhiteShirt:UnEquip(ply)
    ply:Notify("You took the shirt off...")
    ply:SetBodygroup(1,0)
end

impulse.RegisterItem(ITEM_WhiteShirt)



local ITEM_WhiteShirt2 = {}
-- Legacy code, taken from SilvRP's remains
-- Glad to put it to good use -Silverdude
ITEM_WhiteShirt2.UniqueID = "clo_shirt11"
ITEM_WhiteShirt2.Name = "White shirt"
ITEM_WhiteShirt2.Desc =  "A white combine shirt."
ITEM_WhiteShirt2.Model = Model("models/props_junk/cardboard_box002a.mdl")
ITEM_WhiteShirt2.Category = "Clothing"
ITEM_WhiteShirt2.FOV = 30
ITEM_WhiteShirt2.CamPos = Vector(0, 75, 75)
ITEM_WhiteShirt2.NoCenter = true
ITEM_WhiteShirt2.Weight = 0

ITEM_WhiteShirt2.Droppable = false
ITEM_WhiteShirt2.DropOnDeath = false

ITEM_WhiteShirt2.Illegal = false
ITEM_WhiteShirt2.CanStack = false

ITEM_WhiteShirt2.Equipable = true

function ITEM_WhiteShirt2:OnEquip(ply)
    ply:Notify("You put the shirt on...")
    ply:SetBodygroup(1,3)
end

function ITEM_WhiteShirt2:UnEquip(ply)
    ply:Notify("You took the shirt off...")
    ply:SetBodygroup(1,0)
end

impulse.RegisterItem(ITEM_WhiteShirt2)