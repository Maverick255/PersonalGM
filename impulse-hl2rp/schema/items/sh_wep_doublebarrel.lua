local ITEM = {}

ITEM.UniqueID = "wep_doublebarrel"
ITEM.Name = "Double Barrel Shotgun"
ITEM.Desc =  "A powerful shotgun that holds two 12 gauge rounds."
ITEM.Category = "Weapons"
ITEM.Model = Model("models/weapons/w_tfa_dbbl_classic_hd.mdl")
ITEM.FOV = 17.113180515759
ITEM.CamPos = Vector(-25.21489906311, 34.957019805908, 0.57306587696075)
ITEM.NoCenter = true

ITEM.Weight = 1.5

ITEM.Droppable = true
ITEM.DropOnDeath = true

ITEM.DropIfRestricted = false
ITEM.DropOnDeathIfRestricted = true
ITEM.CraftIfRestricted = false

ITEM.Illegal = true
ITEM.Equipable = true
ITEM.EquipGroup = "primary"
ITEM.CanStack = false

ITEM.WeaponClass = "ls_doublebarrel"

impulse.RegisterItem(ITEM)
