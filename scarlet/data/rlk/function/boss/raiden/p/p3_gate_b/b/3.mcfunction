# 패턴 49 소용돌이로 던진 칼 (반대로): 24 ~ 31틱
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 24 as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/p3/fly {d:1.133}
execute if score #pt rdm matches ..29 if score #alG rdm matches 0 run function rlk:boss/raiden/p/p3_gate_b/follow/h2
execute if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_g2] run function rlk:boss/raiden/ally/veil
execute if score #pt rdm matches 24 run data merge entity @e[type=minecraft:item_display,tag=rlk_rd_tb,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{scale:[0.3f,0.3f,0.3f]}}
execute at @s if score #pt rdm matches 25 run function rlk:boss/raiden/p/p3_gate_b/k/25
execute at @s if score #pt rdm matches 27 run function rlk:boss/raiden/p/p3_gate_b/k/27
execute at @s if score #pt rdm matches 28 run function rlk:boss/raiden/p/p3_gate_b/k/28
execute at @s if score #pt rdm matches 31 run function rlk:boss/raiden/p/p3_gate_b/k/31
