# Advancement reward (skelesiege:craft/noteblock_use): runs as/at the player who right-clicked a note block.
advancement revoke @s only skelesiege:craft/noteblock_use
execute if score @s skelesiege.state matches 1 run function skelesiege:craft/internal/refill
