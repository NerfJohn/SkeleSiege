# @s (a Skele Soldier): marks the upper box, from 3 above its feet to the roof (y -48, under the ceiling).
# Skipped when that box would be empty (feet above y -51), since fill would flip it. Tagged so the convert step
# knows which soldiers marked one.
execute store result score #y skelesiege run data get entity @s Pos[1] 1000
execute if score #y skelesiege matches -50000.. run return 0
function skelesiege:erosion/internal/mark_hard {box:"~-1 ~3 ~-1 ~1 -48 ~1"}
tag @s add skelesiege_upper
