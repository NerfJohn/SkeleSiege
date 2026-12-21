# The players collectively reached [soldier cap] kills: use them up for 1 s (20 ticks) of pause.
scoreboard players operation #push_kills skelesiege -= #cap skelesiege
scoreboard players add #push_pause skelesiege 20
