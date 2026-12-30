# 패턴 49 소용돌이로 던진 칼 (반대로): 40 ~ 47틱
execute if score #pt rdm matches 46 if score #alG rdm matches 0 run function rlk:boss/raiden/core/ev
execute if score #pt rdm matches 46 if score #alG rdm matches 0 if score #res rdm matches 1..3 run function rlk:boss/raiden/p/p3_gate_b/met/3
function rlk:mboss/mv/turn {max:18}
execute if score #pt rdm matches 40 if score #alG rdm matches 0 run function rlk:boss/raiden/p/p3_gate_b/follow/h3
execute if score #pt rdm matches 43.. if score #alG rdm matches 0 as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/p3/fly {d:1}
execute if score #alG rdm matches 1 as @e[type=minecraft:item_display,tag=rlk_rd_vx,tag=rlk_rd_tv_g3] run function rlk:boss/raiden/ally/veil
execute if score #pt rdm matches 43..45 if score #alG rdm matches 1 as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/p3/fly {d:0.4}
execute if score #pt rdm matches 46.. if score #alG rdm matches 1 as @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] at @s run function rlk:boss/raiden/p3/fly {d:-0.5}
execute at @s if score #pt rdm matches 40 run function rlk:boss/raiden/p/p3_gate_b/k/40
execute at @s if score #pt rdm matches 42 run function rlk:boss/raiden/p/p3_gate_b/k/42
execute at @s if score #pt rdm matches 43 run function rlk:boss/raiden/p/p3_gate_b/k/43
execute at @s if score #pt rdm matches 44 run function rlk:boss/raiden/p/p3_gate_b/k/44
execute at @s if score #pt rdm matches 45 run function rlk:boss/raiden/p/p3_gate_b/k/45
execute at @s if score #pt rdm matches 46 run function rlk:boss/raiden/p/p3_gate_b/k/46
execute at @s if score #pt rdm matches 47 run function rlk:boss/raiden/p/p3_gate_b/k/47
