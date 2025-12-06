AddCSLuaFile()

sound.Add({
	name = "Minigun.Windup",
	sound = "weapons/hlvr/minigun/wpn_combine_mg_wind_up_01.wav",
	channel = CHAN_AUTO,
	pitch = 100,
	volume = 1
})
SWEP.Base = "ls_base"

SWEP.PrintName = "O.S.I.A.E.R."
SWEP.Category = "HL2RP Weapons"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "shotgun"

SWEP.WorldModel = Model("models/weapons/suppressor/w_suppressor.mdl")
SWEP.ViewModel = Model("models/weapons/c_suppressor.mdl")
SWEP.ViewModelFOV = 68

SWEP.Slot = 2
SWEP.SlotPos = 1

SWEP.CSMuzzleFlashes = false

SWEP.ReloadSound = Sound("Weapon_SMG1.Reload")
SWEP.EmptySound = Sound("Weapon_Pistol.Empty")

SWEP.Primary.Sound = "suppressor/suppressor_fire".. math.random(1,4) .. ".wav"
SWEP.Primary.Recoil = 0.76 -- base recoil value, SWEP.Spread mods can change this
SWEP.Primary.Damage = 10
SWEP.Primary.NumShots = 1
SWEP.Primary.Cone = 0.05
SWEP.Primary.Delay = RPM(900)
SWEP.Primary.Tracer = "AR2Tracer"

SWEP.Primary.Ammo = "AlyxGun"
SWEP.Primary.Automatic = true
SWEP.Primary.ClipSize = 200
SWEP.Primary.DefaultClip = 200

SWEP.Secondary.Ammo = "none"
SWEP.Secondary.Automatic = false
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1

SWEP.Spread = {}
SWEP.Spread.Min = 0
SWEP.Spread.Max = 5
SWEP.Spread.IronsightsMod = 0.65 -- multiply
SWEP.Spread.CrouchMod = 0.35 -- crouch effect (multiply)
SWEP.Spread.AirMod = 1.8 -- how does if the player is in the air effect spread (multiply)
SWEP.Spread.RecoilMod = 0 -- how does the recoil effect the spread (sustained fire) (additional)
SWEP.Spread.VelocityMod = 1.25 -- movement speed effect on spread (additonal)

SWEP.NoIronsights = true
SWEP.BlowbackPos         = Vector(00, -.1, -0.1) -- Vector to move bone <or root> relative to bone <or view> orientation.
SWEP.BlowbackAngle          = Angle(0.2, -0, 0)

SWEP.LoweredPos = Vector(1.406, -1.609, 1.809)
SWEP.LoweredAng = Angle(-9.849, 9.848, 0)
SWEP.IsAlwaysRaised = false

SWEP.MuzzleEffect = "muzzleflash_minimi"
SWEP.MuzzleFlashAttachment = 2

sound.Add({
	name = "Weapon_Swing",
	sound = "weapons/universal/uni_weapon_draw.wav",
	channel = CHAN_AUTO,
	level = SNDLVL_GUNFIRE
})

sound.Add({
	name = "Magazine.Out",
	sound = "weapons/tfa_mmod/ar2/ar2_magout.wav"
})

-- weapons/700n-close.wav

sound.Add({
	name = "Magazine.In",
	sound = "weapons/tfa_mmod/ar2/ar2_magin.wav"
})

--weapons/700n-eject.wav

sound.Add({
	name = "Weapon_Swing2",
	sound = "weapons/tfa_hl2r/uni/uni_weapon_draw_01.wav"
})