# Macro: {length:32|48|64|80|96} - fresh whole-map preset in the editor.
$execute unless data storage skelesiege:data types[{id:"preset",len:$(length)}] run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Preset length must be 32, 48, 64, 80 or 96.","color":"red"}]
$data modify storage skelesiege:data editor set from storage skelesiege:data types[{id:"preset",len:$(length)}]
function skelesiege:editor/internal/fresh
