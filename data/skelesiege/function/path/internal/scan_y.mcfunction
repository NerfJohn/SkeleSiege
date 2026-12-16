# Walks up one row (#yi = 0..15), scanning z -4..4 at each height.
scoreboard players set #zi skelesiege 0
function skelesiege:path/internal/scan_z
execute if entity @e[type=marker,tag=skelesiege_start] run return 1
scoreboard players add #yi skelesiege 1
execute if score #yi skelesiege matches ..15 positioned ~ ~1 ~ run function skelesiege:path/internal/scan_y
