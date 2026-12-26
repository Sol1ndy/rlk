# 패턴 5 지나가며 베기 세 번: 48 ~ 55틱
execute if score #pt rdm matches 49 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 49 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/pass/met/3
execute if score #pt rdm matches 49 if score #res rdm matches 3 if score #pf rdm matches 3.. run return run function rlk:boss/raiden/core/opn/pass
execute if score #pt rdm matches 49 if score #res rdm matches 3 run return run function rlk:boss/raiden/core/flinch
execute at @s if score #pt rdm matches 48 run function rlk:boss/raiden/p/pass/k/48
execute at @s if score #pt rdm matches 49 run function rlk:boss/raiden/p/pass/k/49
execute if score #pt rdm matches 50 run function rlk:boss/raiden/rig/volt/off
execute if score #pt rdm matches 54 run function rlk:boss/raiden/rig/volt/low
