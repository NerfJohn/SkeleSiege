# Macro: {id:"<item id>", count:<n>, sound:"<sound id>", pitch:<p>}. Mainhand is a kit tool: spend 5 shared Gold for count x id.
execute unless score Gold skelesiege.sidebar matches 5.. run return run function skelesiege:craft/internal/need_gold
scoreboard players remove Gold skelesiege.sidebar 5
$function skelesiege:craft/internal/give_count {id:"$(id)",count:$(count)}
$playsound minecraft:$(sound) record @s ~ ~ ~ 1 $(pitch) 1
