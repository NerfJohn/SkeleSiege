# Counts the state timer down (#timer, ticks; -1 = unlimited). Pregame/Midgame warn at 60, 30 and 10 s left.
execute if score #timer skelesiege matches ..-1 run return 0
execute unless score #state skelesiege matches 2 if score #timer skelesiege matches 1200 run function skelesiege:game/internal/warn {sec:60}
execute unless score #state skelesiege matches 2 if score #timer skelesiege matches 600 run function skelesiege:game/internal/warn {sec:30}
execute unless score #state skelesiege matches 2 if score #timer skelesiege matches 200 run function skelesiege:game/internal/warn {sec:10}
scoreboard players remove #timer skelesiege 1
execute if score #timer skelesiege matches ..0 run function skelesiege:game/internal/next
