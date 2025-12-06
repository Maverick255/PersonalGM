SWEP.Base = "ls_base_projectile"

SWEP.PrintName = "O.S.I.P.R. MK. II-E Pulse Orb Attachment"
SWEP.Category = "Deep HL2RP Weapons"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "shotgun"

SWEP.WorldModel = Model("models/weapons/w_iiopnirifle.mdl")
SWEP.ViewModel = Model("models/weapons/c_iiopnirifle.mdl")
SWEP.ViewModelFOV = 65

SWEP.Slot = 4
SWEP.SlotPos = 1

SWEP.Primary.Sound = ""
SWEP.Primary.Recoil = 0 -- base recoil value, SWEP.Spread mods can change this
SWEP.Primary.Delay = 0.8
SWEP.Primary.HitDelay = 0.1

SWEP.Primary.Ammo = "AR2AltFire"
SWEP.Primary.Sound = "weapons/irifle/irifle_fire2.wav"
SWEP.Primary.ClipSize = 1
SWEP.Primary.DefaultClip = 1

SWEP.ReloadSound = Sound("weapons/projectmmod_ar2/npc_ar2_reload.wav")

SWEP.Projectile = {}
SWEP.Projectile.Model = Model("models/maxofs2d/hover_rings.mdl")
SWEP.Projectile.FireSound = Sound("weapons/irifle/irifle_fire2.wav")
SWEP.Projectile.Material = "Models/effects/comball_tape"
SWEP.Projectile.Touch = true
SWEP.Projectile.ForceMod = 100000.8
SWEP.ProjectileRemove = false

function SWEP:ProjectileFire()
	local pos = self:GetPos()
	local owner = self:GetOwner()
	local physexplode = ents.Create("env_physexplosion")
	physexplode:SetPos(self:GetPos())
	physexplode:SetKeyValue("magnitude", 500)
	physexplode:SetKeyValue("radius", 350)
	physexplode:SetKeyValue("spawnflags", "1")
	physexplode:Spawn()
	physexplode:Fire("Explode", "", 0)
	physexplode:Fire("kill", "", 0.02)
	self:EmitSound("NPC_CombineBall.Explosion")
	util.BlastDamage(owner, owner, pos, 300, 50)
end

SWEP.LoweredPos = Vector(0, -7, -11)
SWEP.LoweredAng = Angle(45, 45, 0)
