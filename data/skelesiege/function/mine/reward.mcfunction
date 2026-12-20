# Macro: {id:"<item id>", obj:"<mined stat objective>", sound:"<sound id>", pitch:<p>}.
# Gives @s one id per block counted in obj, then plays the sound at them for everyone nearby.
$execute store result storage skelesiege:data mine.count int 1 run scoreboard players get @s $(obj)
$data modify storage skelesiege:data mine.id set value "$(id)"
function skelesiege:craft/internal/give_count with storage skelesiege:data mine
$playsound minecraft:$(sound) record @a ~ ~ ~ 1 $(pitch)
