# Shadowbound: code map

Made by LibBound's `tools/codemap.py`; don't edit. Refresh: `python3 ../LibBound/tools/codemap.py`. Functions other files can call, with their line; names built at run time are not in it.

## Files (load order)

### Core.lua (44 lines)

Shadowbound: the Rogue addon of the Bound family, built on LibBound-1.0 (the shared core)

### Skin.lua (87 lines)

Shadowbound's look, "Shadow": near-black panels with a deep purple edge and teal light, a drifting smoke layer, small blades in the corners, a...

### Help.lua (12 lines)

Every plain-word explanation in one place (tooltips show them while "Explain things" is on)

### Poisons.lua (150 lines)

Poison cards, one per hand: the weapon has no poison (or other temporary enchant), or it runs out soon

- Poisons.lua:32 `ns.PoisonName(kind, rank)`
- Poisons.lua:38 `ns.BestPoison(kind)`
- Poisons.lua:48 `ns.CarriesPoison()`
- Poisons.lua:57 `ns.PoisonKind(hand)`
- Poisons.lua:67 `ns.HasWeapon(slot)`
- Poisons.lua:77 `ns.PoisonLeft(slot)`
- Events: BAG_UPDATE_DELAYED, PLAYER_ENTERING_WORLD, PLAYER_EQUIPMENT_CHANGED, PLAYER_REGEN_DISABLED, PLAYER_REGEN_ENABLED, UNIT_INVENTORY_CHANGED

### Reagents.lua (69 lines)

One reagent card

- Reagents.lua:14 `ns.LowReagents()`
- Events: BAG_UPDATE_DELAYED, PLAYER_ENTERING_WORLD, PLAYER_EQUIPMENT_CHANGED, PLAYER_REGEN_DISABLED, PLAYER_REGEN_ENABLED, SPELLS_CHANGED

### Service.lua (36 lines)

The lockbox service (LibBound Service.lua): announce lockbox opening in Trade with your Lockpicking skill, and an alert with [Invite]/[Whisper]...

- Service.lua:11 `ns.LockpickingSkill()`

### Procs.lua (14 lines)

Abilities that light up when you can use them, in combat too (LibBound ReactiveWatch: the game says whether a spell is usable without hiding it)

### Dots.lua (12 lines)

Your bleeds and Expose Armor on your target, with the time left drawn by the game (LibBound DotWatch)

### Stats.lua (12 lines)

The stats a rogue gears for, per spec, for the panel beside the character sheet (LibBound Stats). tree: the talent tree in the game's order; the...

### Options.lua (47 lines)

Shadowbound's option pages; LibBound adds Extras and Skin, and builds the window

- Options pages: Poisons (:7), Reagents (:26), Travel (:37)

## Slash commands

- `/shadow`, `/shadowbound`, with LibBound's sub-commands (its own code map).

## Saved settings (ShadowboundDB)

Defaults: blinding, blindingLow, flash, flashLow, mainChoice, mainPoison, mhPoint, offChoice, offPoison, ohPoint, poisonLow, poisonMinutes, poisonStock, rgPoint, skin, travel, wfPoint, wrPoint.

Read or written without a default of its own: serviceSkill.

## LibBound parts used

- Core.lua: `LibBound.NewAddon`, `ns.ApplyPoint`, `ns.BestRank`, `ns.CastOverlay`, `ns.InCombat`, `ns.IsSecret`, `ns.MEDIA`, `ns.MakeMovable`, `ns.Refresh`, `ns.db`, `ns.disabled`, `ns.modules`, `ns.optionPages`, `ns.unlocked`
- Skin.lua: `LibBound.FONTS`, `LibBound.InstallSkin`, `LibBound.STOCK_TEX`
- Card.lua: `ns.MakeCard`
- Options.lua: `LibBound.InstallOptions`
- Reminders.lua: `ns.AddReminder`, `ns.ShowWhen`
- Minimap.lua: `LibBound.InstallMinimap`
- ComboBar.lua: `LibBound.InstallComboBar`
- Service.lua: `LibBound.InstallService`, `ns.ServicePage`
- ReactiveWatch.lua: `LibBound.InstallReactiveWatch`
- DotWatch.lua: `LibBound.InstallDotWatch`
- Stats.lua: `ns.StatPresets`
- BuffTimer.lua: `LibBound.FormatTime`, `LibBound.InstallBuffTimers`
