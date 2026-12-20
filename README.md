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
    - items + crafting
    - effects
        - STR, REGEN, SATURATION, ABSORPTION
        - based on state
        - includes axe, stew, kazie*2, armor, planks/wool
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

## Simplify
- Mapmaker
    - keep current features
    - add "uses allowed blocks" check to all types/preset saves
        - all blocks must be within "can_destroy", "can_place_on", or "no_interact" nbts (see root)
        - filler blocks (e.g. air) and variants (e.g. torch vs wall torch) allowed
- Player State
    - keep current features (e.g. ALIVE, DEAD, LOBBY)
- Scoreboard
    - keep current features (Skele Siege board with Players/Gold)
- Items
    - each item has "can_destroy" and "can_place_on" tags (based on new nbts- replace old tag lists)
    - items cannot iteract with blocks in "no_interact" nbt
    - each item has command to get it directly
    - Tools (aqua, no italics/bold, purple lore)
        - Sturdy Pickaxe
            - iron pickaxe (breakable, standard durability)
            - gives 100% Knockback resist
            - Knockback I (no glint)
            - lore (see below- lines begin with '>')
                - \> N-block: Craft Armor
                - \> Hold: +1 Dmg, KB-Reflow
        - Sharp Axe
            - iron axe (breakable, standard durability)
            - lore (see below- lines begin with '>')
                - \> N-block: Craft Potion
                - \> Hold: +1 Dmg, STR-Rebuff
        - Solid Shovel
            - iron shovel (breakable, standard durability)
            - lore (see below- lines begin with '>')
                - \> N-block: Craft Wall III
                - \> Hold: +1 Dmg
        - Middling Stew
            - suspicious stew (no effect)
            - can always eat, consume bowl on eating
            - lore (see below- lines begin with '>')
                - \> Eat: Start Round
                - \> Hold: +1 Regen
    - Supplies (gold, no italics/bold, purple lore)
        - Shiny Gold
            - raw gold
            - lore (see below- lines begin with '>')
                - \> N-block: +5 Gold
        - Crushed Pebbles
            - melon seeds
            - lore (see below- lines begin with '>')
                - \> N-block: Craft Wall I
        - Chipped Iron
            - iron nugget
            - lore (see below- lines begin with '>')
                - \> N-block: +1 Gold
        - Broken Hilt
            - stick
            - lore (see below- lines begin with '>')
                - \> N-block: Craft Dim Torch
    - Equipment (red, no italics/bold, purple lore)
        - Hearty Armor
            - iron chestplate (breakable, standard durability)
            - +20 Health Boost, +0 armor points (on wearing)
            - lore (see below- lines begin with '>')
                - \> Wear: +1 Regen, +20 Health
        - Kazie Potion
            - splash potion (fire resistance coloring)
            - no effect, stackable (up to 64)
            - lore (see below- lines begin with '>')
                - \> Throw: AoE Dmg, STR + HLTH
                - \> Inventory: Auto STR + HLTH
        - Wall III
            - polished andesite
            - lore (see below- lines begin with '>')
                - \> Place: 3-layer barrier
        - Wall I
            - gravel
            - lore (see below- lines begin with '>')
                - \> Place: 1-layer barrier
        - Dim Torch
            - soul torch
            - lore (see below- lines begin with '>')
                - \> Place: 1-layer lighting
    - Special (light purple, no italics/bold, purple lore)
        - Membrance Flame
            - fire charge
            - lore (see below- lines begin with '>')
                - \> Place: Revive Player
- Crafting
    - keep noteblock "craft on click" feature
    - note: edit all sounds to be heard by all nearby players
    - keep "replace/repair tools and stew" mechanic (given new item replacements)
        - re-use sounds + sound rules
    - keep "pick/axe/shovel craft" mechanics (given new item replacements)
        - re-use sounds/message + sound/message rules
        - maintain costs at 5 gold for armor/potion/wall III
    - keep/re-use "gold to scoreboard" mechanic (given new item replacements)
    - click with crushed pebbles
        - consume 1 crushed pebbles
        - give 1 Wall I to executing player
        - play "gravel.break" sound at pitch 1.0 at executing player for all nearby players
    - click with chipped iron
        - consume 1 chipped iron
        - increment scoreboard gold counter by 1
        - play same sound effect used for shiny gold craft at executing player for all nearby players
    - click with broken hilt
        - consume 1 broken hilt
        - give 1 Dim torch to executing player
        - play "flintandsteel.use" sound at pitch 1.0 at executing player for all nearby players
- Scavenging
    - remove scavenge mechanics for gold ore and light gray concrete powder
    - replace old mechanics with one for breaking white concrete powder
        - gives 1 "Shiny Gold" per broken powder
        - play "anvil.place" sound at pitch 2.0 at executing player for all nearby players
    - upon using a fire charge (ie membrance flame)
        - if at least one player in DEAD state is online
            - switch nearest DEAD player to alive
            - teleport said player to spawn (ie armor stand in arena)
            - play "zombie.convert" sound and pitch 1.0 to all players
        - else
            - play "ghast.scream" at pitch 0.5 to all players
            - show text messages to executing player (with "Skele Siege" header) (light purple, italics)
                - "Drink with me- today's gone by..."

## Gameplay
Install and `/reload` the same way as the map maker below. `/function skelesiege:help` lists every command.

| Command | What it does |
|---|---|
| `/function skelesiege:player/set_state {player:"Steve",state:"alive"}` | Set a player's state: `alive`, `dead` or `lobby`. `player` is a name or selector (`@s`, `@a`, ...) |
| `/function skelesiege:item/give {id:"sturdy_pickaxe"}` | Give yourself an item: `sturdy_pickaxe`, `sharp_axe`, `solid_shovel`, `middling_stew`, `malleable_gold`, `tough_clay`, `hearty_armor`, `kazie_potion`, `wall_iii` |

### Scoreboard
- Sidebar objective `skelesiege.sidebar`, shown as **Skele Siege** (bold, underlined, red), with two fake players (scores in gold):
  - `Players` (name in light gray): number of ALIVE players. Recounted on `/reload` and on every `player/set_state`, so it can go stale (e.g. when a player leaves).
  - `Gold` (name in gold): the team's shared gold. Kept across `/reload`. Change it with e.g. `/scoreboard players set Gold skelesiege.sidebar 20`.

### Player state
- Stored in scoreboard `skelesiege.state`: `0` (or no score) = LOBBY, `1` = ALIVE, `2` = DEAD. Select with e.g. `@a[scores={skelesiege.state=1}]`.
- Setting a state changes only the score. Gamemode, teleports, etc. are not touched yet.

### Mining supplies
- An ALIVE player who breaks **light gray concrete powder** gets 1 Tough Clay; breaking **gold ore** gives 1 Malleable Gold. The item goes straight into the inventory (dropped at their feet if full).
- Sounds, heard only by that player (`record` category): concrete powder `block.gravel.break` at pitch 0.75, gold ore `block.anvil.place` at pitch 2.0.
- Counted with mined-block stats (`skelesiege.mined_clay`, `skelesiege.mined_gold`) and handed out by `skelesiege:tick`.
- `data/minecraft/loot_table/blocks/gold_ore.json` and `light_gray_concrete_powder.json` override vanilla so ALIVE players get no normal drop. Anyone else (and explosions or `destroy` fills) still gets vanilla drops.

### Noteblock crafting
- An ALIVE player right-clicking a note block gets:
  - any missing Sturdy Pickaxe / Sharp Axe / Solid Shovel / Middling Stew (inventory, hotbar and offhand are checked);
  - every damaged kit tool repaired to full durability in the slot it's in.
- Sounds, heard only by the receiving player, in the note block sound category (`record`) at volume 1 (minVolume 1):
  - a tool (pickaxe/axe/shovel) was given or repaired: `item.trident.throw`;
  - the stew was given: `item.bucket.fill_fish` at pitch 2.0.
- Right-click only (left-click can't be detected without polling). Sneak-clicking with an item in hand doesn't use the block, so it doesn't count. The click also tunes the note block as normal.
- Detected by advancement `skelesiege:craft/noteblock_use` (`any_block_use` trigger), so crafting itself runs nothing between clicks.
- Before the refill, the item in the **mainhand** (offhand doesn't count) may be crafted with:

| Mainhand | Cost | Result | Sound (pitch) |
|---|---|---|---|
| Malleable Gold | 1 Malleable Gold | +5 `Gold` | `item.horse_armor.unequip` (1.0) |
| Tough Clay | 1 Tough Clay | 16 Wall III | `ui.stonecutter.take_result` (0.75) |
| Sturdy Pickaxe | 5 `Gold` | 1 Hearty Armor | `block.anvil.place` (0.5) |
| Sharp Axe | 5 `Gold` | 4 Kazie Potion | `block.brewing_stand.brew` (1.5) |
| Solid Shovel | 5 `Gold` | 4 Wall III | `ui.stonecutter.take_result` (0.75) |

- A tool craft with less than 5 `Gold` plays `block.fire.extinguish` (0.5) and tells the player "Requires 5 Gold to craft". The kit refill still runs.

### Items
- Defined once each as a loot table, `skelesiege:item/<id>`, used by both `item/give` and the noteblock.
- Name not bold or italic: tools/stew in aqua, supplies (Malleable Gold, Tough Clay) in gold, crafted items (Hearty Armor, Kazie Potion, Wall III) in red. Lore in purple. Every item is tagged `custom_data {skelesiege:{item:"<id>", tool:1b|0b}}`.
- All items attack fast in the mainhand (attack speed 1024, so there's no cooldown and spam-clicking does full damage, like pre-1.9).
- Tools are iron with vanilla durability (251 uses), +2 attack in mainhand (3 total), and can break `#skelesiege:can_destroy`.
- The pickaxe also has +1 knockback resistance in mainhand and Knockback I without glint.
- The stew can be eaten any time, gives no food or effects, and leaves no bowl.
- Every item has the same break/place lists as the tools, so Wall III can be placed on `#skelesiege:can_place_on`.
- Hearty Armor is an iron chestplate with +20 max health when worn and no armor points.
- Kazie Potion is a splash potion in the fire-resistance color, stackable to 64, carrying 1 minute of Hero of the Village as a marker effect.
- The tooltip hides attributes, enchantments, potion effects and the break/place block lists. The lore describes the item instead.
- Not implemented yet: the lore's "Hold" effects beyond the attributes (axe's Dmg Enhance, stew's +1 Regen), the stew's "Eat", Hearty Armor's +1 Regen, the Kazie Potion's Throw/Hold/Restoration effects, and Wall III's layers.

### Block lists
- Edit the lists as structures: `data/skelesiege/structure/lists/can_destroy_can_place_on.nbt` and `can_place_on.nbt`. Load one in-game with `/place template skelesiege:lists/can_place_on`, edit it, then save it again with a structure block. Only the blocks in the structure's palette matter; block states are ignored.
- Then run `python tools/gen_block_tags.py` to regenerate the tags:
  - `#skelesiege:can_destroy`: the blocks in `can_destroy_can_place_on`, i.e. blocks that can be broken and placed on.
  - `#skelesiege:can_place_on`: `#skelesiege:can_destroy` plus the blocks in `can_place_on`.
- Items use them as `can_break={blocks:"#skelesiege:can_destroy"}` / `can_place_on={blocks:"#skelesiege:can_place_on"}`.

## Support: Map Maker
Targets Minecraft Java 26.4+ (`pack.mcmeta` min_format 129). Copy or clone this folder into `<world>/datapacks/`, then `/reload`. Assumes a fresh world (library layout changed from the 8-block-mid version).

| Command | What it does |
|---|---|
| `/function skelesiege:help` | List commands |
| `/function skelesiege:editor/new {type:"mid"}` | Fresh `head`/`mid`/`tail` piece with default terrain in the editor (x≈10000), teleports you there |
| `/function skelesiege:editor/new_preset {length:64}` | Fresh whole-map preset, interior length 32, 48, 64, 80 or 96 |
| `/function skelesiege:editor/load {type:"mid",name:"bridge"}` | Load a saved `head`/`mid`/`tail`/`preset` into the editor |
| `/function skelesiege:editor/check` | Run the obsidian path check (also reports how far the path reaches) |
| `/function skelesiege:editor/save {name:"bridge"}` | Check, then save (same name overwrites) |
| `/function skelesiege:editor/force_save {name:"bridge"}` | Save without the check |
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

### Coordinates
- Arena: head wall x=-1, interior x 0..L-1, end wall x=L (L = interior length). Mids of a random arena start at x=8, 24, 40, 56, 72. Arena info (length, start, preset name) is in `storage skelesiege:data arena`.
- Editor: x 9999..10096 at most (head/preset wall at 9999, interior from 10000).
- Libraries (stored in the world, force-loaded, every piece sealed in barrier):
  - head/mid/tail: x 20000..20143, z 0..24, 8 x 2 cells stacked 20 high (320 slots).
  - presets: x 30000..30099, z 0..48, 1 x 4 cells stacked 20 high (80 slots).

### Notes
- Pieces live **in the world**, with names and slots in `storage skelesiege:pieces`. Structure-block saves triggered by redstone only save to memory in Java, so a datapack can't write `.nbt` files reliably. To share pieces, share the world.
- Saved pieces include their side walls and ceiling (plus end walls for head/tail/preset), so glass can be swapped for custom blocks. Generation only adds the bedrock floor.
- Names: stick to lowercase letters, digits, `_` and `-`. Avoid quotes.
- The path check and start detection temporarily use `structure_void` as a marker, so don't build with structure voids anywhere in a piece. Obsidian in the walls or ceiling is ignored.
