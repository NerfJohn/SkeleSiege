# Runs on /reload and world load.
scoreboard objectives add skelesiege dummy
# (#12 = library columns and cell spacing)
scoreboard players set #12 skelesiege 12
execute unless score #next skelesiege matches -2147483648.. run scoreboard players set #next skelesiege 0

# Per-type editor geometry. x1..x2 is the saved volume (head/tail include their 9th wall column).
# sizeX = x2 - x1 + 1.
data modify storage skelesiege:data types set value [{id:"head",x1:9999,x2:10007,sizeX:9},{id:"mid",x1:10000,x2:10007,sizeX:8},{id:"tail",x1:10000,x2:10008,sizeX:9}]

# Piece pool (persists in the world save).
execute unless data storage skelesiege:pieces head run data modify storage skelesiege:pieces head set value []
execute unless data storage skelesiege:pieces mid run data modify storage skelesiege:pieces mid set value []
execute unless data storage skelesiege:pieces tail run data modify storage skelesiege:pieces tail set value []
execute unless data storage skelesiege:pieces free run data modify storage skelesiege:pieces free set value []

# Keep the arena, editor and piece library loaded so fills/clones always work.
forceload add -16 -16 79 15
forceload add 9984 -16 10015 15
forceload add 20000 0 20143 143

tellraw @a ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Loaded. Run ","color":"gray"},{"text":"/function skelesiege:help","color":"yellow"},{"text":" for commands.","color":"gray"}]
