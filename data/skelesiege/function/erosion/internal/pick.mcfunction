# Tags a random third of the enemies (Skele Soldiers and Undead Midgets), rounded up, as skelesiege_eroder.
tag @e[tag=skelesiege_eroder] remove skelesiege_eroder
execute store result score #eroders skelesiege if entity @e[tag=skelesiege_enemy]
execute if score #eroders skelesiege matches 0 run return 0
scoreboard players add #eroders skelesiege 2
scoreboard players set #3 skelesiege 3
scoreboard players operation #eroders skelesiege /= #3 skelesiege
execute store result storage skelesiege:data erosion.n int 1 run scoreboard players get #eroders skelesiege
function skelesiege:erosion/internal/pick_run with storage skelesiege:data erosion
