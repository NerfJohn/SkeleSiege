# Macro: {name:"bridge"} - saves without running the path or block checks.
execute unless data storage skelesiege:data editor.id run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Nothing in the editor. Use editor/new or editor/new_preset first.","color":"red"}]
$data modify storage skelesiege:data editor.name set value "$(name)"
function skelesiege:editor/internal/write with storage skelesiege:data editor
