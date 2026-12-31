# Iron & Oil

[Woke Crusader Mods](../../../README.md) / [Farming Simulator 25](../../README.md) / [Gameplay and shop systems](../README.md)

### [Download WC_FS25_BackwoodsIronOil.zip](https://github.com/WokeCrusader/woke-crusader-mods/releases/download/fs25-beta-27/WC_FS25_BackwoodsIronOil.zip) (68 MB)

Version 1.14.0.0, by Big Chowboy. Part of: [1950s farm](../../experiences/1950s.md), [1980s farm](../../experiences/1980s.md), [Everything](../../experiences/all.md).

![Backwoods Workbench, front left](img/workbench_big.jpg)

Phase 2. Your machines wear, age and break, and you fix them yourself.

- Every engine part has its own life, age and history. Oil, belts, hoses and seals get old even when the machine only stands.
- Lugging, over-revving, driving it cold or hot, and crashing do real damage. Normal field work does not.
- The workbench goes into any building. Pick the jobs, pick the parts from cheap import to premium, and the clock moves on by the hours the work takes.
- Left Alt + V looks a machine over. A toolbox finds more, but it can miss something. Paint tells you nothing.
- Stand at the hood with the engine off for oil, water, air cleaner, greasing, tune-up, belts and hoses. Left Alt + H picks the job.
- Trucks have real weight ratings. Load or pull more than that and springs, axles, brakes, clutch, transmission, driveshaft, tires and frame wear faster. Far over the rating something can snap.
- Old tractors can have calcium chloride in the rear tires. It adds weight, and once it leaks it rots the rims until the tire goes flat. Stand at a low tire with the engine off to add air.
- The parts counter sells oil, filters, wiper blades, batteries and spark plugs for trucks and cars, once you have answered every question about them.
- Three presets: Easy, Realistic and Masochist, and every setting can be changed in the menu.
- Repairs run on the clock. The add-on Iron & Oil Mechanic lets you do them with your own hands.

Engine data so far: Diamond T 201 with a Hercules engine. Allis-Chalmers WD and WD45, Massey Ferguson 65, John Deere 40 to 830, Farmall Cub to 450 and the M family, Caterpillar Sixty and Waterloo Boy with every engine, and the Woke Crusader tractors, crawlers, combines and construction machines. Every other machine that burns fuel gets an engine worked out from its own data. Implements can be looked over and repaired at the workbench.
Don't run it together with Backwoods Breakdowns. This mod replaces it.

Console (host or single player): ioTest, ioInfo, ioPreset, ioSet, ioPart, ioTemp, ioRecord, ioHit, ioFast, ioMonths, ioPeak, ioClock, ioRim, ioItem, ioLoad, ioBreak, ioMenu

## In the shop

| Picture | Name | Price |
| --- | --- | --- |
| <a href="img/workbench_big.jpg"><img src="img/workbench_small.jpg" width="140" alt=""></a> | Backwoods Workbench | 2,500 |
| <a href="img/counter_big.jpg"><img src="img/counter_small.jpg" width="140" alt=""></a> | Backwoods Parts Counter | 1,500 |
| <a href="img/compressor_big.jpg"><img src="img/compressor_small.jpg" width="140" alt=""></a> | Air compressor | 700 |
| <a href="img/hoist_big.jpg"><img src="img/hoist_small.jpg" width="140" alt=""></a> | Engine hoist | 450 |
| <a href="img/press_big.jpg"><img src="img/press_small.jpg" width="140" alt=""></a> | Shop press | 600 |
| <a href="img/welder_big.jpg"><img src="img/welder_small.jpg" width="140" alt=""></a> | Welder | 900 |
| <a href="img/tireMachine_big.jpg"><img src="img/tireMachine_small.jpg" width="140" alt=""></a> | Tire machine | 2,200 |
| <a href="img/splitStand_big.jpg"><img src="img/splitStand_small.jpg" width="140" alt=""></a> | Splitting stands | 1,200 |
| <a href="img/crane_big.jpg"><img src="img/crane_small.jpg" width="140" alt=""></a> | Overhead crane | 6,500 |
| <a href="img/computer_big.jpg"><img src="img/computer_small.jpg" width="140" alt=""></a> | Diagnostic computer | 1,800 |

Prices are in the game's own currency, before the Era Pricing mod changes them.

## More pictures

![Backwoods Parts Counter, front left](img/counter_big.jpg)

![Air compressor, front left](img/compressor_big.jpg)

![Engine hoist, front left](img/hoist_big.jpg)

![Shop press, front left](img/press_big.jpg)

![Welder, front left](img/welder_big.jpg)

## Keys

| Action | Key |
| --- | --- |
| Iron & Oil: look the machine over | Left Alt + V |
| Iron & Oil: next engine job | Left Alt + H |
| Iron & Oil: test key, break something | Left Alt + J |

You can change them in the game's controls menu.

## Also needs

Nothing else.

## Version history

Changelog 1.14.0.0:
- Gasoline engines with fuel injection: injectors that clog, seals that leak and a pressure regulator, with jobs, parts and breakdowns of their own
- Ford 5.4, 6.8 and 6.0 known by name. The Power Stroke has no injection pump any more, its injectors make the pressure
- Holley four barrel, Motorcraft two barrel and Carter carburetors on the Ford engines that had them
- Diesel trucks with two batteries: a bad one pulls the good one down
- Trucks lose air in all their tires, pick up nails, and of two tires on one hub the other one carries on
- Phase 2: a page behind the button on the settings page says which versions run and what each one brought
- Beside a machine the inspection key stands on the screen itself, with the name of the machine it opens. It can be switched off
- New page By hand: every job of Iron & Oil Mechanic on this machine starts from the menu, without walking to the part
- Planes: the engine speed no longer comes from the wheels, so an engine in the air keeps its oil pressure and its bearings
- Oil and coolant are counted by the tenth, so a machine takes exactly what is missing and an open can keeps the rest
- A player who leaves the server no longer keeps a machine tied up for a minute, and a short break in the line no longer costs a repair
- Engine pictures for the Hudson trucks, the Mack 711 and the Waterloo Boy, and figures for the Continental F-162

Changelog 1.13.0.1:
- The oil and water gauges on the screen look like the game's own display: same background, colors, letters and HUD size
- Engine data for the Woke Crusader tractors, crawlers, combines, forklifts and construction machines, and road data for their trucks and cars (scripts/IronOilWokeCrusader.lua)

Changelog 1.13.0.0:
- Multiplayer: players who joined see every open job, the drained oil and the parts that are off, like the host does
- The line for the inspection key only shows beside a machine
- After draining the oil you can fill it at the hood again, and every other job there stays in reach
- A part to fit or an empty battery no longer hides the jobs at the hood, the key for the next job goes past it
- The Shelf page lists what is off a machine, and the start page of the workbench opens on servers again
- One unfinished job by hand no longer holds up the others. Several can lie open, only a wheel and the carburetor not at the same time, and the workbench works beside them
- Only what the engine needs keeps it from starting. The driver reads which jobs are still open, and one button on the Repairs page puts everything back together, away from the bench too
- Generators wear out and their belts go slack. The battery goes down while the engine runs until somebody looks after it
- Starters wear with every start. A worn one asks for a good battery in the cold, a dead one only clicks
- An empty battery can go on the charger as often as you like
- Thermostats stick: open, and the engine never gets warm, or shut, and it cooks. Water pumps wear out and leak
- Breaker points on gasoline engines up to 1974: the gap closes as they wear, and a bad condenser burns them
- Diesel injectors: a bad one misses, smokes and burns fuel, and air in the lines keeps the engine from starting
- Injection pumps: water in the fuel ruins them, late timing smokes, early timing knocks. A diesel tune-up is valves and fuel filter now
- With Iron & Oil Mechanic, all of these are done by hand at the machine

Changelog 1.12.0.0:
- Every machine with a starter has a battery that gets old and grows a crust on its posts, and needs jump leads or a new one
- Fuel filters plug up and water settles in the bowl. Both cost power until somebody looks after them
- With Iron & Oil Mechanic both jobs are done by hand at the machine

Changelog 1.11.0.0:
- Parts that Iron & Oil Mechanic can open are marked on the engine picture. Click one and the repair opens
- With Iron & Oil Mechanic, hand tools count when they are in your tool box or in a cabinet near the machine
- The oil of the John Deere 730 diesel and the coolant of the 1948 Hudson 262 have their own figures

Changelog 1.10.1.0:
- Pictures of the engine for 14 more engines, and service points that match the newest versions of the tractors and trucks
- Oil fill and dipstick places for the Farmall Cub, Peterbilt 359, 379 and 389 and Old Blue
- Settings page: the fuel settings have their own name again when Iron & Oil Mechanic is installed
- A machine runs again after a job: work goes on when the menu is closed, and leaving a repair screen before anything is done no longer ties the machine up
- A machine that can't be started or worked on names the job that is still open
- The carburetor can be taken off and put on at the machine. Taken off, it goes on your shelf and can go on any machine it fits
- After carburetor work the fuel tap is opened again
- The oil change takes as much oil as the engine really holds, from 3.5 to 45 liters
- The floating wrench over the workbench, the parts counter and the shop equipment is gone
- Shop equipment, workbench and parts counter are no longer black in places
- The oil gauge shows what that engine really shows: about 13 psi on an old John Deere or Allis, 65 on a Farmall M
- Engine figures corrected for the John Deere 320, 330, 720 and 730, WD45, Massey 65, 6V-92, 12V-71, Mack 673 and the Taskmaster V8, and the Hudson engines have theirs
- Service page: the dipstick no longer lies over the text below it

Changelog 1.10.0.0:
- Air filters clog in field work, faster on dry days and in the dust of a combine. A clogged filter, or an oil bath that is low or dirty, lets dust into the engine
- Machines with a dust jar fill it bit by bit. Empty it now and then
- Trucks and cars count miles, and parts that wear with distance wear by the mile
- Transmission, axles, hydraulics, steering, brakes and the starting engine have their own fluids, each filled where it goes in on the real machine
- The dipstick on the Service page shows the level against its full mark
- Parts by the piece at the parts counter: plugs, filters, belts, oil and more, what that engine takes. They lie on your shelf, and the next repair uses them first

Changelog 1.9.0.0:
- Every machine has an engine that wears now: trucks, cars, the base game's machines and those of other mods. None of our vehicle mods is needed. It can be switched off in the settings
- Engine parts fit by engine family, so a Cummins part from one truck fits the same Cummins in another
- Trucks: oil and spark plugs from the parts counter go into the engine itself. Gasoline trucks get spark plugs, 6 volts and vacuum wipers even where the map sells only diesel
- Barn finds: years of standing leave old oil, dry belts and hoses, a gummed carburetor, a dead battery, soft tires and sometimes stuck pistons
- 1953-55 Ford trucks have their real weight ratings. John Deere 60 Standard and Orchard have their engines
- Service page: the real layout of the engine with every place to work at, what is due, and how much oil and which gaps the manual asks for. At the hood the job you stand next to comes first
- The parts clerk passes on barn find rumors to paying customers, if the RuralNet phone is installed
- New models and textures for the workbench, the parts counter and all shop equipment
- Settings: how often things fail and how hard repairs are can be picked on their own now. Your difficulty stays as it was
- The test key is Left Alt + J now, because the drift mod uses Left Alt + G

Changelog 1.8.1.3:
- Finds our other mods with and without WC_ in front of their names
- Truck weight ratings, spare parts and records of machines are found again after a mod was renamed

Changelog 1.8.1.2:
- Allis-Chalmers WD and WD45 1.2.0.0: the bucket goes on the open pipe of every engine

Changelog 1.8.1.1:
- Diamond T 201: the Cummins stack and the Power Stroke stack are straight pipes and get their bucket

Changelog 1.8.1.0:
- Only straight, open exhaust pipes that point up need a bucket. Curved tips and rain caps get none, and no rain gets in
- Each exhaust option of our tractors and trucks was measured by itself. Machines nobody measured get no bucket and take no rain damage
- The bucket sits on the end of the pipe, also on extension pipes and straight stacks
- Water that got in through a curved or capped pipe is gone

Changelog 1.8.0.1:
- Cat Sixty and Waterloo Boy: jobs by hand at the engine also work a step away from the hand crank, and from both sides

Changelog 1.8.0.0:
- Rain runs into an open, upright exhaust pipe. The cylinders rust, the pistons can get stuck, and an engine started with water in it can break
- A bucket goes over the pipe when you shut the engine off, and comes off when you start it. With the Mechanic add-on you put it on yourself
- Pipes with a rain cap and machines under a roof stay dry
- New repairs: dry out the cylinders, and free stuck pistons
- New setting under Damage: rain in open pipes

Changelog 1.7.0.0:
- New first page for every machine: its picture, its systems at a glance, and a list of what it needs with a button for each repair
- Oil pressure and water temperature are round gauges on the screen while you drive. They can be switched off in the settings
- Every page shows its keys along the bottom, from your own key settings or for the controller
- The inspection key works from the driver's seat too
- Repairs: what needs work comes first in the list
- Back leads one page back instead of closing the menu

Changelog 1.6.0.1:
- Weight ratings and engine places go by the new names of the remodeled trucks, without BW
- The Waterloo Boy has its engine data now, it was missing
- Measured engine places for more John Deeres, Farmalls and the Waterloo Boy
- Weight ratings for the Peterbilt 359, 379 and 389 match its shop tabs

Changelog 1.6.0.0:
- Engine parts for John Deere 40 to 830, Farmall Cub to 450 and the M family, Caterpillar Sixty and Waterloo Boy, on gasoline, LP gas and diesel. The Allis-Chalmers and the Massey Ferguson 65 have them with LP gas and diesel too
- A diesel has a pump and injectors to look after, not points and plugs
- Carburetors for all of these with gasoline engines, and the Zenith updraft on the Diamond T's Hercules
- You work where the engine really sits on each machine

Changelog 1.5.0.1:
- Weight ratings find a truck's options again when its mod uses shared shop tabs
- Weight ratings for Old Blue

Changelog 1.5.0.0:
- Test key: Left Alt + J breaks a part you pick, or a surprise, and takes it back again. Off until you turn it on under Settings, Testing
- Leaks, smoke, steam, dead lights and missing wheel nuts are passed on to every player, for the damage pictures of the add-on
- Massey Ferguson 65 with the Continental gasoline engine has engine parts and a carburetor. Its high arch and orchard versions have rims too
- The workbench fits a new rear rim, a new tube and wheel nuts, and springs, axles or a clutch from the shelf
- Prices are the ones you see. Before, some came out a quarter too low

Changelog 1.4.0.1:
- Other mods can be taken out of a savegame at any time. Work that needed one of them goes on or ends, and the settings of the add-on are kept

Changelog 1.4.0.0:
- Weight ratings and overload wear for trucks. Springs, axles, brakes, clutch, transmission, driveshaft, tires and frame are parts of their own
- New settings under Loads

Changelog 1.3.0.0:
- Allis-Chalmers WD and WD45: engine parts, and carburetors you can rebuild or swap between the two
- A rotted rim can be patched at the workbench
- Eight pieces of shop equipment to place, from the air compressor to the gantry crane
- Shop overview, tools and equipment, ordering engine parts, and a dealer who writes an estimate
- Settings page with sliders. What you change is kept as your own preset
- Reminders on the Easy preset

Changelog 1.2.0.0:
- Parts counter with a clerk who asks about everything, for trucks and cars: oil, oil filter, wiper blades, battery, spark plugs and bulbs
- Neglected trucks and cars misfire, go flat, lose their wipers and wear out faster
- New settings for the service, the questions and wrong parts

Changelog 1.1.0.0:
- Rotted rims on used Massey Ferguson 65 tractors, with extra weight from the liquid, flat tires and adding air by hand
- New setting for rotted rims, new console command ioRim

## Known issues

None that we know of. Found one? [Tell us](https://github.com/WokeCrusader/woke-crusader-mods/issues).

## Model files (i3d)

The zip holds the i3d with its shapes in closed `.i3d.shapes` files.

## Install

Put `WC_FS25_BackwoodsIronOil.zip` in your mods folder without unzipping it. [How to install](../../README.md#install)

Checksum (SHA-256): `4f6b4eb543b88b2b3b4b74c60711a912fa6a7d865951465b172b0da19947bd91`
