# Macro: {x, xe, ix, ixe} - x..xe is the full piece span, ix..ixe the interior (excludes head/tail end wall).
$fill $(x) -63 -5 $(xe) -47 5 minecraft:black_stained_glass
$fill $(ix) -63 -4 $(ixe) -48 4 minecraft:air
$fill $(ix) -63 -4 $(ixe) -58 4 minecraft:stone
$fill $(ix) -57 -4 $(ixe) -57 4 minecraft:grass_block
$fill $(ix) -57 0 $(ixe) -57 0 minecraft:obsidian
