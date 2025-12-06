local ITEM = {}

ITEM.UniqueID = "item_box"
ITEM.Name = "Box"
ITEM.Desc =  "A Box very intresting..."
ITEM.Category = "Tools"
ITEM.Model = Model("models/props_junk/cardboard_box003a.mdl")
ITEM.FOV = 45
ITEM.Weight = 1
ITEM.NoCenter = true

ITEM.Droppable = true
ITEM.DropOnDeath = false

ITEM.Illegal = false
ITEM.CanStack = true

ITEM.UseName = "Deploy"
ITEM.UseWorkBarTime = 1
ITEM.UseWorkBarName = "Deploying..."
ITEM.UseWorkBarSound = "npc/sniper/reload1.wav"

ITEM.Food = 5

function ITEM:OnUse(ply)
   	local box = ents.Create("federal_rationbox")
    box:SetPos(ply:GetPos() + Vector(0, 20, 0))
	box:Spawn()
    ply:TakeInventoryItemClass("item_box")
end

impulse.RegisterItem(ITEM)