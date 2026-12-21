# Formal "to ALIVE" for @s: adventure, empty inventory/XP, scavenge kill count reset, teleport to the arena spawn (origin armor stand, facing +x).
gamemode adventure @s
clear @s
xp set @s 0 levels
xp set @s 0 points
execute at @e[type=armor_stand,tag=skelesiege_origin,limit=1] run tp @s ~ ~ ~ -90 0
scoreboard players set @s skelesiege.state 1
scoreboard players set @s skelesiege.kills 0
execute store result score Players skelesiege.sidebar if entity @a[scores={skelesiege.state=1}]
