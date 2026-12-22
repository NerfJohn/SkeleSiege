# Runs on /reload and world load.
scoreboard objectives add skelesiege dummy
# Constants: #12 = library z spacing, #19 = library layer (y) spacing.
scoreboard players set #12 skelesiege 12
scoreboard players set #19 skelesiege 19
# #5 = extra Skele Soldiers allowed per ALIVE player.
scoreboard players set #5 skelesiege 5

# Player state: 0 (or unset) = LOBBY, 1 = ALIVE, 2 = DEAD. Set with skelesiege:player/set_state.
scoreboard objectives add skelesiege.state dummy
data modify storage skelesiege:data states set value {lobby:0,alive:1,dead:2}
# Blocks mined (stat), turned into Shiny Gold for ALIVE players by skelesiege:tick.
scoreboard objectives add skelesiege.mined_powder minecraft.mined:minecraft.white_concrete_powder
# Old mining stats (gold ore / light gray concrete powder), no longer used.
scoreboard objectives remove skelesiege.mined_clay
scoreboard objectives remove skelesiege.mined_gold
# Effects (skelesiege:effects/player): Kazie strength timer (ticks), "no more Kazie" action bar timer,
# standing on planks/wool (1 = yes, kept while airborne), and health (rounded up) to spot low health cheaply.
scoreboard objectives add skelesiege.kazie dummy
scoreboard objectives add skelesiege.warn dummy
scoreboard objectives add skelesiege.floor dummy
scoreboard objectives add skelesiege.health health
# Health only comes back through the Regeneration effects.
gamerule natural_health_regeneration false
# Broken blocks drop nothing (supplies like Shiny Gold are given straight to the inventory instead).
gamerule block_drops false
# Mobs drop nothing and can't grief, and nothing spawns naturally: drops and spawns only come from the game.
gamerule mob_drops false
gamerule mob_griefing false
gamerule spawn_mobs false
gamerule spawn_monsters false
# Enemies (Skele Soldiers and Undead Midgets, tag skelesiege_enemy; skelesiege:enemy/tick): lifetime in ticks (back to spawn at 600), skeleton kills per player (scavenge roll at 50),
# and splash potions thrown (the latest thrower gets kill credit for Kazie damage).
scoreboard objectives add skelesiege.life dummy
scoreboard objectives add skelesiege.kills minecraft.killed:minecraft.skeleton
scoreboard objectives add skelesiege.threw minecraft.used:minecraft.splash_potion
# Spawn push (skelesiege:push/tick): kills since the last tick (summed into #push_kills), the countdown (#push, ticks,
# full = #push_max = 3 min) and pause credit (#push_pause, ticks). Kept across /reload.
scoreboard objectives add skelesiege.push_kills minecraft.killed:minecraft.skeleton
# Undead Midget (zombie) kills, added to both counts above every tick (skelesiege:enemy/internal/zombie_kills).
scoreboard objectives add skelesiege.zkills minecraft.killed:minecraft.zombie
scoreboard players set #push_max skelesiege 3600
execute unless score #push skelesiege matches -2147483648.. run function skelesiege:push/internal/reset
# Undead Midgets (skelesiege:enemy/internal/midget_timer): countdown in ticks (#midget, full = #midget_max = 3 min), Round only.
scoreboard players set #midget_max skelesiege 3600
execute unless score #midget skelesiege matches -2147483648.. run scoreboard players operation #midget skelesiege = #midget_max skelesiege
# Every player is on one team: no hitting each other, no pushing each other (mobs still push and are pushed).
team add skelesiege
team modify skelesiege friendlyFire false
team modify skelesiege collisionRule pushOtherTeams
team join skelesiege @a
# Game state machine (skelesiege:game/*). #state: 0 = Lobby, 1 = Pregame, 2 = Round, 3 = Midgame.
# #timer: ticks left in the state (-1 = unlimited). #tod: time of day step (0 day, 1 night, 2 sunrise).
execute unless score #state skelesiege matches 0.. run scoreboard players set #state skelesiege 0
execute unless score #timer skelesiege matches -2147483648.. run scoreboard players set #timer skelesiege -1
execute unless score #tod skelesiege matches 0.. run scoreboard players set #tod skelesiege 0
# Deaths, leaving (to spot rejoins), seen (to spot first joins), and stew eaten this state (stew skip).
scoreboard objectives add skelesiege.deaths deathCount
scoreboard objectives add skelesiege.left minecraft.custom:minecraft.leave_game
scoreboard objectives add skelesiege.seen dummy
scoreboard objectives add skelesiege.ate dummy
# Players online now count as seen, so installing or reloading the pack doesn't reset anyone.
scoreboard players set @a skelesiege.seen 1
# State timers in ticks (set with game/set_timer, kept across reloads), and the accepted values.
execute unless data storage skelesiege:data timers run data modify storage skelesiege:data timers set value {pregame:-1,round:6000,midgame:1200}
data modify storage skelesiege:data timeropts set value {pregame:{"1":1200,"2":2400,"3":3600,"4":4800,"5":6000,"6":7200,"7":8400,"8":9600,"9":10800,"10":12000,"11":13200,"12":14400,"13":15600,"14":16800,"15":18000,"16":19200,"17":20400,"18":21600,"19":22800,"20":24000,"21":25200,"22":26400,"23":27600,"24":28800,"25":30000,"26":31200,"27":32400,"28":33600,"29":34800,"30":36000,unlimited:-1},round:{"1":1200,"2":2400,"3":3600,"4":4800,"5":6000,"6":7200,"7":8400,"8":9600,"9":10800,"10":12000,"11":13200,"12":14400,"13":15600,"14":16800,"15":18000,"16":19200,"17":20400,"18":21600,"19":22800,"20":24000,"21":25200,"22":26400,"23":27600,"24":28800,"25":30000,"26":31200,"27":32400,"28":33600,"29":34800,"30":36000},midgame:{"1":1200,"2":2400,"3":3600,"4":4800,"5":6000,"6":7200,"7":8400,"8":9600,"9":10800,"10":12000,"11":13200,"12":14400,"13":15600,"14":16800,"15":18000,"16":19200,"17":20400,"18":21600,"19":22800,"20":24000,"21":25200,"22":26400,"23":27600,"24":28800,"25":30000,"26":31200,"27":32400,"28":33600,"29":34800,"30":36000,unlimited:-1,instant:0}}
# Time only changes with the game state; no death screen; inventories are kept (and cleared by "to DEAD") so
# nothing spills on death.
gamerule advance_time false
gamerule immediate_respawn true
gamerule keep_inventory true
# Item ids accepted by skelesiege:item/give (each has a loot table at skelesiege:item/<id>).
data modify storage skelesiege:data items set value {sturdy_pickaxe:1b,sharp_axe:1b,solid_shovel:1b,middling_stew:1b,shiny_gold:1b,crushed_pebbles:1b,chipped_iron:1b,broken_hilt:1b,hearty_armor:1b,kazie_potion:1b,wall_iii:1b,wall_i:1b,dim_torch:1b,membrance_flame:1b}

# Sidebar "Skele Siege": fake players Players (ALIVE count, updated by set_state) and Gold (shared, kept across reloads).
scoreboard objectives add skelesiege.sidebar dummy
scoreboard objectives modify skelesiege.sidebar displayname {text:"Skele Siege",color:"red",bold:true,underlined:true}
scoreboard objectives modify skelesiege.sidebar numberformat styled {color:"gold"}
scoreboard objectives setdisplay sidebar skelesiege.sidebar
execute store result score Players skelesiege.sidebar if entity @a[scores={skelesiege.state=1}]
execute unless score Gold skelesiege.sidebar matches -2147483648.. run scoreboard players set Gold skelesiege.sidebar 0
scoreboard players display name Players skelesiege.sidebar {text:"Players",color:"gray"}
scoreboard players display name Gold skelesiege.sidebar {text:"Gold",color:"gold"}
# Round: rounds survived this game (set to 0 by Pregame, +1 each Midgame).
scoreboard players display name Round skelesiege.sidebar {text:"Round",color:"blue"}

# Editor geometry per type. Interior always starts at x=10000 (map x=0); ix2 = last interior column.
# x1..x2 is the saved volume (end walls included). sizeX = x2 - x1 + 1. len = interior length.
# fixedStart: entry obsidian must be at (10000,-57,0); otherwise the start is detected anywhere at x=10000.
# fixedExit: path must reach (ix2,-57,0); otherwise it may end anywhere.
data modify storage skelesiege:data types set value []
data modify storage skelesiege:data types append value {id:"head",lib:"pieces",len:8,x1:9999,x2:10007,ix2:10007,sizeX:9,wallLo:1b,wallHi:0b,fixedStart:0b,fixedExit:1b,hint:"Head: one start obsidian anywhere in the first column (x=10000, any y/z). The path must reach the exit at 10007 -57 0."}
data modify storage skelesiege:data types append value {id:"mid",lib:"pieces",len:16,x1:10000,x2:10015,ix2:10015,sizeX:16,wallLo:0b,wallHi:0b,fixedStart:1b,fixedExit:1b,hint:"Mid: the path must run from 10000 -57 0 to 10015 -57 0."}
data modify storage skelesiege:data types append value {id:"tail",lib:"pieces",len:8,x1:10000,x2:10008,ix2:10007,sizeX:9,wallLo:0b,wallHi:1b,fixedStart:1b,fixedExit:0b,hint:"Tail: the path must start at 10000 -57 0 and can end anywhere."}
data modify storage skelesiege:data types append value {id:"preset",lib:"presets",len:32,x1:9999,x2:10032,ix2:10031,sizeX:34,wallLo:1b,wallHi:1b,fixedStart:0b,fixedExit:0b,hint:"Preset (32): one start obsidian anywhere in the first column (x=10000, any y/z). Interior x 10000..10031. The path can end anywhere."}
data modify storage skelesiege:data types append value {id:"preset",lib:"presets",len:48,x1:9999,x2:10048,ix2:10047,sizeX:50,wallLo:1b,wallHi:1b,fixedStart:0b,fixedExit:0b,hint:"Preset (48): one start obsidian anywhere in the first column (x=10000, any y/z). Interior x 10000..10047. The path can end anywhere."}
data modify storage skelesiege:data types append value {id:"preset",lib:"presets",len:64,x1:9999,x2:10064,ix2:10063,sizeX:66,wallLo:1b,wallHi:1b,fixedStart:0b,fixedExit:0b,hint:"Preset (64): one start obsidian anywhere in the first column (x=10000, any y/z). Interior x 10000..10063. The path can end anywhere."}
data modify storage skelesiege:data types append value {id:"preset",lib:"presets",len:80,x1:9999,x2:10080,ix2:10079,sizeX:82,wallLo:1b,wallHi:1b,fixedStart:0b,fixedExit:0b,hint:"Preset (80): one start obsidian anywhere in the first column (x=10000, any y/z). Interior x 10000..10079. The path can end anywhere."}
data modify storage skelesiege:data types append value {id:"preset",lib:"presets",len:96,x1:9999,x2:10096,ix2:10095,sizeX:98,wallLo:1b,wallHi:1b,fixedStart:0b,fixedExit:0b,hint:"Preset (96): one start obsidian anywhere in the first column (x=10000, any y/z). Interior x 10000..10095. The path can end anywhere."}
data modify storage skelesiege:data typelib set value {head:"pieces",mid:"pieces",tail:"pieces",preset:"presets"}

# Library layout: slot -> column (x, spacing dx), row (z, spacing 12), layer (y, spacing 19 from y=-63).
data modify storage skelesiege:data libcfg set value {pieces:{cols:8,rows:2,bx:20001,bz:1,dx:18,cap:320},presets:{cols:1,rows:4,bx:30001,bz:1,dx:100,cap:80}}

# Saved maps (persist in the world save).
execute unless data storage skelesiege:pieces head run data modify storage skelesiege:pieces head set value []
execute unless data storage skelesiege:pieces mid run data modify storage skelesiege:pieces mid set value []
execute unless data storage skelesiege:pieces tail run data modify storage skelesiege:pieces tail set value []
execute unless data storage skelesiege:pieces preset run data modify storage skelesiege:pieces preset set value []
execute unless data storage skelesiege:pieces lib.pieces run data modify storage skelesiege:pieces lib.pieces set value {next:0,free:[]}
execute unless data storage skelesiege:pieces lib.presets run data modify storage skelesiege:pieces lib.presets set value {next:0,free:[]}

# Keep the arena, editor and both libraries loaded so fills/clones always work.
forceload add -16 -16 111 15
forceload add 9984 -16 10111 15
# Scratch copy of the editor for the block check (z 32..42, same x as the editor).
forceload add 9984 32 10111 47
forceload add 20000 0 20143 24
forceload add 30000 0 30099 48

tellraw @a ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Loaded. Run ","color":"gray"},{"text":"/function skelesiege:help","color":"yellow"},{"text":" for commands.","color":"gray"}]
