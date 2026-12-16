# Checks the editor's obsidian path for its type. Returns 1 on pass, 0 on fail.
execute unless data storage skelesiege:data editor.id run return run tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Nothing in the editor. Use editor/new or editor/new_preset first.","color":"red"}]
return run function skelesiege:editor/internal/check_run with storage skelesiege:data editor
