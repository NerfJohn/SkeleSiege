# Critical erosion (every erosion tick): the soldier's head layer, logs and wool excluded.
execute as @e[type=skeleton,tag=skelesiege_soldier] at @s run function skelesiege:erosion/internal/mark {box:"~-1 ~1 ~-1 ~1 ~1 ~1",set:"erosion_soft"}
execute as @e[type=skeleton,tag=skelesiege_soldier] at @s run function skelesiege:erosion/internal/convert {box:"~-1 ~1 ~-1 ~1 ~1 ~1"}
