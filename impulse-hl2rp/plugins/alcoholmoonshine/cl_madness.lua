function PLUGIN:RenderScreenspaceEffects()
    if LocalPlayer():GetSyncVar(SYNC_DRUGE, 0) < 5 then
        return
    end

	DrawSobel(4)
			DrawToyTown(4, ScrH() / 2)
	DrawMotionBlur( 0.4, 1, 0.15 )
	DrawMaterialOverlay( "effects/water_warp01_dx8", -0.3 )		
end