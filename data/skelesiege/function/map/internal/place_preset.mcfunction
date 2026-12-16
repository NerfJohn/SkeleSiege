# Pastes gen.p (a preset, walls included) with its head wall at x=-1, then finishes the arena.
data modify storage skelesiege:data gen.p.x set value -1
function skelesiege:pieces/internal/paste with storage skelesiege:data gen.p
execute store result score #len skelesiege run data get storage skelesiege:data gen.p.len
function skelesiege:map/internal/finish
data modify storage skelesiege:data arena.preset set from storage skelesiege:data gen.p.name
tellraw @a ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Preset: ","color":"gray"},{"nbt":"gen.p.name","storage":"skelesiege:data","color":"aqua"}]
