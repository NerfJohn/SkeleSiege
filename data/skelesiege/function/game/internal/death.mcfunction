# @s died and has respawned. Only counts for ALIVE players while a game is running.
scoreboard players reset @s skelesiege.deaths
execute unless score #state skelesiege matches 1.. run return 0
execute unless score @s skelesiege.state matches 1 run return 0
function skelesiege:player/internal/to_dead
title @a times 0 60 20
title @a subtitle {"score":{"name":"Players","objective":"skelesiege.sidebar"},"color":"red","extra":[{"text":" players remain"}]}
title @a title {"selector":"@s","color":"aqua","extra":[{"text":" has died!"}]}
execute as @a at @s run playsound minecraft:entity.blaze.death record @s ~ ~ ~ 1 0.5
