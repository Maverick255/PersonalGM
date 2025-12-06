local ITEM_cloth = {}

ITEM_cloth.UniqueID = "util_cloth"
ITEM_cloth.Name = "Piece of Cloth"
ITEM_cloth.Desc = "A piece of low quality cloth."
ITEM_cloth.Model = Model("models/props_junk/garbage_newspaper001a.mdl")
ITEM_cloth.Material = "models/props_c17/FurnitureFabric003a"
ITEM_cloth.FOV = 23.918338108883
ITEM_cloth.CamPos = Vector(-1.1461317539215, 25.21489906311, 63.037250518799)
ITEM_cloth.Weight = 0.1

ITEM_cloth.Droppable = true
ITEM_cloth.DropOnDeath = false

ITEM_cloth.Illegal = false
ITEM_cloth.CanStack = true

ITEM_cloth.CraftSound = "fabric"
ITEM_cloth.CraftTime = 2

impulse.RegisterItem(ITEM_cloth)




local ITEM_fabric = {}

ITEM_fabric.UniqueID = "util_fabric"
ITEM_fabric.Name = "Piece of Fabric"
ITEM_fabric.Desc = "A piece of fabric, higher quality than the cloth, used for clothing."
ITEM_fabric.Model = Model("models/props_junk/garbage_newspaper001a.mdl")
ITEM_fabric.Material = "models/props_c17/FurnitureFabric003a"
ITEM_fabric.FOV = 23.918338108883
ITEM_fabric.CamPos = Vector(-1.1461317539215, 25.21489906311, 63.037250518799)
ITEM_fabric.Weight = 0.1

ITEM_fabric.Droppable = true
ITEM_fabric.DropOnDeath = false

ITEM_fabric.Illegal = false
ITEM_fabric.CanStack = true

ITEM_fabric.CraftSound = "fabric"
ITEM_fabric.CraftTime = 2

impulse.RegisterItem(ITEM_fabric)