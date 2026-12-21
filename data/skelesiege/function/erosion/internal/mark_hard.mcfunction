# Mark step with logs and wool included: logs and wool to their markers (per axis, so logs keep their
# direction), then the rest of the mark step over all of #skelesiege:can_destroy.
$fill $(box) minecraft:stripped_crimson_stem[axis=x] replace minecraft:spruce_log[axis=x]
$fill $(box) minecraft:stripped_crimson_stem[axis=y] replace minecraft:spruce_log[axis=y]
$fill $(box) minecraft:stripped_crimson_stem[axis=z] replace minecraft:spruce_log[axis=z]
$fill $(box) minecraft:stripped_warped_stem[axis=x] replace minecraft:oak_log[axis=x]
$fill $(box) minecraft:stripped_warped_stem[axis=y] replace minecraft:oak_log[axis=y]
$fill $(box) minecraft:stripped_warped_stem[axis=z] replace minecraft:oak_log[axis=z]
$fill $(box) minecraft:purple_terracotta replace minecraft:red_wool
$fill $(box) minecraft:brown_terracotta replace minecraft:gray_wool
$function skelesiege:erosion/internal/mark {box:"$(box)",set:"can_destroy"}
