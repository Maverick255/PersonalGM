local ITEM = {}

ITEM.UniqueID = "util_cmbgunpowder"
ITEM.Name = "a Jar of Combine grade Gunpowder"
ITEM.Desc = "A jar full of gunpowder fit for use by the combine."
ITEM.Model = Model("models/props_lab/jar01b.mdl")
ITEM.FOV = 33
ITEM.Weight = 0.1

ITEM.Droppable = true
ITEM.DropOnDeath = false

ITEM.Illegal = true
ITEM.CanStack = true

ITEM.CraftSound = "powder"
ITEM.CraftTime = 2

impulse.RegisterItem(ITEM)