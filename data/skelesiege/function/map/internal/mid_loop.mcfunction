# Places a random mid at x=#gx..#gx+15, then repeats until #k reaches #mids.
data modify storage skelesiege:data gen set value {type:"mid"}
execute store result storage skelesiege:data gen.x int 1 run scoreboard players get #gx skelesiege
execute store result storage skelesiege:data gen.ix int 1 run scoreboard players get #gx skelesiege
scoreboard players operation #t skelesiege = #gx skelesiege
scoreboard players add #t skelesiege 15
execute store result storage skelesiege:data gen.xe int 1 run scoreboard players get #t skelesiege
execute store result storage skelesiege:data gen.ixe int 1 run scoreboard players get #t skelesiege
function skelesiege:map/internal/place_random with storage skelesiege:data gen
scoreboard players add #gx skelesiege 16
scoreboard players add #k skelesiege 1
execute if score #k skelesiege < #mids skelesiege run function skelesiege:map/internal/mid_loop
