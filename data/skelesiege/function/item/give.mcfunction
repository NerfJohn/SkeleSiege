# Macro: {id:"<id>"}, id = any key of storage skelesiege:data items. Gives the item to @s.
$execute unless data storage skelesiege:data items.$(id) run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Unknown item '$(id)'. Use sturdy_pickaxe, sharp_axe, solid_shovel, middling_stew, shiny_gold, crushed_pebbles, chipped_iron, broken_hilt, hearty_armor, kazie_potion, wall_iii, wall_i, dim_torch or membrance_flame.","color":"red"}]
$loot give @s loot skelesiege:item/$(id)
