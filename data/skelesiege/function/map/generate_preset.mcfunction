# Macro: {name:"canyon"} - generates a saved preset as the arena.
$execute unless data storage skelesiege:pieces {preset:[{name:"$(name)"}]} run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"No preset named '$(name)'.","color":"red"}]
function skelesiege:map/clear
data modify storage skelesiege:data gen set value {}
$data modify storage skelesiege:data gen.p set from storage skelesiege:pieces preset[{name:"$(name)"}]
function skelesiege:map/internal/place_preset
