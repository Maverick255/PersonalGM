ENT.Type = "anim"
ENT.PrintName = "Rewards NPC"
ENT.Author = "nick"
ENT.Category = "Landis: Vendors"
ENT.Spawnable = true
ENT.AdminOnly = true

ENT.HUDName = "Reward Officer"
ENT.HUDDesc = "Use your sterilized credits to obtain rewards."

function ENT:DoAnimation()
	for k,v in ipairs(self:GetSequenceList()) do
		if (v:lower():find("idle") and v != "idlenoise") then
			return self:ResetSequence(k)
		end
	end

	self:ResetSequence(4)
end