tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Map maker commands","color":"gold"}]
tellraw @s {"text":"/function skelesiege:editor/new {type:\"mid\"}  - new piece (head|mid|tail) in the editor","color":"gray"}
tellraw @s {"text":"/function skelesiege:editor/load {type:\"mid\",name:\"x\"}  - load a saved piece into the editor","color":"gray"}
tellraw @s {"text":"/function skelesiege:editor/check  - check the obsidian path","color":"gray"}
tellraw @s {"text":"/function skelesiege:editor/save {name:\"x\"}  - check + save the editor piece","color":"gray"}
tellraw @s {"text":"/function skelesiege:editor/force_save {name:\"x\"}  - save without checking","color":"gray"}
tellraw @s {"text":"/function skelesiege:pieces/list  - list saved pieces","color":"gray"}
tellraw @s {"text":"/function skelesiege:pieces/remove {type:\"mid\",name:\"x\"}  - remove a piece","color":"gray"}
tellraw @s {"text":"/function skelesiege:map/generate_byok  - generate a random arena at x=0","color":"gray"}
tellraw @s {"text":"/function skelesiege:map/clear  - wipe the arena","color":"gray"}
