# @s killed Undead Midgets (zombies) since last tick: count them as soldier kills for scavenging and the push slowdown.
scoreboard players operation @s skelesiege.kills += @s skelesiege.zkills
scoreboard players operation @s skelesiege.push_kills += @s skelesiege.zkills
scoreboard players reset @s skelesiege.zkills
