# 패턴 49 소용돌이로 던진 칼 (반대로): 16 ~ 23틱
execute if score #pt rdm matches 23 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 23 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_gate_b/met/1
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..17 run function rlk:boss/raiden/p/p3_gate_b/follow/h1
execute if score #pt rdm matches 20.. as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/p3/fly {d:1.133}
execute if score #pt rdm matches 23 if score #alG rdm matches 0 run function rlk:boss/raiden/p/p3_gate_b/follow/h2
execute if score #pt rdm matches 23 if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_g2] run function rlk:boss/raiden/ally/veil
execute at @s if score #pt rdm matches 16 run function rlk:boss/raiden/p/p3_gate_b/k/16
execute at @s if score #pt rdm matches 19 run function rlk:boss/raiden/p/p3_gate_b/k/19
execute if score #pt rdm matches 20 run data merge entity @e[type=minecraft:item_display,tag=rlk_rd_tb,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{scale:[1.3f,1.3f,1.3f]}}
execute at @s if score #pt rdm matches 21 run function rlk:boss/raiden/p/p3_gate_b/k/21
execute at @s if score #pt rdm matches 22 run function rlk:boss/raiden/p/p3_gate_b/k/22
execute if score #pt rdm matches 23 run data merge entity @e[type=minecraft:item_display,tag=rlk_rd_tb,limit=1] {start_interpolation:0,interpolation_duration:1,transformation:{scale:[2.6f,2.6f,2.6f]}}
