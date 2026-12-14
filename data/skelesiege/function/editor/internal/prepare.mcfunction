# Clears the editor area and builds the shell for the current editor type.
fill 9994 -63 -6 10010 -46 6 minecraft:air
fill 9994 -64 -6 10010 -64 6 minecraft:bedrock
kill @e[type=item,x=9994,y=-64,z=-6,dx=16,dy=18,dz=12]
function skelesiege:editor/internal/shell with storage skelesiege:data editor
execute if data storage skelesiege:data editor{id:"head"} run fill 9999 -63 -4 9999 -48 4 minecraft:black_stained_glass
execute if data storage skelesiege:data editor{id:"tail"} run fill 10008 -63 -4 10008 -48 4 minecraft:black_stained_glass
