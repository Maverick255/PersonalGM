local ITEM = {}
-- Legacy code, taken from SilvRP's remains
-- Glad to put it to good use -Silverdude
ITEM.UniqueID = "clo_conehat"
ITEM.Name = "Cone Hat"
ITEM.Desc = "Random Traffic Cone"
ITEM.Model = Model("models/props_junk/TrafficCone001a.mdl")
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

ITEM.CosmeticData = {
    model = Model("models/props_junk/TrafficCone001a.mdl"),
    pos = Vector(-5, 15, 0),
    ang = Angle(-25, 0, -90),
    scale = 1,
    femalePos = Vector(-5, 15, 0),
    femaleScale = 1
}

impulse.Cosmetics = impulse.Cosmetics or {}
impulse.Cosmetics[90] = ITEM.CosmeticData


function ITEM:CanEquip(ply)
	return not ply:IsCP()
end

function ITEM:OnEquip(ply)
    ply:SetSyncVar(SYNC_COS_HEAD, 90, true)
end

function ITEM:UnEquip(ply)
    ply:SetSyncVar(SYNC_COS_HEAD, nil, true)
end

impulse.RegisterItem(ITEM)