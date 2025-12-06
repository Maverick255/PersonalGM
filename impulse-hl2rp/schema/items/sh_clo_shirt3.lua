local ITEM_GreenShirt = {}
-- Legacy code, taken from SilvRP's remains
-- Glad to put it to good use -Silverdude
ITEM_GreenShirt.UniqueID = "clo_shirt3"
ITEM_GreenShirt.Name = "Green shirt"
ITEM_GreenShirt.Desc =  "A green combine shirt."
ITEM_GreenShirt.Model = Model("models/props_junk/cardboard_box002a.mdl")
ITEM_GreenShirt.Category = "Clothing"
ITEM_GreenShirt.FOV = 30
ITEM_GreenShirt.CamPos = Vector(0, 75, 75)
ITEM_GreenShirt.NoCenter = true
ITEM_GreenShirt.Weight = 0.1

ITEM_GreenShirt.Droppable = true
ITEM_GreenShirt.DropOnDeath = false

ITEM_GreenShirt.Illegal = false
ITEM_GreenShirt.CanStack = false

ITEM_GreenShirt.Equipable = true

function ITEM_GreenShirt:OnEquip(ply)
    ply:Notify("You put the shirt on...")
    ply:SetBodygroup(1,4)
end

function ITEM_GreenShirt:UnEquip(ply)
    ply:Notify("You took the shirt off...")
    ply:SetBodygroup(1,0)
end

impulse.RegisterItem(ITEM_GreenShirt)



local ITEM_GreenShirt2 = {}
-- Legacy code, taken from SilvRP's remains
-- Glad to put it to good use -Silverdude
ITEM_GreenShirt2.UniqueID = "clo_shirt10"
ITEM_GreenShirt2.Name = "Green shirt"
ITEM_GreenShirt2.Desc =  "A green combine shirt."
ITEM_GreenShirt2.Model = Model("models/props_junk/cardboard_box002a.mdl")
ITEM_GreenShirt2.Category = "Clothing"
ITEM_GreenShirt2.FOV = 30
ITEM_GreenShirt2.CamPos = Vector(0, 75, 75)
ITEM_GreenShirt2.NoCenter = true
ITEM_GreenShirt2.Weight = 0

ITEM_GreenShirt2.Droppable = false
ITEM_GreenShirt2.DropOnDeath = false

ITEM_GreenShirt2.Illegal = false
ITEM_GreenShirt2.CanStack = false

ITEM_GreenShirt2.Equipable = true

function ITEM_GreenShirt2:OnEquip(ply)
    ply:Notify("You put the shirt on...")
    ply:SetBodygroup(1,4)
end

function ITEM_GreenShirt2:UnEquip(ply)
    ply:Notify("You took the shirt off...")
    ply:SetBodygroup(1,0)
end

impulse.RegisterItem(ITEM_GreenShirt2)