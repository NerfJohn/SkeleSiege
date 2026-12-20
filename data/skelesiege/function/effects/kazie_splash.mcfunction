# Advancement reward (skelesiege:effects/kazie_splash): @s got the Kazie Potion's hidden Hero of the Village marker.
advancement revoke @s only skelesiege:effects/kazie_splash
effect clear @s minecraft:hero_of_the_village
execute if score @s skelesiege.state matches 1 run function skelesiege:effects/kazie
