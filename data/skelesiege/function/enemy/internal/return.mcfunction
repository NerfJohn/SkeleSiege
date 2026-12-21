# @s (a Skele Soldier) has been out for 30 s: back to the arena spawn, timer reset, teleport sound there.
scoreboard players set @s skelesiege.life 0
execute at @e[type=armor_stand,tag=skelesiege_origin,limit=1] run tp @s ~ ~ ~ -90 0
execute at @e[type=armor_stand,tag=skelesiege_origin,limit=1] run playsound minecraft:entity.enderman.teleport record @a ~ ~ ~ 1 0.75
