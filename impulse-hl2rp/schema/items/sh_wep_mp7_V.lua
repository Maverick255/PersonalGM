local ITEM = {}

ITEM.UniqueID = "wep_mp7-V"
ITEM.Name = "TMP Submachine Gun"
ITEM.Desc =  "A powerful, light-weight SMG given exclusivly to BLADE C.P. units."
ITEM.Category = "Weapons"
ITEM.Model = Model("models/weapons/w_smg_tmp.mdl")
ITEM.FOV = 46.507163323782
ITEM.CamPos = Vector(-21.08882522583, -4.584527015686, 3.7822349071503)
ITEM.NoCenter = true
ITEM.Weight = 3.5

ITEM.Droppable = true
ITEM.DropOnDeath = true

ITEM.DropIfRestricted = false
ITEM.DropOnDeathIfRestricted = true
ITEM.CraftIfRestricted = false

ITEM.Illegal = true
ITEM.Equipable = true
ITEM.EquipGroup = "primary"
ITEM.CanStack = false

ITEM.WeaponClass = "ls_MP7-V"

impulse.RegisterItem(ITEM)