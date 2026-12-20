# Macro: {state:"pregame"|"round"|"midgame", minutes:1..30 | "unlimited" (pregame, midgame) | "instant" (midgame)}.
# Takes effect the next time the state starts. Kept across /reload.
$execute unless data storage skelesiege:data timeropts.$(state)."$(minutes)" run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Invalid. pregame: 1-30 or \"unlimited\"; round: 1-30; midgame: 1-30, \"unlimited\" or \"instant\".","color":"red"}]
$data modify storage skelesiege:data timers.$(state) set from storage skelesiege:data timeropts.$(state)."$(minutes)"
$tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"$(state) timer set to $(minutes).","color":"green"}]
