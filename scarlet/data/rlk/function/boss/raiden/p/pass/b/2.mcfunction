# 패턴 5 지나가며 베기 세 번: 16 ~ 23틱
execute if score #pt rdm matches 17 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 17 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/pass/met/1
execute if score #pt rdm matches 21.. run function rlk:mboss/mv/turn {max:18}
execute at @s if score #pt rdm matches 16 run function rlk:boss/raiden/p/pass/k/16
execute at @s if score #pt rdm matches 17 run function rlk:boss/raiden/p/pass/k/17
execute if score #pt rdm matches 18 run function rlk:boss/raiden/rig/volt/off
execute if score #pt rdm matches 22 run function rlk:boss/raiden/rig/volt/low
