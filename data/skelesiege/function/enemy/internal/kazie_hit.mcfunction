# @s (a Skele Soldier) was splashed by a Kazie Potion: clear the marker and take 12 damage, credited to the latest thrower.
effect clear @s minecraft:hero_of_the_village
execute if entity @a[tag=skelesiege_thrower] run return run damage @s 12 minecraft:magic by @a[tag=skelesiege_thrower,limit=1]
damage @s 12 minecraft:magic
