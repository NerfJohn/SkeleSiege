# Macro: {type:"mid", name:"bridge"}
$execute unless data storage skelesiege:pieces {$(type):[{name:"$(name)"}]} run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"No $(type) piece named '$(name)'.","color":"red"}]
$data modify storage skelesiege:data rm set from storage skelesiege:pieces $(type)[{name:"$(name)"}]
function skelesiege:pieces/internal/clear_slot with storage skelesiege:data rm
data modify storage skelesiege:pieces free append from storage skelesiege:data rm.slot
$data remove storage skelesiege:pieces $(type)[{name:"$(name)"}]
$tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Removed $(type) '$(name)'.","color":"yellow"}]
