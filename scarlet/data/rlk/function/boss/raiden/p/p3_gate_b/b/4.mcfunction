# 패턴 49 소용돌이로 던진 칼 (반대로): 32 ~ 39틱
execute if score #pt rdm matches 35 if score #alG rdm matches 0 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 35 if score #alG rdm matches 0 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_gate_b/met/2
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches ..36 if score #alG rdm matches 0 as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/p3/fly {d:1}
execute if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_g2] run function rlk:boss/raiden/ally/veil
execute if score #pt rdm matches ..34 if score #alG rdm matches 1 as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/p3/fly {d:0.4}
execute if score #pt rdm matches 35..36 if score #alG rdm matches 1 as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/p3/fly {d:-0.5}
execute if score #pt rdm matches 34.. if score #alG rdm matches 0 run function rlk:boss/raiden/p/p3_gate_b/follow/h3
execute if score #pt rdm matches 34.. if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_g3] run function rlk:boss/raiden/ally/veil
execute at @s if score #pt rdm matches 32 run function rlk:boss/raiden/p/p3_gate_b/k/32
execute at @s if score #pt rdm matches 33 run function rlk:boss/raiden/p/p3_gate_b/k/33
execute at @s if score #pt rdm matches 34 run function rlk:boss/raiden/p/p3_gate_b/k/34
execute at @s if score #pt rdm matches 35 run function rlk:boss/raiden/p/p3_gate_b/k/35
execute at @s if score #pt rdm matches 36 run function rlk:boss/raiden/p/p3_gate_b/k/36
execute at @s if score #pt rdm matches 37 run function rlk:boss/raiden/p/p3_gate_b/k/37
execute at @s if score #pt rdm matches 38 run function rlk:boss/raiden/p/p3_gate_b/k/38
execute at @s if score #pt rdm matches 39 run function rlk:boss/raiden/p/p3_gate_b/k/39
