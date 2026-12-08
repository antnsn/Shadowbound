---
title: Frames and minimap
parent: Features
nav_order: 8
description: Moving and resizing every frame, the grid, and the minimap button.
---

# Frames and minimap

Put every Shadowbound frame exactly where you want it, and open the options from the minimap.

## What it does

### Moving and resizing frames

![Unlocked frames with the grid]({{ '/screenshots/frames-unlocked.png' | relative_url }})

- Shadowbound has five frames: the two [poison cards](poisons.html) (main hand and off hand), the [reagents card](reagents.html), and the [Well-Rested and Well Fed](well-rested-and-well-fed.html) cards.
- Unlocking shows **every** frame, with sample content, so you can place frames that are normally hidden.
- Drag a frame to move it. Frames snap to a grid around the center of your screen. Hold **Shift** while dragging to place a frame freely.
- Scroll the **mouse wheel** over a frame to make it bigger or smaller (50% to 250%).
- While unlocked, a small bar at the top of the screen sets the grid size (**-** and **+**, or the mouse wheel; hold Shift for 1 pixel steps), turns **Snap** on or off, and has a **Lock** button.
- **Reset positions** puts every frame back in its default place and size. It asks for a second click first, so a stray click changes nothing.
- While you're dead or a ghost, every card stays hidden; they come back once you're alive.

### Minimap button and addon menu

| Click | Does |
| --- | --- |
| Left-click | Opens the options (`/shadow`). |
| Shift-click or middle-click | Unlocks the frames (and locks them again). |
| Drag | Moves the button around the minimap. |

Minimap addons such as EllesmereUI, SexyMap, ElvUI, MinimapButtonBag and broker bars can collect the button like any other. Where the game has an addon menu (the puzzle-piece button), Shadowbound is listed there too, with the same clicks. The game's **Settings > AddOns** list also has a Shadowbound entry with an **Open options** button. The button joins the minimap only after you log in, so EllesmereUI's button collector keeps its place even when this is the only other addon with a button.

### Options window and cards

- A choice with a few short values shows them all side by side: click one to pick it. A longer list opens as a dropdown. Right-click steps back, the mouse wheel steps through.
- A slider shows its range next to its name. Click the number to type a value.
- Cards that ask you to do something have a bright edge and title; timers that only count down are quieter, and turn bright when they run out.

## How to use it

1. Type `/shadow unlock`, Shift-click the minimap button, or click **Unlock frames** at the bottom of the `/shadow` window. The window steps aside while you drag and comes back when you lock.
2. Drag frames into place. Scroll on a frame to resize it.
3. Click **Lock** on the bar at the top, or type `/shadow lock`.
4. Made a mess? `/shadow reset` (or **Reset positions** in `/shadow`) puts everything back.

## Settings

In `/shadow`, page **Skin**, section **General**:

| Setting | Default | What it does |
| --- | --- | --- |
| Minimap button (left-click options, shift-click unlock) | On | Shows or hides the minimap button. Also `/shadow minimap`. |

The grid has no options page. Change it on the bar shown while frames are unlocked, or with `/shadow grid`:

| Command | Does |
| --- | --- |
| `/shadow grid` | Turns snapping on or off (on by default). |
| `/shadow grid 30` | Sets the grid size (4 to 100, default 20) and turns snapping on. |

## Good to know

**Not in combat.**
Unlocking, locking, moving, resizing and resetting frames all wait until you leave combat.

**Closing the options window** locks the frames again, but only if you unlocked them with the options' own button. Frames unlocked with `/shadow unlock` stay unlocked until you lock them.

**The options window** is moved by dragging its title bar, not with unlock. The [travel panel](travel.html) always sits beside the game menu.
