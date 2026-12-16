# Depth-first search along the path. Runs positioned at an obsidian block.
# #depth = column offset from the start (0..#maxd); #reach = furthest column reached.
# Ends at a skelesiege_end marker if there is one (sets #found 1); otherwise explores everything reachable.
scoreboard players operation #reach skelesiege > #depth skelesiege
execute if entity @e[type=marker,tag=skelesiege_end,distance=..0.1] run return run scoreboard players set #found skelesiege 1
execute if score #depth skelesiege >= #maxd skelesiege run return run setblock ~ ~ ~ minecraft:structure_void
scoreboard players add #depth skelesiege 1
execute if score #found skelesiege matches 0 positioned ~1 ~ ~ if block ~ ~ ~ minecraft:obsidian run function skelesiege:path/internal/step
execute if score #found skelesiege matches 0 positioned ~1 ~1 ~ if block ~ ~ ~ minecraft:obsidian run function skelesiege:path/internal/step
execute if score #found skelesiege matches 0 positioned ~1 ~-1 ~ if block ~ ~ ~ minecraft:obsidian run function skelesiege:path/internal/step
execute if score #found skelesiege matches 0 positioned ~1 ~ ~1 if block ~ ~ ~ minecraft:obsidian run function skelesiege:path/internal/step
execute if score #found skelesiege matches 0 positioned ~1 ~ ~-1 if block ~ ~ ~ minecraft:obsidian run function skelesiege:path/internal/step
scoreboard players remove #depth skelesiege 1
# Visited (dead end, or explored): mark it so it is never re-explored. The caller restores structure_void -> obsidian.
execute if score #found skelesiege matches 0 run setblock ~ ~ ~ minecraft:structure_void
