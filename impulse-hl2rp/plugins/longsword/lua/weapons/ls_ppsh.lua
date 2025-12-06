AddCSLuaFile()

SWEP.Base = "ls_base"

SWEP.PrintName = "PPSh-41"
SWEP.Category = "Deep HL2RP Weapons"
SWEP.ViewModelOffset = Vector(10, 10, 0)
SWEP.ViewModelOffsetAng = Angle(0, 0, 0)

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "smg"

SWEP.WorldModel = Model("models/weapons/syndod/w_ppsh1941.mdl")
SWEP.ViewModel = Model("models/weapons/v_nik_ppsh1.mdl")
SWEP.ViewModelFOV = 35

SWEP.Slot = 2
SWEP.SlotPos = 1

SWEP.CSMuzzleFlashes = false

SWEP.ReloadSound = "weapons/syndod/ppsh_reload.wav"
SWEP.EmptySound = "weapons/clipempty_pistol.wav"

SWEP.Primary.Sound = "weapons/shpaginik/ppshsingle1.wav"
SWEP.Primary.Recoil = 1.3 -- base recoil value, SWEP.Spread mods can change this
SWEP.Primary.Damage = 7
SWEP.Primary.NumShots = 1
SWEP.Primary.Cone = 0.02
SWEP.Primary.Delay = RPM(1200)

SWEP.Primary.Ammo = "SMG1"
SWEP.Primary.Automatic = true
SWEP.Primary.ClipSize = 71
SWEP.Primary.DefaultClip = 71

SWEP.Secondary.Ammo = "none"
SWEP.Secondary.Automatic = false
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1

SWEP.Spread = {}
SWEP.Spread.Min = 0
SWEP.Spread.Max = 0.1
SWEP.Spread.IronsightsMod = 0.4 -- multiply
SWEP.Spread.CrouchMod = 0.9 -- crouch effect (multiply)
SWEP.Spread.AirMod = 2.5 -- how does if the player is in the air effect spread (multiply)
SWEP.Spread.RecoilMod = 0.12 -- how does the recoil effect the spread (sustained fire) (additional)
SWEP.Spread.VelocityMod = 1.8 -- movement speed effect on spread (additonal)

SWEP.IronsightsPos = Vector(-5.45, -9, 1.92)
SWEP.IronsightsAng = Angle(0, 0, -0.25)
SWEP.IronsightsFOV = 1
SWEP.IronsightsSensitivity = 0.8
SWEP.IronsightsCrosshair = false
SWEP.IronsightsRecoilVisualMultiplier = 0.4