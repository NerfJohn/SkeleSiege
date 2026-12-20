# Time of day steps day -> night -> sunrise -> day (#tod 0, 1, 2).
scoreboard players add #tod skelesiege 1
execute if score #tod skelesiege matches 3.. run scoreboard players set #tod skelesiege 0
execute if score #tod skelesiege matches 0 run time set 6000
execute if score #tod skelesiege matches 1 run time set 18000
execute if score #tod skelesiege matches 2 run time set 23000
