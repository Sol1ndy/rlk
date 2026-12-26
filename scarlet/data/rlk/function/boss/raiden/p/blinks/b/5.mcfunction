# 패턴 17 사라졌다가 옆에서 세 번: 40 ~ 47틱
execute if score #pt rdm matches 41 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 41 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/blinks/met/2
execute if score #pt rdm matches 41..43 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 47 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 40 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 41 run function rlk:boss/raiden/p2/glide/keep2
execute if score #pt rdm matches 42 run function rlk:boss/raiden/p2/glide/keep1
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/blinks/k/40
execute at @s if score #pt rdm matches 41 run function rlk:boss/raiden/p/blinks/k/41
execute at @s if score #pt rdm matches 42 run function rlk:boss/raiden/p/blinks/k/42
execute at @s if score #pt rdm matches 43 run function rlk:boss/raiden/p/blinks/k/43
execute if score #pt rdm matches 44 run function rlk:boss/raiden/rig2/volt/v_g/off
