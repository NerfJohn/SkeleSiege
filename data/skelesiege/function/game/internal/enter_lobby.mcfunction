# Lobby state: daylight, every skeleton and zombie killed, push and midget timers reset, everyone formally to LOBBY.
scoreboard players set #state skelesiege 0
scoreboard players set #timer skelesiege -1
scoreboard players set #ab skelesiege 0
scoreboard players set #tod skelesiege 0
time set 6000
kill @e[type=skeleton]
kill @e[type=zombie]
scoreboard players set #spawncd skelesiege 0
function skelesiege:push/internal/reset
scoreboard players operation #midget skelesiege = #midget_max skelesiege
execute as @a run function skelesiege:player/internal/to_lobby
