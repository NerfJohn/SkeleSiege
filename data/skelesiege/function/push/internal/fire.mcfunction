# The push countdown hit 0: restart it and push the spawn (does nothing if there's no obsidian to go to).
scoreboard players operation #push skelesiege = #push_max skelesiege
execute as @e[type=armor_stand,tag=skelesiege_origin,limit=1] at @s run function skelesiege:push/internal/advance
