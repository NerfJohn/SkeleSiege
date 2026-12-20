# Macro: {player:"<name or selector>", state:"alive"|"dead"|"lobby"}
# Runs the formal transition (gamemode, clear inventory/XP, teleport, state score) on every matching player.
$execute unless data storage skelesiege:data states.$(state) run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Unknown state '$(state)'. Use alive, dead or lobby.","color":"red"}]
$execute as $(player) run function skelesiege:player/internal/to_$(state)
$tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Set ","color":"gray"},{"selector":"$(player)"},{"text":" to $(state).","color":"gray"}]
