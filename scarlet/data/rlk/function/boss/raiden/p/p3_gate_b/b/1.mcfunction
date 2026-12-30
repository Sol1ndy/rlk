# 패턴 49 소용돌이로 던진 칼 (반대로): 8 ~ 15틱
execute if score #pt rdm matches ..12 run function rlk:boss/raiden/p/p3_gate_b/keep
execute if score #pt rdm matches ..12 run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 14.. run function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..13 run function rlk:boss/raiden/p/p3_gate/own
execute if score #pt rdm matches 14.. as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/p3/fly {d:0.526}
execute if score #pt rdm matches 11.. run function rlk:boss/raiden/p/p3_gate_b/follow/h1
execute at @s if score #pt rdm matches 10 run function rlk:boss/raiden/p/p3_gate_b/k/10
execute at @s if score #pt rdm matches 13 run function rlk:boss/raiden/p/p3_gate_b/k/13
execute at @s if score #pt rdm matches 15 run function rlk:boss/raiden/p/p3_gate_b/k/15
