# Macro: editor storage {id, lib, name, sizeX}. Picks a library slot (reusing the old one on overwrite) and stores the piece.
$execute store success score #exists skelesiege if data storage skelesiege:pieces {$(id):[{name:"$(name)"}]}
$execute if score #exists skelesiege matches 1 store result score #slot skelesiege run data get storage skelesiege:pieces $(id)[{name:"$(name)"}].slot
$execute if score #exists skelesiege matches 0 run function skelesiege:pieces/internal/alloc_slot {lib:"$(lib)"}
$execute if score #slot skelesiege matches ..-1 run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"The $(lib) library is full. Remove something first.","color":"red"}]
$function skelesiege:pieces/internal/slot_pos {lib:"$(lib)"}
# Piece volume: sx..ex, sy..ey (17 tall), sz..ez (11 wide). Padding box p1..p2 is one block bigger on every side.
$scoreboard players set #ex skelesiege $(sizeX)
scoreboard players operation #ex skelesiege += #sx skelesiege
scoreboard players remove #ex skelesiege 1
scoreboard players operation #ey skelesiege = #sy skelesiege
scoreboard players add #ey skelesiege 16
scoreboard players operation #ez skelesiege = #sz skelesiege
scoreboard players add #ez skelesiege 10
execute store result storage skelesiege:data editor.slot int 1 run scoreboard players get #slot skelesiege
execute store result storage skelesiege:data editor.sx int 1 run scoreboard players get #sx skelesiege
execute store result storage skelesiege:data editor.sy int 1 run scoreboard players get #sy skelesiege
execute store result storage skelesiege:data editor.sz int 1 run scoreboard players get #sz skelesiege
execute store result storage skelesiege:data editor.ex int 1 run scoreboard players get #ex skelesiege
execute store result storage skelesiege:data editor.ey int 1 run scoreboard players get #ey skelesiege
execute store result storage skelesiege:data editor.ez int 1 run scoreboard players get #ez skelesiege
scoreboard players remove #sx skelesiege 1
execute store result storage skelesiege:data editor.px1 int 1 run scoreboard players get #sx skelesiege
scoreboard players remove #sy skelesiege 1
execute store result storage skelesiege:data editor.py1 int 1 run scoreboard players get #sy skelesiege
scoreboard players remove #sz skelesiege 1
execute store result storage skelesiege:data editor.pz1 int 1 run scoreboard players get #sz skelesiege
scoreboard players add #ex skelesiege 1
execute store result storage skelesiege:data editor.px2 int 1 run scoreboard players get #ex skelesiege
scoreboard players add #ey skelesiege 1
execute store result storage skelesiege:data editor.py2 int 1 run scoreboard players get #ey skelesiege
scoreboard players add #ez skelesiege 1
execute store result storage skelesiege:data editor.pz2 int 1 run scoreboard players get #ez skelesiege
function skelesiege:editor/internal/commit with storage skelesiege:data editor
