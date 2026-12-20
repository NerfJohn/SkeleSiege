# The last ALIVE player died or left: Game Over for everyone, back to the lobby.
title @a times 0 100 20
title @a subtitle {"text":"lasted ","color":"gray","extra":[{"score":{"name":"Round","objective":"skelesiege.sidebar"},"color":"red"},{"text":" rounds"}]}
title @a title {"text":"Game Over!","color":"red"}
execute as @a at @s run playsound minecraft:entity.iron_golem.death record @s ~ ~ ~ 1 0.5
function skelesiege:game/internal/enter_lobby
