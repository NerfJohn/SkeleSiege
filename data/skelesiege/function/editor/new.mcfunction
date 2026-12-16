# Macro: {type:"head"|"mid"|"tail"}  (presets: editor/new_preset)
$execute if data storage skelesiege:data types[{id:"$(type)",lib:"presets"}] run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"For presets use editor/new_preset {length:64} (32, 48, 64, 80 or 96).","color":"red"}]
$execute unless data storage skelesiege:data types[{id:"$(type)"}] run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Unknown piece type '$(type)'. Use head, mid or tail.","color":"red"}]
$data modify storage skelesiege:data editor set from storage skelesiege:data types[{id:"$(type)"}]
function skelesiege:editor/internal/fresh
