# #cap = the most Skele Soldiers allowed at once: min(15 + 5 x ALIVE players, 35). Also the push slowdown's kill count.
scoreboard players operation #cap skelesiege = Players skelesiege.sidebar
scoreboard players operation #cap skelesiege *= #5 skelesiege
scoreboard players add #cap skelesiege 15
execute if score #cap skelesiege matches 36.. run scoreboard players set #cap skelesiege 35
