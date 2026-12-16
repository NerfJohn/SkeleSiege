# Macro: {lib}. Sets #slot to a free slot in that library, or -1 if it is full.
$execute if data storage skelesiege:pieces lib.$(lib).free[0] run return run function skelesiege:pieces/internal/pop_free {lib:"$(lib)"}
$execute store result score #cap skelesiege run data get storage skelesiege:data libcfg.$(lib).cap
$execute store result score #slot skelesiege run data get storage skelesiege:pieces lib.$(lib).next
execute if score #slot skelesiege >= #cap skelesiege run return run scoreboard players set #slot skelesiege -1
scoreboard players add #slot skelesiege 1
$execute store result storage skelesiege:pieces lib.$(lib).next int 1 run scoreboard players get #slot skelesiege
scoreboard players remove #slot skelesiege 1
