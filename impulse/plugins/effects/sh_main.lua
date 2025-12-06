impulse.Effects = impulse.Effects or {}
impulse.Effects.Data = impulse.Effects.Data or {}

do
	local uid = 0

	function impulse.Effects.Define(effectData)
		uid = uid + 1
		impulse.Effects.Data[uid + 0] = effectData
		return (uid + 0)
	end
end


EFFECT_BLEEDING = impulse.Effects.Define({
	name = "Bleeding",
	icon = Material("impulse/icons/droplet-256.png"),
	color = Color(255,0,0),
	highlightColor = Color(255, 60, 0),
	stats = {["MaxHealth"] = 100}
})

EFFECT_BROKEN_LEGS = impulse.Effects.Define({
	name = "Broken Legs",
	icon = Material("impulse/icons/droplet-256.png"),
	color = Color(255,0,0),
	highlightColor = Color(255, 60, 0),
	stats = {} -- This is handled by the broken leg system already! :D
})
