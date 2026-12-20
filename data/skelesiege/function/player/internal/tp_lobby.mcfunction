# Teleports @s to the lobby point (set with skelesiege:lobby/set). Does nothing if it was never set.
execute if data storage skelesiege:data lobby run function skelesiege:player/internal/tp_lobby_run with storage skelesiege:data lobby
