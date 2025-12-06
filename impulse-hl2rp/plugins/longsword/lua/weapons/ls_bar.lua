AddCSLuaFile()

SWEP.Base = "ls_base"

SWEP.PrintName = "B.A.R."
SWEP.Category = "Deep HL2RP Weapons"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "ar2"

SWEP.WorldModel = Model("models/weapons/syndod/w_bar.mdl")
SWEP.ViewModel = Model("models/weapons/v_dm1918_bar.mdl")
SWEP.ViewModelFOV = 65
SWEP.ViewModelOffset = Vector(8, 15, -4)
SWEP.ViewModelOffsetAng = Angle(0, 0, 0)

SWEP.Slot = 2
SWEP.SlotPos = 1

SWEP.CSMuzzleFlashes = false

SWEP.ReloadSound = "weapons/syndod/bar_reload.wav"
SWEP.EmptySound = "weapons/clipempty_pistol.wav"

SWEP.Primary.Sound = "weapons/syndod/bar_fire.wav"
SWEP.Primary.Recoil = 2.25 -- base recoil value, SWEP.Spread mods can change this
SWEP.Primary.Damage = 19
SWEP.Primary.NumShots = 1
SWEP.Primary.Cone = 0.022
SWEP.Primary.Delay = RPM(350)

SWEP.Primary.Ammo = "Rifle"
SWEP.Primary.Automatic = true
SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = 20

SWEP.Secondary.Ammo = "none"
SWEP.Secondary.Automatic = false
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1

SWEP.Spread = {}
SWEP.Spread.Min = 0
SWEP.Spread.Max = 0.1
SWEP.Spread.IronsightsMod = 0.97 -- multiply
SWEP.Spread.CrouchMod = 0.2 -- crouch effect (multiply)
SWEP.Spread.AirMod = 10.2 -- how does if the player is in the air effect spread (multiply)
SWEP.Spread.RecoilMod = 0 -- how does the recoil effect the spread (sustained fire) (additional)
SWEP.Spread.VelocityMod = 3.0 -- movement speed effect on spread (additonal)

SWEP.IronsightsPos = Vector(-7.581, 0.2, 3.1)
SWEP.IronsightsAng = Angle(1, 0, 0)
SWEP.IronsightsFOV = 0.75
SWEP.IronsightsSensitivity = 0.8
SWEP.IronsightsCrosshair = false
SWEP.IronsightsRecoilVisualMultiplier = 0.5

SWEP.LoweredPos = Vector(0, -16, -13)
SWEP.LoweredAng = Angle(45, 0, 0)