# Macro: {mids:1..5} - random arena from the piece pool: head, $(mids) 16-block mids, tail.
# Layout (x): head wall -1, head 0..7, mids from 8 in steps of 16, tail (8) + end wall. Interior length = 16 + 16*mids.
$scoreboard players set #mids skelesiege $(mids)
execute unless score #mids skelesiege matches 1..5 run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"mids must be 1 to 5.","color":"red"}]
function skelesiege:map/clear
data modify storage skelesiege:data gen set value {type:"head",x:-1,xe:7,ix:0,ixe:7}
function skelesiege:map/internal/place_random with storage skelesiege:data gen
scoreboard players set #gx skelesiege 8
scoreboard players set #k skelesiege 0
function skelesiege:map/internal/mid_loop
# Tail: interior gx..gx+7, end wall gx+8.
data modify storage skelesiege:data gen set value {type:"tail"}
execute store result storage skelesiege:data gen.x int 1 run scoreboard players get #gx skelesiege
execute store result storage skelesiege:data gen.ix int 1 run scoreboard players get #gx skelesiege
scoreboard players operation #t skelesiege = #gx skelesiege
scoreboard players add #t skelesiege 7
execute store result storage skelesiege:data gen.ixe int 1 run scoreboard players get #t skelesiege
scoreboard players add #t skelesiege 1
execute store result storage skelesiege:data gen.xe int 1 run scoreboard players get #t skelesiege
function skelesiege:map/internal/place_random with storage skelesiege:data gen
scoreboard players operation #len skelesiege = #gx skelesiege
scoreboard players add #len skelesiege 8
function skelesiege:map/internal/finish
