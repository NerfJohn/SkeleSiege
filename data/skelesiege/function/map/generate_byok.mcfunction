# "Bring your own kit": random arena from the saved piece pool.
# Layout (x): head wall -1, head 0..7, mids 8..55, tail 56..63, tail wall 64.
function skelesiege:map/clear
data modify storage skelesiege:data gen set value {type:"head",x:-1,xe:7,ix:0,ixe:7}
function skelesiege:map/internal/place_random with storage skelesiege:data gen
data modify storage skelesiege:data gen set value {type:"mid",x:8,xe:15,ix:8,ixe:15}
function skelesiege:map/internal/place_random with storage skelesiege:data gen
data modify storage skelesiege:data gen set value {type:"mid",x:16,xe:23,ix:16,ixe:23}
function skelesiege:map/internal/place_random with storage skelesiege:data gen
data modify storage skelesiege:data gen set value {type:"mid",x:24,xe:31,ix:24,ixe:31}
function skelesiege:map/internal/place_random with storage skelesiege:data gen
data modify storage skelesiege:data gen set value {type:"mid",x:32,xe:39,ix:32,ixe:39}
function skelesiege:map/internal/place_random with storage skelesiege:data gen
data modify storage skelesiege:data gen set value {type:"mid",x:40,xe:47,ix:40,ixe:47}
function skelesiege:map/internal/place_random with storage skelesiege:data gen
data modify storage skelesiege:data gen set value {type:"mid",x:48,xe:55,ix:48,ixe:55}
function skelesiege:map/internal/place_random with storage skelesiege:data gen
data modify storage skelesiege:data gen set value {type:"tail",x:56,xe:64,ix:56,ixe:63}
function skelesiege:map/internal/place_random with storage skelesiege:data gen
function skelesiege:map/internal/shell
summon armor_stand 0 -56 0 {Tags:["skelesiege_origin"],NoGravity:1b,Invulnerable:1b}
tellraw @a ["",{"text":"<","color":"gray"},{"text":"SkeleSiege","color":"red"},{"text":"> ","color":"gray"},{"text":"Arena generated.","color":"green"}]
