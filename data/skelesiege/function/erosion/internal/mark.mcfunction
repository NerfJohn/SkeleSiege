# Mark step of an erosion pass, in box $(box) around @s. A block with a next stage becomes that stage's marker
# (markers aren't in any block list, so later boxes leave them alone); every other block of #skelesiege:$(set)
# (last stages and blocks without a progression) becomes air. The convert step turns markers into their stage.
# Markers: magenta terracotta = andesite, lime terracotta = gravel, pink terracotta = oak planks,
# cyan terracotta = jungle planks (here); purple/brown terracotta = gray/black wool, stripped crimson/warped
# stem = oak/birch log (mark_hard).
$fill $(box) minecraft:magenta_terracotta replace minecraft:polished_andesite
$fill $(box) minecraft:lime_terracotta replace minecraft:andesite
$fill $(box) minecraft:pink_terracotta replace minecraft:spruce_planks
$fill $(box) minecraft:cyan_terracotta replace minecraft:oak_planks
$fill $(box) minecraft:air replace #skelesiege:$(set)
