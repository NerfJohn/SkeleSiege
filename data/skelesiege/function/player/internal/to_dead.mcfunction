# Formal "to DEAD" for @s: spectator, empty inventory/XP, teleport to a random ALIVE player (or the lobby if none).
gamemode spectator @s
clear @s
xp set @s 0 levels
xp set @s 0 points
scoreboard players set @s skelesiege.state 2
execute store result score Players skelesiege.sidebar if entity @a[scores={skelesiege.state=1}]
execute if entity @a[scores={skelesiege.state=1}] run return run tp @s @r[scores={skelesiege.state=1}]
function skelesiege:player/internal/tp_lobby
