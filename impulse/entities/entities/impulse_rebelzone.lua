if SERVER then
	ENT.Base = "base_brush"
	ENT.Type = "brush"
	ENT.IsRebelZoneTrigger =  true
	ENT.GroupOwner = -1

	-- Updates the bounds of this collision box
	function ENT:SetBounds(min, max)
	    self:DrawShadow(false)
		self:SetNotSolid(true)
	    self:SetSolid(SOLID_BBOX)
	    self:SetCollisionGroup(COLLISION_GROUP_DEBRIS_TRIGGER)

	    self:SetCollisionBounds(min, max)
	    self:SetTrigger(true)
	    self:SetMoveType(MOVETYPE_NONE)
	end
	
	function ENT:SetGroupOwner(groupid)
		ENT.GroupOwner = groupid
	end

	-- Run when any entity starts touching our trigger
	function ENT:StartTouch(ent)
	    if not ent:IsPlayer() then
	        return
	    end

	    ent:SetRebelZone(self.RebelZone)
	end

	function ENT:Touch()
		return
	end

	function ENT:EndTouch(ent)
		if not ent:IsPlayer() then
			return
		end
		
		ent:SetRebelZone(-1)
	end

	function ENT:UpdateTransmitState()
		return TRANSMIT_NEVER
	end
end