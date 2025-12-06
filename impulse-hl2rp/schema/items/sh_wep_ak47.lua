local ITEM = {}

ITEM.UniqueID = "wep_ak47"
ITEM.Name = "AK-47 Assault Rifle"
ITEM.Desc =  "A cheap yet reliable high powered rifle for medium range combat. Kicks as hard as it hits."
ITEM.Category = "Weapons"
ITEM.Model = Model("models/weapons/w_rif_ak47.mdl")
ITEM.FOV = 97.893982808023
ITEM.CamPos = Vector(-10, 2.7507164478302, 9)
ITEM.NoCenter = true
ITEM.Weight = 4

ITEM.Droppable = true
ITEM.DropOnDeath = true

ITEM.DropIfRestricted = false
ITEM.DropOnDeathIfRestricted = true
ITEM.CraftIfRestricted = false

ITEM.Illegal = true
ITEM.Equipable = true
ITEM.EquipGroup = "primary"
ITEM.CanStack = false

ITEM.WeaponClass = "ls_ak47"

impulse.RegisterItem(ITEM)