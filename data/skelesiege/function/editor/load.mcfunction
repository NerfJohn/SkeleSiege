# Macro: {type:"head"|"mid"|"tail"|"preset", name:"bridge"}
$execute unless data storage skelesiege:data typelib.$(type) run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Unknown type '$(type)'. Use head, mid, tail or preset.","color":"red"}]
$execute unless data storage skelesiege:pieces {$(type):[{name:"$(name)"}]} run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"No $(type) named '$(name)'.","color":"red"}]
$data modify storage skelesiege:data ld set from storage skelesiege:pieces $(type)[{name:"$(name)"}]
$data modify storage skelesiege:data ld.type set value "$(type)"
function skelesiege:editor/internal/load_type with storage skelesiege:data ld
function skelesiege:editor/internal/prepare
data modify storage skelesiege:data ld.x set from storage skelesiege:data editor.x1
function skelesiege:pieces/internal/paste with storage skelesiege:data ld
tp @s 10003.5 -48 0.5
$tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Loaded $(type) '$(name)'. Save with the same name to overwrite it. ","color":"gray"},{"nbt":"editor.hint","storage":"skelesiege:data","color":"gray"}]
