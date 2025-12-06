local ITEM = {}

ITEM.UniqueID = "card_ict"
ITEM.Name = "I.C.T. Reward Token."
ITEM.Desc = "Redeem this token at your nearest ATM to claim the rewards."
ITEM.Model = Model("models/dorado/tarjetazero.mdl")
ITEM.Category = "Ration Cards"
ITEM.FOV = 7.918338108883
ITEM.CamPos = Vector(-1.1461317539215, 25.21489906311, 63.037250518799)
ITEM.Weight = 0.5

ITEM.Droppable = true
ITEM.DropOnDeath = true

ITEM.Illegal = false
ITEM.CanStack = true

ITEM.UseName = "Redeem"
ITEM.UseWorkBarTime = 1
ITEM.UseWorkBarName = "Redeeming..."
ITEM.UseWorkBarSound = "physics/metal/paintcan_impact_hard3.wav"

function ITEM:OnUse(ply)
    ply:GiveBankMoney(25)
    ply:Notify("You have redeemed this token for 25 credits.")
    return true
end

function ITEM:ShouldTraceUse(ply, ent)
	if ent:GetClass() == "impulse_atm" then 
		return true
	end
end
impulse.RegisterItem(ITEM)
