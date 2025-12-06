
-- Server side functionality.
do
	local function ValidateStats(t)
		if not istable(t) then
			return false
		end
		for stat, val in pairs(t) do
			
			local hasSet = isfunction(meta["Set" .. stat])
			local hasGet = isfunction(meta["Get" .. stat])
			
			if (not hasSet) or (not hasGet) then
				return false
			end
		end
		return true
	end
	
	local function SetStats(target,t)
		for stat, val in pairs(t) do
			-- We save the original stat to restore it later.
			local v = target["Get" .. stat] or target[stat]
			target["EFF_SAVE_" .. stat] = target["EFF_SAVE_" .. stat] or v(target)
			target["Set" .. stat](target,val)
		end
	end
	
	local function RestoreOriginal(target, effectData)
		for stat, val in pairs(effectData) do
			-- We save the original stat to restore it later.
			target["Set" .. stat](target, target["EFF_SAVE_" .. stat] or 100)
		end
	end
	
	function impulse.Effects.Apply(target, effect)
		local effectData = impulse.Effects.Data[effect]
		if not (effectData and istable(effectData)) then
			return false
		end
		if ValidateStats(effectData.stats) then
			return false
		end
		SetStats(target, effectData.stats)
		
		local iStack = target:GetSyncVar(SYNC_EFFECT, {})
		iStack = table.ForceInsert(iStack, effect)
		target:SetLocalSyncVar(SYNC_EFFECT, iStack, true)

		net.Start("impulseEffectsUpdateEffects")
		net.Send(target)
	end
	
	function meta:ApplyEffect(effect)
		impulse.Effects.Apply(self, effect)
	end
	
	function impulse.Effects.Revoke(target, effect)
		local effectData = impulse.Effects.Data[effect]
		if not (effectData and istable(effectData)) then
			return false
		end
		if ValidateStats(effectData.stats) then
			return false
		end
		RestoreOriginal(target, effectData.stats)

		local iStack = target:GetSyncVar(SYNC_EFFECT) or {}
		print(iStack)
		table.RemoveByValue(iStack, effect)
		target:SetLocalSyncVar(SYNC_EFFECT, iStack, true)

		net.Start("impulseEffectsUpdateEffects")
		net.Send(target)
	end
	
	function meta:RevokeEffect(effect)
		impulse.Effects.Revoke(self, effect)
	end
end
