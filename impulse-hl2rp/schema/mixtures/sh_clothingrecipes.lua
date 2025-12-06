-- Figured this could all be done in a single file,
-- Good optimization measure, do all recipes based on item types in a single file
-- Note to self: try with items

local MIX_GreenBeanie = {}

MIX_GreenBeanie.Class = "beanie1"

MIX_GreenBeanie.Level = 1
MIX_GreenBeanie.Bench = "clothing"

MIX_GreenBeanie.Output = "clo_beanie1"
MIX_GreenBeanie.Input = {
	["util_cloth"] = {take = 2}
}

impulse.RegisterMixture(MIX_GreenBeanie)



local MIX_BlueBeanie = {}

MIX_BlueBeanie.Class = "beanie2"

MIX_BlueBeanie.Level = 1
MIX_BlueBeanie.Bench = "clothing"

MIX_BlueBeanie.Output = "clo_beanie2"
MIX_BlueBeanie.Input = {
	["util_cloth"] = {take = 2}
}

impulse.RegisterMixture(MIX_BlueBeanie)



local MIX_glasses = {}

MIX_glasses.Class = "glasses"

MIX_glasses.Level = 1
MIX_glasses.Bench = "clothing"

MIX_glasses.Output = "clo_glasses"
MIX_glasses.Input = {
	["util_plastic"] = {take = 3}
}

impulse.RegisterMixture(MIX_glasses)



local MIX_glove1 = {}

MIX_glove1.Class = "glove1"

MIX_glove1.Level = 4
MIX_glove1.Bench = "clothing"

MIX_glove1.Output = "clo_gloves1"
MIX_glove1.Input = {
	["util_cloth"] = {take = 1}
}

impulse.RegisterMixture(MIX_glove1)



local MIX_glove2 = {}

MIX_glove2.Class = "glove2"

MIX_glove2.Level = 4
MIX_glove2.Bench = "clothing"

MIX_glove2.Output = "clo_gloves2"
MIX_glove2.Input = {
	["util_cloth"] = {take = 1}
}

impulse.RegisterMixture(MIX_glove2)



local MIX_pants1 = {}

MIX_pants1.Class = "pants1"

MIX_pants1.Level = 2
MIX_pants1.Bench = "clothing"

MIX_pants1.Output = "clo_pants1"
MIX_pants1.Input = {
	["util_cloth"] = {take = 6}
}

impulse.RegisterMixture(MIX_pants1)



local MIX_pants2 = {}

MIX_pants2.Class = "pants2"

MIX_pants2.Level = 2
MIX_pants2.Bench = "clothing"

MIX_pants2.Output = "clo_pants2"
MIX_pants2.Input = {
	["util_cloth"] = {take = 6}
}

impulse.RegisterMixture(MIX_pants2)



local MIX_pants3 = {}

MIX_pants3.Class = "pants3"

MIX_pants3.Level = 2
MIX_pants3.Bench = "clothing"

MIX_pants3.Output = "clo_pants3"
MIX_pants3.Input = {
	["util_cloth"] = {take = 6}
}

impulse.RegisterMixture(MIX_pants3)



local MIX_pants4 = {}

MIX_pants4.Class = "pants4"

MIX_pants4.Level = 3
MIX_pants4.Bench = "clothing"

MIX_pants4.Output = "clo_pants4"
MIX_pants4.Input = {
	["util_cloth"] = {take = 6},
	["util_fabric"] = {take = 2}
}

impulse.RegisterMixture(MIX_pants4)



local MIX_pants5 = {}

MIX_pants5.Class = "pants5"

MIX_pants5.Level = 3
MIX_pants5.Bench = "clothing"

MIX_pants5.Output = "clo_pants5"
MIX_pants5.Input = {
	["util_cloth"] = {take = 6},
	["util_fabric"] = {take = 2}
}

impulse.RegisterMixture(MIX_pants5)



local MIX_pants6 = {}

MIX_pants6.Class = "pants6"

MIX_pants6.Level = 2
MIX_pants6.Bench = "clothing"

MIX_pants6.Output = "clo_pants6"
MIX_pants6.Input = {
	["util_fabric"] = {take = 6}
}

impulse.RegisterMixture(MIX_pants6)



local MIX_shirt1 = {}

MIX_shirt1.Class = "shirt1"

MIX_shirt1.Level = 3
MIX_shirt1.Bench = "clothing"

MIX_shirt1.Output = "clo_shirt1"
MIX_shirt1.Input = {
	["util_cloth"] = {take = 8}
}

impulse.RegisterMixture(MIX_shirt1)



local MIX_shirt2 = {}

MIX_shirt2.Class = "shirt2"

MIX_shirt2.Level = 3
MIX_shirt2.Bench = "clothing"

MIX_shirt2.Output = "clo_shirt2"
MIX_shirt2.Input = {
	["util_cloth"] = {take = 8}
}

impulse.RegisterMixture(MIX_shirt2)



local MIX_shirt3 = {}

MIX_shirt3.Class = "shirt3"

MIX_shirt3.Level = 3
MIX_shirt3.Bench = "clothing"

MIX_shirt3.Output = "clo_shirt3"
MIX_shirt3.Input = {
	["util_cloth"] = {take = 8}
}

impulse.RegisterMixture(MIX_shirt3)



-- This recipe makes the medical CWU shirt, I've taken the liberty of disabling it
-- I don't see any reason citizens should have Medic jackets
--local MIX_shirt4 = {}

--MIX_shirt4.Class = "shirt4"

--MIX_shirt4.Level = 1
--MIX_shirt4.Bench = "clothing"

--MIX_shirt4.Output = "clo_shirt4"
--MIX_shirt4.Input = {
--	["util_cloth"] = {take = 1}
--}

--impulse.RegisterMixture(MIX_shirt4)



local MIX_shirt5 = {}

MIX_shirt5.Class = "shirt5"

MIX_shirt5.Level = 4
MIX_shirt5.Bench = "clothing"

MIX_shirt5.Output = "clo_shirt5"
MIX_shirt5.Input = {
	["util_fabric"] = {take = 8}
}

impulse.RegisterMixture(MIX_shirt5)



local MIX_shirt6 = {}

MIX_shirt6.Class = "shirt6"

MIX_shirt6.Level = 4
MIX_shirt6.Bench = "clothing"

MIX_shirt6.Output = "clo_shirt6"
MIX_shirt6.Input = {
	["util_fabric"] = {take = 8}
}

impulse.RegisterMixture(MIX_shirt6)



local MIX_shirt7 = {}

MIX_shirt7.Class = "shirt7"

MIX_shirt7.Level = 6
MIX_shirt7.Bench = "clothing"

MIX_shirt7.Output = "clo_shirt7"
MIX_shirt7.Input = {
	["util_fabric"] = {take = 8}
}

impulse.RegisterMixture(MIX_shirt7)



local MIX_shirt8 = {}

MIX_shirt8.Class = "shirt8"

MIX_shirt8.Level = 6
MIX_shirt8.Bench = "clothing"

MIX_shirt8.Output = "clo_shirt8"
MIX_shirt8.Input = {
	["util_fabric"] = {take = 8}
}

impulse.RegisterMixture(MIX_shirt8)



local MIX_shirt9 = {}

MIX_shirt9.Class = "shirt9"

MIX_shirt9.Level = 6
MIX_shirt9.Bench = "clothing"

MIX_shirt9.Output = "clo_shirt9"
MIX_shirt9.Input = {
	["util_fabric"] = {take = 8}
}

impulse.RegisterMixture(MIX_shirt9)