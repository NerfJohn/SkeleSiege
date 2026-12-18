# Give any missing kit item (inventory or offhand), repair damaged tools in place, then play sounds.
# #tool / #stew (skelesiege) = 1 when a tool / the stew was given or repaired this click.
scoreboard players set #tool skelesiege 0
scoreboard players set #stew skelesiege 0
execute unless items entity @s container.* *[custom_data~{skelesiege:{item:"sturdy_pickaxe"}}] unless items entity @s weapon.offhand *[custom_data~{skelesiege:{item:"sturdy_pickaxe"}}] run function skelesiege:craft/internal/give {id:"sturdy_pickaxe",flag:"#tool"}
execute unless items entity @s container.* *[custom_data~{skelesiege:{item:"sharp_axe"}}] unless items entity @s weapon.offhand *[custom_data~{skelesiege:{item:"sharp_axe"}}] run function skelesiege:craft/internal/give {id:"sharp_axe",flag:"#tool"}
execute unless items entity @s container.* *[custom_data~{skelesiege:{item:"solid_shovel"}}] unless items entity @s weapon.offhand *[custom_data~{skelesiege:{item:"solid_shovel"}}] run function skelesiege:craft/internal/give {id:"solid_shovel",flag:"#tool"}
execute unless items entity @s container.* *[custom_data~{skelesiege:{item:"middling_stew"}}] unless items entity @s weapon.offhand *[custom_data~{skelesiege:{item:"middling_stew"}}] run function skelesiege:craft/internal/give {id:"middling_stew",flag:"#stew"}
execute if items entity @s container.* *[custom_data~{skelesiege:{tool:1b}},damage~{damage:{min:1}}] run function skelesiege:craft/internal/repair
execute if items entity @s weapon.offhand *[custom_data~{skelesiege:{tool:1b}},damage~{damage:{min:1}}] run scoreboard players set #tool skelesiege 1
execute if items entity @s weapon.offhand *[custom_data~{skelesiege:{tool:1b}},damage~{damage:{min:1}}] run item modify entity @s weapon.offhand skelesiege:repair
function skelesiege:craft/internal/play
