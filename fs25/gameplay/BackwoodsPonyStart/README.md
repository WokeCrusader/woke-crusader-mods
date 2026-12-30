# Backwoods Pony Start

[Woke Crusader Mods](../../../README.md) / [Farming Simulator 25](../../README.md) / [Gameplay and shop systems](../README.md)

### [Download WC_FS25_BackwoodsPonyStart.zip](https://github.com/WokeCrusader/woke-crusader-mods/releases/download/fs25-beta-19/WC_FS25_BackwoodsPonyStart.zip) (117 KB)

Version 1.4.0.3, by Big Chowboy. Part of: [1950s farm](../../experiences/1950s.md), [1980s farm](../../experiences/1980s.md), [Everything](../../experiences/all.md).

<img src="img/icon.jpg" width="400" alt="Backwoods Pony Start">

Start a vintage diesel the real way.

One button, Left Alt + Y, turns the start controls on. Then the normal driving keys work the pony motor and the tractor ignores them. Once the diesel runs and the pony is off, the tractor has them back. The next step is always on screen.

Pony motor machines (John Deere 70, 80, 720, 730, R, 820, 830; Caterpillar Diesel Sixty, D2 to D9, DW10, DW20, No. 12):
- Enter: start the pony, press again to shut it off
- W / S: pony throttle
- A / D: starting lever back / forward (pony clutch in / out)
- Space: compression on / off (machines with a separate compression lever)
- R: diesel fuel on / off, once there is oil pressure
- U: pony gear LOW / HIGH (Cats that have it)
- Left Alt + O: from the driver's seat, look at the oil pressure gauge and back

Gasoline start diesels (IH TD-6, TD-9, TD-14A; Farmall MD, 400D, 450D):
- Enter: it starts and runs on gasoline, and drives like any tractor
- Left Alt + Y: switch to diesel once the oil pressure is up. Shut off, it goes back to gasoline for the next start

A gamepad or steering wheel works too: throttle, brake and steering do the same as W, S, A and D.
Works in multiplayer.

## Keys

| Action | Key |
| --- | --- |
| Pony start: start controls on / off | Left Alt + Y |
| Pony start: compression on / off | Space |
| Pony start: diesel fuel on / off | R |
| Pony start: pony gear LOW / HIGH | U |
| Pony start: look at the oil gauge | Left Alt + O |

You can change them in the game's controls menu.

## Also needs

Nothing else.

## Version history

Changelog 1.4.0.3:
- With the game's automatic engine start the screen no longer asks for the pony controls, also for players on a server
- The key now reads "Turn on pony controls", and the long lines fit

Changelog 1.4.0.2:
- The start panel looks like the game's own HUD: same colors, transparency, lettering, key boxes and size setting

Changelog 1.4.0.1:
- Fixed: with the game's automatic engine start, or an AI helper, a tractor with its own pony tank never started (script error)
- The screen says what to do when a flooded engine turns too slowly to clear

Changelog 1.4.0.0:
- The panel shows pony RPM and oil pressure as round gauges, like Iron & Oil. Red on the dial means not enough yet
- German texts for the panel, the help box and the key settings
- One line in log.txt says when a tractor drives after its start, so a test is easy to check

Changelog 1.3.2.1:
- Finds our other mods with and without WC_ in front of their names

Changelog 1.3.2.0:
- The tractor keeps its own keys the whole time, so it always drives and shuts off after a start
- Diesel Farmalls and other gas-start diesels: no panel any more. They start on gasoline as usual and drive; Left Alt+Y switches to diesel
- Left on gasoline, they keep running, unless the tractor has a gasoline start tank of its own
- The oil gauge view stands still

Changelog 1.3.1.0:
- The tractor's own controls come back by themselves once the diesel runs and the pony is shut off
- Pressing accelerate or brake again, or the engine start key, ends the start at once: it drives or shuts off like any tractor

Changelog 1.3.0.0:
- Start panel while the start controls are on: pony RPM, and throttle, lever, compression, oil pressure, warm-up turns, flood risk and pony gas in percent, with the next step on top
- Left Alt + O moves the view from the driver's seat to the oil pressure gauge, and back
- The tractor's electric starter is no longer heard when the pony has started the diesel
- The driver's hand can go to the starting lever, on tractors set up for it

Changelog 1.2.0.0:
- New start controls: one button on, normal keys work the pony, same button off. The old key combinations are gone
- Fixed: W did not reach the diesel's fuel while the engine was off. The fuel now has its own key, R
- The pony throttle works on every pony machine
- Gasoline start: lighter sound on gasoline, a puff of smoke when it changes to diesel, it only turns over when started on DIESEL, and it stumbles and stops when left on gasoline too long
- Gasoline start works with the automatic engine start and with AI helpers

Changelog 1.1.1.0 (after the first game test on the John Deere 70 Diesel):
- A flooded diesel clears in about 5 seconds: fuel off and keep turning it, at any lever position. A bar shows how far along it is
- Diesel fuel is always shown as ON or OFF. W and S still work it, and it now has its own key in the help box: Left Alt + M
- Revving the pony (Left Ctrl + W) no longer opens the diesel's fuel by accident
- The next step is always on screen, also after a stall: the pony only starts with the lever at neutral, and it says so
- If something else keeps the diesel from starting (empty tank, broken part), that reason is shown
- Shorter waits: oil pressure in about 3 seconds, fewer turns before fuel
- The diesel turns over in strokes you can see and hear, slower against compression

Changelog 1.1.0.0:
- John Deere 70 Diesel: the one starting lever moves only while its key is held, never by itself: R pushes it forward (compression on, then neutral), Left Alt + R pulls it back (clutch in, compression off). An on-screen line shows how far back it is and whether compression is ON, PART or OFF
- John Deere 70 Diesel: turn the diesel a few times without compression and a few with it before giving fuel
- John Deere 70 Diesel: fuel given too early can flood it, and the more fuel too early, the likelier. Flooded, it won't fire. Clear it with the fuel shut off (S): spin it decompressed on the pony, or give it a bunch of turns on compression while white smoke pours out and thins as it dries. A wet start catches with white smoke
- Automatic engine start (game setting) and AI helpers: the script plays the whole start itself (pony on and revved, lever back, turn over, compression, fuel, lever to neutral, pony off about 4 s after the diesel fires). With automatic start off, you start by hand as before; Left Alt + Y stops an automatic start
- Smoke: an empty smoke point in the model gets the game's own exhaust effect: thin gray from the pony, black when it lugs, white from a wet diesel (thicker the wetter)
- Pony throttle (Left Ctrl + W / Left Ctrl + S) and bog-down, on the John Deere 70 and the Caterpillar Diesel Sixty: load the pony before it's revved and it lugs; on compression it stalls; take the compression fully off and rev it to recover

Changelog 1.0.1.0:
- Caterpillar Diesel Sixty: the pony clutch moves only while R is held (about 3 s end to end) and bites gradually
- Help lines shortened to fit the screen; the readout shows whether the pony is running
- Pony fuel off moved from K to Left Alt + Y (K is the front loader / blade tool key); pony and compression keys shown in the help box

Changelog 1.0.0.0 (first release):
- Caterpillar Diesel Sixty preset: hand-cranked pony, compression release, over-centre clutch
- Hand-crank pony starter: one swing per press of the engine start key
- Optional pony fuel step: the first press opens the pony fuel, the next presses start it
- Decompression key moved from J to Left Alt + J (J is the front loader / blade key)

Development builds 0.2:
- One script for every machine, set up by presets: John Deere one- and two-lever ponies, Caterpillar ponies (rope or electric, LOW/HIGH pony gear), IH and Farmall gasoline start
- Parts not yet in a model are skipped; levers can swing either way; a part can go back to the tractor's own animation once the diesel runs
- Warning when another start script is on the same vehicle

## Known issues

None that we know of. Found one? [Tell us](https://github.com/WokeCrusader/woke-crusader-mods/issues).

## Model files (i3d)

This mod has no model of its own.

## Install

Put `WC_FS25_BackwoodsPonyStart.zip` in your mods folder without unzipping it. [How to install](../../README.md#install)

Checksum (SHA-256): `23b5396128562e3ee6682abb57e6b9210746f6b26b07dfb0f46c5c3e84abb0d6`
