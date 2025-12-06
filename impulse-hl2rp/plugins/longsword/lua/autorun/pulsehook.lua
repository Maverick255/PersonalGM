hook.Add( "PlayerSwitchWeapon", "ar2soundtrigger", function( ply, oldWeapon, newWeapon )
	if newWeapon == "ls_xar2_orb" then
        newWeapon:EmitSound("weapons/physcannon/superphys_hold_loop.wav")
    end
end )