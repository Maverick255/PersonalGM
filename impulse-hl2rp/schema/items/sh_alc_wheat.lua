local ITEM = {}

ITEM.UniqueID = "alc_wheat"
ITEM.Name = "Corn"
ITEM.Desc = "A bag of corn used in the brewing of certain alcohol."
ITEM.Model = Model("models/foodnhouseholditems/corn.mdl")
ITEM.Category = "Drugs"
ITEM.FOV = 7.756446991404
ITEM.CamPos = Vector(44.928367614746, -4.584527015686, 64.297996520996)
ITEM.NoCenter = true
ITEM.Weight = 1

ITEM.Droppable = true
ITEM.DropOnDeath = false

ITEM.Illegal = true
ITEM.CanStack = true

ITEM.UseName = "Put into barrel"
ITEM.UseWorkBarTime = 3
ITEM.UseWorkBarName = "Putting corn in..."
ITEM.UseWorkBarFreeze = true
ITEM.UseWorkBarSound = "impulse/craft/powder/1.wav"

function ITEM:OnUse(ply, barrel)
    if barrel:AddIngredient("Wheat") then
        return true
    else
        ply:Notify("You are unable to add more corn.")
    end
end

function ITEM:ShouldTraceUse(ply, ent)
    return (ent:GetClass() == "impulse_hl2rp_brewingbarrel_whiskey" or ent:GetClass() == "impulse_hl2rp_brewingbarrel_malt") and ent:GetEndTime() == 0
end

impulse.RegisterItem(ITEM)