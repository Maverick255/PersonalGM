SWEP.Base = "ls_base_projectile"

SWEP.PrintName = "Panzerfaust"
SWEP.Category = "Deep HL2RP Weapons"

SWEP.Spawnable = true
SWEP.AdminOnly = false

SWEP.HoldType = "shotgun"

SWEP.WorldModel = Model("models/weapons/syndod/w_panzerfaust.mdl")
SWEP.ViewModel = Model("models/weapons/syndod/v_panzerfaust.mdl")
SWEP.ViewModelFOV = 55

SWEP.Slot = 4
SWEP.SlotPos = 1

SWEP.Primary.Sound = "weapons/syndod/panzerfaust_fire.wav"
SWEP.Primary.Recoil = 0 -- base recoil value, SWEP.Spread mods can change this
SWEP.Primary.Delay = 0.8
SWEP.Primary.HitDelay = 0.1

SWEP.Primary.Ammo = "RPG"
SWEP.Primary.ClipSize = 1
SWEP.Primary.DefaultClip = 1

SWEP.ReloadSound = Sound("weapons/syndod/panzerfaust_reload.wav")

SWEP.Projectile = {}
SWEP.Projectile.Model = Model("models/weapons/syndod/w_panzerfaust_rocket.mdl")
SWEP.Projectile.FireSound = Sound("weapons/syndod/panzerfaust_fire.wav")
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
	self:EmitSound("ambient/explosions/explode_1.wav")
	util.BlastDamage(owner, owner, pos, 300, 45)
end

if CLIENT then
	local WorldModel = ClientsideModel(SWEP.WorldModel)

	-- Settings...
	WorldModel:SetNoDraw(true)

	function SWEP:DrawWorldModel()
		local _Owner = self:GetOwner()

		if (IsValid(_Owner)) then
			-- Specify a good position
			local offsetVec = Vector(3.6, -1.5, 2.4)
			local offsetAng = Angle(180, 90, 0)

			local boneid = _Owner:LookupBone( "ValveBiped.Bip01_R_Hand" ) -- Right Hand
			if !boneid then return end

			local matrix = _Owner:GetBoneMatrix(boneid)
			if !matrix then return end

			local newPos, newAng = LocalToWorld(offsetVec, offsetAng, matrix:GetTranslation(), matrix:GetAngles())

			WorldModel:SetPos(newPos)
			WorldModel:SetAngles(newAng)

			WorldModel:SetupBones()
		else
			WorldModel:SetPos(self:GetPos())
			WorldModel:SetAngles(self:GetAngles())
		end

		WorldModel:DrawModel()
	end
end

SWEP.LoweredPos = Vector(0, -7, -11)
SWEP.LoweredAng = Angle(45, 45, 0)
