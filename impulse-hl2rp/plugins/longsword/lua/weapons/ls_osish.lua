AddCSLuaFile()

SWEP.Base = "ls_base"

SWEP.PrintName = "O.S.I.H.S."
SWEP.Category = "Deep HL2RP Weapons"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "ar2"

SWEP.WorldModel = Model("models/weapons/heavyshotgun/w_shotgun_heavy.mdl")
SWEP.ViewModel = Model("models/weapons/heavyshotgun/c_shotgun_heavy.mdl")
SWEP.ViewModelFOV = 65

SWEP.Slot = 2
SWEP.SlotPos = 1

SWEP.CSMuzzleFlashes = false

SWEP.ReloadSound = Sound("weapons/hlvr/whshotty/shotgun_reload" .. math.random(1,3).. ".wav")
SWEP.EmptySound = Sound("Weapon_AR2.Empty")

SWEP.Primary.Sound = "weapons/hlvr/whshotty/shotgun_dbl_fire7.wav"
SWEP.Primary.Recoil = 1.4 -- base recoil value, SWEP.Spread mods can change this
SWEP.Primary.Damage = 12
SWEP.Primary.NumShots = 10
SWEP.Primary.Cone = 0.1 -- base spread value
SWEP.Primary.Delay = RPM(60)
SWEP.Primary.Tracer = "AR2Tracer"

SWEP.Primary.Ammo = "Buckshot"
SWEP.Primary.Automatic = true
SWEP.Primary.ClipSize = 6
SWEP.Primary.DefaultClip = 6

SWEP.Secondary.Ammo = "none"
SWEP.Secondary.Automatic = false
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1

SWEP.Spread = {}
SWEP.Spread.Min = 0
SWEP.Spread.Max = 5
SWEP.Spread.IronsightsMod = 0.7 -- multiply
SWEP.Spread.CrouchMod = 0.7 -- crouch effect (multiply)
SWEP.Spread.AirMod = 1.4 -- how does if the player is in the air effect spread (multiply)
SWEP.Spread.RecoilMod = 0 -- how does the recoil effect the spread (sustained fire) (additional)
SWEP.Spread.VelocityMod = 0.16 -- movement speed effect on spread (additonal)

SWEP.IronsightsPos = Vector(-1.81, -2.613, 0)
SWEP.IronsightsAng = Angle(0, 0, 0)
SWEP.IronsightsFOV = 0.7
SWEP.IronsightsSensitivity = 0.7
SWEP.IronsightsCrosshair = true
SWEP.IronsightsRecoilVisualMultiplier = 4
SWEP.IronsightsMuzzleFlash = "AirboatMuzzleFlash"
SWEP.LoweredPos = Vector(0, -16, -13)
SWEP.LoweredAng = Angle(45, 0, 0)
