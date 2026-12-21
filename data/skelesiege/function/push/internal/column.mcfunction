# Macro: {x} = the old spawn column. Run as the (already moved) origin stand.
# Interior only (y -63..-48, z -4..4): breakable blocks -> black terracotta, air -> black glass (both no_interact).
$fill $(x) -63 -4 $(x) -48 4 minecraft:black_terracotta replace #skelesiege:can_destroy
$fill $(x) -63 -4 $(x) -48 4 minecraft:black_stained_glass replace #minecraft:air
# Players (not spectators) and other entities touching the column go to the new spawn, facing +x.
$execute at @s run tp @a[gamemode=!spectator,x=$(x),y=-63,z=-4,dx=0,dy=15,dz=8] ~ ~ ~ -90 0
$execute at @s run tp @e[type=!player,type=!marker,tag=!skelesiege_origin,x=$(x),y=-63,z=-4,dx=0,dy=15,dz=8] ~ ~ ~ -90 0
