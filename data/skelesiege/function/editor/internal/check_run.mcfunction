# Macro: editor storage {x1, x2, ix2, len}. Path rule: each step x+1, at most one of y/z changes by 1.
$scoreboard players set #maxd skelesiege $(len)
scoreboard players remove #maxd skelesiege 1
scoreboard players set #found skelesiege 0
scoreboard players set #reach skelesiege -1
scoreboard players set #depth skelesiege 0
scoreboard players set #ok skelesiege 0
kill @e[type=marker,tag=skelesiege_start]
kill @e[type=marker,tag=skelesiege_end]
# Start: fixed entry for mid/tail, detected anywhere in the first column for head/preset.
execute if data storage skelesiege:data editor{fixedStart:1b} run function skelesiege:editor/internal/start_fixed
execute if data storage skelesiege:data editor{fixedStart:0b} run function skelesiege:editor/internal/start_detect
execute store result score #hasStart skelesiege if entity @e[type=marker,tag=skelesiege_start]
# Exit: fixed for head/mid only.
$execute if data storage skelesiege:data editor{fixedExit:1b} run function skelesiege:editor/internal/exit_fixed {ix2:$(ix2)}
# Hide wall/ceiling obsidian (z=±5, y=-47) so the path can't route through it.
$fill $(x1) -63 -5 $(x2) -47 -5 minecraft:structure_void replace minecraft:obsidian
$fill $(x1) -63 5 $(x2) -47 5 minecraft:structure_void replace minecraft:obsidian
$fill $(x1) -47 -4 $(x2) -47 4 minecraft:structure_void replace minecraft:obsidian
execute at @e[type=marker,tag=skelesiege_start,limit=1] run function skelesiege:path/internal/step
# The search marks visited blocks with structure_void; restore those and the hidden wall obsidian.
$fill $(x1) -63 -5 $(x2) -47 5 minecraft:obsidian replace minecraft:structure_void
kill @e[type=marker,tag=skelesiege_start]
kill @e[type=marker,tag=skelesiege_end]
execute if data storage skelesiege:data editor{fixedExit:1b} if score #found skelesiege matches 1 run scoreboard players set #ok skelesiege 1
execute if data storage skelesiege:data editor{fixedExit:0b} if score #hasStart skelesiege matches 1.. run scoreboard players set #ok skelesiege 1
execute if score #ok skelesiege matches 0 if score #hasStart skelesiege matches 1.. run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"No unbroken obsidian path from the start to the exit.","color":"red"}]
execute if score #hasStart skelesiege matches 1.. run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Path reaches column ","color":"gray"},{"score":{"name":"#reach","objective":"skelesiege"},"color":"aqua"},{"text":" of ","color":"gray"},{"score":{"name":"#maxd","objective":"skelesiege"},"color":"aqua"},{"text":" (columns counted from 0 at x=10000).","color":"gray"}]
execute if score #ok skelesiege matches 1 run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Path check passed.","color":"green"}]
execute if score #ok skelesiege matches 0 run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Path check failed.","color":"red"}]
return run scoreboard players get #ok skelesiege
