# The current state's timer ran out (or every ALIVE player ate stew): Pregame/Midgame -> Round, Round -> Midgame.
execute if score #state skelesiege matches 2 run return run function skelesiege:game/internal/enter_midgame
function skelesiege:game/internal/enter_round
