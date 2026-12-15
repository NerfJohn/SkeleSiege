# Macro: {type:"head"|"mid"|"tail"}
$execute unless data storage skelesiege:data types[{id:"$(type)"}] run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Unknown piece type '$(type)'. Use head, mid or tail.","color":"red"}]
$data modify storage skelesiege:data editor set from storage skelesiege:data types[{id:"$(type)"}]
function skelesiege:editor/internal/prepare
function skelesiege:editor/internal/default_fill
tp @s 10003.5 -56 0.5
$tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"New $(type) piece ready. Path must start at x=10000 and end at x=10007 (y=-57, z=0).","color":"gray"}]
