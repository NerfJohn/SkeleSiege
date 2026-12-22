# Runs every tick.
# Game: joins, deaths, ALIVE count, game over, state timers.
function skelesiege:game/internal/tick
# Mining rewards: ALIVE players get 1 Shiny Gold per white concrete powder broken (their vanilla drop is
# removed by the overridden minecraft:blocks/white_concrete_powder loot table). Everyone else's counts are just cleared.
execute as @a[scores={skelesiege.state=1,skelesiege.mined_powder=1..}] at @s run function skelesiege:mine/reward {id:"shiny_gold",obj:"skelesiege.mined_powder",sound:"block.anvil.place",pitch:2.0}
scoreboard players reset @a[scores={skelesiege.mined_powder=1..}] skelesiege.mined_powder
# Undead Midget kills count as Skele Soldier kills (scavenging and push slowdown).
execute as @a[scores={skelesiege.zkills=1..}] run function skelesiege:enemy/internal/zombie_kills
# Enemies: Kazie hits, return to spawn after 30 s, soldier spawning and the midget timer during Round.
function skelesiege:enemy/tick
# Spawn push countdown (Round only): slowed by collective kills, sped up by enemies 8+ blocks past the spawn.
function skelesiege:push/tick
# Erosion around a random third of the enemies every 20 s, Round and Midgame only.
function skelesiege:erosion/tick
# Scavenging: every 50 enemy kills, an ALIVE player rolls for a scavenged item (count reset when set to ALIVE).
execute as @a[scores={skelesiege.state=1,skelesiege.kills=50..}] run function skelesiege:scavenge/roll
# Effects (saturation, regeneration, strength, absorption, Kazie auto-drink) for every player.
execute as @a at @s run function skelesiege:effects/player
