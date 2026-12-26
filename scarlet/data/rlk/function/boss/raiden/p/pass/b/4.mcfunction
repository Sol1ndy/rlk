# 패턴 5 지나가며 베기 세 번: 32 ~ 39틱
execute if score #pt rdm matches 33 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 33 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/pass/met/2
execute if score #pt rdm matches 37.. run function rlk:mboss/mv/turn {max:18}
execute at @s if score #pt rdm matches 32 run function rlk:boss/raiden/p/pass/k/32
execute at @s if score #pt rdm matches 33 run function rlk:boss/raiden/p/pass/k/33
execute if score #pt rdm matches 34 run function rlk:boss/raiden/rig/volt/off
execute if score #pt rdm matches 38 run function rlk:boss/raiden/rig/volt/low
