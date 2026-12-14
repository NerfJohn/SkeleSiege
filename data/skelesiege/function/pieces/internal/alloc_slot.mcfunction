# Sets #slot to a free library slot, or -1 if the library is full.
execute if data storage skelesiege:pieces free[0] run return run function skelesiege:pieces/internal/pop_free
execute if score #next skelesiege matches 144.. run return run scoreboard players set #slot skelesiege -1
scoreboard players operation #slot skelesiege = #next skelesiege
scoreboard players add #next skelesiege 1
