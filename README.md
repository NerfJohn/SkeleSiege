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
- Support: Maps
    - map = bedrock/black glass tube with obsidian path for advancing
    - map height map to allow ~6 blocks up or down with at least 3 left over for space (16 spaces- +2 for roof/floor)
        - maps are 9 blocks wide (11 with walls)
        - lengths of 32-96 block maps (16 block chunks, +2 for walls)
        - options of pre-made maps or "randomized" map
            - randomized map has 8 block head, 8 block tail, and 1-5 mid sections
            - randomized map allows mid-section count selection
        - mapmaking support
            - funcs to add/edit/remove from random map piece library
            - funcs to add/edit/remove from pre-made library
                (new includes choosing a length- 32-96 internal length in 16 block chunks)
            - funcs to generate random map or generate preset as arena


## Usage (Step 1 datapack)
Targets Minecraft Java 26.4+ (`pack.mcmeta` min_format 129). Copy or clone this folder into `<world>/datapacks/`, then `/reload`.

| Command | What it does |
|---|---|
| `/function skelesiege:help` | List commands |
| `/function skelesiege:editor/new {type:"mid"}` | Fresh `head`/`mid`/`tail` piece with default terrain in the editor (x≈10000), teleports you there |
| `/function skelesiege:editor/load {type:"mid",name:"bridge"}` | Load a saved piece into the editor |
| `/function skelesiege:editor/check` | Run the obsidian path check |
| `/function skelesiege:editor/save {name:"bridge"}` | Check, then save (same name overwrites) |
| `/function skelesiege:editor/force_save {name:"bridge"}` | Save without the check |
| `/function skelesiege:pieces/list` | Show the piece pool |
| `/function skelesiege:pieces/remove {type:"mid",name:"bridge"}` | Remove a piece from the pool |
| `/function skelesiege:map/generate_byok` | Random arena from the pool (default sections where a type has none) |
| `/function skelesiege:map/clear` | Wipe the arena |

### Coordinates
- Arena: x -1..64, y -64..-47, z -5..5. Bedrock floor y=-64, glass ceiling y=-47, path height y=-57.
- Head = x -1..7 (x=-1 is the end wall), mids = 8..15, 16..23, ... 48..55, tail = 56..64 (x=64 is the end wall).
- Every piece's path starts and ends with obsidian at y=-57, z=0 (editor: x=10000 and x=10007).
- Path rule: each step moves x+1, and changes at most one of y or z by 1.
- Saved pieces include their side walls (z=±5) and ceiling (y=-47), plus the end wall for head/tail, so glass can be swapped for custom blocks. Generation only adds the bedrock floor.
- Origin armor stand (tag `skelesiege_origin`) stands on the obsidian at x=0, z=0.

### Notes
- Pieces are stored **in the world**, in a library at x 20000..20143, z 0..143, y -63..-47 (144 slots), with names in `storage skelesiege:pieces`. Structure-block saves triggered by redstone only save to memory in Java, so a datapack can't write `.nbt` files reliably. To share pieces, share the world.
- The arena, editor and library chunks are force-loaded.
- Piece names: stick to lowercase letters, digits, `_` and `-`. Avoid quotes.
- The path check temporarily uses `structure_void` as a marker, so don't build with structure voids anywhere in a piece. Obsidian in the walls or ceiling is ignored by the check.
