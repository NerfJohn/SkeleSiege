# Macro: {id:"<item id>", flag:"#tool"|"#stew"}. Gives the item to @s and marks the flag for the sound.
$loot give @s loot skelesiege:item/$(id)
$scoreboard players set $(flag) skelesiege 1
