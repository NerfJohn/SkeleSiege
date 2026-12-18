# Runs as/at the receiving player. Only they hear it: record = note block category, volume 1, minVolume 1.
execute if score #tool skelesiege matches 1 run playsound minecraft:item.trident.throw record @s ~ ~ ~ 1 1 1
execute if score #stew skelesiege matches 1 run playsound minecraft:item.bucket.fill_fish record @s ~ ~ ~ 1 2 1
