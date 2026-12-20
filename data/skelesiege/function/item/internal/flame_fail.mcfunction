# Runs as the player who used a Membrance Flame while no DEAD player is online.
execute as @a at @s run playsound minecraft:entity.ghast.scream record @s ~ ~ ~ 1 0.5
tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Drink with me- today's gone by...","color":"light_purple","italic":true}]
