# Macro: {type, i, x}
$data modify storage skelesiege:data gen.p set from storage skelesiege:pieces $(type)[$(i)]
$data modify storage skelesiege:data gen.p.x set value $(x)
function skelesiege:pieces/internal/paste with storage skelesiege:data gen.p
