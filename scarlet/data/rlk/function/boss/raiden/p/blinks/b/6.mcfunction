# 패턴 17 사라졌다가 옆에서 세 번: 48 ~ 55틱
function rlk:mboss/mv/turn {max:12}
function rlk:boss/raiden/p2/glide/keep
execute if score #pt rdm matches 50 run function rlk:boss/raiden/rig2/volt/v_g/low
execute at @s if score #pt rdm matches 53 run function rlk:boss/raiden/p/blinks/k/53
