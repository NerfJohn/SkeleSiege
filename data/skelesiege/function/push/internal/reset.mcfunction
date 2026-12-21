# Push countdown back to full (3 min), no pause, no collective kills. Run by Pregame and Lobby.
scoreboard players operation #push skelesiege = #push_max skelesiege
scoreboard players set #push_pause skelesiege 0
scoreboard players set #push_kills skelesiege 0
scoreboard players reset @a skelesiege.push_kills
