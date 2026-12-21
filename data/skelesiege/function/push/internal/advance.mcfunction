# As/at the origin stand (one block above the spawn obsidian). Moves the spawn to the next path obsidian at x+1
# (same y/z, or y±1, or z±1), picked at random if there are several, staying in the interior. Silently does nothing if none.
kill @e[type=marker,tag=skelesiege_push]
execute store result score #px skelesiege run data get entity @s Pos[0]
execute store result score #py skelesiege run data get entity @s Pos[1]
execute store result score #pz skelesiege run data get entity @s Pos[2]
# The next column must be inside the arena (the end wall is at x = arena.length).
scoreboard players operation #nx skelesiege = #px skelesiege
scoreboard players add #nx skelesiege 1
execute store result score #alen skelesiege run data get storage skelesiege:data arena.length
execute if score #nx skelesiege >= #alen skelesiege run return 0
# Candidates (a marker where the stand would go). Interior: obsidian y -63..-48 (stand y = obsidian y + 1), z -4..4.
execute if block ~1 ~-1 ~ minecraft:obsidian run summon minecraft:marker ~1 ~ ~ {Tags:["skelesiege_push"]}
execute if score #py skelesiege matches ..-48 if block ~1 ~ ~ minecraft:obsidian run summon minecraft:marker ~1 ~1 ~ {Tags:["skelesiege_push"]}
execute if score #py skelesiege matches -61.. if block ~1 ~-2 ~ minecraft:obsidian run summon minecraft:marker ~1 ~-1 ~ {Tags:["skelesiege_push"]}
execute if score #pz skelesiege matches ..3 if block ~1 ~-1 ~1 minecraft:obsidian run summon minecraft:marker ~1 ~ ~1 {Tags:["skelesiege_push"]}
execute if score #pz skelesiege matches -3.. if block ~1 ~-1 ~-1 minecraft:obsidian run summon minecraft:marker ~1 ~ ~-1 {Tags:["skelesiege_push"]}
execute unless entity @e[type=marker,tag=skelesiege_push] run return 0
# Old banner -> black glass, then the stand moves to a random candidate.
setblock ~ ~ ~ minecraft:black_stained_glass
tp @s @e[type=marker,tag=skelesiege_push,sort=random,limit=1]
kill @e[type=marker,tag=skelesiege_push]
# New spawn: banner in the stand's block, and the block above cleared if it's breakable (so nobody suffocates there).
execute at @s run setblock ~ ~ ~ minecraft:brown_banner[rotation=12]{patterns:[{pattern:"minecraft:skull",color:"white"},{pattern:"minecraft:border",color:"gray"}]}
execute at @s if block ~ ~1 ~ #skelesiege:can_destroy run setblock ~ ~1 ~ minecraft:air
# Old column: fill it in, and move everyone in it to the new spawn.
execute store result storage skelesiege:data push.x int 1 run scoreboard players get #px skelesiege
function skelesiege:push/internal/column with storage skelesiege:data push
execute as @a at @s run playsound minecraft:entity.wither.spawn record @s ~ ~ ~ 1 1
