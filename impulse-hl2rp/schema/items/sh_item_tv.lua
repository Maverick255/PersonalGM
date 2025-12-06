local ITEM = {}

ITEM.UniqueID = "item_breath"
ITEM.Name = "Breathalyzer"
ITEM.Desc = "Can be used to test a citizen's breath to tell if they're drunk or not."
ITEM.Category = "Drugs"
ITEM.Model = Model("models/props_combine/breenlight.mdl")
ITEM.FOV = 9.7220630372493
ITEM.CamPos = Vector(20.171918869019, 88.022926330566, -64.297996520996)
ITEM.NoCenter = true
ITEM.Weight = 0.5

ITEM.Droppable = true
ITEM.DropOnDeath = false

ITEM.Illegal = true
ITEM.CanStack = true

ITEM.UseName = "Use"
ITEM.UseWorkBarTime = 3
ITEM.UseWorkBarName = "Breathalyzing..."
ITEM.UseWorkBarFreeze = true
ITEM.UseWorkBarSound = "npc/scanner/combat_scan2.wav"

function ITEM:OnUse(ply, target)
    if not IsValid(ply) or not IsValid(target) then
        return false
    end

    if target:IsPlayer() then
        local chance = math.random(1, 10)
        if target:IsDrunk() then
            ply:Notify("Returned: Intoxicated")
            target:EmitSound("player/suit_sprint.wav")
            

            if chance <= 5 then
                ply:EmitSound("npc/overwatch/radiovoice/recklessoperation99.wav")
            end
            
        else
            ply:Notify("Returned: Not Intoxicated")
            target:EmitSound("player/suit_sprint.wav")
        end
    end
end

function ITEM:ShouldTraceUse(ply, ent)
    return ent:IsPlayer()
end

impulse.RegisterItem(ITEM)