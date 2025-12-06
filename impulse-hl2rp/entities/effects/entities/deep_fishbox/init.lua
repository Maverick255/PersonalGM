AddCSLuaFile( "cl_init.lua" ) -- Make sure clientside
AddCSLuaFile( "shared.lua" )  -- and shared scripts are sent.
 
include('shared.lua')
 
function ENT:Initialize()
 
	self:SetModel( "models/props_junk/cardboard_box004a.mdl" )
	self:PhysicsInit( SOLID_VPHYSICS )      -- Make us work with physics,
	self:SetMoveType( MOVETYPE_VPHYSICS )   -- after all, gmod is a physics
	self:SetSolid( SOLID_VPHYSICS )         -- Toolbox
 
    local phys = self:GetPhysicsObject()
	if (phys:IsValid()) then
		phys:Wake()
	end
end
 
function ENT:Use( activator, caller )
	local chances = math.random(1,1000)
	if activator:Team() == TEAM_EXPLORER then
		if activator:GetSkillLevel("fishing") == 1 or activator:GetSkillLevel("fishing") == 2 then
			activator:GiveInventoryItem("fish_guppy")
			activator:AddSkillXP("fishing", 15.0)
			if chances >= 500 && chances < 667 then 
				activator:GiveInventoryItem("fish_guppy")
				activator:Notify("You have received 2 guppies from the fishing crate [+15 Fishing XP].")
			end
			if chances >= 667 && chances < 895 then
				activator:GiveInventoryItem("fish_piranha")
				activator:Notify("You have received 1 guppy and 1 pirahna from the fishing crate [+15 Fishing XP].")
			end
			if chances >= 895 && chances < 970 then
				activator:GiveInventoryItem("fish_carp")
				activator:Notify("You have received 1 guppy and 1 carp from the fishing crate, well done [+15 Fishing XP].")
			end
			if chances >= 970 && chances < 999  then
				activator:GiveInventoryItem("fish_salmon")
				activator:Notify("You have received 1 guppy and 1 salmon from the fishing crate, very nice [+15 Fishing XP]!")
			end
			if chances >= 999 then
				activator:GiveInventoryItem("fish_marlin")
				activator:Notify("Holy Shit! You have received 1 guppy and 1 MARLIN from the fishing crate, congratulations [+15 Fishing XP]!")
			end
			self:Remove()
		elseif activator:GetSkillLevel("fishing") == 3 or activator:GetSkillLevel("fishing") == 4 then
			activator:GiveInventoryItem("fish_guppy")
			activator:GiveInventoryItem("fish_guppy")
			activator:AddSkillXP("fishing", 15.0)
			if chances >= 200 && chances < 550 then 
				activator:GiveInventoryItem("fish_guppy")
				activator:Notify("You have received 3 guppies from the fishing crate [+15 Fishing XP].")
			end
			if chances >= 550 && chances < 800 then
				activator:GiveInventoryItem("fish_piranha")
				activator:Notify("You have received 2 guppies and 1 pirahna from the fishing crate [+15 Fishing XP].")
			end
			if chances >= 800 && chances < 950 then
				activator:GiveInventoryItem("fish_carp")
				activator:Notify("You have received 2 guppies and 1 carp from the fishing crate, well done [+15 Fishing XP].")
			end
			if chances >= 950 && chances < 995  then
				activator:GiveInventoryItem("fish_salmon")
				activator:Notify("You have received 2 guppies and 1 salmon from the fishing crate, very nice [+15 Fishing XP]!")
			end
			if chances >= 995 then
				activator:GiveInventoryItem("fish_marlin")
				activator:Notify("Holy Shit! You have received 2 guppies and 1 MARLIN from the fishing crate, congratulations [+15 Fishing XP]!")
			end
			self:Remove()
		elseif activator:GetSkillLevel("fishing") == 5 or activator:GetSkillLevel("fishing") == 6 then
			activator:GiveInventoryItem("fish_guppy")
			activator:GiveInventoryItem("fish_guppy")
			activator:AddSkillXP("fishing", 15.0)
			if chances >= 100 && chances < 300 then 
				activator:GiveInventoryItem("fish_guppy")
				activator:Notify("You have received 3 guppies from the fishing crate [+15 Fishing XP].")
			end
			if chances >= 300 && chances < 500 then 
				activator:GiveInventoryItem("fish_guppy")
				activator:GiveInventoryItem("fish_guppy")
				activator:Notify("You have received 4 guppies from the fishing crate [+15 Fishing XP].")
			end
			if chances >= 500 && chances < 650 then
				activator:GiveInventoryItem("fish_piranha")
				activator:Notify("You have received 2 guppies and 1 pirahna from the fishing crate [+15 Fishing XP].")
			end
			if chances >= 650 && chances < 750 then
				activator:GiveInventoryItem("fish_piranha")
				activator:GiveInventoryItem("fish_piranha")
				activator:Notify("You have received 2 guppies and 2 pirahnas from the fishing crate [+15 Fishing XP].")
			end
			if chances >= 750 && chances < 825 then
				activator:GiveInventoryItem("fish_carp")
				activator:Notify("You have received 2 guppies and 1 carp from the fishing crate, well done [+15 Fishing XP].")
			end
			if chances >= 825 && chances < 875 then
				activator:GiveInventoryItem("fish_carp")
				activator:GiveInventoryItem("fish_carp")
				activator:Notify("You have received 2 guppies and 2 carp from the fishing crate, well done [+15 Fishing XP].")
			end
			if chances >= 875 && chances < 960  then
				activator:GiveInventoryItem("fish_salmon")
				activator:Notify("You have received 2 guppies and 1 salmon from the fishing crate, very nice [+15 Fishing XP]!")
			end
			if chances >= 960 && chances < 993  then
				activator:GiveInventoryItem("fish_salmon")
				activator:GiveInventoryItem("fish_salmon")
				activator:Notify("You have received 2 guppies and 2 salmon from the fishing crate, very nice [+15 Fishing XP]!")
			end
			if chances >= 993 then
				activator:GiveInventoryItem("fish_marlin")
				activator:Notify("Holy Shit! You have received 2 guppies and 1 MARLIN from the fishing crate, congratulations [+15 Fishing XP]!")
			end
			self:Remove()
		elseif activator:GetSkillLevel("fishing") == 7 or activator:GetSkillLevel("fishing") == 8 or activator:GetSkillLevel("fishing") == 9 then
			activator:GiveInventoryItem("fish_guppy")
			activator:GiveInventoryItem("fish_guppy")
			activator:GiveInventoryItem("fish_guppy")
			activator:AddSkillXP("fishing", 15.0)
			if chances >= 25 && chances < 250 then 
				activator:GiveInventoryItem("fish_guppy")
				activator:Notify("You have received 4 guppies from the fishing crate [+15 Fishing XP].")
			end
			if chances >= 250 && chances < 450 then 
				activator:GiveInventoryItem("fish_guppy")
				activator:GiveInventoryItem("fish_guppy")
				activator:Notify("You have received 5 guppies from the fishing crate [+15 Fishing XP].")
			end
			if chances >= 450 && chances < 575 then
				activator:GiveInventoryItem("fish_piranha")
				activator:Notify("You have received 3 guppies and 1 pirahna from the fishing crate [+15 Fishing XP].")
			end
			if chances >= 575 && chances < 750 then
				activator:GiveInventoryItem("fish_piranha")
				activator:GiveInventoryItem("fish_piranha")
				activator:Notify("You have received 3 guppies and 2 pirahnas from the fishing crate [+15 Fishing XP].")
			end
			if chances >= 750 && chances < 825 then
				activator:GiveInventoryItem("fish_carp")
				activator:Notify("You have received 3 guppies and 1 carp from the fishing crate, well done [+15 Fishing XP].")
			end
			if chances >= 825 && chances < 875 then
				activator:GiveInventoryItem("fish_carp")
				activator:GiveInventoryItem("fish_carp")
				activator:Notify("You have received 3 guppies and 2 carp from the fishing crate, well done [+15 Fishing XP].")
			end
			if chances >= 875 && chances < 960  then
				activator:GiveInventoryItem("fish_salmon")
				activator:Notify("You have received 2 guppies and 1 salmon from the fishing crate, very nice [+15 Fishing XP]!")
			end
			if chances >= 960 && chances < 993  then
				activator:GiveInventoryItem("fish_salmon")
				activator:GiveInventoryItem("fish_salmon")
				activator:Notify("You have received 3 guppies and 2 salmon from the fishing crate, very nice [+15 Fishing XP]!")
			end
			if chances >= 993 then
				activator:GiveInventoryItem("fish_marlin")
				activator:Notify("Holy Shit! You have received 3 guppies and 1 MARLIN from the fishing crate, congratulations [+15 Fishing XP]!")
			end
			self:Remove()
		elseif activator:GetSkillLevel("fishing") == 10 then
			activator:GiveInventoryItem("fish_guppy")
			activator:GiveInventoryItem("fish_guppy")
			activator:GiveInventoryItem("fish_guppy")
			activator:AddSkillXP("fishing", 15.0)
			if chances >= 25 && chances < 250 then 
				activator:GiveInventoryItem("fish_guppy")
				activator:Notify("You have received 4 guppies from the fishing crate [+15 Fishing XP].")
			end
			if chances >= 250 && chances < 450 then 
				activator:GiveInventoryItem("fish_guppy")
				activator:GiveInventoryItem("fish_guppy")
				activator:Notify("You have received 5 guppies from the fishing crate [+15 Fishing XP].")
			end
			if chances >= 450 && chances < 575 then
				activator:GiveInventoryItem("fish_piranha")
				activator:Notify("You have received 3 guppies and 1 pirahna from the fishing crate [+15 Fishing XP].")
			end
			if chances >= 575 && chances < 750 then
				activator:GiveInventoryItem("fish_piranha")
				activator:GiveInventoryItem("fish_piranha")
				activator:Notify("You have received 3 guppies and 2 pirahnas from the fishing crate [+15 Fishing XP].")
			end
			if chances >= 750 && chances < 825 then
				activator:GiveInventoryItem("fish_carp")
				activator:Notify("You have received 3 guppies and 1 carp from the fishing crate, well done [+15 Fishing XP].")
			end
			if chances >= 825 && chances < 875 then
				activator:GiveInventoryItem("fish_carp")
				activator:GiveInventoryItem("fish_carp")
				activator:Notify("You have received 3 guppies and 2 carp from the fishing crate, well done [+15 Fishing XP].")
			end
			if chances >= 875 && chances < 960  then
				activator:GiveInventoryItem("fish_salmon")
				activator:Notify("You have received 2 guppies and 1 salmon from the fishing crate, very nice [+15 Fishing XP]!")
			end
			if chances >= 960 && chances < 990  then
				activator:GiveInventoryItem("fish_salmon")
				activator:GiveInventoryItem("fish_salmon")
				activator:Notify("You have received 3 guppies and 2 salmon from the fishing crate, very nice [+15 Fishing XP]!")
			end
			if chances >= 990 then
				activator:GiveInventoryItem("fish_marlin")
				activator:Notify("Holy Shit! You have received 3 guppies and 1 MARLIN from the fishing crate, congratulations [+15 Fishing XP]!")
			end
			self:Remove()
		else
			activator:Notify("An error has occurred.")
		end
		if chances < 10 then
			activator:GiveInventoryItem("sh_food_limsodapop")
			activator:Notify("You have found a limited edition soda pop #1!")
		end
	else
		activator:Notify("You cannot interact with this object.")	
	end
    return
end