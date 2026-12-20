# Lobby -> Pregame. Needs a generated arena (the origin armor stand is the spawn).
execute unless score #state skelesiege matches 0 run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"A game is already running. Use game/stop first.","color":"red"}]
execute unless entity @e[type=armor_stand,tag=skelesiege_origin] run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"No arena. Generate one with map/generate_random or map/generate_preset first.","color":"red"}]
function skelesiege:game/internal/enter_pregame
