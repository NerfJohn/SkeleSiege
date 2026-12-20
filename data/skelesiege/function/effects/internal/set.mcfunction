# Macro: {effect:"<effect id>", amp:<n>}. Replaces @s's effect with an infinite one at amplifier n, no particles.
# (Clear first: giving a lower level over a higher one would not take effect.)
$effect clear @s minecraft:$(effect)
$effect give @s minecraft:$(effect) infinite $(amp) true
