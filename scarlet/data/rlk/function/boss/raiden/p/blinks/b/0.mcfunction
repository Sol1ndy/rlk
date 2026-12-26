# 패턴 17 사라졌다가 옆에서 세 번: 1 ~ 7틱
execute if score #pt rdm matches ..3 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 7 run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches 1 run function rlk:boss/raiden/p2/glide/keep2
execute if score #pt rdm matches 2 run function rlk:boss/raiden/p2/glide/keep1
execute at @s if score #pt rdm matches 3 run function rlk:boss/raiden/p/blinks/k/3
