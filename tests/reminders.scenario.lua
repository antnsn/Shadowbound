--@moods: poison page
-- "Show when" per reminder (LibBound 98): Always, Only in a group, Hide in raid. It gates the card, its
-- warning and what the buff key casts; the Reminders page has a row per reminder.
local T = dofile(wb.dir .. "/tests/_rogue.lua")
local R = dofile(wb.dir .. "/Libs/LibBound/tests/reminders.lua")
local m = wb.mood
T.rogue({})
wb.state.bags[6947] = 4 -- Instant Poison
wb.login()
local ns = wb.ns
wb.advance(7)
if m == "poison" then
	R.Card(ns, "poison", "ShadowboundMainHandFrame", { spell = "/use item:6947", key = "ShadowboundBuffKey", fight = false })
	ns.db.poisonWhen = "noraid"
	R.Go("raid")
	wb.expect("the off hand follows the same choice", wb.shown("ShadowboundOffHandFrame"), false)
elseif m == "page" then
	R.Rows(ns, { "Weapon poisons", "Well-Rested", "Well Fed", "Camp Benefits" })
end
