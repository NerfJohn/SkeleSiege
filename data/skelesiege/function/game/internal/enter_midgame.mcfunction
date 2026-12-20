# Midgame: end-of-round sound for everyone, a Membrance Flame for a random ALIVE player if anyone is DEAD, Round +1, time steps on, timer from
# timers.midgame. "instant" (0) starts the next Round straight away.
scoreboard players set #state skelesiege 3
execute as @a at @s run playsound minecraft:entity.skeleton_horse.death record @s ~ ~ ~ 1 0.75
scoreboard players reset * skelesiege.ate
execute if entity @a[scores={skelesiege.state=2}] as @r[scores={skelesiege.state=1}] run loot give @s loot skelesiege:item/membrance_flame
scoreboard players add Round skelesiege.sidebar 1
function skelesiege:game/internal/step_time
execute store result score #timer skelesiege run data get storage skelesiege:data timers.midgame
execute if score #timer skelesiege matches 0 run function skelesiege:game/internal/enter_round
