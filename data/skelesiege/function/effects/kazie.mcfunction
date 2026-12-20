# Kazie effects on @s (ALIVE): +1 strength for 10 s (timer read by effects/internal/alive), absorption refilled
# to 40 (infinite), Speed I for 10 s, and a sound for @s only.
scoreboard players set @s skelesiege.kazie 200
effect clear @s minecraft:absorption
effect give @s minecraft:absorption infinite 9 true
effect give @s minecraft:speed 10 0 true
playsound minecraft:entity.blaze.death record @s ~ ~ ~ 1 2.0
