# Advancement reward (skelesiege:game/stew_eaten): @s ate a Middling Stew. In Pregame/Midgame, once every online
# ALIVE player has eaten one this state, the state ends early. Rounds can't be skipped.
advancement revoke @s only skelesiege:game/stew_eaten
execute unless score @s skelesiege.state matches 1 run return 0
execute unless score #state skelesiege matches 1 unless score #state skelesiege matches 3 run return 0
scoreboard players set @s skelesiege.ate 1
execute store result score #alive skelesiege if entity @a[scores={skelesiege.state=1}]
execute store result score #ate skelesiege if entity @a[scores={skelesiege.state=1,skelesiege.ate=1}]
execute if score #ate skelesiege >= #alive skelesiege run function skelesiege:game/internal/next
