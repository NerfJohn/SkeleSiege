# Macro: {id:"<item id>", count:<n>}. Gives count x skelesiege:item/<id> to @s (one loot roll per item).
$loot give @s loot {pools:[{rolls:$(count),entries:[{type:"minecraft:loot_table",value:"skelesiege:item/$(id)"}]}]}
