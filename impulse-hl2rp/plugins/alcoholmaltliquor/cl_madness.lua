function PLUGIN:RenderScreenspaceEffects()
    if LocalPlayer():GetSyncVar(SYNC_DRUGC, 0) < 5 then
        return
    end
	DrawSobel(2.5)
	DrawMotionBlur( 0.4, 0.7, 0.65 )
	DrawMaterialOverlay( "effects/water_warp01_dx8", -0.05 )		
end