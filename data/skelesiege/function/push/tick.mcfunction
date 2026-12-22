# Runs every tick (from skelesiege:tick): the push countdown (#push, ticks). Counts in Round only; kept through
# Midgame, reset by Pregame and Lobby (skelesiege:push/internal/reset). At 0 the spawn is pushed and it restarts.
execute unless score #state skelesiege matches 2 run return run scoreboard players reset @a skelesiege.push_kills
# Slowdown: every collective [soldier cap] kills pauses the normal countdown for 1 s (20 ticks of #push_pause).
scoreboard players operation #push_kills skelesiege += @a skelesiege.push_kills
scoreboard players reset @a skelesiege.push_kills
function skelesiege:enemy/internal/cap
execute if score #push_kills skelesiege >= #cap skelesiege run function skelesiege:push/internal/pause
# Normal countdown: 1 per tick, unless paused (the pause drains instead).
execute if score #push_pause skelesiege matches ..0 run scoreboard players remove #push skelesiege 1
execute if score #push_pause skelesiege matches 1.. run scoreboard players remove #push_pause skelesiege 1
# Speedup (also while paused): an enemy (soldier or midget) 8+ blocks past the spawn's x takes 1/3 of the full timer per second (60 per tick).
# The stand is at the block centre (x.5), so the box starts at block x + 8.3: an enemy (hitbox 0.6 wide) counts once its feet reach +8.
execute at @e[type=armor_stand,tag=skelesiege_origin,limit=1] positioned ~7.8 -64 -6 if entity @e[tag=skelesiege_enemy,dx=1000,dy=20,dz=12] run scoreboard players remove #push skelesiege 60
execute if score #push skelesiege matches ..0 run function skelesiege:push/internal/fire
