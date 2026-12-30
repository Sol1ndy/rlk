# op_j2: a jump. Snap to the last sync tick at or before #t.
execute if score #t cine matches 0..19 run return run function rlk:char/cine/c/op_j2/s/0
execute if score #t cine matches 20..39 run return run function rlk:char/cine/c/op_j2/s/20
execute if score #t cine matches 40..49 run return run function rlk:char/cine/c/op_j2/s/40
execute if score #t cine matches 50 run return run function rlk:char/cine/c/op_j2/s/50
