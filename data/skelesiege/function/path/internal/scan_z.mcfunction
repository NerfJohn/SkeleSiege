# Walks along z (#zi = 0..8) until it finds obsidian.
execute if block ~ ~ ~ minecraft:obsidian run return run summon minecraft:marker ~ ~ ~ {Tags:["skelesiege_start"]}
scoreboard players add #zi skelesiege 1
execute if score #zi skelesiege matches ..8 positioned ~ ~ ~1 run function skelesiege:path/internal/scan_z
