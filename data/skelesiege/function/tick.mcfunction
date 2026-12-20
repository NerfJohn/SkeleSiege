# Runs every tick.
# Game: joins, deaths, ALIVE count, game over, state timers.
function skelesiege:game/internal/tick
# Mining rewards: ALIVE players get 1 Shiny Gold per white concrete powder broken (their vanilla drop is
# removed by the overridden minecraft:blocks/white_concrete_powder loot table). Everyone else's counts are just cleared.
execute as @a[scores={skelesiege.state=1,skelesiege.mined_powder=1..}] at @s run function skelesiege:mine/reward {id:"shiny_gold",obj:"skelesiege.mined_powder",sound:"block.anvil.place",pitch:2.0}
scoreboard players reset @a[scores={skelesiege.mined_powder=1..}] skelesiege.mined_powder
# Effects (saturation, regeneration, strength, absorption, Kazie auto-drink) for every player.
execute as @a at @s run function skelesiege:effects/player
