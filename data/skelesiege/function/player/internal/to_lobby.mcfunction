# Formal "to LOBBY" for @s: adventure, empty inventory/XP, teleport to the lobby point.
gamemode adventure @s
clear @s
xp set @s 0 levels
xp set @s 0 points
function skelesiege:player/internal/tp_lobby
scoreboard players set @s skelesiege.state 0
execute store result score Players skelesiege.sidebar if entity @a[scores={skelesiege.state=1}]
