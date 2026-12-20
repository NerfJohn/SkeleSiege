# A player joined (first time, or back after leaving). Lobby: formal "to LOBBY". Game running: formal "to DEAD"
# (no death title; if nobody ALIVE is online the game-over check in game/internal/tick ends the game).
scoreboard players set @s skelesiege.seen 1
scoreboard players reset @s skelesiege.left
execute if score #state skelesiege matches 0 run return run function skelesiege:player/internal/to_lobby
function skelesiege:player/internal/to_dead
