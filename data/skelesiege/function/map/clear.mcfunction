# Wipes the largest possible arena (x -1..96, plus one spare column).
fill -1 -64 -5 97 -47 5 minecraft:air
kill @e[type=armor_stand,tag=skelesiege_origin]
kill @e[type=item,x=-1,y=-64,z=-5,dx=98,dy=17,dz=10]
