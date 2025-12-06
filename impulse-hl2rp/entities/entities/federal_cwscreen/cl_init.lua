include("shared.lua")

function ENT:Draw(flags)
	self:DrawModel(flags)

    	local ration =    LocalPlayer():GetSyncVar(SYNC_RATION, 0)
     local ammo =   LocalPlayer():GetSyncVar(SYNC_AMMO, 0)
       	local laundry =  LocalPlayer():GetSyncVar(SYNC_LAUNDRY, 0)
	local ang = self:GetAngles()
	ang:RotateAroundAxis(self:GetUp(), 90)
	ang:RotateAroundAxis(self:GetRight(), -90 + 4)
	ang:RotateAroundAxis(self:GetForward(), 0)
	local pos = self:GetPos()
	pos = pos + self:GetForward() * 6
	pos = pos + self:GetRight() * 27
	pos = pos + self:GetUp() * 35
	local resolution = 0.2
	local color = Color(88, 159, 249, 80)
		local colo2r = Color(53, 174, 92, 80)
				local colo2re = Color(210, 72, 39, 100)
	cam.Start3D2D(pos, ang, 0.1)
		local fog = Material("effects/com_shield004a")
		surface.SetMaterial(fog)
		--surface.SetDrawColor(255,255,255)
		surface.DrawRect(0, 1, 1100 * resolution, 650 * resolution)
		draw.SimpleText("Ammo Amount: "..(ammo or 0), "Impulse-3D2D-2", 5, 60, colo2re)
		draw.SimpleText("Ration Amount: "..(ration or 0), "Impulse-3D2D-2", 5, 120, color)
		draw.SimpleText("Laundry Amount: "..(laundry or 0), "Impulse-3D2D-2", 5, 180, colo2r)
	cam.End3D2D()
end