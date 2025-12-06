function meta:GetRebelZone()
	return self.impulseRebelZone
end

function meta:GetRebelZoneName()
	if self.impulseRebelZone and impulse.Config.RebelZones and impulse.Config.RebelZones[self.impulseRebelZone] then
		return impulse.Config.RebelZones[self.impulseRebelZone].name
	else
		return ""
	end
end

function meta:SetRebelZone(id)
	if (self.impulseRebelZone or -1) == id then return end
	self.impulseRebelZone = id
	print("Changed rebel zone to "..id)

	net.Start("impulseRebelZoneUpdate")
	net.WriteUInt(id, 8)
	net.Send(self)

	hook.Run("PlayerRebelZoneChanged", self, id)
end