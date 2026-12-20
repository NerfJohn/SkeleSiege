# Runs as the DEAD player being revived: formal "to ALIVE", then a sound for everyone.
function skelesiege:player/internal/to_alive
execute as @a at @s run playsound minecraft:entity.zombie_villager.converted record @s ~ ~ ~ 1 1
