ENT.Type = "anim"
ENT.PrintName = "Contraband NPC"
ENT.Author = "nick"
ENT.Category = "Landis: Vendors"
ENT.Spawnable = true
ENT.AdminOnly = true

ENT.HUDName = "Contraband Officer"
ENT.HUDDesc = "Turn in contraband for sterilized credits."

function ENT:DoAnimation()
	for k,v in ipairs(self:GetSequenceList()) do
		if (v:lower():find("idle") and v != "idlenoise") then
			return self:ResetSequence(k)
		end
	end

	self:ResetSequence(4)
end