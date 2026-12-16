# Generates a random saved preset as the arena.
execute store result score #n skelesiege run data get storage skelesiege:pieces preset
execute if score #n skelesiege matches 0 run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"No presets saved yet.","color":"red"}]
function skelesiege:map/clear
data modify storage skelesiege:data gen set value {i:0}
scoreboard players remove #n skelesiege 1
execute store result storage skelesiege:data gen.max int 1 run scoreboard players get #n skelesiege
execute if score #n skelesiege matches 1.. run function skelesiege:map/internal/roll with storage skelesiege:data gen
function skelesiege:map/internal/pick_preset with storage skelesiege:data gen
function skelesiege:map/internal/place_preset
