# A player joined (first time, or back after leaving).
# Lobby: formal "to LOBBY". Game running: a player unknown to this game (never seen, or not ALIVE/DEAD in it; Pregame
# resets everyone's state) goes formally to DEAD, with no death title (if nobody ALIVE is online the game-over check in
# game/internal/tick ends the game). A returning DEAD player stays as they are; a returning ALIVE player keeps playing
# and is only teleported to the arena spawn if they're behind it (see game/internal/rejoin_alive).
scoreboard players set #known skelesiege 0
execute if score @s skelesiege.seen matches 1 run scoreboard players set #known skelesiege 1
scoreboard players set @s skelesiege.seen 1
scoreboard players reset @s skelesiege.left
execute if score #state skelesiege matches 0 run return run function skelesiege:player/internal/to_lobby
execute if score #known skelesiege matches 1 if score @s skelesiege.state matches 2 run return 0
execute if score #known skelesiege matches 1 if score @s skelesiege.state matches 1 run return run function skelesiege:game/internal/rejoin_alive
function skelesiege:player/internal/to_dead
