-- Your bleeds and Expose Armor on your target, with the time left drawn by the game (LibBound DotWatch).
-- Spell IDs and durations are Classic values, placeholders until checked in game (bead); every known
-- rank is also found by name in your spellbook. Rupture lasts longer with more combo points: the longest is listed.
local _, ns = ...
if ns.disabled then return end
local Bound = LibStub("LibBound-1.0")

Bound.InstallDotWatch(ns, {
	{ key = "rupture", name = "Rupture", icon = 132302, duration = 16, ids = { 1943, 8639, 8640, 11273, 11274, 11275 } },
	{ key = "garrote", name = "Garrote", icon = 132297, duration = 18, ids = { 703, 8631, 8632, 8633, 11289, 11290 } },
	{ key = "expose", name = "Expose Armor", icon = 132354, duration = 30, ids = { 8647, 8649, 8650, 11197, 11198 } },
})
