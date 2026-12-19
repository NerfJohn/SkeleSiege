# Advancement reward (skelesiege:craft/noteblock_use): runs as/at the player who right-clicked a note block.
advancement revoke @s only skelesiege:craft/noteblock_use
execute unless score @s skelesiege.state matches 1 run return 0
# Craft from the mainhand item, then refill the kit as usual.
execute if items entity @s weapon.mainhand *[custom_data~{skelesiege:{item:"malleable_gold"}}] run function skelesiege:craft/internal/supply_gold
execute if items entity @s weapon.mainhand *[custom_data~{skelesiege:{item:"tough_clay"}}] run function skelesiege:craft/internal/supply_clay
execute if items entity @s weapon.mainhand *[custom_data~{skelesiege:{item:"sturdy_pickaxe"}}] run function skelesiege:craft/internal/buy {id:"hearty_armor",count:1,sound:"block.anvil.place",pitch:0.5}
execute if items entity @s weapon.mainhand *[custom_data~{skelesiege:{item:"sharp_axe"}}] run function skelesiege:craft/internal/buy {id:"kazie_potion",count:4,sound:"block.brewing_stand.brew",pitch:1.5}
execute if items entity @s weapon.mainhand *[custom_data~{skelesiege:{item:"solid_shovel"}}] run function skelesiege:craft/internal/buy {id:"wall_iii",count:4,sound:"ui.stonecutter.take_result",pitch:0.75}
function skelesiege:craft/internal/refill
