# Round, cooldown over: spawn one Skele Soldier if there are fewer than min(15 + 5 x ALIVE players, 35).
scoreboard players operation #cap skelesiege = Players skelesiege.sidebar
scoreboard players operation #cap skelesiege *= #5 skelesiege
scoreboard players add #cap skelesiege 15
execute if score #cap skelesiege matches 36.. run scoreboard players set #cap skelesiege 35
execute store result score #soldiers skelesiege if entity @e[type=skeleton,tag=skelesiege_soldier]
execute if score #soldiers skelesiege >= #cap skelesiege run return 0
execute at @e[type=armor_stand,tag=skelesiege_origin,limit=1] run function skelesiege:enemy/internal/spawn
scoreboard players set #spawncd skelesiege 4
