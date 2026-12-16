# Macro: {lib, sx, sy, sz, ex, ey, ez} - seals the freed cell with barrier and returns the slot to the free list.
$fill $(sx) $(sy) $(sz) $(ex) $(ey) $(ez) minecraft:barrier
$data modify storage skelesiege:pieces lib.$(lib).free append from storage skelesiege:data rm.slot
