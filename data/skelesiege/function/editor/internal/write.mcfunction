# Macro: editor storage {id, name, x1, x2, sizeX}. Picks a library slot and stores the piece.
$execute store success score #exists skelesiege if data storage skelesiege:pieces {$(id):[{name:"$(name)"}]}
$execute if score #exists skelesiege matches 1 store result score #slot skelesiege run data get storage skelesiege:pieces $(id)[{name:"$(name)"}].slot
execute if score #exists skelesiege matches 0 run function skelesiege:pieces/internal/alloc_slot
execute if score #slot skelesiege matches ..-1 run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Piece library is full (144 slots). Remove a piece first.","color":"red"}]
# Slot -> library origin: 12 columns x 12 rows of 12x12 cells starting at (20000, 0).
scoreboard players operation #sx skelesiege = #slot skelesiege
scoreboard players operation #sx skelesiege %= #12 skelesiege
scoreboard players operation #sx skelesiege *= #12 skelesiege
scoreboard players add #sx skelesiege 20000
scoreboard players operation #sz skelesiege = #slot skelesiege
scoreboard players operation #sz skelesiege /= #12 skelesiege
scoreboard players operation #sz skelesiege *= #12 skelesiege
execute store result score #ex skelesiege run data get storage skelesiege:data editor.sizeX
scoreboard players operation #ex skelesiege += #sx skelesiege
scoreboard players remove #ex skelesiege 1
scoreboard players operation #ez skelesiege = #sz skelesiege
scoreboard players add #ez skelesiege 10
execute store result storage skelesiege:data editor.slot int 1 run scoreboard players get #slot skelesiege
execute store result storage skelesiege:data editor.sx int 1 run scoreboard players get #sx skelesiege
execute store result storage skelesiege:data editor.sz int 1 run scoreboard players get #sz skelesiege
execute store result storage skelesiege:data editor.ex int 1 run scoreboard players get #ex skelesiege
execute store result storage skelesiege:data editor.ez int 1 run scoreboard players get #ez skelesiege
function skelesiege:editor/internal/commit with storage skelesiege:data editor
