AddCSLuaFile()

SWEP.Base = "ls_base"

SWEP.PrintName = "Kar-98K"
SWEP.Category = "Deep HL2RP Weapons"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "ar2"

SWEP.WorldModel = Model("models/weapons/syndod/w_k98.mdl")
SWEP.ViewModel = Model("models/weapons/syndod/v_k98.mdl")
SWEP.ViewModelFOV = 45
SWEP.ViewModelOffset = Vector(0, 0, 0)
SWEP.ViewModelOffsetAng = Angle(0, 0, 0)

SWEP.Slot = 2
SWEP.SlotPos = 1

SWEP.CSMuzzleFlashes = false
SWEP.UseHands = false

SWEP.ReloadSound = "weapons/syndod/k98_reload.wav"
SWEP.EmptySound = "grub_ptrs/cover close.wav"

SWEP.Primary.Sound = "weapons/syndod/spring_fire.wav"
SWEP.Primary.Recoil = 2 -- base recoil value, SWEP.Spread mods can change this
SWEP.Primary.Recoil = 8 -- base recoil value, SWEP.Spread mods can change this
SWEP.Primary.Damage = 48
SWEP.Primary.NumShots = 1
SWEP.Primary.Cone = 0.0001
SWEP.Primary.Delay = RPM(30)

SWEP.Primary.Ammo = "Rifle"
SWEP.Primary.Automatic = true
SWEP.Primary.ClipSize = 5
SWEP.Primary.DefaultClip = 5

SWEP.Secondary.Ammo = "none"
SWEP.Secondary.Automatic = false
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1

SWEP.Spread = {}
SWEP.Spread.Min = 0
SWEP.Spread.Max = 0.9
SWEP.Spread.IronsightsMod = 1 -- multiply
SWEP.Spread.CrouchMod = 0.1 -- crouch effect (multiply)
SWEP.Spread.AirMod = 3.5 -- how does if the player is in the air effect spread (multiply)
SWEP.Spread.RecoilMod = 0.12 -- how does the recoil effect the spread (sustained fire) (additional)
SWEP.Spread.VelocityMod = 1.8 -- movement speed effect on spread (additonal)

SWEP.IronsightsPos = Vector(-6.71, -8.8, 3.75)
SWEP.IronsightsAng = Angle(0, 0, -0.25)
SWEP.IronsightsFOV = 0.7
SWEP.IronsightsSensitivity = 0.8
SWEP.IronsightsCrosshair = false
SWEP.IronsightsRecoilVisualMultiplier = 1

SWEP.Attachments = {
	hunting_scope = {
		Cosmetic = {
			Model = "models/weapons/tfa_ins2/upgrades/a_optic_m40_test.mdl",
			Bone = "mini_14",
			Pos = Vector(5.099, -4, -0.9),
			Ang = Angle(0, 77.5, 0),
			Scale = 0.85,
			Skin = 0
			--World = {
			--	Pos = Vector(11, 1.5, -6),
			--	Ang = Angle(0, 180, 90),
			--	Scale = 0.85
			--}
		},
		ModSetup = function(e)
			e.IronsightsFOV = 0.65
			e.FOVScoped = 0.1
			e.IronsightsSensitivity = 0.08

			e.Primary.Cone = 0
			e.Spread.IronsightsMod = 0.09
			e.Spread.VelocityMod = 1

			e.Primary.Damage = 55
			e.Primary.Delay = RPM(30)

			e.NoCrosshair = true
			e.NoThirdpersonIronsights = true
		end,
		ModCleanup = function(e)
			e.IronsightsFOV = copyIronFOV
			e.FOVScoped = nil
			e.IronsightsSensitivity = copyIronSens

			e.Primary.Cone = copyCone
			e.Spread.IronsightsMod = copyIronMod
			e.Spread.VelocityMod = copyVelMod

			e.Primary.Damage = copyDamage
			e.Primary.PenetrationScale = copyPen
			e.Primary.Delay = copyRPM

			e.NoCrosshair = false
			e.NoThirdpersonIronsights = false
		end,
		Behaviour = "sniper_sight",
		NeedsHDR = true,
		ScopeTexture = Material("ph_scope/ph_scope_lens3")
	}
}

SWEP.LoweredPos = Vector(0, -16, -13)
SWEP.LoweredAng = Angle(45, 0, 0)