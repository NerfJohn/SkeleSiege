# Macro: {player:"<name or selector>", state:"alive"|"dead"|"lobby"}
# Score skelesiege.state: 0 (or unset) = LOBBY, 1 = ALIVE, 2 = DEAD. Only sets the state (no gamemode/tp).
$execute unless data storage skelesiege:data states.$(state) run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Unknown state '$(state)'. Use alive, dead or lobby.","color":"red"}]
$execute store result score $(player) skelesiege.state run data get storage skelesiege:data states.$(state)
execute store result score Players skelesiege.sidebar if entity @a[scores={skelesiege.state=1}]
$tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Set ","color":"gray"},{"selector":"$(player)"},{"text":" to $(state).","color":"gray"}]
