# Macro: {name:"bridge"}  (lowercase letters, digits, _ and - recommended)
execute unless data storage skelesiege:data editor.id run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Nothing in the editor. Use editor/new or editor/new_preset first.","color":"red"}]
execute store result score #ok skelesiege run function skelesiege:editor/check
execute if score #ok skelesiege matches 0 run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Not saved. Fix the path or blocks, or use editor/force_save.","color":"red"}]
$data modify storage skelesiege:data editor.name set value "$(name)"
function skelesiege:editor/internal/write with storage skelesiege:data editor
