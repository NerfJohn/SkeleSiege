# ALIVE player: auto-drink a Kazie Potion when low, then work out regen and strength levels.
# Auto-drink when health + absorption < 10 (scaled x10, so < 100). The health stat (rounded up) skips the NBT read
# while health is clearly high.
execute if score @s skelesiege.health matches 1..10 run function skelesiege:effects/internal/check_low

# Regeneration: I, +1 for Middling Stew in the mainhand, +1 for wearing Hearty Armor (amplifier 0..2).
scoreboard players set #regen skelesiege 0
execute if items entity @s weapon.mainhand *[custom_data~{skelesiege:{item:"middling_stew"}}] run scoreboard players add #regen skelesiege 1
execute if items entity @s armor.chest *[custom_data~{skelesiege:{item:"hearty_armor"}}] run scoreboard players add #regen skelesiege 1
execute if score #regen skelesiege matches 0 unless predicate skelesiege:effect/regeneration_0 run function skelesiege:effects/internal/set {effect:"regeneration",amp:0}
execute if score #regen skelesiege matches 1 unless predicate skelesiege:effect/regeneration_1 run function skelesiege:effects/internal/set {effect:"regeneration",amp:1}
execute if score #regen skelesiege matches 2 unless predicate skelesiege:effect/regeneration_2 run function skelesiege:effects/internal/set {effect:"regeneration",amp:2}

# Strength levels: +1 standing on full planks/wool, +1 during Kazie (10 s), then +1 for the Sharp Axe in the
# mainhand if already at +1 or more. The floor is only re-read on the ground, so jumping doesn't flicker it.
execute if predicate skelesiege:on_ground run scoreboard players set @s skelesiege.floor 0
execute if predicate skelesiege:on_ground if block ~ ~-0.01 ~ #minecraft:planks run scoreboard players set @s skelesiege.floor 1
execute if predicate skelesiege:on_ground if block ~ ~-0.01 ~ #minecraft:wool run scoreboard players set @s skelesiege.floor 1
scoreboard players set #str skelesiege 0
execute if score @s skelesiege.floor matches 1 run scoreboard players add #str skelesiege 1
execute if score @s skelesiege.kazie matches 1.. run scoreboard players add #str skelesiege 1
execute if score #str skelesiege matches 1.. if items entity @s weapon.mainhand *[custom_data~{skelesiege:{item:"sharp_axe"}}] run scoreboard players add #str skelesiege 1
execute if score #str skelesiege matches 0 if predicate skelesiege:effect/has_strength run effect clear @s minecraft:strength
execute if score #str skelesiege matches 1 unless predicate skelesiege:effect/strength_0 run function skelesiege:effects/internal/set {effect:"strength",amp:0}
execute if score #str skelesiege matches 2 unless predicate skelesiege:effect/strength_1 run function skelesiege:effects/internal/set {effect:"strength",amp:1}
execute if score #str skelesiege matches 3 unless predicate skelesiege:effect/strength_2 run function skelesiege:effects/internal/set {effect:"strength",amp:2}
