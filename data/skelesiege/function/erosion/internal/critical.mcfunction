# Critical erosion (every erosion tick): the eroder's head layer, logs and wool excluded.
execute as @e[tag=skelesiege_eroder] at @s run function skelesiege:erosion/internal/mark {box:"~-1 ~1 ~-1 ~1 ~1 ~1",set:"erosion_soft"}
execute as @e[tag=skelesiege_eroder] at @s run function skelesiege:erosion/internal/convert {box:"~-1 ~1 ~-1 ~1 ~1 ~1"}
