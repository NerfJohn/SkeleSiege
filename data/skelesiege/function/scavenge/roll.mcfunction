# @s (ALIVE) reached 50 soldier kills: roll for a scavenged item, then the count goes back to 0.
# 1-40 Crushed Pebbles (40%), 41-65 Chipped Iron (25%), 66-90 Broken Hilt (25%), 91-100 nothing (10%).
execute store result score #roll skelesiege run random value 1..100
execute if score #roll skelesiege matches 1..40 run loot give @s loot skelesiege:item/crushed_pebbles
execute if score #roll skelesiege matches 41..65 run loot give @s loot skelesiege:item/chipped_iron
execute if score #roll skelesiege matches 66..90 run loot give @s loot skelesiege:item/broken_hilt
scoreboard players set @s skelesiege.kills 0
