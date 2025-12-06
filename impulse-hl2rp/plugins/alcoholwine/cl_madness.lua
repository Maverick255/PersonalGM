function PLUGIN:RenderScreenspaceEffects()
    if LocalPlayer():GetSyncVar(SYNC_DRUGB, 0) < 5 then
        return
    end


	DrawSobel(2.5)
		DrawToyTown(2, ScrH() / 2)	
	DrawMotionBlur( 0.4, 0.5, 0.2 )
	DrawMaterialOverlay( "effects/water_warp01_dx8", -0.045 )		
end