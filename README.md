# Better Balanced Multiplayer

Better Balanced Multiplayer (BBM) is a set of multiplayer features for **Sid Meier's Civilization VII**: a competitive turn timer, synchronized pause, competitive balance, multiplayer maps, pacing and gameplay settings, and lobby improvements. Current version: **0.7.7**, by Zatygold. **Multiplayer only:** single player keeps the game's own settings, text, keys and data (the one exception is Advisors Council moving to Ctrl+B).

## Features

- **Match Type**: Free for All, 1v1, 2v2, 3v3 or 4v4. It sets teams, slots, placement and map size.
- **Competitive Turn Timer**: the turn clock scales with cities, units, players and the turn number.
- **Synchronized Pause**: anyone can pause, and everyone resumes together.
- **Keybinds**: rebindable keys for lenses, units, Commanders and settlements.
- **Game Balance**: competitive balance changes across every Age.
- **Maps**: Pangaea Ultima, East vs West placement, strict start biases, a Resource List, and climate and terrain settings.
- **Pacing**: Pace Sets, per-Age pace settings and victory thresholds.
- **Gameplay settings**: settlements, independent powers, crises, Triumph Sets and World Wonders.
- **Lobby**: a rules summary, memento slots, single-player-style leader, civilization and memento pickers, and Random seed buttons.

## Installation

1. Copy the folder to `…\Sid Meier's Civilization VII\Mods\Better-Balanced-Multiplayer\`.
2. Enable **Better Balanced Multiplayer** in **Main Menu → Additional Content**.
3. **Every player needs the mod.** Saves made with it need it to load.

## Multiplayer defaults

New multiplayer games start with these settings. The host can change any of them.

| Setting | Default |
|---|---|
| Turn Timer | Competitive |
| Game Speed | Online |
| End-of-Age countdown | None |
| Age Transition Impact | Continuity |
| Map / Map Size | Pangaea Ultima / Standard |
| Sea Level | Low |
| Start Position | Balanced |
| Game Balance | Multiplayer |
| Start Bias | Multiplayer |
| Resource List / Amount / Clusters | All / Standard / None |
| Pace Set | Multiplayer (Trade Speed Instant) |
| Victory Threshold | Low |
| Crises | Disabled |

## Match Type

The Match Type setting is under Game Settings → Multiplayer Settings. Free for All is the default.

| Match Type | Player Placement | Teams by slot | Start Position | Start Bias | Map Size |
|---|---|---|---|---|---|
| Free for All | whole map | — | (host) | (host) | Standard |
| 1v1 | Duel | 1-2 | Balanced | Multiplayer | Tiny (44x28 Duel map) |
| 2v2 | 2v2 | 1-2-1-2 | Balanced | Multiplayer | Tiny (66x42 map) |
| 3v3 | 3v3 | 1-2-1-2-1-2 | Balanced | Multiplayer | Small |
| 4v4 | 4v4 | 1-2-1-2-1-2-1-2 | Balanced | Multiplayer | Standard |

- The lobby opens only the match's slots. Team 1 starts West and team 2 starts East.
- With Zatygold's Spectator, one extra slot is kept for the Observer while its **Spectator Slot** setting is on (default). Turn it off to play without a Spectator.
- When the host picks a Match Type, the other Map tab settings return to their multiplayer defaults. Everything else stays as it is, including the timer, Pace, Victory Threshold, Crises and Resource settings, which follow Game Balance.

## Competitive Turn Timer

**Competitive** is a Turn Timer option and the multiplayer default. Every player gets the same clock each turn:

```
seconds = Base + PerCity × (most cities any civ has) + PerUnit × (most units any civ has)
        + PerPlayer × (living players, AI included) + PerTurn × (turn number), at most Max
```

| Age | Base | PerCity | PerUnit | PerPlayer | PerTurn | Max |
|---|---|---|---|---|---|---|
| Antiquity | 35 | 3.00 | 1.50 | 2.00 | 1.00 | 2:00 |
| Exploration | 50 | 3.00 | 2.00 | 3.00 | 1.40 | 2:30 |
| Modern | 60 | 3.00 | 1.50 | 4.00 | 1.00 | 3:00 |

- When the clock hits zero, the turn ends.
- At 30 seconds left, the clock turns orange and beeps every 5 seconds. At 15 seconds, it flashes red and beeps every second.
- The first turn of each Age and the end of an Age are untimed and show no timer; every other turn shows the clock, including after a loaded save or a reconnect. The clock stops while the game is paused and through the unpause countdown.
- To tune the timer, edit the per-Age values in `data/timers/<age>/competitive-timer.sql`. Tiers, colors and sounds are in `ui/timer/bbm-timer-config.js`.

## Synchronized Pause

- **Pause** with the game's own **Pause** button in the Esc menu or its **Multiplayer Pause** key ([ by default). The pause menu opens for everyone, in place of the game's pause screen.
- **While paused**, players press the game's **Resume** button when they are ready. The game's Pause / Resume button sits under Back to Game (under the status line while paused), and the footer shows the ready count and who paused. **View Map** lets players look around. Actions that advance the game are blocked.
- **Resume** happens when every connected player is ready. A 5-second **UNPAUSING…** countdown runs, then play resumes together.
- **Disconnects, host changes and rejoins** pause the game automatically. If a player drops while the game is paused and Resume gets stuck, the host can **Drop Disconnected & Resume** (kicks them).

## Keybinds

Keybinds are active in multiplayer games and can be changed in **Options → keyboard mapping**.

| Action | Default |
|---|---|
| Trade / Continent / Appeal / Settler / Discovery Lens (toggle) | 1 / 2 / 3 / 4 / 5 |
| Found Settlement | B |
| Advisors Council (moved from B, also in single player) | Ctrl+B |
| Search (Scout) | Ctrl+J |
| Previous / Next Settlement / Capital | Page Up / Page Down / Home |
| Unit Join / Leave Commander | Ctrl+Z / Ctrl+X |
| Commander Pack / Unpack Units | Ctrl+Q / Ctrl+W |

Pressing a lens key again returns to the default lens. Unit keys are blocked while paused. The Advisor Council popup no longer opens on its own in multiplayer, but its button and key still work.

## Game Balance

The **Game Balance** option is in Multiplayer Settings, above Kick Vote. **Multiplayer** (the default) applies the mod's balance. **Standard** keeps the game's own balance.

Switching Game Balance also sets these settings (the host can change them afterwards):

| Setting | Multiplayer | Standard |
|---|---|---|
| Turn Timer | Competitive | Dynamic |
| Pace Set | Multiplayer | Standard |
| Victory Threshold | Low | Standard |
| Crises / Crisis Timing | Disabled | Enabled / Standard |
| Resource List / Amount | All / Standard | Standard / Standard |
| Resource Clusters | None | (unchanged) |

- The changes cover civilizations, leaders, units, governments, policies, traditions, wonders, buildings, resources, city-states, pantheons, mementos, Triumphs, diplomacy, happiness, razing and victories, in every Age.
- Culture, Economic and Military victories follow a longer victory curve, scaled by Victory Threshold.
- In every Age, trade routes start from a distance, as in the Modern Age.
- Commanders on a Military Building in their own Settlement gain 2 XP each turn.

## Maps

The Create Game screen gets a **Map** tab after the Pace tab. Every option below exists only in multiplayer.

- **Pangaea Ultima** is one large central continent. Its islands are Distant Lands: no player starts on them, and each one has guaranteed resources (including Treasure in Exploration).
- **Player Placement** is set by the Match Type. It is whole map or an East vs West layout for any map. Every start gets fresh water and 12 tiles of separation.
- **Start Bias** (Spawn Settings) has two options:
  - **Multiplayer** (the default) uses strict start biases. Coastal starts also get a few Reefs, and everyone is warned on turn 1 if a bias could not be met.
  - **Standard** uses the game's own weighted biases.
- **Resource List** (Resource Settings) has two options:
  - **All** (the default) makes every resource valid in every Age and keeps it across Age transitions (Oil and Rubber arrive in Modern). It comes with custom yields and effects.
    - Military and construction resources come in even counts on each continent.
    - Coal spawns only on open Hills within 2 tiles of a river, lake or coast, never on vegetation, with at most 2 vegetated neighbors (preferably 1 or 2). At least 5 tiles lie between two Coal, and Coal never clusters.
    - Each player's region gets one resource from each pool: Wealth (Gold, Silver, Rubies, Spices), Harvest (Sugar, Tea, Citrus, Rice), Comfort (Wine, Quinine, Cocoa, Furs) and Settlement (Gypsum, Ivory, Llamas, Coffee, Tobacco), plus 3 of Dates, Incense, Flax, Kaolin, Jade, Mangos, Truffles and Pitch. Only resources the region's land can hold are dealt, and neighbors get different ones where possible.
    - One copy of each of a player's resources lies 2 to 6 tiles from their start; extra copies on larger regions land farther out. That range also holds at least 4 other resources. Each player's region keeps the same density as the rest of the map.
  - **Standard** uses the game's own resources and rules.
- **Resource Amount**: Sparse, Standard (the default) or Abundant. With Resource List Standard they are 65%, 100% (the game's own density, as in Advanced Settings Pro) and 135% of the game's density; with Resource List All, which already deals every resource, 85%, 100% and 115%.
- **Resource Clusters**: None (the default), Standard or More. Deposits grow into patches of 2 to 3 tiles, and the total amount stays the same. With None and Resource List All, no two resources touch.
- **Climate and terrain** (from Advanced Settings Pro) has two groups of settings. Choosing Standard for all of them generates the game's own maps.
  - **Map Settings**: Map Age, Map Temperature and **Map Zones**, which sets where the hot and cold regions lie: Standard, Hot Poles, Hot Edge, Hot Center, Cold Center, Warm Ring, Patchwork or Random.
  - **Terrain Settings**: Lakes, Rivers, Mountains and Sea Level.
- **Natural Wonders**: how many are placed, with an Enabled/Disabled toggle for each wonder.
- **Disasters**: the game's own Disaster Intensity, on Game Settings.
- The Earth and Random Earth maps keep the game's resources.

## Pacing

The **Pace** tab comes after Game Settings. Its settings are carried over from Advanced Settings Pro.

- **Pace Set**: Multiplayer (the default: every setting Standard, Trade Speed Instant), Standard (the game's own) or Balanced. Each preset fills in every pace setting. Changing any single setting switches Pace Set to Custom.
- **Pace settings**: each has an All Ages value, or per-Age values with Custom.
  - **Age Length**: Swift, Abbreviated, Standard or Custom (90–140 points per Age, in steps of 10).
  - **Age Progression**, plus **Technology, Civic, Building and Victory Project Cost**.
  - **Settlement Growth** and **Road Speed**.
  - **Trade Speed** (default Instant: routes start from a distance; Merchants have 1 Movement and 1 Sight) and **Raze Speed**.
- **Victory Threshold** (Game Settings → Victory Settings): Low (x0.5, the default), Standard or High (x1.5). It sets the Culture, Economic and Military thresholds at once. You can also set each of them separately on the Advanced tab, which shows as Custom. Science is unchanged.
- **Removed from multiplayer**: the Epic and Marathon speeds and the Long Age Length. Single player keeps them.

## Gameplay settings

Most of these settings are carried over from Advanced Settings Pro. Settings with per-Age values use them when set to Custom.

| Setting | Options (default first) | Location |
|---|---|---|
| Settlement Distance | Standard (3), Less (2), More (4) | Advanced |
| Settlement Limit | Standard (3/8/16), Less (1/4/10), More (5/12/20), Custom (1–25 per Age) | Advanced |
| Independent Amount / Spacing / Aggression | Standard, or less/more | Advanced |
| World Wonders | Standard, Carry Over | Advanced |
| Crises / Crisis Timing | Disabled, Enabled / Standard, Early, Late | Game Settings |
| Triumph Set | the game's sets, Custom (one per Age, set on the Advanced tab) | Game Settings |

- **Crises**: a single crisis list, as in single player. Setting Crises to Disabled excludes every crisis in the list.
- **World Wonders: Carry Over**: World Wonders of earlier Ages that nobody built stay buildable in later Ages, with no unlock needed. There is still only one of each wonder per world. A few one-time effects tied to the wonder's original Age are not granted.
- **Commanders**: a defeated Commander still waiting to return when an Age ends comes back on the Age's last turn, to its Capital (a Fleet Commander to open ocean), so it carries over to the next Age. Always on in multiplayer.

## Lobby

- **Game Rules** lists every mod setting the host changed from its multiplayer default. The Game Options box shows Match Type, Game Balance and Pace Set.
- **Memento slots** appear under each leader, showing each memento's art, name and effect.
- **Mementos** (formerly Choose Mementos) and your own memento slots open the single-player memento picker, with search and filters.
- **Browse** opens the single-player leader, civilization and details screens in one pass, with the 3D leader and voice. You can use it while you can still change your pick. The lobby dropdowns work as before.
- **Random** buttons sit beside the Game and Map seed fields.
- Ability names appear in civ and leader tooltips, and there is a 5-second start countdown.

## Compatibility

- **Zatygold's Advanced Settings Pro**: it handles single player and BBM handles multiplayer. Both can be enabled at once.
- **Zatygold's Spectator**: it takes the extra Spectator slot. The Observer adds no time to the timer, never pauses the game by disconnecting, and is left out of Player Placement.

## Project structure

```
Better-Balanced-Multiplayer/
├─ zatygolds-multiplayer-balance.modinfo   # manifest
├─ config/                       # lobby setup: one .sql per feature
├─ data/                         # game data: balance/, gameplay/, maps/, pace/, timers/
├─ maps/                         # map scripts (Pangaea Ultima, placement, Resource List)
│  ├─ generation/                #   climate and terrain passes
│  ├─ standard/                  #   multiplayer copies of the standard maps
│  └─ scripts/                   #   multiplayer post-process
├─ text/en_us/                   # strings, one file per feature
└─ ui/                           # advisor, gameplay, keybind, lobby, maps, pace, pause,
                                 #   setup, shared, timer
```

Every script the mod adds is named `bbm-*.js` and indented with tabs, as in Advanced Settings Pro; the copies in `maps/standard/` and `maps/scripts/` keep the base map names. The mod patches the base UI at runtime and replaces no base-game files. Diagnostics go to `UI.log`, tagged `BBM <feature>:`.

## Changelog

### 0.7.7

- Machiavelli: Il Principe gives +1 Influence per Age in Cities only (was every Settlement, Towns included) and +50% Influence toward Levy Troops.
- Persia: Kara II no longer reduces Infantry Maintenance (was -2 Gold; -3 in the base game). Kara I already had no reduction.
- Chola: Samayam no longer gives Influence for Trade Routes in Antiquity (was +1 per active Trade Route).
- Chola: once a Kalam has moved or attacked this turn, it fights at about half strength: -18 / -20 / -23 on Ranged attacks and -15 / -18 / -20 when defending or bombarding (Tiers 1 / 2 / 3), so its second attack is weaker. A Kalam that hasn't moved or attacked fights at full strength.
- Silla: alliance Trade Routes give the Ally less. Strategic Allies gives Food and Production equal to 50% of the route's Trade Income to Silla and 15% to the Ally, The Golden Road I gives Science and Culture at 50% / 15%, and The Golden Road II at 100% / 25% (base game: both players 100%, 50% and 100%). This replaces 0.7.6's version, where Silla's share was halved, the Ally got Gold instead, and part of the route's Gold was converted.
- Maurya: Dhamma Thambha fully heals only Cavalry Units when you enter a Celebration (was every Land Unit).
- Mississippians: the Potkop costs 20 Production on Standard speed (was 40), and each previous copy in the City adds 5 (was 10).
- Mississippians: Shell-Tempered Pottery I gives every Building a +1 Gold adjacency for Resources (was Food, Gold and Warehouse Buildings only). It stacks with Shell-Tempered Pottery II.
- Khmer: Pithi Chrat I / II give +1 / +2 Food on tiles with a Minor River (were on Floodplains).
- Khmer: Ksekam Chamnon has a Happiness penalty again, now -1 / -2 / -3 in every City other than the Capital (Antiquity / Exploration / Modern; 0.7.6 had none, the base game -5 / -10 / -15).

- Joseon is rebalanced (replacing 0.7.6's changes):
  - Munchi: initial City Limit of 2 / 3 / 3 in Antiquity / Exploration / Modern (base 1 / 2 / 2; 0.7.6 started at 3 in Exploration and 4 in Modern). Cities other than the Capital have -1 Specialist Limit again (in Modern only without a Seowon).
  - Joseon Origins and Joseon Renaissance give +1 Specialist Limit in the Capital, and Renaissance gives +1 City Limit instead of +1 Settlement Limit.
  - Modern civics: Seongnihak and Samgang give +1 Specialist Limit in all Cities, Seonbi +1 Tradition slot, and Gyeongguk Daejeon +1 City Limit.
  - Seowon: Culture and Science equal to 15% of Production (0.7.6: 25% Culture; base 10% Culture). Built in a Town, it also gives that Town a Migrant.
  - Confucian Academy: +10 Culture and +1 Happiness adjacency for Science Buildings. Printing House: +10 Science and +1 Production adjacency for Culture Buildings (base +9 each). Neither can be built in the Capital again.
  - Gwageo I / II give +3 Culture and Silhak +3 Science per Specialist (0.7.6: +2 / +3 and +3; base +1); Gwageo I costs -1 Happiness per Specialist (base -0.5).
  - Yangban Bureaucracy I / II: +2 / +4 Food and Production per Specialist on their Districts in Cities (base +1 / +2 on Districts with at least 2 / 3 Specialists).
  - Yangbeobmiui I / II: +25% / +50% Gold toward purchasing Buildings in Towns. II gives +1 Culture per Population in the Capital and Cities with a Seowon (base +0.5) and -5% Culture in other Cities (base -10%).
  - Hermit Kingdom I / II: +0.5 / +1 Happiness per Population in the Capital and in Towns, and the same Gold per Population in the Capital (0.7.6: Happiness in all Cities).
- Food Maintenance: Antiquity, Exploration and Modern Buildings (Unique Buildings included) cost 1, 2 and 3 Food maintenance. Palace, City Hall, Warehouse Buildings, Walls and Defensive Fortifications are exempt.
- Tonga: stronger start bias toward Coast (20, base 15) and aquatic features, Reefs included (5, base none).
- Resources: Horses, Iron, Niter and Rubber give +4% Production toward their units per copy (was +3%). Oil gives +4% toward its units per copy (was +3%) and +12% toward Factories (was +10%). Resource List All's Rubber also gives +12% toward Factories (was +10%).
- Mementos:
  - Ankus: +1 War Support only on wars you declare, and only while an Army Commander has at least 3 Commendations (was +1 on all wars).
  - Anti-Machiavel: +1 free War Support on wars declared against you, only while an Army Commander has at least 3 Commendations (was +2, always).
  - Flag of Jhansi: +1 Influence per Age for each Commendation your Commanders have earned (was +1 per Army Commander Promotion; base game +2).
  - Glass Armonica: +1 Science and +2 Happiness per Age in your Cities while in an Alliance (was +15 Science and Happiness per Age, empire-wide, for you and your Ally).
  - Bifocals: Influence equal to 5% of each researched Technology's cost (was 25 per Age).
  - Dhal: +1 Combat Strength defending in friendly territory (was +2).
  - Gold Snuff Box: +10 Food per Age in Cities when in only one Alliance (was +20).
  - Constitution: +1 Influence per slotted Tradition in your Capital only (was in every City).
  - Lion Capital: +25% XP during a Celebration for Army Commanders only (was every Commander).
  - Lotus Blossom: Science and Culture equal to 5% of your Gold income (was 4%).
  - Note G: back to the base game, Production equal to 15% of each Tech or Civic Mastery's cost (was 10%).

Game Balance returns these civilizations to the base game:

- Abbasid: the Madrasa gives +1 Science adjacency for each Quarter and Science Building again (was +1 for every 2).
- Achaemenid Persia: Hamarana Council gives Army Commanders a free Promotion again.
- Egypt: Gifts of Osiris gives +2 Production on Improvements and Districts on Navigable Rivers in every Age (was +1 per Age) and +1 Tourism from Wonders in Modern (was +2). Akhet I / II give +2 / +3 Food and Kemet I / II +2 / +3 Culture (were +1 / +2). The Medjay keeps its changes.
- Chola: the Kalam's Combat Strength is back to 30 / 35 / 40, Ranged 35 / 40 / 45 and Bombard 30 / 35 / 40 (Tiers 1 / 2 / 3; were 5 lower).
- Mughal: Paradise of Nations gives +100% Gold again (was +75%).

Fixes and cleanup:

- Resource List All: each player region is dealt only pool and other resources its land can hold, so no player loses a pool resource to a region without a fitting tile.
- Lobby: starting again during the 1-second launch delay (an extra Spectator slot or a larger map size) no longer launches the game twice.
- A failing BBM screen patch is logged and no longer stops the rest from loading.
- Pause checks player connections every 250 ms (was 50 ms). The lobby text check is throttled on hover, and the turn 1 start-bias warning keeps one stored entry instead of one per game.
- Genghis Khan's Cavalry maintenance no longer shows the Paiza memento's description.
- Text: "toward" throughout, list endings and Unit capitalization made consistent, and the Antiquity Horses and Iron tooltips link Cavalry and Infantry Units like the Exploration ones.

### 0.7.6

- Sea Level defaults to Low in multiplayer (was Standard).
- The Competitive timer is retuned and capped per Age: Antiquity 35 / 3.00 / 1.50 / 2.00 / 1.00 up to 2:00, Exploration 50 / 3.00 / 2.00 / 3.00 / 1.40 up to 2:30, Modern 60 / 3.00 / 1.50 / 4.00 / 1.00 up to 3:00 (Base / PerCity / PerUnit / PerPlayer / PerTurn; was 20 / 1.30 / 1.30 / 1.30 / 1.30, 40 / 2.30 / 1.40 / 2.30 / 1.40 and 60 / 3.30 / 1.50 / 3.30 / 1.50, uncapped).
- The host's Drop Disconnected & Resume button shows only when Resume is stuck: every connected player is ready, but a player who dropped while paused still holds a pause flag. A normal disconnect pause resumes with Resume.
- A player's disconnect is caught sooner: connections are checked every 0.05 s (was 0.5 s), so the pause starts earlier.
- New multiplayer games open on Start Position Balanced (the game's multiplayer default); the Create Game screen used to keep the previous game's choice.
- The 2v2 map is larger: Tiny is built on a 66x42 grid, between Tiny (60x38) and Small (74x46).
- Resource Amount with Resource List All is closer to the game's density: Sparse 85%, Standard 100% and Abundant 115% of the game's density (were 65%, 100% and 135%). Resource List Standard is unchanged.
- Resource Amount defaults to Standard in multiplayer (was Abundant).
- With Resource Clusters None, Resource List All no longer places resources touching each other (lines of 3 or more formed when tiles ran short). With Clusters on, only the clusters put the same resource side by side.
- Resource List All guarantees resources near each start: one copy of each of the player's dealt resources within 2 to 6 tiles, and at least 4 other resources in that range. Extra copies on larger regions still land anywhere else in the region (before, every copy could land anywhere in the region).
- Resource List All keeps the same density on every continent: small player regions no longer hold more resources per tile (every player got at least 7 dealt copies whatever their land, and the general fill was reduced across the whole map instead of in each region).
- Coal (Resource List All) spawns only on open Hills (no vegetation) within 2 tiles of a river, lake or coast, with at most 2 vegetated neighbors (preferably 1 or 2), at the edge of the river lowlands and swamps where real coal formed; never on vegetation, whose trees its rocks hid (was almost any land tile). At least 5 tiles lie between two Coal, and Coal never clusters.

### 0.7.5

- Resource Amount is now Sparse (35% fewer), Standard or Abundant (35% more), and Abundant is the multiplayer default (was Multiplayer, 70%). With Resource List Standard, Abundant adds more of the map's own resources.
- Resource Clusters is now None (the default), Standard or More (were Disabled, Small and Large).
- The End-of-Age countdown defaults to None (was 10 turns).
- The Competitive timer is retuned: Antiquity 20 / 1.30 / 1.30 / 1.30 / 1.30, Exploration 40 / 2.30 / 1.40 / 2.30 / 1.40, Modern 60 / 3.30 / 1.50 / 3.30 / 1.50 (Base / PerCity / PerUnit / PerPlayer / PerTurn).
- The Competitive timer counts every living player, AI included (PerPlayer; was PerHuman, humans only). The Spectator's Observer still adds no time.
- The 1v1 Duel map is larger: 44x28 (was 36x22).
- Cocoa (Resource List All) gives +5 Happiness in the Capital while in a Celebration, on top of its +2 Capital Happiness (was +2 Science, the same as Quinine).
- Rice (Resource List All) gives +2 Food in all Settlements again, as in the base game (was +1 Food and +1 Production).
- Faster map loading: start placement skips the engine's distance check for nearly every pair of candidate starts (the same starts are chosen).
- No turn timer shows while an Age is ending (the engine's Age transition timer showed and was broken).
- A defeated Commander still waiting to return when an Age ends comes back on the Age's last turn; it was lost.
- The engine no longer ends the first turn of each Age after 8 minutes: under Competitive its Extended Turn Time is held at an hour, like Turn Time, and the turn stays untimed.
- The in-game game settings show the Map and Pace setting names and values instead of LOC_ tags (their text loaded only on the setup screens).
- Resource Clusters None shows its name on the setup screen (it showed LOC_TERM_NONE).

### 0.7.4

Fixes and cleanup from a full review of the mod.

- Pace Set: Multiplayer (the default) is every setting Standard with Trade Speed Instant; Standard is now the game's own pace (its Modern Merchants keep their Movement). The old Multiplayer preset is removed.
- Switching Game Balance sets the timer, Pace Set, Victory Threshold, Crises and Resource settings to match it: Standard gives the game's own (Dynamic timer, Crises on), Multiplayer the competitive defaults. New games apply it too. Choosing a Match Type now only changes the Map tab and the lobby slots.
- Militaristic's Commander node also counts a level 1 Commander (+1 per level, as the preview showed) and has no 15-level cap.
- Trade Speed Instant (the default) now also gives Modern Merchants 1 Movement and 1 Sight; only Antiquity and Exploration had it.
- Settlement Distance, Independent Amount and Independent Spacing write their values even in an Age whose data has no row for them.
- Independent Aggression lists its defenders per Age (Calm 0 / 2 / 3, Standard 1 / 3 / 4, Raging 3 / 5 / 7), and the Independent Amount and Spacing descriptions match the game's own values.
- Gameplay and Pace settings capitalize Age and Settlement, as the game does.
- The Spectator slot is set again in a second lobby of the same session.
- Hotseat's Choose Mementos opens the game's own memento screen, and the lobby comes back when it closes.
- Memento slot tooltips follow a Game Balance change right away.
- The turn-1 start check no longer counts the Spectator's Observer.
- East vs West: among lake-coast fallback starts, the one closest to the original start now ranks first.
- Coastal start reefs are placed only within a Settlement's reach (3 tiles) of a coastal start.
- Volcanoes and Natural Wonders keep their mountain when Pangaea Ultima levels island mountains or Mountains Less removes peaks.
- Create Game stops waiting to apply the multiplayer defaults once it closes.
- Commander training awards XP in hotseat.
- The added Traditions and Pantheons use the BBM_BALANCE_ prefix, and the pause network messages use BBM names: games saved before this version don't load, and every player needs this version.
- Code cleanup: American English throughout, consistent logs, comments, quotes and SQL indentation, data file headers, shared helpers, and lighter placement and lobby text work.

### 0.7.3

Compatibility with Civilization VII 1.5.1.

- Previous / Next Settlement / Capital move to Page Up / Page Down / Home: the game now uses [ for its own multiplayer pause.
- The new Donut map gets a multiplayer copy, so Map and Terrain Settings apply to it. It keeps the game's square map sizes.
- Random Earth keeps the game's resources, like Earth: Resource Settings hide there.
- Passing over Earth or Random Earth in the map list no longer switches Resource List to Standard for the next map; it stays as chosen.
- The Competitive timer works again: 1.5.1 loads the game screens later, and the timer stopped waiting before they were ready (the engine's one-hour backstop showed instead).
- Pause uses the game's own Pause / Resume button and Multiplayer Pause key; BBM's Pause Game button, Ready button and Ctrl+P key are removed. The game's pause screen is replaced by the pause menu, so View Map, the ready tally, Drop Disconnected & Resume and the countdown keep working.
- Opening Create Game no longer shows the game's new "Settings Changed" notice for Map Type, and the multiplayer defaults wait until the setup is ready instead of giving up after one second.
- Create Game shows the values BBM sets (multiplayer defaults, Match Type, presets): 1.5.1 stopped redrawing a row whose value changed by script, so the old values stayed on screen even though the game used the new ones.
- Closing the lobby's Mementos picker brings the lobby back: 1.5.1 hides the lobby while Mementos is open.
- The pause menu shows who paused under the ready count, with their leader and civilization icons as on the game's pause screen, and the game's Pause / Resume button sits under Back to Game (under the status line while paused); the host's Resume (All Players) button is removed (the game's Resume readies each player).
- The turn timer waits for the unpause countdown to finish.
- Chat no longer shows the pause commands, and the keyboard options list the mod's keys again (same cause as the timer).
- Custom Map Zones and Map Temperature lay snow on the game's new snow curve (from latitude 53 toward the poles).
- Militaristic's Commander node: each Commander garrisoned on a District gives its Settlement +1 Science and +1 Culture per Promotion, up to 15 (it counted every Commander level in every Settlement).
- With the Policy Yield Previews mod enabled, the Militaristic Commander node shows its Science and Culture from your garrisoned Commanders (that mod showed +0).

### 0.7.2

- Commanders on a Military Building in their own Settlement gain 2 XP at the start of each turn (it was granted only once).
- World Wonders: Carry Over no longer crashes, and earlier-Age wonders that nobody built are buildable by everyone with no unlock needed.
- Cocoa (Resource List All) gives +2 Science instead of +2 Influence while in a Celebration.
- Trade Speed Instant gives Merchants 1 Movement and 1 Sight.
- The Trade Range setting is removed.
- Victory Threshold defaults to Low again.
- With Zatygold's Spectator, the new Spectator Slot setting can turn off the extra lobby slot in Match Types.
- The Competitive timer no longer lets the game end every turn at once: its one-hour Turn Time backstop is now held by the setup instead of written once when Create Game opens.
- The Competitive timer is hidden only on the first turn of each Age, and shows on every other turn, including the first turn after loading a save or reconnecting.

### 0.7.1

Hotfix.

- Commanders on a Military Building in their own Settlement gain 1 XP each turn again (restored).
- The lobby's leader and civilization tooltips and memento slots show the Game Balance text when Game Balance is Multiplayer.
- The Competitive timer no longer switches to the engine's own countdown after a pause.
- The Competitive timer ring no longer flickers, which showed most when hovering the End Turn button.

### 0.7.0

**Renamed:** the mod was formerly Multiplayer Toolkit, and its mod id is now `zatygolds-multiplayer-balance` (was `multiplayer-toolkit`; the manifest is now `zatygolds-multiplayer-balance.modinfo`), so saves and setups from earlier versions don't load. Other renames:

- Game Set → **Match Type**
- Multiplayer Balance → **Game Balance**
- Strict Start Biases → **Start Bias**
- Heat Source → **Map Zones** (Dual Sun and Tilted Axis are now Hot Poles and Hot Edge)
- Custom Resource System → **Resource List**
- Victory Threshold Set → **Victory Threshold**
- Choose Mementos → **Mementos**

**New:**

- **Game Balance** (with Gohei427): competitive balance changes, on by default.
- **Maps** (with Gohei427):
  - Pangaea Ultima with Distant Lands islands.
  - East vs West Player Placement and a 36x22 Duel map.
  - Start Bias, plus Resource List with Amount and Clusters.
  - Climate and terrain settings.
- **Match Type**: Free for All, 1v1, 2v2, 3v3 or 4v4, with automatic teams and slots.
- **Pacing**: the Pace tab, Pace Sets, and per-victory thresholds with one Victory Threshold setting.
- **Gameplay settings**: Settlement Limit and Distance, independent powers, Trade Range, Crises with the crisis list, and Triumph Sets per Age.
- **World Wonders: Carry Over**.
- **Keybinds**: lens toggles, Found Settlement (B), Search, settlement navigation and Commander keys. Pause moves to Ctrl+P, and Advisors Council moves to Ctrl+B.
- **Lobby**:
  - A Game Rules summary and memento slots.
  - Single-player memento picker, plus a leader and civilization picker (Browse).
  - Random seed buttons.
- The Advisor Council popup no longer opens on its own in multiplayer.

**Changed:**

- New multiplayer defaults:
  - Competitive timer and Online speed.
  - 10-turn end-of-Age countdown (was none).
  - Continuity.
  - Crises Disabled.
  - Trade Speed Instant.
- Age Length is limited to 90–140 points per Age. The Balanced option is gone.
- Settlement Limit Custom is capped at 25 per Age.
- Resources: fewer by default (70% density), with even counts per continent and matched Empire resource pools for each player region.
- Resource Amount's options are now Scarce, Limited, Multiplayer (the default) and Standard, so Standard means the game's own density here and in Advanced Settings Pro.
- On/Off options now read Enabled/Disabled, matching Advanced Settings Pro.
- The Competitive timer is retuned for each Age.
- The Create Game tabs and sections follow the single-player layout (Spawn, Map, Resource and Terrain Settings).
- Multiplayer uses the game's own Disaster Intensity again.
- All options exist only in multiplayer, and single-player map generation is untouched.
- The maps are rebuilt on the game's current map scripts.

**Fixed:**

- Every machine now generates the same start positions.
- The Competitive timer no longer ends every turn at once when Turn Time was unset.
- Game Balance no longer sets Merchants to 1 Movement, and Trade Speed now works with it.
- Balance fixes:
  - Bulgaria's Stratagems no longer stacks.
  - Maurya's Matha and the Empire style apply their values.
  - Kiem gives Science again.
  - Militaristic's Commander node keeps its yields after an Age transition.
  - Modern Coal and Dyes work as intended.
  - Daimyo applies to Infantry only.
  - Iron Working's Codex works with or without DLC.
  - Iceland's Reiði Guðanna is unlocked correctly.
- Pangaea Ultima no longer leaves volcanoes in the ocean.
- Starts are no longer placed on a Discovery.
- The memento picker opens only in a new game's lobby.

**Removed:**

- Unit Settings (Settler and Treasure Convoy Speed, unit costs).
- The Epic and Marathon speeds and the Long Age Length in multiplayer.
- The mod's own Disasters setting.
- The one-technology-per-turn limit.

## License

Copyright (C) 2026 Zatygold. Free software under the **GNU
General Public License v3 or later**, without any warranty. See
[`LICENSE`](LICENSE) or <https://www.gnu.org/licenses/>.
