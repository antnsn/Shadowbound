-- The stats a rogue gears for, per spec, for the panel beside the character sheet (LibBound Stats).
-- tree: the talent tree in the game's order; the tree with the most points picks the preset, the
-- Stats options page can pick another and tick rows on or off. Row ids: lib.STAT_ROWS in LibBound.
local _, ns = ...
if ns.disabled then return end

local function Rows() return { "ap", "agi", "crit", "hit", "expertise" } end
ns.StatPresets({
	{ key = "assassination", name = "Assassination", tree = 1, rows = Rows() },
	{ key = "combat", name = "Combat", tree = 2, default = true, rows = Rows() },
	{ key = "subtlety", name = "Subtlety", tree = 3, rows = Rows() },
})
