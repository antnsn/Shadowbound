-- Abilities that light up when you can use them, in combat too (LibBound ReactiveWatch: the game
-- says whether a spell is usable without hiding it). Riposte after you parry.
local _, ns = ...
if ns.disabled then return end
local Bound = LibStub("LibBound-1.0")

Bound.InstallReactiveWatch(ns, {
	{ key = "riposte", ranks = ns.DATA.riposte, name = "Riposte", cooldown = 6,
		icon = "Interface\\Icons\\Ability_Warrior_Challange",
		explain = "After you parry, Riposte (talent) can be used for a few seconds. The icon shows while you can press it, dimmed while energy is short.",
		point = { "CENTER", "UIParent", "CENTER", 0, -170 } },
})
