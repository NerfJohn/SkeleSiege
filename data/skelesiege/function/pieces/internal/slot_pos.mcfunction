# Macro: {lib}. #slot -> cell origin #sx/#sy/#sz.
# column = slot % cols (x = bx + column*dx), row = (slot / cols) % rows (z = bz + row*12),
# layer = slot / (cols*rows) (y = -63 + layer*19).
$execute store result score #cols skelesiege run data get storage skelesiege:data libcfg.$(lib).cols
$execute store result score #rows skelesiege run data get storage skelesiege:data libcfg.$(lib).rows
$execute store result score #bx skelesiege run data get storage skelesiege:data libcfg.$(lib).bx
$execute store result score #bz skelesiege run data get storage skelesiege:data libcfg.$(lib).bz
$execute store result score #dx skelesiege run data get storage skelesiege:data libcfg.$(lib).dx
scoreboard players operation #sx skelesiege = #slot skelesiege
scoreboard players operation #sx skelesiege %= #cols skelesiege
scoreboard players operation #sx skelesiege *= #dx skelesiege
scoreboard players operation #sx skelesiege += #bx skelesiege
scoreboard players operation #sz skelesiege = #slot skelesiege
scoreboard players operation #sz skelesiege /= #cols skelesiege
scoreboard players operation #sz skelesiege %= #rows skelesiege
scoreboard players operation #sz skelesiege *= #12 skelesiege
scoreboard players operation #sz skelesiege += #bz skelesiege
scoreboard players operation #per skelesiege = #cols skelesiege
scoreboard players operation #per skelesiege *= #rows skelesiege
scoreboard players operation #sy skelesiege = #slot skelesiege
scoreboard players operation #sy skelesiege /= #per skelesiege
scoreboard players operation #sy skelesiege *= #19 skelesiege
scoreboard players remove #sy skelesiege 63
