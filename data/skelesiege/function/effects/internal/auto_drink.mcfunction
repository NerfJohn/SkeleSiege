# Use up one Kazie Potion from anywhere in the inventory and apply its effects. Sounds/messages to @s only.
clear @s minecraft:splash_potion[custom_data~{skelesiege:{item:"kazie_potion"}}] 1
playsound minecraft:entity.generic.drink record @s ~ ~ ~ 1 0.5
function skelesiege:effects/kazie
execute if items entity @s container.* minecraft:splash_potion[custom_data~{skelesiege:{item:"kazie_potion"}}] run return 0
execute if items entity @s weapon.offhand minecraft:splash_potion[custom_data~{skelesiege:{item:"kazie_potion"}}] run return 0
playsound minecraft:block.note_block.trumpet record @s ~ ~ ~ 1 0.5
scoreboard players set @s skelesiege.warn 100
title @s actionbar {"text":"NO MORE KAZIE POTIONS!","color":"red","bold":true}
