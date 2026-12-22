# Round, cooldown over: spawn one Skele Soldier if there are fewer than min(15 + 5 x ALIVE players, 35). Undead Midgets don't count.
function skelesiege:enemy/internal/cap
execute store result score #soldiers skelesiege if entity @e[type=skeleton,tag=skelesiege_soldier]
execute if score #soldiers skelesiege >= #cap skelesiege run return 0
execute at @e[type=armor_stand,tag=skelesiege_origin,limit=1] run function skelesiege:enemy/internal/spawn
scoreboard players set #spawncd skelesiege 4
