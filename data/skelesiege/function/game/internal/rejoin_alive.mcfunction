# @s was ALIVE in this game and came back: still ALIVE, inventory kept. Behind the arena spawn (block x smaller than the
# spawn's), they're teleported to it, facing +x; at or ahead of it, nothing happens.
execute unless entity @e[type=armor_stand,tag=skelesiege_origin] run return 0
execute store result score #jx skelesiege run data get entity @s Pos[0]
execute store result score #sx skelesiege run data get entity @e[type=armor_stand,tag=skelesiege_origin,limit=1] Pos[0]
execute if score #jx skelesiege < #sx skelesiege at @e[type=armor_stand,tag=skelesiege_origin,limit=1] run tp @s ~ ~ ~ -90 0
