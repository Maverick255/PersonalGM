AddCSLuaFile()

SWEP.Base = "ls_base"

SWEP.PrintName = "M2 Browning Machine Gun"
SWEP.Category = "impulse HL2RP Weapons"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "ar2"

SWEP.WorldModel = Model("models/weapons/arccw/w_50cal_12.mdl")
SWEP.ViewModel = Model("models/weapons/arccw/c_50cal_10.mdl")
SWEP.ViewModelFOV = 65
SWEP.ViewModelOffset = Vector(0, 2, -0.4)
SWEP.ViewModelOffsetAng = Angle(0, 0, 0)

SWEP.Slot = 2
SWEP.SlotPos = 1

SWEP.CSMuzzleFlashes = false

SWEP.ReloadSound = "weapons/syndod/30cal_reload.wav"
SWEP.EmptySound = Sound("Weapon_Pistol.Empty")

SWEP.Primary.Sound = "weapons/syndod/30cal_fire.wav"
SWEP.Primary.Recoil = 1.28 -- base recoil value, SWEP.Spread mods can change this
SWEP.Primary.Damage = 20
SWEP.Primary.NumShots = 1
SWEP.Primary.Cone = 0.118
SWEP.Primary.Delay = RPM(550)

SWEP.Primary.Ammo = "AlyxGun"
SWEP.Primary.Automatic = true
SWEP.Primary.ClipSize = 150
SWEP.Primary.DefaultClip = 150

SWEP.Secondary.Ammo = "none"
SWEP.Secondary.Automatic = false
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1

SWEP.Spread = {}
SWEP.Spread.Min = 0
SWEP.Spread.Max = 5
SWEP.Spread.IronsightsMod = 0.85 -- multiply
SWEP.Spread.CrouchMod = 0.2 -- crouch effect (multiply)
SWEP.Spread.AirMod = 10.8 -- how does if the player is in the air effect spread (multiply)
SWEP.Spread.RecoilMod = 0.05 -- how does the recoil effect the spread (sustained fire) (additional)
SWEP.Spread.VelocityMod = 6.25 -- movement speed effect on spread (additonal)

SWEP.IronsightsPos = Vector(-5.9, 0, 4.8)
SWEP.IronsightsAng = Angle(0, 0, 0)
SWEP.IronsightsFOV = 0.72
SWEP.IronsightsSensitivity = 0.8
SWEP.IronsightsCrosshair = false
SWEP.IronsightsRecoilVisualMultiplier = 1

SWEP.Attachments = {
	hula = {
		Cosmetic = {
			Model = "models/props_lab/huladoll.mdl",
			Bone = "v_weapon.m249",
			Pos = Vector(-0.721, -3.537, 3.635),
			Ang = Angle(-29.611, -5.844, -94.676),
			Scale = 0.379,
			Skin = 0
		},
		ModSetup = function(e)
			e.CustomShootEffects = function()
				if CLIENT and IsValid(e.AttachedCosmetic) then
					e:ResetSequence("shake")
				end
			end
		end,
		ModCleanup = function(e)
			e.CustomShootEffects = nil
		end,
		Behaviour = "dumb"
	}
}

SWEP.LoweredPos = Vector(0, -16, -13)
SWEP.LoweredAng = Angle(45, 0, 0)

sound.Add({
	name = "Weapon_M60.Single",
	sound = "dm1973/weapons/m60-1.wav",
	channel = CHAN_WEAPON,
	level = SNDLVL_GUNFIRE,
	pitch = {95, 105}
})
