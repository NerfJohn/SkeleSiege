# Macro: {x1, x2} - ceiling, side walls, and end walls (head/preset at x1, tail/preset at x2).
$fill $(x1) -47 -5 $(x2) -47 5 minecraft:black_stained_glass
$fill $(x1) -63 -5 $(x2) -48 -5 minecraft:black_stained_glass
$fill $(x1) -63 5 $(x2) -48 5 minecraft:black_stained_glass
$execute if data storage skelesiege:data editor{wallLo:1b} run fill $(x1) -63 -4 $(x1) -48 4 minecraft:black_stained_glass
$execute if data storage skelesiege:data editor{wallHi:1b} run fill $(x2) -63 -4 $(x2) -48 4 minecraft:black_stained_glass
