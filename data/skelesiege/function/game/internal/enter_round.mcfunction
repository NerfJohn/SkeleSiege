# Round: time steps on, Players recounted, "Round x" title + sound, timer from timers.round (can't be skipped).
scoreboard players set #state skelesiege 2
function skelesiege:game/internal/step_time
execute if score #ab skelesiege matches 1.. run title @a actionbar ""
scoreboard players set #ab skelesiege 0
execute store result score Players skelesiege.sidebar if entity @a[scores={skelesiege.state=1}]
scoreboard players operation #roundNo skelesiege = Round skelesiege.sidebar
scoreboard players add #roundNo skelesiege 1
title @a times 0 60 20
title @a subtitle ""
title @a title {"text":"Round ","color":"red","extra":[{"score":{"name":"#roundNo","objective":"skelesiege"}}]}
execute as @a at @s run playsound minecraft:entity.skeleton_horse.death record @s ~ ~ ~ 1 0.75
execute store result score #timer skelesiege run data get storage skelesiege:data timers.round
