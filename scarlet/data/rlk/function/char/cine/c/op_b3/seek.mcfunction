# op_b3: a jump. Snap to the last sync tick at or before #t.
execute if score #t cine matches 0..19 run return run function rlk:char/cine/c/op_b3/s/0
execute if score #t cine matches 20..39 run return run function rlk:char/cine/c/op_b3/s/20
execute if score #t cine matches 40..59 run return run function rlk:char/cine/c/op_b3/s/40
execute if score #t cine matches 60 run return run function rlk:char/cine/c/op_b3/s/60
