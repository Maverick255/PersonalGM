-- VENDOR pLACER :D

AddCSLuaFile()

if( CLIENT ) then
	SWEP.PrintName = "Vendor Creator"
	SWEP.Slot = 0
	SWEP.SlotPos = 0
	SWEP.CLMode = 0
end
SWEP.HoldType = "fists"

SWEP.Category = "impulse"
SWEP.Spawnable			= true
SWEP.AdminSpawnable		= true

SWEP.ViewModel = "models/weapons/v_pistol.mdl"
SWEP.WorldModel = "models/weapons/w_pistol.mdl"

SWEP.Primary.Delay			= 1
SWEP.Primary.Recoil			= 0	
SWEP.Primary.Damage			= 0
SWEP.Primary.NumShots		= 0
SWEP.Primary.Cone			= 0 	
SWEP.Primary.ClipSize		= -1	
SWEP.Primary.DefaultClip	= -1	
SWEP.Primary.Automatic   	= false	
SWEP.Primary.Ammo         	= "none"
SWEP.IsAlwaysRaised = true
 
SWEP.Secondary.Delay		= 0.9
SWEP.Secondary.Recoil		= 0
SWEP.Secondary.Damage		= 0
SWEP.Secondary.NumShots		= 1
SWEP.Secondary.Cone			= 0
SWEP.Secondary.ClipSize		= -1
SWEP.Secondary.DefaultClip	= -1
SWEP.Secondary.Automatic   	= false
SWEP.Secondary.Ammo         = "none"
SWEP.NextGo = 0

if SERVER then
	function SWEP:Equip(owner)
		if not owner:IsAdmin() then
			owner:StripWeapon("impulse_zoneeditor")
		end
	end
	function SWEP:PrimaryAttack()
	end

	function SWEP:Reload()
	end
	
	function SWEP:SecondaryAttack()
	end
else
	function SWEP:PrimaryAttack()
		if self.NextGo > CurTime() then return end
		
		if not self.Pos1 then
			self.Pos1 = self.Owner:GetPos()
			self.State = "First position registered, awaiting second position."

			surface.PlaySound("buttons/blip1.wav")
		else
			self.Pos2 = self.Owner:GetPos()
			self.State = "Both positions registered, ready for export."

			surface.PlaySound("buttons/blip1.wav")
			self.Owner:Notify("Ready for export!")
		end

		self.NextGo = CurTime() + .3
	end

	function SWEP:SecondaryAttack()
		if self.NextGo > CurTime() then return end

		self.Pos1 = nil
		self.Pos2 = nil
		self.State = nil
		self.Exporting = nil

		surface.PlaySound("buttons/button10.wav")
		
		self.NextGo = CurTime() + .3
	end

	function SWEP:Reload()
		
	end

	function SWEP:DrawHUD()
		draw.SimpleText("LEFT: Spawn Vendor, RIGHT: Cycle Vendor, RELOAD: Locks Angles to 45 degrees.", "BudgetLabel", 100, 100)
		draw.SimpleText("VENDOR: "..(self.Vendor or "Nothing selected"), "BudgetLabel", 100, 120)
		draw.SimpleText("Primary fire to create a vendor, use the preview to align the vendor.", "BudgetLabel", 100, 140)

		for v,k in pairs(impulse.Config.Zones) do
			local cent = (LerpVector(.5, k.pos1, k.pos2)):ToScreen()
			draw.SimpleText(k.name, "BudgetLabel", cent.x, cent.y, impulse.GetUniqueColour(k.name))
		end
	end

	hook.Add("PostDrawOpaqueRenderables", "vendorEditor3D", function()
		local activeWep =  LocalPlayer():GetActiveWeapon()
		if activeWep and IsValid(activeWep) and activeWep:GetClass() == "impulse_vendorplacer" then

        end
	end)
end