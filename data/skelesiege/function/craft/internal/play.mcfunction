# Runs as/at the receiving player. Heard by everyone nearby: record = note block category, volume 1.
execute if score #tool skelesiege matches 1 run playsound minecraft:item.trident.throw record @a ~ ~ ~ 1 1
execute if score #stew skelesiege matches 1 run playsound minecraft:item.bucket.fill_fish record @a ~ ~ ~ 1 2
