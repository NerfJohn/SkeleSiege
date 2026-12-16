# Builds a fresh editor for the type already in editor storage.
function skelesiege:editor/internal/prepare
function skelesiege:editor/internal/default_fill with storage skelesiege:data editor
tp @s 10003.5 -56 0.5
tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"New ","color":"gray"},{"nbt":"editor.id","storage":"skelesiege:data","color":"gray"},{"text":" ready. ","color":"gray"},{"nbt":"editor.hint","storage":"skelesiege:data","color":"gray"}]
