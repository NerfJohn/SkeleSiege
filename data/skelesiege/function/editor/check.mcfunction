# Verifies the editor piece: obsidian at (10000,-57,0) and (10007,-57,0), joined by a path where
# every step is x+1 and at most one of y/z changes by 1. Returns 1 on pass, 0 on fail.
execute unless data storage skelesiege:data editor.id run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Nothing in the editor. Use editor/new first.","color":"red"}]
scoreboard players set #found skelesiege 0
scoreboard players set #depth skelesiege 0
kill @e[type=marker,tag=skelesiege_end]
summon marker 10007 -57 0 {Tags:["skelesiege_end"]}
execute unless block 10000 -57 0 minecraft:obsidian run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Missing start obsidian at 10000 -57 0.","color":"red"}]
execute unless block 10007 -57 0 minecraft:obsidian run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Missing end obsidian at 10007 -57 0.","color":"red"}]
# Hide wall/ceiling obsidian (z=±5, y=-47) so the path can't route through it.
fill 10000 -63 -5 10007 -47 -5 minecraft:structure_void replace minecraft:obsidian
fill 10000 -63 5 10007 -47 5 minecraft:structure_void replace minecraft:obsidian
fill 10000 -47 -4 10007 -47 4 minecraft:structure_void replace minecraft:obsidian
execute positioned 10000 -57 0 if block ~ ~ ~ minecraft:obsidian run function skelesiege:editor/internal/path_step
# path_step marks dead ends with structure_void; restore those and the hidden wall obsidian.
fill 10000 -63 -5 10007 -47 5 minecraft:obsidian replace minecraft:structure_void
kill @e[type=marker,tag=skelesiege_end]
execute if score #found skelesiege matches 1 run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Path check passed.","color":"green"}]
execute if score #found skelesiege matches 0 run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Path check failed: no unbroken obsidian path from start to end.","color":"red"}]
return run scoreboard players get #found skelesiege
