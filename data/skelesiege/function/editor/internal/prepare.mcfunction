# Clears the editor area (fits the longest preset) and builds the shell for the current editor type.
fill 9994 -63 -6 10102 -46 6 minecraft:air
fill 9994 -64 -6 10102 -64 6 minecraft:bedrock
kill @e[type=item,x=9994,y=-64,z=-6,dx=108,dy=18,dz=12]
function skelesiege:editor/internal/shell with storage skelesiege:data editor
