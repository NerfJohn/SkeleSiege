# Runs every tick (from skelesiege:tick): the erosion timer, Round and Midgame only (reset by Pregame).
# Every 20 s (400 ticks) it alternates a regular tick and a resist tick, starting with regular.
execute unless score #state skelesiege matches 2..3 run return 0
scoreboard players add #erode skelesiege 1
execute if score #erode skelesiege matches ..399 run return 0
scoreboard players set #erode skelesiege 0
# #erode_tick: 1 = this one is regular, 0 = this one is resist.
scoreboard players add #erode_tick skelesiege 1
execute if score #erode_tick skelesiege matches 2.. run scoreboard players set #erode_tick skelesiege 0
# Only a random third of the enemies (rounded up) erode this tick: they're tagged skelesiege_eroder for its passes.
function skelesiege:erosion/internal/pick
execute if score #erode_tick skelesiege matches 1 run function skelesiege:erosion/internal/regular
execute if score #erode_tick skelesiege matches 0 run function skelesiege:erosion/internal/resist
tag @e[tag=skelesiege_eroder] remove skelesiege_eroder
