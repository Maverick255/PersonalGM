function PLUGIN:RenderScreenspaceEffects()
    if LocalPlayer():GetSyncVar(SYNC_DRUG, 0) < 5 then
        return
    end

	local tab = {
		["$pp_colour_addr"] = 0.025,
		["$pp_colour_addg"] = 0.025,
		["$pp_colour_addb"] = 0,
		["$pp_colour_brightness"] = 0,
		["$pp_colour_contrast"] = 2,
		["$pp_colour_colour"] = 5,
		["$pp_colour_mulr"] = 0,
		["$pp_colour_mulg"] = 0,
		["$pp_colour_mulb"] = 0
	}

	DrawColorModify(tab)
	DrawSobel(1)
	DrawToyTown(2, ScrH() / 2)	
	DrawMotionBlur( 0.4, 0.1, 0.5 )
	DrawMaterialOverlay( "effects/water_warp01_dx8", -0.01 )	
end