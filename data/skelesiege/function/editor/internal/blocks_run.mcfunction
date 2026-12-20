# Macro: editor storage {x1, x2}. Every block in the saved volume must be in #skelesiege:map_allowed
# (can_destroy, can_place_on and no_interact lists, their wall variants, air). Returns 1 on pass, 0 on fail.
# Copies the volume to a scratch area (same x, z 32..42), deletes the allowed blocks there, and counts what's left.
$clone $(x1) -63 -5 $(x2) -47 5 $(x1) -63 32
$fill $(x1) -63 32 $(x2) -47 42 minecraft:air replace #skelesiege:map_allowed
$execute store result score #bad skelesiege run fill $(x1) -63 32 $(x2) -47 42 minecraft:air
execute if score #bad skelesiege matches 1.. run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"score":{"name":"#bad","objective":"skelesiege"},"color":"aqua"},{"text":" block(s) not in the can_destroy, can_place_on or no_interact lists.","color":"red"}]
execute if score #bad skelesiege matches 1.. run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Block check failed.","color":"red"}]
execute if score #bad skelesiege matches 1.. run return 0
tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Block check passed.","color":"green"}]
return 1
