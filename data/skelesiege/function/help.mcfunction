tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Commands","color":"gold"}]
tellraw @s {"text":"/function skelesiege:editor/new {type:\"mid\"}  - new head|mid|tail piece in the editor","color":"gray"}
tellraw @s {"text":"/function skelesiege:editor/new_preset {length:64}  - new whole-map preset (32|48|64|80|96)","color":"gray"}
tellraw @s {"text":"/function skelesiege:editor/load {type:\"mid\",name:\"x\"}  - load a saved head|mid|tail|preset","color":"gray"}
tellraw @s {"text":"/function skelesiege:editor/check  - check the obsidian path and the blocks used","color":"gray"}
tellraw @s {"text":"/function skelesiege:editor/save {name:\"x\"}  - check (path + blocks) + save the editor contents","color":"gray"}
tellraw @s {"text":"/function skelesiege:editor/force_save {name:\"x\"}  - save without checking","color":"gray"}
tellraw @s {"text":"/function skelesiege:pieces/list  - list saved pieces and presets","color":"gray"}
tellraw @s {"text":"/function skelesiege:pieces/remove {type:\"mid\",name:\"x\"}  - remove a piece or preset","color":"gray"}
tellraw @s {"text":"/function skelesiege:map/generate_random {mids:3}  - random arena with 1-5 mids","color":"gray"}
tellraw @s {"text":"/function skelesiege:map/generate_preset {name:\"x\"}  - preset as the arena","color":"gray"}
tellraw @s {"text":"/function skelesiege:map/generate_preset_random  - random preset as the arena","color":"gray"}
tellraw @s {"text":"/function skelesiege:map/clear  - wipe the arena","color":"gray"}
tellraw @s {"text":"/function skelesiege:lobby/set  - set the lobby point to where you stand","color":"gray"}
tellraw @s {"text":"/function skelesiege:game/start  - start a game (needs a generated arena)","color":"gray"}
tellraw @s {"text":"/function skelesiege:game/stop  - end the game, everyone back to the lobby","color":"gray"}
tellraw @s {"text":"/function skelesiege:game/set_timer {state:\"round\",minutes:5}  - pregame 1-30|unlimited, round 1-30, midgame 1-30|unlimited|instant","color":"gray"}
tellraw @s {"text":"/function skelesiege:player/set_state {player:\"@s\",state:\"alive\"}  - formally set alive|dead|lobby","color":"gray"}
tellraw @s {"text":"/function skelesiege:item/give {id:\"sturdy_pickaxe\"}  - sturdy_pickaxe|sharp_axe|solid_shovel|middling_stew|shiny_gold|crushed_pebbles|chipped_iron|broken_hilt|hearty_armor|kazie_potion|wall_iii|wall_i|dim_torch|membrance_flame","color":"gray"}
