# Runs as the DEAD player being revived: set ALIVE (state score only, no gamemode change), recount Players,
# teleport to the spawn (origin armor stand) if an arena exists.
scoreboard players set @s skelesiege.state 1
execute store result score Players skelesiege.sidebar if entity @a[scores={skelesiege.state=1}]
tp @s @e[type=armor_stand,tag=skelesiege_origin,limit=1]
execute as @a at @s run playsound minecraft:entity.zombie_villager.converted record @s ~ ~ ~ 1 1
