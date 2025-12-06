local ITEM = {}

ITEM.UniqueID = "card_civ_marginal"
ITEM.Name = "Abandoned Ration Card"
ITEM.Desc = "Redeem this card at your nearest ATM to claim the rewards. If it still works."
ITEM.Model = Model("models/dorado/tarjeta2.mdl")
ITEM.Category = "Ration Cards"
ITEM.FOV = 7.918338108883
ITEM.CamPos = Vector(-1.1461317539215, 25.21489906311, 63.037250518799)
ITEM.Weight = 0.5

ITEM.Droppable = true
ITEM.DropOnDeath = true

ITEM.Illegal = false
ITEM.CanStack = true

ITEM.UseName = "Redeem"
ITEM.UseWorkBarTime = 3
ITEM.UseWorkBarName = "Redeeming..."
ITEM.UseWorkBarSound = "physics/metal/paintcan_impact_hard3.wav"

local chance = math.random(2,40)
function ITEM:OnUse(ply)
    ply:GiveBankMoney(chance)
    ply:Notify("You have redeemed this card for "..chance.." credits. You are surprised the card works.")
    return true
end

function ITEM:ShouldTraceUse(ply, ent)
	if ent:GetClass() == "impulse_atm" then
		return true
	end
end
impulse.RegisterItem(ITEM)
