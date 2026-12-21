# Regular erosion tick, around every Skele Soldier. Each pass first marks every soldier's box, then converts
# every soldier's box, so a block inside several soldiers' boxes still only moves one step per pass.
# Typical (box around the soldier) then critical (its head layer, inside the typical box, so head-level
# blocks move two steps). Neither touches logs or wool.
execute as @e[type=skeleton,tag=skelesiege_soldier] at @s run function skelesiege:erosion/internal/mark {box:"~-1 ~-1 ~-1 ~1 ~2 ~1",set:"erosion_soft"}
execute as @e[type=skeleton,tag=skelesiege_soldier] at @s run function skelesiege:erosion/internal/convert {box:"~-1 ~-1 ~-1 ~1 ~2 ~1"}
function skelesiege:erosion/internal/critical
