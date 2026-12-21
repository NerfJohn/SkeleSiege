# Finds the start obsidian at x=0 and stands the origin armor stand (invisible marker) on it, with the spawn banner
# (brown, white skull, gray border, facing +x) in the same block. Records arena.start {y, z}.
kill @e[type=armor_stand,tag=skelesiege_origin]
function skelesiege:path/detect_start {x:0}
execute if score #cnt skelesiege matches 0 run return run tellraw @a ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"No start obsidian at x=0 - origin not placed.","color":"red"}]
execute if score #cnt skelesiege matches 2.. run return run tellraw @a ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"score":{"name":"#cnt","objective":"skelesiege"},"color":"red"},{"text":" obsidian blocks at x=0 (exactly one allowed) - origin not placed.","color":"red"}]
execute at @e[type=marker,tag=skelesiege_start,limit=1] run summon minecraft:armor_stand ~ ~1 ~ {Tags:["skelesiege_origin"],NoGravity:1b,Invulnerable:1b,Invisible:1b,Marker:1b}
execute at @e[type=armor_stand,tag=skelesiege_origin,limit=1] run setblock ~ ~ ~ minecraft:brown_banner[rotation=12]{patterns:[{pattern:"minecraft:skull",color:"white"},{pattern:"minecraft:border",color:"gray"}]}
execute store result storage skelesiege:data arena.start.y int 1 run scoreboard players get #sty skelesiege
execute store result storage skelesiege:data arena.start.z int 1 run scoreboard players get #stz skelesiege
kill @e[type=marker,tag=skelesiege_start]
