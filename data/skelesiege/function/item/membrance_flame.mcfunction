# Advancement reward (skelesiege:item/membrance_flame): runs as/at the player who used a Membrance Flame
# on a block (lighting fire, used up either way). Revives the nearest online DEAD player, if there is one.
advancement revoke @s only skelesiege:item/membrance_flame
execute unless entity @a[scores={skelesiege.state=2}] run return run function skelesiege:item/internal/flame_fail
execute as @a[scores={skelesiege.state=2},sort=nearest,limit=1] run function skelesiege:item/internal/revive
