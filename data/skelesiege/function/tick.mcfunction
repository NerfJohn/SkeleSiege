# Runs every tick.
# Mining rewards: ALIVE players get 1 supply per block broken (their vanilla drop is removed by the
# overridden minecraft:blocks/* loot tables). Everyone else's counts are just cleared.
execute as @a[scores={skelesiege.state=1,skelesiege.mined_clay=1..}] run function skelesiege:mine/reward {id:"tough_clay",obj:"skelesiege.mined_clay",sound:"block.gravel.break",pitch:0.75}
execute as @a[scores={skelesiege.state=1,skelesiege.mined_gold=1..}] run function skelesiege:mine/reward {id:"malleable_gold",obj:"skelesiege.mined_gold",sound:"block.anvil.place",pitch:2.0}
scoreboard players reset @a[scores={skelesiege.mined_clay=1..}] skelesiege.mined_clay
scoreboard players reset @a[scores={skelesiege.mined_gold=1..}] skelesiege.mined_gold
