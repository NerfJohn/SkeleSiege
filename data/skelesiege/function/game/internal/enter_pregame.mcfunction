# Pregame: daylight, everyone formally to ALIVE, scores, erosion, push and midget timers reset, title + sound, timer from timers.pregame.
scoreboard players set #state skelesiege 1
scoreboard players set #tod skelesiege 0
time set 6000
scoreboard players reset * skelesiege.ate
# Offline players' states are cleared too, so when they come back they're unknown to this game (see game/internal/join).
scoreboard players reset * skelesiege.state
execute as @a run function skelesiege:player/internal/to_alive
scoreboard players set Gold skelesiege.sidebar 0
scoreboard players set Round skelesiege.sidebar 0
scoreboard players set #erode skelesiege 0
scoreboard players set #erode_tick skelesiege 0
function skelesiege:push/internal/reset
scoreboard players operation #midget skelesiege = #midget_max skelesiege
title @a times 0 100 20
title @a subtitle {"text":"by NerfJohn","color":"gray","italic":true}
title @a title {"text":"Skele Siege","color":"red","bold":true,"underlined":true}
execute as @a at @s run playsound minecraft:block.anvil.use record @s ~ ~ ~ 1 0.5
execute store result score #timer skelesiege run data get storage skelesiege:data timers.pregame
