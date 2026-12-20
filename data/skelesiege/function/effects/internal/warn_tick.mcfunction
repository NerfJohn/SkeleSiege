# "NO MORE KAZIE POTIONS!" stays 5 s: one action bar message fades after ~3 s, so it is re-sent halfway and cleared at the end.
scoreboard players remove @s skelesiege.warn 1
execute if score @s skelesiege.warn matches 50 run title @s actionbar {"text":"NO MORE KAZIE POTIONS!","color":"red","bold":true}
execute if score @s skelesiege.warn matches 0 run title @s actionbar ""
