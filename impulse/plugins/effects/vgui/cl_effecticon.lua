impulse.Effects.UIPanels = impulse.Effects.UIPanels or {}

function impulse.Effects.LayoutIcons()
	local i = 0
	for _, panel in ipairs(impulse.Effects.UIPanels) do
		-- Using `local i` to align the items.
		if IsValid(panel) then
			panel:SetPos(10, (ScrH() - 300) - (i * 50))
			i = i + 1
		else
			table.remove(impulse.Effects.UIPanels, _) -- cleanup
		end
	end
end

function impulse.Effects.RemoveAllIcons()
	for _, panel in ipairs(impulse.Effects.UIPanels) do
		if IsValid(panel) then
			panel:Remove()
		end
	end
end

function impulse.Effects.SlideOpenAllIcons()
	for _, panel in ipairs(impulse.Effects.UIPanels) do
		if IsValid(panel) then
			panel:SlideOpen()
		end
	end
end

function impulse.Effects.SlideCloseAllIcons()
	for _, panel in ipairs(impulse.Effects.UIPanels) do
		if IsValid(panel) then
			panel:SlideClose()
		end
	end
end

do
	local PANEL = {}
	
	function PANEL:Init()
		table.insert(impulse.Effects.UIPanels, self)
		
		-- Init Vars for UI
		self.m_Open       = false -- Instant state
		self.m_DrawnState = false -- Where the UI is drawn, used for optimziation
		self.m_IconIMaterial = nil -- need to gen on creation
		
		self:SetSize(48, 48)

		impulse.Effects.LayoutIcons()
	end
	
	function PANEL:SlideOpen()
		self.m_DrawnState = true
		self:SizeTo(300, 48, 0.2, 0, 0.4, nil)
	end
	
	function PANEL:SlideClose()
		self:SizeTo(48, 48, 0.2, 0, 1.9, function()
			self.m_DrawnState = false
		end)
	end

	local gradient = Material("vgui/gradient-r")
	local gradientL = Material("vgui/gradient-l")

	function PANEL:Paint(w, h)
		if self.m_DrawnState then
			surface.SetDrawColor(Color(48, 48, 48))
			surface.DrawRect(0, 0, w, h)

			surface.SetDrawColor(Color(60, 60, 60))
			surface.SetMaterial(gradient)
			surface.DrawTexturedRect(0, 0, w, h)
		end

		local effectData = impulse.Effects.Data[self.m_Eff]

		surface.SetDrawColor(effectData.color)
		surface.DrawRect(0, 0, 48, 48)
		if self.m_DrawnState then
			surface.DrawOutlinedRect(48, 0, w - 48, h)

			draw.SimpleText(effectData.name, "Impulse-Elements23-Shadow", 64, 24, effectData.color, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
		end

		surface.SetDrawColor(effectData.highlightColor)
		surface.SetMaterial(gradientL)
		surface.DrawTexturedRect(0, 0, 48, 48)

		surface.SetMaterial(effectData.icon)
		surface.SetDrawColor(255, 255, 255, 255)
		surface.DrawTexturedRect(4, 4, 40, 40)
	end

	vgui.Register("impulseEffectIcon", PANEL, "DPanel")
end
