# SkeleSiege
"Dwarves vs. Zombies" esque game I've wanted to make for a while- vibe coding for time saving.

## Dev Notes (CLAUDE- IGNORE THIS)
- General: "Play till death" style game- focused on combat + resource management
- Items/Crafting
    - noteblock = simple "held item + click" crafting
    - default gives/refreshes tools + stew
        - tools act as weapons w/ def/off/neutral foci, can break
        - stew used for extra regen + starting rounds early
    - can farm gold and clay from resource blocks
        - gold collected into common scoreboard score
        - clay used to make 3rd tier walls
    - click with tool (and "x" gold) crafts item in exchange for gold
        - pick = armor (extra regen, maybe armor points and/or hearts)
        - axe = potion (can throw in attack/heal or auto consume on near death, heal/consume adds absorption)
        - shovel = 3rd tied wall (extra way to get walls after clay runs out)
    - scav-ed items
        - pebbles become 1st tier walls
        - iron nugget becomes gold (albeit much less)
        - pebble could become crystal- crystal becomes 6th tier walls
        - armor (with damage) repaired with enough gold
    - other items
        - torches: light source
        - membrance flame: used to resurrect player (1 given at end of round if 1+ dead players)
- Scav level
    - collective player score- incremented (by probability) on pebble -> 1st tier wall craft
    - start at level 1
    - scavs are generally "% every kill" or "% every n kills"- per player (item directly given)
    - levels unlock new scav abilities
        - lvl 1: can scav pebbles 
        - lvl 2: can scav light sources
        - lvl 3: can scav iron nuggets
        - lvl 4: can repair armor with gold (half-ish cost- tools already repair free)
        - lvl 5: can scav crystals from pebble crafting
- Classes
    - per player- small asthetic for playing variance
    - one tool becomes diamond/more duarbility
    - % chance of craft with tool doesn't consume gold (though requires the gold be available)
    - classes
        - armorer: upgraded pick
        - battlemaster: upgraded axe
        - mason: upgraded shovel
- Blocks
    - split into "can place/destroy", "can place on", and "can't interact with"
    - erosion
        - enemies et al erode in blocks around them
        - main erode is rectangle 1 block above/around/below them
        - crit erode is 3*3 at head level
        - env erode is "plus" around head + just above/below (6 total blocks)
        - head erode is 3*3 starting above main erode to top of map (runs on resist tick)
        - split into "regular" and "resist" ticks (resist = every other regular tick)
    - most destroyable blocks erode in one go (either to air or another block- latter for environment asthetic)
    - heartier blocks
        - walls: 6 tiers, 4-6 resist w/o crit, 1-3 regular and crit
        - logs: 3 tiers w/ resist w/o crit
        - planks: 3 tiers regular and crit
        - wool: 3 tiers w/ resist w/o crit
    - special blocks
        - noteblock: can place on, used for crafting
        - tuff: can place on, break break to air by skeles on resist tick
- Enemies
    - split into skeletons (progression) and undead midgets (variance)
    - spawned based on timers, events, or state
    - max cap on number of soldiers (and/or overall enemies) (vaguely based on number of players)
    - skeles
        - skele solider: foot soldier, summoned in mass, 3 health, low attack
        - skele archer: allows erosion on player, summoned on "x" minutes of no player kills, 2 health, low attack
        - flag skele: stonger skele to advance spawn, summon on "x" minutes of no advance, 15 health, med attack
        - (note: can only have either archer or flag in arena at a time- cooldown between spawn attempts)
    - undead midgets (summoned on timer, requires no midgets in arena for spawn)
        - undead midgets: summoned 3 at a time, 5 health, med attack (baseline 'strong' enemy)
        - undead giants: summoned 2 at a time, 15 health, low attack (walking meat shields)
        - undead warrior: summoned 1 at a time, 9 health, high attack (player killer)
        - undead jockey: summoned 4 at a time (riding cave spiders), 3 health, med attack (wall climbers)
            - cave spider has no poison, 2 health, low attack
        - undead bomber: summoned 1 at a time, 3 health, low attack
            - performs extra 2 resist ticks in place on next resist tick after spawning (3 total)
            - dies on performing extra ticks
        - (special: picks/summons 2 of the 5 options at once- can re-pick same one)
- Effects
    - regen
        - player naturally has +1 regen
        - wearing armor gives +1 regen
        - holding stew gives +1 regen
    - strength
        - standing on planks/wool gives +1 strength (continuous)
        - potion effect (manual or auto) gives +1 strength for 10 seconds
        - holding axe w/ strength buff adds extra +1 strength (doesn't recurse)
            - axe = 1 dmg, axe + planks = 3 dmg, axe + planks + potion = 4 dmg
    - absorption
        - one time get on potion consume (+20 health)
    - health boost
        - wearing armor (+20 health)
- Player status
    - general states (during game) is alive or dead
        - not in game, all are "lobby"
        - players who join after game start are dead
    - alive players are in arena
        - tp-ed to enemy spawn (on start of game or revive)
        - adventure with "survival" feel (due to can destroy/place on tags)
        - dying converts to dead
    - dead players are watching game
        - tp-ed to enemy spawn (usually on death/joining game)
        - spectator mode
        - can be converted via membrance flame
    - alive player using membrance flame revives player
        - random selection
    - lobby state  when game (ie rounds in arena) not running
- Spawn Advance
    - enemy spawn advances along obsidian path
    - can go straight forward or move by 1 on y or z axis (not both)
        - can't be part of wall
        - obsidian must be present
        - if multiple options- randomly select one
    - advance occurs based on countdown timer
        - when left alone- advance every 5 minutes (ie subtract 1/300 per second)
        - when enemy is 11 blocks or more in front of flag (x axis)- advance every 3 seconds
        - when flag skele is 6 blocks or more in front of flag (x axis)- advance every 3 seconds
        - when players collectively get "n" kils"- add back equivalent or 1 second (ie 1/300 per second add)
    - advance time resets per countdown- only counts down when enemies spawn
    - fill in behind advance with black glass (replacing destroyables with black terracotta)
    - clears blocks directly on spawn on advance (to prevent suffocation)
- General Flow
    - Lobby
        - players in lobby mode
        - map selection (or editing) occurs now
        - most operations (e.g. crafting) are disabled/in idle
    - pre-game
        - game started, players "alive" and tp-ed to spawn
        - systems online (e.g. crafting)
        - players explore map/setup defenses
        - configurable amount of time (0 seconds to infinite)
        - ends with stew trigger
            - check it any (online) alive player hasn't eaten stew
            - if one hasn't, cancel
            - if all eaten, start game
    - game
        - enemies spawning mechs online
        - configurable amount of time (1 minute to endless)
    - mid-round
        - enemies stop spawning
        - if at least 1 dead player, give living player (random) membrance flame
        - same rules as pre-game (nix tp to spawn, also different time config)
    - endgame
        - happens when all living players die
        - transition from current state to lobby
        - player deaths while in "lobby" mode do not count
- Nominal plan
    - state machine
        - lobby, pregame, round, midgame
        - player transitions between SM and own states
        - update scoreboard for players/round
        - update title/action bar for start/over/death/warning
        - timing configs (pregame, round, midgame)
        - stew effect and flame handout
        - EXTRA: handle gamerule setting here
        - EXTRA: handle spawn visibilty/etc
    - simple soldier spawn
        - solider dmg/health/looks
        - conditions (SM and cap) and rate
        - kazie effect on throw (+ general attack and damage tests)
    - scavenge mechanics (i.e. finish supply acquire)
    - erosion mechanics (timing, types, flows)
    - push mechanics
        - conditional
        - select + move ahead
        - replace blocks behind
        - TP out entities (and noises)
        - THEN: (timing, effectors)
    - NOTE: fix relog issue for allowing sessioned games

## Simplify
- Fixes
    - change relog heuristic to
        - while not Lobby state
            - if player was ALIVE and is now behind (smaller x cord) the spawn- TP to spawn
            - if player was ALIVE and is in front (larger x cord) of spawn- nothing
            - if player was DEAD- nothing
            - if player is unknown- make them DEAD (same tp procedures)
        - while in Lobby state
            - tp to lobby
    - Add Unbreaking III (no glint) to pick/axe/shovel
    - Change erosion period to 20 seconds (i.e. from 10 seconds)
    - Only trigger armor/potion/wall crafting if tool is undamaged (if damaged, treat as empty hand)
    - prevent players from hitting each other (e.g. put all players on the same team w/o friendly fire)
    - prevent players from pushing one another
- Additions
    - new enemy: Undead Midget
        - Baby zombie, 15 health, +3 attack damage (both in base minecraft terms)
        - skeleton skull on head, iron shovel w/ glint, iron boots w/ glint (unbreakable, +0 attack/armor/etc)
        - same erosion, 30s teleport, kazie damage, etc mechanics as soldiers (no appreciable difference)
    - new midget timer
        - 3 minute countdown timer- runs during "round" state only
        - reset on hitting 0 and at start of pregame
        - spawns 3 undead midgets upon hitting 0

## Gameplay
Install and `/reload` the same way as the map maker below. `/function skelesiege:help` lists every command.

| Command | What it does |
|---|---|
| `/function skelesiege:lobby/set` | Set the lobby point to where you stand (position, facing, dimension) |
| `/function skelesiege:game/start` | Start a game (Lobby -> Pregame). Needs a generated arena |
| `/function skelesiege:game/stop` | End the running game without a Game Over; everyone goes to LOBBY |
| `/function skelesiege:game/set_timer {state:"round",minutes:5}` | Set a state's length: `pregame` 1-30 or `"unlimited"`, `round` 1-30, `midgame` 1-30, `"unlimited"` or `"instant"`. Takes effect the next time that state starts |
| `/function skelesiege:player/set_state {player:"Steve",state:"alive"}` | Formally move players to `alive`, `dead` or `lobby` (see Player state). `player` is a name or selector (`@s`, `@a`, ...). E.g. revive a player who rejoined as DEAD |
| `/function skelesiege:item/give {id:"sturdy_pickaxe"}` | Give yourself an item (ids in the Items table below) |

### Scoreboard
- Sidebar objective `skelesiege.sidebar`, shown as **Skele Siege** (bold, underlined, red), with fake players (scores in gold):
  - `Players` (name in light gray): number of online ALIVE players, recounted every tick.
  - `Gold` (name in gold): the team's shared gold. Set to 0 when a game starts, kept across `/reload`. Change it with e.g. `/scoreboard players set Gold skelesiege.sidebar 20`.
  - `Round` (name in blue): rounds survived this game. Set to 0 by Pregame, +1 at each Midgame.

### Player state
- Stored in scoreboard `skelesiege.state`: `0` (or no score) = LOBBY, `1` = ALIVE, `2` = DEAD. Select with e.g. `@a[scores={skelesiege.state=1}]`.
- Every change goes through a formal transition (`skelesiege:player/internal/to_<state>`), which empties the inventory and XP. "To ALIVE" also resets the player's scavenge kill count:

| To | Gamemode | Teleport |
|---|---|---|
| ALIVE | adventure | the arena spawn (see Arena spawn), facing +x |
| DEAD | spectator | a random ALIVE player, or the lobby point if there are none |
| LOBBY | adventure | the lobby point (no teleport if it was never set) |

- Joining: a player who joins for the first time, or comes back, goes to LOBBY while in the Lobby state. While a game is running:
  - ALIVE in this game: stays ALIVE with their inventory. If they're behind the spawn (block x smaller than the spawn's) they're teleported to it, facing +x; otherwise nothing happens.
  - DEAD in this game: stays DEAD, nothing happens.
  - Unknown (never seen, or not in this game: Pregame clears every player's state, offline ones included): formally to DEAD (no death title).
- Players online when the pack is installed or reloaded are left alone.
- Every player is put on team `skelesiege` (friendly fire off, collision rule `pushOtherTeams`): players can't hurt or push each other, but still push and are pushed by mobs.

### Game states
- Stored as `#state skelesiege`: 0 = Lobby, 1 = Pregame, 2 = Round, 3 = Midgame. `#timer skelesiege` is the ticks left (-1 = unlimited). Kept across `/reload`.
- Time of day doesn't move on its own (`gamerule advance_time false`). States set it to day (6000), night (18000) or sunrise (23000). Each "step" moves day -> night -> sunrise -> day.

| State | On entry | Length (default) | Ends |
|---|---|---|---|
| Lobby | Day. Every skeleton and zombie is killed. Push and midget timers reset. Everyone to LOBBY | - | `game/start` |
| Pregame | Day. Everyone to ALIVE. `Gold` and `Round` set to 0. Erosion, push and midget timers reset. Title **Skele Siege** / *by NerfJohn* (5 s) and `block.anvil.use` (0.5) for everyone | 1-30 min or unlimited (unlimited) | Timer, or stew skip -> Round |
| Round | Time steps. `Players` recounted. Skele Soldiers spawn and the push and midget timers count (only in this state). Title "Round x" (red, 3 s, x = `Round` + 1) and `entity.skeleton_horse.death` (0.75) for everyone | 1-30 min (5 min) | Timer only -> Midgame |
| Midgame | Enemies already out stay. `entity.skeleton_horse.death` (0.75) for everyone. If anyone online is DEAD, one random ALIVE player gets a Membrance Flame. `Round` +1. Time steps | 1-30 min, unlimited or instant (1 min) | Timer, or stew skip -> Round. Instant starts the next Round straight away |

- **Warnings** (Pregame and Midgame): at 60, 30 and 10 seconds left, everyone hears `entity.chicken.death` and sees "Round begins in x seconds" (red) in the action bar for 5 s.
- **Stew skip** (Pregame and Midgame): eating a Middling Stew marks that ALIVE player. When every online ALIVE player has eaten one this state, it ends at once. Detected by advancement `skelesiege:game/stew_eaten` (`consume_item` trigger).
- **Death** (ALIVE players while a game is running; deaths in the Lobby don't count): there is no death screen (`gamerule immediate_respawn true`) and `gamerule keep_inventory true` stops items spilling. The player goes to DEAD, and everyone sees "*name* has died!" (aqua) / "x players remain" (red) for 3 s and hears `entity.blaze.death` (0.5).
- **Game Over**: when no ALIVE player is online (the last one died or left), everyone sees **Game Over!** (red) / "lasted x rounds" (gray, number red) for 5 s and hears `entity.iron_golem.death` (0.5), then the game returns to Lobby.

### Arena spawn
- An invisible, invulnerable marker armor stand without gravity (`skelesiege_origin`), standing on the start obsidian. Placed when the arena is generated (`map/internal/place_origin`). An arena generated before this change keeps its old visible stand until it is generated again.
- In the same block, a brown banner with a white skull and a gray border, facing +x (towards the rest of the arena). Brown banners are on the `no_interact` list, so players can't break it.
- ALIVE players and Skele Soldiers start here.
- The spawn moves forward along the path during the game (see Spawn push) and stays where it got to after the game ends. Generating the arena again in the Lobby puts it back at the start.

### Spawn push
- Run by `skelesiege:push/tick`. A countdown (`#push skelesiege`, ticks, full = `#push_max` = 3600, 3 min) counts only in Round, keeps its value through Midgame, and is reset to full by Pregame and Lobby. At 0 it pushes the spawn and starts again from full.
- **Slowdown**: every enemy (skeleton or zombie) a player kills in Round counts (`skelesiege.push_kills`, summed into `#push_kills`). Each time the players reach the soldier cap (15 + 5 per ALIVE player, 35 at most) together, that many kills are used up for 1 s (20 ticks) of pause (`#push_pause`). While paused, the normal 1-per-tick countdown stops.
- **Speedup**: while any enemy's (Skele Soldier or Undead Midget) feet are 8 or more blocks past the spawn's x (spawn at x=0: enemy at x >= 8), the countdown also loses 60 per tick (1/3 of the full timer per second, so a push about every 3 s). This applies during a pause too.
- **Push** (`push/internal/advance`): the next obsidian at x+1 continuing the path (same y/z, or one of y±1 / z±1), inside the interior and before the end wall. If several qualify, one is picked at random. If none does, nothing happens (the timer still restarts).
  - The origin stand moves onto it, with the banner. A `#skelesiege:can_destroy` block just above the new banner becomes air.
  - The old column's interior (y -63..-48, z -4..4): the old banner and air become black stained glass, `#skelesiege:can_destroy` blocks become black terracotta. Everything else (obsidian, place-on and no-interact blocks) is left. Both new blocks are `no_interact`.
  - Players (not spectators) and other entities (not markers or the stand) touching the old column are teleported to the new spawn, facing +x.
  - Everyone hears `entity.wither.spawn` (1.0).

### Skele Soldiers
- Skeletons tagged `skelesiege_soldier`: 9 health, 1 attack damage, follow range 100 (they find players up to 100 blocks away), no name shown. They never despawn.
- They carry an unbreakable iron sword, helmet and chestplate with no attribute modifiers (+0 damage, +0 armor). With a sword they fight in melee, and the helmet stops them burning in daylight. They drop nothing.
- **Spawning** (`skelesiege:enemy/tick`): during Round only, one at a time at the arena spawn (facing +x), at most one every 4 ticks (5 per second), while there are fewer than 15 + 5 per ALIVE player (35 at most).
- All enemies (Skele Soldiers and Undead Midgets) are tagged `skelesiege_enemy` and share the return to spawn, Kazie damage and erosion below.
- **Return to spawn**: each enemy counts its time out (`skelesiege.life`). At 30 s it's teleported back to the arena spawn and the count restarts. `entity.enderman.teleport` (0.75) plays at the spawn for everyone nearby.
- **Kazie Potion**: an enemy that gets the potion's hidden Hero of the Village marker (within about 4 blocks of the splash) loses the marker and takes 12 damage (4 in the game's 1:3 scale), which kills it. The kill goes to whoever threw a splash potion most recently (`skelesiege.threw`), so it counts for scavenging.
- Every skeleton and zombie is killed when the game goes back to Lobby (Game Over or `game/stop`).

### Undead Midgets
- Baby zombies tagged `skelesiege_enemy` and `skelesiege_midget`: 15 health, 3 attack damage, follow range 100, no name shown, never despawn. No reinforcements, no picking up items, no door breaking.
- They wear a skeleton skull (which also stops them burning in daylight) and iron boots, and hold an iron shovel. The boots and shovel glint, are unbreakable and have no attribute modifiers. They drop nothing.
- They don't count towards the Skele Soldier cap. Otherwise they behave like soldiers: return to spawn, Kazie damage, erosion, push speedup, and their kills count for scavenging and the push slowdown (`skelesiege.zkills`, a `minecraft.killed:minecraft.zombie` stat, added to both counts every tick).
- **Spawning** (`enemy/internal/midget_timer`): a countdown (`#midget skelesiege`, ticks, full = `#midget_max` = 3600, 3 min) counts only in Round, keeps its value through Midgame, and is reset to full by Pregame and Lobby. At 0 it starts again from full and, unless an Undead Midget is still out, 3 spawn at the arena spawn (facing +x) and everyone hears `entity.elder_guardian.curse` (0.5).

### Erosion
- Run by `skelesiege:erosion/tick`. A timer (`#erode skelesiege`) counts only in Round and Midgame and is reset when Pregame starts. Every 20 s it fires, alternating a **regular** and a **resist** tick (`#erode_tick`, 1 = regular), starting with regular: regular every 20 s, resist every 40 s.
- Each tick, a random third of the enemies (rounded up: 1 enemy -> 1, 4 -> 2, 35 -> 12) is picked and tagged `skelesiege_eroder` (`erosion/internal/pick`). Only they erode, in boxes relative to their feet:

| Erosion | Box | Blocks | Regular tick | Resist tick |
|---|---|---|---|---|
| Typical | `~-1 ~-1 ~-1` to `~1 ~2 ~1` | `#skelesiege:can_destroy` | logs and wool left alone | yes, logs and wool too |
| Critical | `~-1 ~1 ~-1` to `~1 ~1 ~1` (head layer) | `#skelesiege:can_destroy`, logs and wool left alone | yes | yes |
| Upper | `~-1 ~3 ~-1` to `~1 -48 ~1` (up to the roof) | `#skelesiege:can_destroy` | - | yes, skipped when the feet are above y -51 |
| Environment | lines through the head: `~-1 ~1 ~` to `~1 ~1 ~`, `~ ~1 ~-1` to `~ ~1 ~1`, `~ ~-1 ~` to `~ ~2 ~` | stone, grass block, stone bricks | - | yes |

- One erosion moves a block one step. Typical then critical run as separate passes, so head-level blocks (walls, planks) move two steps per tick:
  - Walls: polished andesite -> andesite -> gravel -> air (gravel falls as normal).
  - Logs: spruce -> oak -> birch -> air, keeping their direction.
  - Planks: spruce -> oak -> jungle -> air.
  - Wool: red -> gray -> black -> air.
  - Any other `can_destroy` block -> air.
  - Environment: stone -> cobblestone, grass block -> coarse dirt, stone bricks -> cracked stone bricks (never air).
- Overlapping eroders don't stack: within one pass a block moves at most one step, however many eroders' boxes it's in. Typical and upper share one pass. Each pass marks every eroder's boxes first (a block with a next stage becomes a marker block, anything else becomes air), then turns the markers into their stage. Markers: magenta, lime, pink, cyan, purple and brown terracotta, stripped crimson and warped stems. They only exist inside the tick, but don't build with them in the arena (`gen_block_tags.py` refuses them in the block lists).
- The roof is fixed at y -48 (the interior top under the ceiling).

### Sounds
- All sounds are in the note block category (`record`), volume 1. Craft and mining sounds play at the player and are heard by everyone nearby (about 16 blocks). Revive sounds play to every player.

### Effects
- Run every tick for every player by `skelesiege:effects/player`. All effects are infinite with hidden particles (the `effect` command hides their icons too).
- An effect is only cleared and re-given when its level has to change, so holding still never resets it. Effects lost on death or to milk come back on the next tick.
- `gamerule natural_health_regeneration` is set to `false` on load: health only comes back from Regeneration.
- `gamerule block_drops` is also set to `false` on load: broken blocks drop nothing. Scavenged supplies (e.g. Shiny Gold) are given straight to the inventory, so they still work.
- `gamerule mob_drops`, `mob_griefing`, `spawn_mobs` and `spawn_monsters` are set to `false` on load: drops and spawns only come from the game itself.

| Effect | Who | Level |
|---|---|---|
| Saturation | everyone | I (no need to eat) |
| Regeneration | everyone | I, +1 (ALIVE) holding Middling Stew in the mainhand, +1 (ALIVE) wearing Hearty Armor: I-III |
| Strength | ALIVE | +1 standing on full planks or wool (`#minecraft:planks`, `#minecraft:wool`; slabs, stairs and carpets don't count), +1 for 10 s after a Kazie, then +1 for the Sharp Axe in the mainhand if already at +1 or more: 0-III |
| Absorption | ALIVE | X (+40 health, 20 hearts) from a Kazie, infinite until used up, refilled to 40 by another Kazie |
| Speed | ALIVE | I for 10 s from a Kazie |

- Strength I is +3 damage, which with the 3-damage tools keeps damage in multiples of 3. The floor is only re-read while on the ground, so jumping (or crit-jumping) doesn't drop the planks/wool bonus.
- **Kazie effects** (`skelesiege:effects/kazie`): the strength timer (`skelesiege.kazie`, 200 ticks), Absorption X, Speed I and `entity.blaze.death` (2.0) for that player only. They come from:
  - **a splash**: the potion's hidden Hero of the Village marker is picked up by advancement `skelesiege:effects/kazie_splash` (`effects_changed` trigger), which removes it and applies the Kazie effects to ALIVE players. Vanilla scales splash durations by distance, so only players within about 4 blocks get it;
  - **auto-drink**: an ALIVE player whose health + absorption drops below 10 with a Kazie Potion anywhere in the inventory (offhand included) uses one up, with `entity.generic.drink` (0.5) for them only. If it was their last, they also hear `block.note_block.trumpet` (0.5) and see **NO MORE KAZIE POTIONS!** (bold, red) in the action bar for 5 s.
- LOBBY and DEAD players keep only Saturation and Regeneration I. Strength and absorption are removed and the Kazie timer is reset.

### Scavenging
- **Kills**: every enemy an ALIVE player kills counts (`skelesiege.kills`, a `minecraft.killed:minecraft.skeleton` stat, plus zombie kills from `skelesiege.zkills`; with natural spawning off, every skeleton or zombie is an enemy). At 50, the player rolls once and the count goes back to 0. The count is also reset whenever the player is set to ALIVE.
  - 40% Crushed Pebbles, 25% Chipped Iron, 25% Broken Hilt, 10% nothing (`skelesiege:scavenge/roll`). Given straight to the inventory (dropped at their feet if full), with no sound.
- An ALIVE player who breaks **white concrete powder** gets 1 Shiny Gold, straight into the inventory (dropped at their feet if full), with `block.anvil.place` at pitch 2.0.
- Counted with the mined-block stat `skelesiege.mined_powder` and handed out by `skelesiege:tick`.
- `data/minecraft/loot_table/blocks/white_concrete_powder.json` overrides vanilla so ALIVE players get no normal drop. Anyone else (and explosions or `destroy` fills) still gets vanilla drops.
- **Membrance Flame**: a normal fire charge. Right-click a `#skelesiege:can_place_on` block to light a fire there and use it up (clicking the air does nothing).
  - If a DEAD player is online, the nearest one goes through the formal "to ALIVE" (see Player state). Everyone hears `entity.zombie_villager.converted`.
  - Otherwise everyone hears `entity.ghast.scream` at pitch 0.5 and the user is told *"Drink with me- today's gone by..."*. The flame is still used up.
  - Detected by advancement `skelesiege:item/membrance_flame` (`item_used_on_block` trigger).
  - The fire behaves as vanilla: it can spread to flammable blocks (logs, planks, wool) unless fire spread is turned off with a gamerule. It isn't in `can_destroy`, so players in adventure mode can't punch it out.

### Noteblock crafting
- An ALIVE player right-clicking a note block gets:
  - any missing Sturdy Pickaxe / Sharp Axe / Solid Shovel / Middling Stew (inventory, hotbar and offhand are checked);
  - every damaged kit tool repaired to full durability in the slot it's in.
- Sounds: a tool (pickaxe/axe/shovel) was given or repaired: `item.trident.throw`; the stew was given: `item.bucket.fill_fish` at pitch 2.0.
- Right-click only (left-click can't be detected without polling). Sneak-clicking with an item in hand doesn't use the block, so it doesn't count. The click also tunes the note block as normal.
- Detected by advancement `skelesiege:craft/noteblock_use` (`any_block_use` trigger), so crafting itself runs nothing between clicks.
- Before the refill, the item in the **mainhand** (offhand doesn't count) may be crafted with:

| Mainhand | Cost | Result | Sound (pitch) |
|---|---|---|---|
| Shiny Gold | 1 Shiny Gold | +5 `Gold` | `item.horse_armor.unequip` (1.0) |
| Chipped Iron | 1 Chipped Iron | +1 `Gold` | `item.horse_armor.unequip` (1.0) |
| Crushed Pebbles | 1 Crushed Pebbles | 1 Wall I | `block.gravel.break` (1.0) |
| Broken Hilt | 1 Broken Hilt | 1 Dim Torch | `item.flintandsteel.use` (1.0) |
| Sturdy Pickaxe | 5 `Gold` | 1 Hearty Armor | `block.anvil.place` (0.5) |
| Sharp Axe | 5 `Gold` | 4 Kazie Potion | `block.brewing_stand.brew` (1.5) |
| Solid Shovel | 5 `Gold` | 32 Wall III | `ui.stonecutter.take_result` (0.75) |

- A tool craft only happens with an undamaged tool. A damaged one is treated as an empty hand: nothing is crafted, and the refill repairs it (click again to craft).
- A tool craft with less than 5 `Gold` plays `block.fire.extinguish` (0.5) and tells the player "Requires 5 Gold to craft". The kit refill still runs.

### Items
- Defined in `tools/gen_items.py`, which writes one loot table each, `skelesiege:item/<id>`, used by both `item/give` and the crafting. Edit the script and run `python tools/gen_items.py` rather than editing the JSON.
- Name not bold or italic, lore in purple. Every item is tagged `custom_data {skelesiege:{item:"<id>", tool:1b|0b}}` (`tool` is 1b only for the pickaxe, axe and shovel).

| id | Name (color) | Base item | Notes |
|---|---|---|---|
| `sturdy_pickaxe` | Sturdy Pickaxe (aqua) | iron pickaxe | +1 knockback resistance in mainhand, Knockback I without glint |
| `sharp_axe` | Sharp Axe (aqua) | iron axe | |
| `solid_shovel` | Solid Shovel (aqua) | iron shovel | |
| `middling_stew` | Middling Stew (aqua) | suspicious stew | Eat any time, no food or effects, leaves no bowl |
| `shiny_gold` | Shiny Gold (gold) | raw gold | |
| `crushed_pebbles` | Crushed Pebbles (gold) | melon seeds | |
| `chipped_iron` | Chipped Iron (gold) | iron nugget | |
| `broken_hilt` | Broken Hilt (gold) | stick | |
| `hearty_armor` | Hearty Armor (red) | iron chestplate | +20 max health when worn, no armor points |
| `kazie_potion` | Kazie Potion (red) | splash potion | Fire-resistance color, stacks to 64. Carries a hidden 1-minute Hero of the Village as a splash marker (see Effects) |
| `wall_iii` | Wall III (red) | polished andesite | |
| `wall_i` | Wall I (red) | gravel | |
| `dim_torch` | Dim Torch (red) | soul torch | |
| `membrance_flame` | Membrance Flame (light purple) | fire charge | Lights fire as normal; see Scavenging |

- Tools are iron with vanilla durability (251 uses) and Unbreaking III (no glint, hidden in the tooltip) and +2 attack in mainhand (3 total; the lore's "+1 Dmg" is in the game's 1:3 scale).
- All items attack fast in the mainhand (attack speed 1024, so there's no cooldown and spam-clicking does full damage, like pre-1.9).
- Every item can break `#skelesiege:can_destroy` and be placed on `#skelesiege:can_place_on`.
- The tooltip hides attributes, enchantments, potion effects and the break/place block lists. The lore describes the item instead.
- Not implemented yet: the stew's "Eat: Start Round", the Kazie Potion's AoE damage to anything but enemies, the pickaxe's KB-Reflow beyond its attributes, and the walls' layers.

### Block lists
- Three lists, edited as structures in `data/skelesiege/structure/lists/`:
  - `can_destroy.nbt`: blocks that can be broken and placed on.
  - `can_place_on.nbt`: blocks that can only be placed on.
  - `no_interact.nbt`: blocks that can't be touched at all. No item lists them, so in adventure mode they can't be broken or built on.
- Load one in-game with `/place template skelesiege:lists/can_place_on`, edit it, then save it again with a structure block. Only the blocks in the structure's palette matter; block states are ignored.
- Then run `python tools/gen_block_tags.py` to regenerate the tags. It stops with an error if a block is in more than one list. Wall-mounted variants (`soul_torch` → `soul_wall_torch`, `oak_sign` → `oak_wall_sign`, also banners, heads and coral fans) are added automatically:
  - `#skelesiege:can_destroy`: `can_destroy`.
  - `#skelesiege:can_place_on`: `#skelesiege:can_destroy` plus `can_place_on`.
  - `#skelesiege:map_allowed`: `#skelesiege:can_place_on` plus `no_interact`, air and cave air. Used by the map editor's block check.
  - `#skelesiege:erosion_soft`: `can_destroy` without logs and wool. What erosion turns to air when logs and wool are left alone.

## Support: Map Maker
Targets Minecraft Java 26.4+ (`pack.mcmeta` min_format 129). Copy or clone this folder into `<world>/datapacks/`, then `/reload`. Assumes a fresh world (library layout changed from the 8-block-mid version).

| Command | What it does |
|---|---|
| `/function skelesiege:help` | List commands |
| `/function skelesiege:editor/new {type:"mid"}` | Fresh `head`/`mid`/`tail` piece with default terrain in the editor (x≈10000), teleports you there |
| `/function skelesiege:editor/new_preset {length:64}` | Fresh whole-map preset, interior length 32, 48, 64, 80 or 96 |
| `/function skelesiege:editor/load {type:"mid",name:"bridge"}` | Load a saved `head`/`mid`/`tail`/`preset` into the editor |
| `/function skelesiege:editor/check` | Run the obsidian path check (also reports how far the path reaches) and the block check |
| `/function skelesiege:editor/save {name:"bridge"}` | Check (path + blocks), then save (same name overwrites) |
| `/function skelesiege:editor/force_save {name:"bridge"}` | Save without either check |
| `/function skelesiege:pieces/list` | Show saved pieces and presets |
| `/function skelesiege:pieces/remove {type:"mid",name:"bridge"}` | Remove a piece or preset |
| `/function skelesiege:map/generate_random {mids:3}` | Random arena: head + 1-5 random mids + tail (default sections where a type has none) |
| `/function skelesiege:map/generate_preset {name:"canyon"}` | Generate a saved preset as the arena |
| `/function skelesiege:map/generate_preset_random` | Generate a random saved preset |
| `/function skelesiege:map/clear` | Wipe the arena |

### Sizes
- Head and tail: 8 interior columns + their end wall. Mids: 16 columns.
- Random arena interior = 16 + 16 x mids (32-96). Presets: 32, 48, 64, 80 or 96, with both end walls.
- Interior is 9 wide (z -4..4) and 16 tall (y -63..-48), inside walls at z=±5, glass ceiling y=-47, bedrock floor y=-64.

### Path rules
- Each step moves x+1 and changes at most one of y or z by 1.
- The map's first obsidian is always in its first interior column (map x=0) at any y/z. Exactly one obsidian is allowed in that column; it is found automatically, and the origin armor stand (tag `skelesiege_origin`) stands on it. Its position is saved in `storage skelesiege:data arena.start`.
- The last obsidian has no fixed position.
- Pieces line up at fixed "open ends", y=-57, z=0:

| Type | Start (first column) | End (last column) | Check passes when |
|---|---|---|---|
| head | anywhere (detected) | 7 -57 0 (local) | path joins start to exit |
| mid | 0 -57 0 (local) | 15 -57 0 (local) | path joins entry to exit |
| tail | 0 -57 0 (local) | anywhere | entry obsidian exists |
| preset | anywhere (detected) | anywhere | start obsidian exists |

- In the editor the first interior column is x=10000. The check always reports the furthest column the path reaches.

### Block check
- Every block in the saved volume (interior, walls and ceiling) must be in `#skelesiege:map_allowed` (see Block lists). The check reports how many blocks are not.
- It works on a copy of the editor at the same x, z 32..42, y -63..-47, and clears that area afterwards, so don't build there.

### Coordinates
- Arena: head wall x=-1, interior x 0..L-1, end wall x=L (L = interior length). Mids of a random arena start at x=8, 24, 40, 56, 72. Arena info (length, start, preset name) is in `storage skelesiege:data arena`.
- Editor: x 9999..10096 at most (head/preset wall at 9999, interior from 10000). Block-check scratch area at the same x, z 32..42.
- Libraries (stored in the world, force-loaded, every piece sealed in barrier):
  - head/mid/tail: x 20000..20143, z 0..24, 8 x 2 cells stacked 20 high (320 slots).
  - presets: x 30000..30099, z 0..48, 1 x 4 cells stacked 20 high (80 slots).

### Notes
- Pieces live **in the world**, with names and slots in `storage skelesiege:pieces`. Structure-block saves triggered by redstone only save to memory in Java, so a datapack can't write `.nbt` files reliably. To share pieces, share the world.
- Saved pieces include their side walls and ceiling (plus end walls for head/tail/preset), so glass can be swapped for custom blocks. Generation only adds the bedrock floor.
- Names: stick to lowercase letters, digits, `_` and `-`. Avoid quotes.
- The path check and start detection temporarily use `structure_void` as a marker, so don't build with structure voids anywhere in a piece. Obsidian in the walls or ceiling is ignored.
