--@moods: usable nopower unknown cooldown options painted plain unlock
-- Riposte (Procs.lua, LibBound ReactiveWatch): shown while the game says it can be used
local T = dofile(wb.dir .. "/tests/_rogue.lua")
local m = wb.mood
T.rogue({})
if m ~= "unknown" then wb.state.spells[14251] = "Riposte" end
wb.login()
local answer = { usable = false, noPower = false }
local asked
wb.G.C_Spell.IsSpellUsable = function(id) asked = id; return answer.usable, answer.noPower end
wb.fire("SPELL_UPDATE_USABLE")
wb.advance(2)
local ns = wb.ns
local name = "ShadowboundRiposteReact"
wb.check(not wb.shown(name), "nothing to press yet: hidden")
local function light(u, n) answer.usable, answer.noPower = u, n; wb.fire("SPELL_UPDATE_USABLE"); wb.advance(0.1) end
if m == "usable" then
	light(true, false)
	wb.check(wb.shown(name), "after a parry: shown")
	wb.expect("Riposte is asked", asked, 14251)
	light(false, false)
	wb.check(not wb.shown(name), "window over: hidden")
elseif m == "nopower" then
	light(false, true)
	wb.check(wb.shown(name) and not ns.reactiveWatches[1].border:IsShown(), "energy short: shown, dimmed")
elseif m == "unknown" then
	light(true, false)
	wb.check(not wb.shown(name), "no talent: hidden")
elseif m == "cooldown" then
	light(true, false)
	wb.fire("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-1", 14251)
	wb.advance(0.1)
	-- usable still (a second parry): shown on the still with the cooldown on it, lit when it is over
	local w = ns.reactiveWatches[1]
	wb.check(wb.shown(name), "just cast and usable still: shown")
	wb.check(not w.loop:IsPlaying() and w.sweep:IsShown(), "but cooling: the still, with the cooldown on it")
	wb.advance(6.2)
	wb.check(wb.shown(name) and w.loop:IsPlaying() and not w.sweep:IsShown(), "cooldown over and still usable: lit again")
	-- a cast that used the parry up hides it, cooldown or not
	wb.fire("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-2", 14251)
	light(false, false)
	wb.check(not wb.shown(name), "cast, no parry left: hidden")
elseif m == "painted" then
	local w = ns.reactiveWatches[1]
	light(true, false)
	wb.check(w.painted:IsShown() and not w.classic:IsShown(), "painted by default")
	wb.expect("on the sheet while it plays", w.paintTex:GetTexture(), ns.MEDIA .. "RiposteLoop")
	light(false, false)
	wb.expect("back on the still", w.paintTex:GetTexture(), ns.MEDIA .. "Riposte")
elseif m == "plain" then
	ns.db.riposteReactArt = false
	light(true, false)
	local w = ns.reactiveWatches[1]
	wb.check(w.classic:IsShown() and not w.painted:IsShown(), "Painted off: the game's icon")
elseif m == "unlock" then
	wb.slash("/shadow unlock"); wb.advance(0.1)
	wb.check(wb.shown(name), "unlocked: shown to place it")
	wb.expect("the still, not the sheet", ns.reactiveWatches[1].paintTex:GetTexture(), ns.MEDIA .. "Riposte")
elseif m == "options" then
	wb.slash("/shadow")
	for i, p in ipairs(ns.optionsState.pages) do if p.title == "Procs" then ns.optionsState.Select(i) end end
	local found = {}
	for _, f in ipairs(wb.frames()) do
		for _, r in ipairs(f.__regions or {}) do
			if r.__text and r:IsVisible() then found[r.__text] = true end
		end
	end
	wb.check(found["Show Riposte"] and found["Sound when Riposte is ready"] and found["Painted Riposte"], "the Procs page has its switches")
end
