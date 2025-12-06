function PLUGIN:RenderScreenspaceEffects()
    if LocalPlayer():GetSyncVar(SYNC_DRUGY, 0) < 5 then
        return
    end


	DrawSobel(1)
	DrawToyTown(4, ScrH() / 2)	
	DrawMotionBlur( 0.3, 0.2, 0.4 )
end