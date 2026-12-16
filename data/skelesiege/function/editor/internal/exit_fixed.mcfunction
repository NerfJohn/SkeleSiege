# Macro: {ix2}
$execute unless block $(ix2) -57 0 minecraft:obsidian run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Missing exit obsidian at $(ix2) -57 0.","color":"red"}]
$summon minecraft:marker $(ix2) -57 0 {Tags:["skelesiege_end"]}
