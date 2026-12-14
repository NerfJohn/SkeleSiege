# Depth-first search along the path. Runs positioned at an obsidian block; #depth = x offset (0..7).
execute if entity @e[type=marker,tag=skelesiege_end,distance=..0.1] run return run scoreboard players set #found skelesiege 1
execute if score #depth skelesiege matches 7.. run return 0
scoreboard players add #depth skelesiege 1
execute if score #found skelesiege matches 0 positioned ~1 ~ ~ if block ~ ~ ~ minecraft:obsidian run function skelesiege:editor/internal/path_step
execute if score #found skelesiege matches 0 positioned ~1 ~1 ~ if block ~ ~ ~ minecraft:obsidian run function skelesiege:editor/internal/path_step
execute if score #found skelesiege matches 0 positioned ~1 ~-1 ~ if block ~ ~ ~ minecraft:obsidian run function skelesiege:editor/internal/path_step
execute if score #found skelesiege matches 0 positioned ~1 ~ ~1 if block ~ ~ ~ minecraft:obsidian run function skelesiege:editor/internal/path_step
execute if score #found skelesiege matches 0 positioned ~1 ~ ~-1 if block ~ ~ ~ minecraft:obsidian run function skelesiege:editor/internal/path_step
scoreboard players remove #depth skelesiege 1
# Dead end: mark it so it is never re-explored (restored by editor/check).
execute if score #found skelesiege matches 0 run setblock ~ ~ ~ minecraft:structure_void
