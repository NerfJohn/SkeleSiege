# Round only (from skelesiege:enemy/tick): the Undead Midget countdown (#midget, ticks, full = #midget_max = 3 min).
# Kept through Midgame, reset by Pregame and Lobby. At 0 it restarts and, unless any midget is still out, spawns 3 at the arena spawn.
scoreboard players remove #midget skelesiege 1
execute if score #midget skelesiege matches 1.. run return 0
scoreboard players operation #midget skelesiege = #midget_max skelesiege
execute if entity @e[type=zombie,tag=skelesiege_midget] run return 0
execute unless entity @e[type=armor_stand,tag=skelesiege_origin] run return 0
execute at @e[type=armor_stand,tag=skelesiege_origin,limit=1] run function skelesiege:enemy/internal/spawn_midget
execute at @e[type=armor_stand,tag=skelesiege_origin,limit=1] run function skelesiege:enemy/internal/spawn_midget
execute at @e[type=armor_stand,tag=skelesiege_origin,limit=1] run function skelesiege:enemy/internal/spawn_midget
execute as @a at @s run playsound minecraft:entity.elder_guardian.curse record @s ~ ~ ~ 1 0.5
