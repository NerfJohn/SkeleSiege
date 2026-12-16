# Macro: {x}. Finds the start obsidian in the interior of column x (y -63..-48, z -4..4).
# Sets #cnt to the number of obsidian blocks found. If exactly one, summons a skelesiege_start marker on it
# and sets #sty / #stz to its y / z. Returns 1 if exactly one was found.
kill @e[type=marker,tag=skelesiege_start]
$execute store result score #cnt skelesiege run fill $(x) -63 -4 $(x) -48 4 minecraft:structure_void replace minecraft:obsidian
$fill $(x) -63 -4 $(x) -48 4 minecraft:obsidian replace minecraft:structure_void
execute unless score #cnt skelesiege matches 1 run return 0
scoreboard players set #yi skelesiege 0
$execute positioned $(x) -63 -4 run function skelesiege:path/internal/scan_y
execute store result score #sty skelesiege run data get entity @e[type=marker,tag=skelesiege_start,limit=1] Pos[1] 1
execute store result score #stz skelesiege run data get entity @e[type=marker,tag=skelesiege_start,limit=1] Pos[2] 1
return 1
