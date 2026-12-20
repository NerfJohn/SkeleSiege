# Health is 10 or less: check exact health + absorption, and auto-drink a Kazie Potion if below 10.
execute store result score #hp skelesiege run data get entity @s Health 10
execute if score #hp skelesiege matches ..0 run return 0
execute store result score #abs skelesiege run data get entity @s AbsorptionAmount 10
scoreboard players operation #hp skelesiege += #abs skelesiege
execute if score #hp skelesiege matches 100.. run return 0
execute if items entity @s container.* minecraft:splash_potion[custom_data~{skelesiege:{item:"kazie_potion"}}] run return run function skelesiege:effects/internal/auto_drink
execute if items entity @s weapon.offhand minecraft:splash_potion[custom_data~{skelesiege:{item:"kazie_potion"}}] run function skelesiege:effects/internal/auto_drink
