# Runs every tick (from skelesiege:tick): team, joins, deaths, ALIVE count, game over check, state timer.
team join skelesiege @a[team=!skelesiege]
execute as @a unless score @s skelesiege.seen matches 1 run function skelesiege:game/internal/join
execute as @a[scores={skelesiege.left=1..}] run function skelesiege:game/internal/join
# @e only finds living players, so a death is handled once the player has respawned.
execute as @e[type=player,scores={skelesiege.deaths=1..}] at @s run function skelesiege:game/internal/death
execute store result score Players skelesiege.sidebar if entity @a[scores={skelesiege.state=1}]
# No ALIVE player online (last one died or left) ends the game.
execute if score #state skelesiege matches 1.. if score Players skelesiege.sidebar matches 0 run function skelesiege:game/internal/game_over
execute if score #state skelesiege matches 1.. run function skelesiege:game/internal/timer
execute if score #ab skelesiege matches 1.. run function skelesiege:game/internal/actionbar
