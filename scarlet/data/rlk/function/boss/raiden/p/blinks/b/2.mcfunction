# 패턴 17 사라졌다가 옆에서 세 번: 16 ~ 23틱
execute if score #pt rdm matches 21 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 21 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/blinks/met/1
execute if score #pt rdm matches 21.. run function rlk:mboss/mv/turn {max:12}
execute if score #pt rdm matches ..20 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 21 run function rlk:boss/raiden/p2/glide/keep2
execute if score #pt rdm matches 22 run function rlk:boss/raiden/p2/glide/keep1
execute at @s if score #pt rdm matches 16 run function rlk:boss/raiden/p/blinks/k/16
execute at @s if score #pt rdm matches 17 run function rlk:boss/raiden/p/blinks/k/17
execute at @s if score #pt rdm matches 18 run function rlk:boss/raiden/p/blinks/k/18
execute at @s if score #pt rdm matches 19 run function rlk:boss/raiden/p/blinks/k/19
execute at @s if score #pt rdm matches 20 run function rlk:boss/raiden/p/blinks/k/20
execute at @s if score #pt rdm matches 21 run function rlk:boss/raiden/p/blinks/k/21
execute at @s if score #pt rdm matches 22 run function rlk:boss/raiden/p/blinks/k/22
execute at @s if score #pt rdm matches 23 run function rlk:boss/raiden/p/blinks/k/23
