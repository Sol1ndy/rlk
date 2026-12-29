# 패턴 18 번개 창 다섯, 내려찍기: 88 ~ 95틱
execute if score #pt rdm matches 91 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 91 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/spears/met/1
execute if score #pt rdm matches 91 if score #res rdm matches 3 run return run function rlk:boss/raiden/p2/opn/spears
execute if score #pt rdm matches ..90 run function rlk:boss/raiden/p2/glide/lock
execute if score #pt rdm matches 91.. run function rlk:boss/raiden/p2/glide/hold
execute at @s if score #pt rdm matches 88 run function rlk:boss/raiden/p/spears/k/88
execute at @s if score #pt rdm matches 89 run function rlk:boss/raiden/p/spears/k/89
execute at @s if score #pt rdm matches 90 run function rlk:boss/raiden/p/spears/k/90
execute at @s if score #pt rdm matches 91 run function rlk:boss/raiden/p/spears/k/91
execute if score #pt rdm matches 94 run function rlk:boss/raiden/rig2/volt/v_g/off
