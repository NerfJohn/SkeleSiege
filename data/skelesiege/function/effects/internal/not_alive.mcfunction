# LOBBY/DEAD: Regen I only. Kazie strength and absorption are removed.
execute unless predicate skelesiege:effect/regeneration_0 run function skelesiege:effects/internal/set {effect:"regeneration",amp:0}
execute if predicate skelesiege:effect/has_strength run effect clear @s minecraft:strength
execute if predicate skelesiege:effect/has_absorption run effect clear @s minecraft:absorption
scoreboard players reset @s skelesiege.kazie
scoreboard players reset @s skelesiege.floor
