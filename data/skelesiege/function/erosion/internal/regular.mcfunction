# Regular erosion tick, around every eroding enemy (tag skelesiege_eroder). Each pass first marks every eroder's box, then converts
# every eroder's box, so a block inside several eroders' boxes still only moves one step per pass.
# Typical (box around the eroder) then critical (its head layer, inside the typical box, so head-level
# blocks move two steps). Neither touches logs or wool.
execute as @e[tag=skelesiege_eroder] at @s run function skelesiege:erosion/internal/mark {box:"~-1 ~-1 ~-1 ~1 ~2 ~1",set:"erosion_soft"}
execute as @e[tag=skelesiege_eroder] at @s run function skelesiege:erosion/internal/convert {box:"~-1 ~-1 ~-1 ~1 ~2 ~1"}
function skelesiege:erosion/internal/critical
