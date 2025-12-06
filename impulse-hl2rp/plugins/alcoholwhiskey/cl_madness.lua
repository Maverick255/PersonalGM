function PLUGIN:RenderScreenspaceEffects()
    if LocalPlayer():GetSyncVar(SYNC_DRUGD, 0) < 5 then
        return
    end
	local tab = {
		["$pp_colour_addr"] = 0.01,
		["$pp_colour_addg"] = 0,
		["$pp_colour_addb"] = 0,
		["$pp_colour_brightness"] = -0.015,
		["$pp_colour_contrast"] = 2,
		["$pp_colour_colour"] = 2,
		["$pp_colour_mulr"] = 0,
		["$pp_colour_mulg"] = 0,
		["$pp_colour_mulb"] = 0
	}

	DrawColorModify(tab)    
	DrawSobel(4)
	DrawMotionBlur( 0.5, 1, 0.2 )
	DrawMaterialOverlay( "effects/water_warp01_dx8", -0.1 )		
end