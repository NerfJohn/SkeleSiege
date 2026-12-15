# Macro: {type, x, xe, ix, ixe}. Places a random saved piece of this type, or the default section if none.
$execute store result score #n skelesiege run data get storage skelesiege:pieces $(type)
$execute if score #n skelesiege matches 0 run return run function skelesiege:map/internal/place_default {x:$(x),xe:$(xe),ix:$(ix),ixe:$(ixe)}
scoreboard players remove #n skelesiege 1
execute store result storage skelesiege:data gen.max int 1 run scoreboard players get #n skelesiege
data modify storage skelesiege:data gen.i set value 0
execute if score #n skelesiege matches 1.. run function skelesiege:map/internal/roll with storage skelesiege:data gen
function skelesiege:map/internal/place_index with storage skelesiege:data gen
