# Macro: {id, name, len, x1, x2, slot, sx, sy, sz, ex, ey, ez, px1, py1, pz1, px2, py2, pz2}
# Barrier padding seals the stored piece off from neighbouring terrain (no flowing water, falling blocks, etc.).
$fill $(px1) $(py1) $(pz1) $(px2) $(py2) $(pz2) minecraft:barrier
$clone $(x1) -63 -5 $(x2) -47 5 $(sx) $(sy) $(sz)
$data remove storage skelesiege:pieces $(id)[{name:"$(name)"}]
$data modify storage skelesiege:pieces $(id) append value {name:"$(name)",len:$(len),slot:$(slot),sx:$(sx),sy:$(sy),sz:$(sz),ex:$(ex),ey:$(ey),ez:$(ez)}
$tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Saved $(id) '$(name)' (slot $(slot)).","color":"green"}]
