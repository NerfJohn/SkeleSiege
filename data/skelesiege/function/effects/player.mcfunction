# Runs every tick as/at each player (from skelesiege:tick). Keeps their effects in line with their state.
# Effects are infinite with hidden particles, and only cleared/re-given when the level is wrong.
execute unless predicate skelesiege:effect/has_saturation run effect give @s minecraft:saturation infinite 0 true
scoreboard players remove @s[scores={skelesiege.kazie=1..}] skelesiege.kazie 1
execute if score @s skelesiege.warn matches 1.. run function skelesiege:effects/internal/warn_tick
execute if score @s skelesiege.state matches 1 run return run function skelesiege:effects/internal/alive
function skelesiege:effects/internal/not_alive
