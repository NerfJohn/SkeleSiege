# Uses #len (interior length; the end wall is at x=#len). Floor, origin stand, and arena info in storage skelesiege:data arena.
data modify storage skelesiege:data arena set value {}
execute store result storage skelesiege:data arena.length int 1 run scoreboard players get #len skelesiege
function skelesiege:map/internal/shell with storage skelesiege:data arena
function skelesiege:map/internal/place_origin
tellraw @a ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Arena generated (length ","color":"green"},{"score":{"name":"#len","objective":"skelesiege"},"color":"green"},{"text":").","color":"green"}]
