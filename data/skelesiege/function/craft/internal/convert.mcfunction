# Macro: {id:"<item id>", count:<n>, sound:"<sound id>", pitch:<p>}. Mainhand is a supply: use 1 for count x id.
item modify entity @s weapon.mainhand {type:"minecraft:set_count",count:-1,add:true}
$function skelesiege:craft/internal/give_count {id:"$(id)",count:$(count)}
$playsound minecraft:$(sound) record @a ~ ~ ~ 1 $(pitch)
