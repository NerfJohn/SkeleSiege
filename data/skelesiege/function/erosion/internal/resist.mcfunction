# Resist erosion tick, around every Skele Soldier: the regular tick with logs and wool included in typical,
# plus upper (above the typical box, up to the roof) and environment.
# Typical and upper share one pass (mark all, then convert all), so a block in one soldier's typical box and
# another's upper box still only moves one step.
execute as @e[type=skeleton,tag=skelesiege_soldier] at @s run function skelesiege:erosion/internal/mark_hard {box:"~-1 ~-1 ~-1 ~1 ~2 ~1"}
execute as @e[type=skeleton,tag=skelesiege_soldier] at @s run function skelesiege:erosion/internal/upper
execute as @e[type=skeleton,tag=skelesiege_soldier] at @s run function skelesiege:erosion/internal/convert {box:"~-1 ~-1 ~-1 ~1 ~2 ~1"}
execute as @e[type=skeleton,tag=skelesiege_upper] at @s run function skelesiege:erosion/internal/convert {box:"~-1 ~3 ~-1 ~1 -48 ~1"}
tag @e[tag=skelesiege_upper] remove skelesiege_upper
function skelesiege:erosion/internal/critical
# Environment: lines through the soldier's head (along x, along z, and upright from its feet - 1 to head + 1).
execute as @e[type=skeleton,tag=skelesiege_soldier] at @s run function skelesiege:erosion/internal/environment {box:"~-1 ~1 ~ ~1 ~1 ~"}
execute as @e[type=skeleton,tag=skelesiege_soldier] at @s run function skelesiege:erosion/internal/environment {box:"~ ~1 ~-1 ~ ~1 ~1"}
execute as @e[type=skeleton,tag=skelesiege_soldier] at @s run function skelesiege:erosion/internal/environment {box:"~ ~-1 ~ ~ ~2 ~"}
