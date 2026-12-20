# Sets the lobby point to your position, facing and dimension.
data modify storage skelesiege:data lobby.dim set from entity @s Dimension
data modify storage skelesiege:data lobby.x set from entity @s Pos[0]
data modify storage skelesiege:data lobby.y set from entity @s Pos[1]
data modify storage skelesiege:data lobby.z set from entity @s Pos[2]
data modify storage skelesiege:data lobby.yaw set from entity @s Rotation[0]
data modify storage skelesiege:data lobby.pitch set from entity @s Rotation[1]
tellraw @s ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Lobby point set here.","color":"green"}]
