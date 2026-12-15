# Macro: {type:"mid", name:"bridge"}
$execute unless data storage skelesiege:data types[{id:"$(type)"}] run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Unknown piece type '$(type)'. Use head, mid or tail.","color":"red"}]
$execute unless data storage skelesiege:pieces {$(type):[{name:"$(name)"}]} run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"No $(type) piece named '$(name)'.","color":"red"}]
$data modify storage skelesiege:data editor set from storage skelesiege:data types[{id:"$(type)"}]
function skelesiege:editor/internal/prepare
$data modify storage skelesiege:data editor.src set from storage skelesiege:pieces $(type)[{name:"$(name)"}]
data modify storage skelesiege:data editor.src.x set from storage skelesiege:data editor.x1
function skelesiege:pieces/internal/paste with storage skelesiege:data editor.src
tp @s 10003.5 -48 0.5
$tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Loaded $(type) '$(name)'. Save with the same name to overwrite it.","color":"gray"}]
