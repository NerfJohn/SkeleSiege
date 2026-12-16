# Macro: {type:"head"|"mid"|"tail"|"preset", name:"bridge"}
$execute unless data storage skelesiege:data typelib.$(type) run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Unknown type '$(type)'. Use head, mid, tail or preset.","color":"red"}]
$execute unless data storage skelesiege:pieces {$(type):[{name:"$(name)"}]} run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"No $(type) named '$(name)'.","color":"red"}]
$data modify storage skelesiege:data rm set from storage skelesiege:pieces $(type)[{name:"$(name)"}]
$data modify storage skelesiege:data rm.lib set from storage skelesiege:data typelib.$(type)
function skelesiege:pieces/internal/clear_slot with storage skelesiege:data rm
$data remove storage skelesiege:pieces $(type)[{name:"$(name)"}]
$tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Removed $(type) '$(name)'.","color":"yellow"}]
