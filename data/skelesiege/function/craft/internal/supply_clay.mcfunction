# Mainhand is Tough Clay: use 1 for 16 Wall III.
item modify entity @s weapon.mainhand {type:"minecraft:set_count",count:-1,add:true}
function skelesiege:craft/internal/give_count {id:"wall_iii",count:16}
playsound minecraft:ui.stonecutter.take_result record @s ~ ~ ~ 1 0.75 1
