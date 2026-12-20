# Macro: {gold:<n>, sound:"<sound id>", pitch:<p>}. Mainhand is a gold supply: use 1 for +n shared Gold.
item modify entity @s weapon.mainhand {type:"minecraft:set_count",count:-1,add:true}
$scoreboard players add Gold skelesiege.sidebar $(gold)
$playsound minecraft:$(sound) record @a ~ ~ ~ 1 $(pitch)
