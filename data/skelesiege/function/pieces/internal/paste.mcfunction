# Macro: {sx, sy, sz, ex, ey, ez, x} - copies a library piece (walls + ceiling included) so its -x/-z/bottom corner lands at (x, -63, -5).
$clone $(sx) $(sy) $(sz) $(ex) $(ey) $(ez) $(x) -63 -5
