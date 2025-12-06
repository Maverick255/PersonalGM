AddCSLuaFile()

SWEP.Base = "ls_base"

SWEP.PrintName = "O.S.I.P.R. MK. I-C"
SWEP.Category = "Deep HL2RP Weapons"
SWEP.ViewModelOffset = Vector(0, 0, 0)
SWEP.ViewModelOffsetAng = Angle(0, 0, 0)

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "smg"

SWEP.WorldModel = Model("models/weapons/ocipr/w_ocipr.mdl")
SWEP.ViewModel = Model("models/weapons/ocipr/c_ocipr.mdl")
SWEP.ViewModelFOV = 65

SWEP.Slot = 2
SWEP.SlotPos = 1

SWEP.CSMuzzleFlashes = false
SWEP.MuzzleEffect = "abc"

SWEP.ReloadSound = "weapons/hlvr/irifle/reload.wav"
SWEP.EmptySound = "weapons/clipempty_pistol.wav"

SWEP.Primary.Sound = "weapons/hlvr/irifle/fire1.wav"
SWEP.Primary.Recoil = 0.5 -- base recoil value, SWEP.Spread mods can change this
SWEP.Primary.Damage = 14
SWEP.Primary.NumShots = 1
SWEP.Primary.Cone = 0.02
SWEP.Primary.Delay = RPM(665)
SWEP.Primary.Tracer = "AR2Tracer"

SWEP.Primary.Ammo = "AR2"
SWEP.Primary.Automatic = true
SWEP.Primary.ClipSize = 40
SWEP.Primary.DefaultClip = 40

SWEP.Secondary.Ammo = "none"
SWEP.Secondary.Automatic = false
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1

SWEP.Spread = {}
SWEP.Spread.Min = 0
SWEP.Spread.Max = 0.02
SWEP.Spread.IronsightsMod = 0.4 -- multiply
SWEP.Spread.CrouchMod = 0.9 -- crouch effect (multiply)
SWEP.Spread.AirMod = 2.5 -- how does if the player is in the air effect spread (multiply)
SWEP.Spread.RecoilMod = 0.12 -- how does the recoil effect the spread (sustained fire) (additional)
SWEP.Spread.VelocityMod = 1.2 -- movement speed effect on spread (additonal)

SWEP.IronsightsPos = Vector(-4.8, 0, 2.2)
SWEP.IronsightsAng = Angle(0, 0, 0)
SWEP.IronsightsFOV = 0.6
SWEP.IronsightsSensitivity = 0.8
SWEP.IronsightsCrosshair = false
SWEP.IronsightsRecoilVisualMultiplier = 1.2

SWEP.Attachments = {
	evr_scope = {
		Cosmetic = {
			Model = "models/props_combine/combine_binocular01.mdl",
			Bone = "meeman",
			Pos = Vector(-0.38, 2, 7.791),
			Ang = Angle(90, -12.858, -90),
			Scale = 0.26,
			Skin = 0
		},
		ModSetup = function(e)
			e.IronsightsPos = Vector(-4.624, -17.286, 0.201)
			e.IronsightsFOV = 0.8   
			e.FOVScoped = 0.3
			e.Spread.IronsightsMod = 1
			e.IronsightsSensitivity = 0.2
			e.Primary.Delay = RPM(335)

			e.Primary.Burst = false
		end,
		ModCleanup = function(e)
			e.IronsightsPos = copyIronPos
			e.IronsightsFOV = copyIronFOV
			e.IronsightsSensitivity = copyIronSens
			e.FOVScoped = nil
			e.Spread.IronsightsMod = nil
            e.Primary.Delay = RPM(480)
 
			e.Primary.Burst = false
		end,
		NeedsHDR = false,
		Behaviour = "sniper_sight",
		ScopePaint = function(wep)
			if not CMB_OVERLAY then
		        CMB_OVERLAY = Material("effects/combine_binocoverlay")
		        CMB_OVERLAY:SetFloat("$salpha", "0.2")
		        CMB_OVERLAY:Recompute()
			end

			surface.SetDrawColor(Color(255, 255, 255, 255))
	        surface.SetMaterial(CMB_OVERLAY)
	        surface.DrawTexturedRect(0, 0, ScrW(), ScrH())
	        
	        local lp = LocalPlayer()
	       	local trace = {}
			trace.start = lp:EyePos()
			trace.endpos = trace.start + lp:GetAimVector() * 7000
			trace.filter = lp

			local traceData = util.TraceLine(trace)
			local dist = "UNKWN"

			if not traceData.Hit and traceData.HitPos then
				return
			end

			dist = traceData.HitPos:Distance(lp:GetPos()) / 39.3701
			dist = math.floor(dist)

	    	local ang = lp:EyeAngles()
    		local bearing = impulse.AngleToBearing(ang)

			local w = (ScrW() * .5) + 200
			local h = (ScrH() * .5) - 150
			local c = Color(230, 0, 0)
			draw.SimpleText("RANGE: "..dist.."m", "DebugFixed", w, h, c)
			draw.SimpleText("BEARING: "..bearing.."º", "DebugFixed", w, h + 14, c)

			if wep:GetBursting() then
				draw.SimpleText("** FIRING **", "DebugFixed", w, h + 28, c)
			end
		end,
		ScopeTexture = Material("ph_scope/ph_scope_lens6")
	}
}
