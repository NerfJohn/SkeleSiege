# Mainhand is Malleable Gold: use 1 for +5 shared Gold.
item modify entity @s weapon.mainhand {type:"minecraft:set_count",count:-1,add:true}
scoreboard players add Gold skelesiege.sidebar 5
playsound minecraft:item.horse_armor.unequip record @s ~ ~ ~ 1 1 1
