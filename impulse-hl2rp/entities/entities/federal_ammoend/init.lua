AddCSLuaFile( "cl_init.lua" ) 
AddCSLuaFile( "shared.lua" )  
 
include('shared.lua')
util.AddNetworkString("ammo")

function ENT:Initialize()
	self:SetModel("models/props_wasteland/laundry_cart002.mdl")
	self:PhysicsInit(SOLID_VPHYSICS)
	self:SetSolid(SOLID_VPHYSICS)
	self:SetUseType(SIMPLE_USE)
end
function ENT:Think()
	local pos = self:GetPos()
	
	for _, k in pairs(ents.FindByClass("federal_ammoitem")) do
		if IsValid(k) and k:GetPos():DistToSqr(pos) < 650 then 
			
			local reward = impulse.Config.FactoryAmmoReward
			local playersRewarded = 0
			local owner = k:GetOwner()
			for _, ply in pairs(player.GetAll()) do
				if IsValid(ply) and ply:IsPlayer() and ply:Team() == TEAM_CWU and ply:GetTeamClass() == CLASS_INDUST then
					if ply.GiveBankMoney then
						ply:GiveBankMoney(reward)
					end
					if ply.Notify then
						ply:Notify("You have received " .. (impulse.Config.CurrencyPrefix) .. reward .. " for working in the factory.")
					end
					playersRewarded = playersRewarded + 1
				end
			end
			
             for _, ply in ipairs(player.GetAll()) do
                    if IsValid(ply) and ply:IsPlayer() then
                        ply:SetSyncVar(SYNC_AMMO, (ply:GetSyncVar(SYNC_AMMO, 0) or 0) + 1, true)
                    end
                end
			
			k:Remove()
		end
	end
	
	self:NextThink(CurTime() + 2)
	return true
end