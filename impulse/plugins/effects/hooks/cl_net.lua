net.Receive("impulseEffectsUpdateEffects", function()
	local effectStack = LocalPlayer():GetSyncVar(SYNC_EFFECT, {})

	impulse.Effects.RemoveAllIcons()

	--[[for v,k in ipairs(effectStack) do
		local panel = vgui.Create("impulseEffectIcon")
		panel.m_Eff = k
	end
	
	impulse.Effects.LayoutIcons()]]
end)