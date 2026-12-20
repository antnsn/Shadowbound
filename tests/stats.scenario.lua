--@moods: presets off
-- the stats panel beside the character sheet (LibBound Stats, tests/stats.lua): each spec shows
-- its rows in order and is never empty, rows are switched on the Stats page, hit reads "x% / cap",
-- the master switch turns it all off, and the text stays inside the box
local T = dofile(wb.dir .. "/tests/_rogue.lua")
T.rogue({ 1856 })
if wb.mood == "off" then
	wb.login({ saved = { ShadowboundDB = { stats = false } } })
	wb.advance(7)
	local S = dofile(wb.dir .. "/Libs/LibBound/tests/stats.lua")
	S.Off(wb.ns)
else
	wb.login()
	wb.advance(7)
	local S = dofile(wb.dir .. "/Libs/LibBound/tests/stats.lua")
	S.Fake()
	local rows = { "ap", "agi", "crit", "hit", "expertise" }
	S.Run(wb.ns, {
		{ trees = { 0, 0, 0 }, name = "Combat", rows = rows }, -- no talent point yet
		{ trees = { 31, 0, 20 }, name = "Assassination", rows = rows },
		{ trees = { 20, 31, 0 }, name = "Combat", rows = rows },
		{ trees = { 5, 10, 36 }, name = "Subtlety", rows = rows },
	})
end
