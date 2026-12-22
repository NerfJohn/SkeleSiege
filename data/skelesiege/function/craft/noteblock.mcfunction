# Advancement reward (skelesiege:craft/noteblock_use): runs as/at the player who right-clicked a note block.
advancement revoke @s only skelesiege:craft/noteblock_use
execute unless score @s skelesiege.state matches 1 run return 0
# Craft from the mainhand item, then refill the kit as usual. A damaged kit tool crafts nothing (treated as an empty hand; the refill repairs it).
execute if items entity @s weapon.mainhand *[custom_data~{skelesiege:{item:"shiny_gold"}}] run function skelesiege:craft/internal/to_gold {gold:5,sound:"item.horse_armor.unequip",pitch:1.0}
execute if items entity @s weapon.mainhand *[custom_data~{skelesiege:{item:"chipped_iron"}}] run function skelesiege:craft/internal/to_gold {gold:1,sound:"item.horse_armor.unequip",pitch:1.0}
execute if items entity @s weapon.mainhand *[custom_data~{skelesiege:{item:"crushed_pebbles"}}] run function skelesiege:craft/internal/convert {id:"wall_i",count:1,sound:"block.gravel.break",pitch:1.0}
execute if items entity @s weapon.mainhand *[custom_data~{skelesiege:{item:"broken_hilt"}}] run function skelesiege:craft/internal/convert {id:"dim_torch",count:1,sound:"item.flintandsteel.use",pitch:1.0}
execute if items entity @s weapon.mainhand *[custom_data~{skelesiege:{item:"sturdy_pickaxe"}},damage~{damage:0}] run function skelesiege:craft/internal/buy {id:"hearty_armor",count:1,sound:"block.anvil.place",pitch:0.5}
execute if items entity @s weapon.mainhand *[custom_data~{skelesiege:{item:"sharp_axe"}},damage~{damage:0}] run function skelesiege:craft/internal/buy {id:"kazie_potion",count:4,sound:"block.brewing_stand.brew",pitch:1.5}
execute if items entity @s weapon.mainhand *[custom_data~{skelesiege:{item:"solid_shovel"}},damage~{damage:0}] run function skelesiege:craft/internal/buy {id:"wall_iii",count:32,sound:"ui.stonecutter.take_result",pitch:0.75}
function skelesiege:craft/internal/refill
