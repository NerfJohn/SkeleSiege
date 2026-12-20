# Keeps the warning up 5 s: one action bar message fades after ~3 s, so it is re-sent halfway and cleared at the end.
scoreboard players remove #ab skelesiege 1
execute if score #ab skelesiege matches 50 run title @a actionbar {"text":"Round begins in ","color":"red","extra":[{"score":{"name":"#abSec","objective":"skelesiege"}},{"text":" seconds"}]}
execute if score #ab skelesiege matches 0 run title @a actionbar ""
