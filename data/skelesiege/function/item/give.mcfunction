# Macro: {id:"sturdy_pickaxe"|"sharp_axe"|"solid_shovel"|"middling_stew"}. Gives the item to @s.
$execute unless data storage skelesiege:data items.$(id) run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Unknown item '$(id)'. Use sturdy_pickaxe, sharp_axe, solid_shovel or middling_stew.","color":"red"}]
$loot give @s loot skelesiege:item/$(id)
