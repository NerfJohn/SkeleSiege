# Runs every tick (from skelesiege:tick): Kazie hits, the 30 s return to spawn, and spawning during Round.
# Enemies = Skele Soldiers and Undead Midgets (tag skelesiege_enemy).
# Latest Kazie thrower (any splash potion thrown) gets the kill credit for Kazie damage.
execute if entity @a[scores={skelesiege.threw=1..}] run tag @a remove skelesiege_thrower
tag @a[scores={skelesiege.threw=1..},limit=1,sort=random] add skelesiege_thrower
scoreboard players reset @a[scores={skelesiege.threw=1..}] skelesiege.threw
# Enemies splashed by a Kazie Potion (its hidden Hero of the Village marker) take 12 damage (4 in the game's 1:3 scale).
execute as @e[tag=skelesiege_enemy,predicate=skelesiege:effect/has_hero] run function skelesiege:enemy/internal/kazie_hit
# Each enemy's lifetime; at 30 s (600 ticks) it goes back to the arena spawn.
scoreboard players add @e[tag=skelesiege_enemy] skelesiege.life 1
execute as @e[tag=skelesiege_enemy,scores={skelesiege.life=600..}] run function skelesiege:enemy/internal/return
# Soldier spawning: Round only, 4-tick cooldown (5 per second), at most 15 + 5 per ALIVE player (35 max).
execute if score #spawncd skelesiege matches 1.. run scoreboard players remove #spawncd skelesiege 1
execute if score #state skelesiege matches 2 unless score #spawncd skelesiege matches 1.. run function skelesiege:enemy/internal/try_spawn
# Undead Midgets: 3 every 3 min of Round (skipped while any are still out).
execute if score #state skelesiege matches 2 run function skelesiege:enemy/internal/midget_timer
