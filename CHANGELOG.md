# Changelog

## Unreleased

- **Show when, per reminder** (new **Reminders** page): **Always** (default), **Only in a group** (party or raid) or **Hide in raid**. While it says no there is no card, no warning, and the buff key skips it. For Weapon poisons, Well-Rested, Well Fed and Camp Benefits. From LibBound 98.

## 0.2.0

- **A second parry right after Riposte shows at once.** When you parry again while Riposte still cools down, the icon used to stay hidden until the cooldown was over, so it came late or not at all. Now it shows grey with the cooldown sweeping over it, and lights up (with the sound, if on) when you can press it. From LibBound 96.
- **Stats beside the character sheet** (new **Stats** page): a panel on the right of the character sheet with the stats your spec gears for (attack power, Agility, crit, hit, expertise). It picks the spec from your talent points; on the page you can pick another, and tick any row on or off. Hit reads `5.0% / 8%`: what you have and the cap, green once you reach it (the caps are settings). The first switch on the page, or `/shadow stats`, turns the whole panel off. From LibBound 94.
- **Your bleeds and Expose Armor on the target, with timers** (**DoTs** page): a bar per debuff. The game draws the timers, so they keep running in dungeon fights where addons can't read the target's debuffs. A debuff you haven't put on shows dim; the last 3 seconds pulse. From LibBound 81-82.
- **No reminders while you're dead.** Cards stay hidden while you're dead or running back as a spirit, and come back once you're alive. From LibBound 67.
- **A shorter Procs page.** **Painted** and **Sound** sit side by side under each ability, with what they do said once below. From LibBound 93.
- **Every mob you DoT, in a frame of its own.** Like DoTimer: a block per mob with a timer per DoT, your target framed, and a mob's raid mark and "focus" next to its name. Where Forever hides which mob is which (dungeons), it follows mobs by their nameplates: turn on enemy nameplates (V). `/shadow dots` says for each DoT cast whether it was listed and why. Move it with the other frames; turn it off on the **DoTs** page. From LibBound 92-93.
- **A right-click doesn't minimize the DoT frames** unless you turn on **Can be minimized** on the **DoTs** page (off by default). From LibBound 93.
- **A tidier DoTs page.** The switch per debuff sits two to a row, only for debuffs you know. From LibBound 93.
- **Options pages fit.** The Camp page's Enchanted Lute switch fits on one line, and the shadow skin's description is no longer cut off on the **Skin** page. From LibBound 93.

## 0.1.5

- **Options look clearer.** A choice with a few short values shows them side by side, a longer list opens as a dropdown. Sliders show their range, and a click on the number lets you type one. **Reset positions** asks for a second click. From LibBound 63-64.
- **Cards that need a click stand out; timers are quieter.** From LibBound 63.
- The minimap button no longer takes the place of EllesmereUI's minimap button collector. From LibBound 65.

## 0.1.4

- **Right-click a card to dismiss it** until it is fixed: it stays away through a fight or a ride, and comes back the next time it is needed. A right-click never casts. From LibBound 62.

## 0.1.3

- The **combo points** frame has its own position now: it shared one with the Camp Benefits card, so moving one moved both. Its place resets once.
- **/shadow procs** prints what the proc watches set up, for bug reports. From LibBound.
- Option descriptions that wrap to a third line no longer run into the switch below. From LibBound.

## 0.1.2

- **Hide buff cards while mounted** and **in cities and inns** (Skin page, General; both off by default): the buff cards and their warnings wait until you get off or leave town. From LibBound.

## 0.1.1

- **Riposte** (new **Procs** page): its icon shows while you can press it after a parry, in combat too, as a painting of crossed daggers on a burst of fire (or the game's icon); dimmed while energy is short. A sound if you like.
- Also from 0.1.1 beta 1 below: **Unlock frames** in the options window steps the window aside while you drag.

## 0.1.1 beta 1

- **Unlock frames** in the options window steps the window aside so you can drag the frames; locking them brings it back. From LibBound.

## 0.1.0

- **Camp Benefits** (Forever's campfire buff, new **Camp** page): a warning before it runs out, and a chat line naming the camp features you ticked that the campfire lacks (Camp Chair, First Aid Kit, Mana Well, ...). From LibBound, the same in every Bound addon.

## 0.1.0 beta 7

- **Lockbox service** (new page in `/shadow`): post your lockbox offer in Trade with one key press or `/shadow announce`, with your Lockpicking skill filled in. When someone asks ("anyone open lockbox?") you hear it and get a chat line with [Invite] and [Whisper]. Optional auto-whisper reply, off by default.
- **Carrot on a Stick** (Extras page, off by default): put it on when you mount, in the trinket slot you pick, and your own trinket back when you get off. Not in instances; in combat it waits until the fight is over. From LibBound, the same as in Lightbound.
- The Extras page is tidier: the Well-Rested and Well Fed switches sit in one row each.

## 0.1.0 beta 6

- Built on the latest LibBound, the shared core of the Bound addons, with its small fixes. Published on CurseForge straight from GitHub now.

## 0.1.0 beta 5

- In the Blizzard and Flat skins the combo points take a plain look: five squares, lit green.
- The options header shows no version number when the addon runs from a git copy.

## 0.1.0 beta 4

- **Combo points glow**: each lit drop has a soft green glow round it.
- **Poison cards** are wider and say just the poison (`Missing: Instant Poison IV`), so the line is no longer cut off. The tooltip says a click applies it.

## 0.1.0 beta 3

- **Fixed**: beta 2 failed to load (`ComboPoints.lua:60: attempt to call a nil value`): the combo point pulse used an animation call Forever doesn't have. The drops now flash a few times at 5 points instead.

## 0.1.0 beta 2

- **Combo point bar**: five drops, one lit for each combo point on your target, shown while you have points or are in combat, with a pulse when you reach 5. Movable and resizable; settings on the new Combo points page.
- The guide has screenshots now.

## 0.1.0 beta 1

- First test build: a poison card for each weapon (click to apply the poison you picked, best rank in your bags), Flash Powder, Blinding Powder and poison stock warnings, the Hearthstone beside the Escape menu, the buff key (applies your poisons), Well-Rested and Well Fed, explanations, movable frames, Shadow, Blizzard and Flat skins. Built on LibBound-1.0.
