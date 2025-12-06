local MIX = {}

MIX.Class = "wepdb"

MIX.Level = 4
MIX.Bench = "weapon"

MIX.Output = "wep_doublebarrel"
MIX.Input = {
	["util_pipe"] = {take = 2},
	["util_glue"] = {take = 2},
	["util_wood"] = {take = 1},
	["util_refinedmetalplate"] = {take = 3}
}

impulse.RegisterMixture(MIX)
