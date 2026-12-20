# Macro: {sec:<n>}. Sound for everyone, and "Round begins in n seconds" in the action bar for 5 s.
execute as @a at @s run playsound minecraft:entity.chicken.death record @s ~ ~ ~ 1 1
$scoreboard players set #abSec skelesiege $(sec)
scoreboard players set #ab skelesiege 100
title @a actionbar {"text":"Round begins in ","color":"red","extra":[{"score":{"name":"#abSec","objective":"skelesiege"}},{"text":" seconds"}]}
