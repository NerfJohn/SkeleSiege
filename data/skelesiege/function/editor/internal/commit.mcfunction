# Macro: {id, name, x1, x2, slot, sx, sz, ex, ez}
$clone $(x1) -63 -5 $(x2) -47 5 $(sx) -63 $(sz)
$data remove storage skelesiege:pieces $(id)[{name:"$(name)"}]
$data modify storage skelesiege:pieces $(id) append value {name:"$(name)",slot:$(slot),sx:$(sx),sz:$(sz),ex:$(ex),ez:$(ez)}
$tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Saved $(id) '$(name)' (library slot $(slot)).","color":"green"}]
