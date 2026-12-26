# 패턴 18 번개 창 다섯, 내려찍기: 72 ~ 79틱
execute if score #pt rdm matches 73 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 73 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/spears/met/1
execute if score #pt rdm matches 73 if score #res rdm matches 3 run return run function rlk:boss/raiden/p2/opn/spears
execute if score #pt rdm matches 72 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 73.. run function rlk:boss/raiden/p2/glide/hold
execute at @s if score #pt rdm matches 72 run function rlk:boss/raiden/p/spears/k/72
execute at @s if score #pt rdm matches 73 run function rlk:boss/raiden/p/spears/k/73
execute if score #pt rdm matches 76 run function rlk:boss/raiden/rig2/volt/v_g/off
