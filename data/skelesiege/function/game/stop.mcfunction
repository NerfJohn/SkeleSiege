# Ends the running game without a Game Over: everyone goes back to the lobby.
execute if score #state skelesiege matches 0 run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"No game is running.","color":"red"}]
function skelesiege:game/internal/enter_lobby
tellraw @a ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Game stopped.","color":"gray"}]
