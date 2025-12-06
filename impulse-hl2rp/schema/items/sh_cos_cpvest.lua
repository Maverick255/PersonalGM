local ITEM = {}

ITEM.UniqueID = "cos_cpvest"
ITEM.Name = "Civil Protection Vest"
ITEM.Desc =  "A vest made for the civil protection, provides a little extra support."
ITEM.Category = "Clothing"
ITEM.Model = Model("models/props_combine/tprotato1.mdl")
ITEM.FOV = 500
ITEM.NoCenter = true
ITEM.Weight = 9

ITEM.Droppable = true
ITEM.DropOnDeath = false

ITEM.Illegal = true
ITEM.Equipable = true
ITEM.EquipGroup = "chest"
ITEM.CanStack = false


function ITEM:CanEquip(ply)
if ply:Team() == TEAM_CP then return true
	else
		return false
	end
end

function ITEM:OnEquip(ply)
	ply.HasCpVest = true
end

function ITEM:UnEquip(ply)
	ply.HasCpVest = false
end

impulse.RegisterItem(ITEM)