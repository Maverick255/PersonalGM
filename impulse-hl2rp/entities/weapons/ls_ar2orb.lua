SWEP.Base = "ls_base"

SWEP.PrintName = "O.S.I.P.R. MK. II-E Pulse Orb Attachment"
SWEP.Category = "Oceania Pulse"

SWEP.Spawnable = true
SWEP.AdminOnly = true

SWEP.HoldType = "shotgun"

SWEP.WorldModel = Model("models/weapons/w_iiopnirifle.mdl")
SWEP.ViewModel = Model("models/weapons/c_iiopnirifle.mdl")
SWEP.ViewModelFOV = 50
SWEP.ViewModelOffset = Vector(-1.4, -3, .4)

SWEP.Slot = 4
SWEP.SlotPos = 1

SWEP.Primary.Sound = ""
SWEP.Primary.Recoil = 0 -- base recoil value, SWEP.Spread mods can change this
SWEP.Primary.Delay = 0.8
SWEP.Primary.HitDelay = 0.1

SWEP.IronsightsPos = Vector(-1.81, -2.613, 0)
SWEP.IronsightsAng = Angle(0, 0, 0)
SWEP.IronsightsFOV = 0.7
SWEP.IronsightsSensitivity = 0.7
SWEP.IronsightsCrosshair = true
SWEP.IronsightsRecoilVisualMultiplier = 4

SWEP.Primary.Ammo = "AR2AltFire"
SWEP.Primary.Sound = "weapons/ar2/ar2_charge.wav"
SWEP.Primary.ClipSize = 1
SWEP.Primary.DefaultClip = 1

SWEP.ReloadSound = Sound("weapons/projectmmod_ar2/npc_ar2_reload.wav")

SWEP.LastFireTime = 0 
SWEP.CooldownTime = 5

function SWEP:PrimaryAttack()
    
    local currentTime = CurTime()

    if currentTime < self.LastFireTime + self.CooldownTime then 
        return 
    end

   self:EmitSound("weapons/ar2/ar2_charge.wav")
    
timer.Simple(1, function()
    

    local ply = self:GetOwner()
 
    if SERVER then 
    local ent = ents.Create("prop_combine_ball")
        ent:SetPos(ply:GetShootPos())
        ent:SetSaveValue("m_flRadius",10)
        ent:SetOwner(ply)
        ent:Activate()
        ent:Spawn()
 
        local phys = ent:GetPhysicsObject()
        if IsValid(phys) then 
            phys:SetVelocity(ply:GetAimVector() * 999)
        end 
 
        ent:SetSaveValue("m_nState", 3)
        ent:Fire("Explode", nil, 3)
    end 
 
    self:TakePrimaryAmmo(1)
    self:EmitSound('weapons/irifle/irifle_fire2.wav')
    self:SetNextPrimaryFire(CurTime() + 2.2)

    self.LastFireTime = currentTime
    end)
end
SWEP.LoweredPos = Vector(0, -7, -11)
SWEP.LoweredAng = Angle(45, 45, 0)