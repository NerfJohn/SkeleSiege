# Checks the editor's obsidian path for its type, then the blocks used. Returns 1 if both pass, 0 otherwise.
execute unless data storage skelesiege:data editor.id run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Nothing in the editor. Use editor/new or editor/new_preset first.","color":"red"}]
execute store result score #pathOk skelesiege run function skelesiege:editor/internal/check_run with storage skelesiege:data editor
execute store result score #blocksOk skelesiege run function skelesiege:editor/internal/blocks_run with storage skelesiege:data editor
execute if score #pathOk skelesiege matches 1 if score #blocksOk skelesiege matches 1 run return 1
return 0
