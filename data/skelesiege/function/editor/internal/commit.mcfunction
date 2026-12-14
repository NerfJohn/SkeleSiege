# Macro: {id, name, x1, x2, slot, sx, sz, ex, ez}
$clone $(x1) -63 -4 $(x2) -48 4 $(sx) -63 $(sz)
$data remove storage skelesiege:pieces $(id)[{name:"$(name)"}]
$data modify storage skelesiege:pieces $(id) append value {name:"$(name)",slot:$(slot),sx:$(sx),sz:$(sz),ex:$(ex),ez:$(ez)}
$tellraw @s [{"text":"[SkeleSiege] ","color":"gold"},{"text":"Saved $(id) '$(name)' (library slot $(slot)).","color":"green"}]
